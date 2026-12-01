<template>
	<div class="nf-list-page">
		<div class="nf-page-hero">
			<span class="nf-page-hero__badge">区域管理</span>
			<h2 class="nf-page-hero__title">区域管理</h2>
			<p class="nf-page-hero__desc">维护省市区街道及地铁站点层级数据，支持多级列表查看与增删改</p>
		</div>
		<div class="nf-filter-card">
			<div class="nf-filter-card__head">快捷操作</div>
			<div class="nf-filter-card__body">
				<div class="nf-filter-row">
					<div class="nf-filter-item nf-filter-item--actions">
						<el-button size="mini" type="primary" :disabled="!isAuth('region:add')" icon="document"
							@click="select(1)">刷新</el-button>
						<el-button size="mini" type="primary" :disabled="!isAuth('region:add')" icon="document"
							@click="addNotice(1)">添加</el-button>
					</div>
				</div>
			</div>
		</div>
		<el-tabs v-model="activeName" class="nf-list-tabs">
			<el-tab-pane label="省份列表" name="first">
				<div class="nf-table-card">
					<el-table v-loading="tableDataLoading" :data="typeDatas.records">
						<el-table-column prop="infoId" label="编号" width="80">
						</el-table-column>
						<el-table-column prop="name" label="名称">
						</el-table-column>
						<el-table-column prop="sort" label="排序">
						</el-table-column>
						<el-table-column prop="createTime" label="创建时间">
						</el-table-column>
						<el-table-column label="操作" width="180">
							<template slot-scope="scope">
								<el-button size="mini" type="primary" plain :disabled="!isAuth('region:update')"
									@click="cityBtns(scope.row)">城市列表
								</el-button>
								<el-button size="mini" type="primary" :disabled="!isAuth('region:update')"
									@click="updates(scope.row,1)">修改
								</el-button>
								<el-button size="mini" type="danger" :disabled="!isAuth('region:delete')"
									@click="deletes(scope.row,1)">删除
								</el-button>
							</template>
						</el-table-column>
					</el-table>
					<div class="nf-table-card__pagination">
						<el-pagination :current-page="page" :page-size="limit" :page-sizes="[10, 20, 30, 50, 100]"
							:total="typeDatas.total" layout="total,sizes, prev, pager, next,jumper"
							@size-change="handleSizeChange" @current-change="handleCurrentChange">
						</el-pagination>
					</div>
				</div>
			</el-tab-pane>
		</el-tabs>
		<!-- 添加分类 -->
		<el-dialog :title="titles" :visible.sync="dialogFormVisible" center>
			<!-- <div style="margin-bottom: 10px;" v-if="cengType==3">
				<span style="width: 200px;display: inline-block;text-align: right;">类型：</span>
				<el-radio-group v-model="type">
					<el-radio :label="1">区域</el-radio>
					<el-radio :label="2">地铁</el-radio>
				</el-radio-group>
			</div> -->
			<div style="margin-bottom: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">名称：</span>
				<el-input style="width:50%;" v-model="province" placeholder="请输入名称"></el-input>
			</div>
			<!-- <div style="margin-bottom: 10px;" v-if="cengType==1">
				<span style="width: 200px;display: inline-block;text-align: right;">省份：</span>
				<el-input style="width:50%;" v-model="province" placeholder="请输入省份"></el-input>
			</div>
			<div style="margin-bottom: 10px;" v-if="cengType==2">
				<span style="width: 200px;display: inline-block;text-align: right;">城市名：</span>
				<el-input style="width:50%;" v-model="city" placeholder="请输入城市名"></el-input>
			</div>
			<div style="margin-bottom: 10px;" v-if="cengType==3&&typeIndex==1">
				<span style="width: 200px;display: inline-block;text-align: right;">区/县名：</span>
				<el-input style="width:50%;" v-model="district" placeholder="请输入区/县名"></el-input>
			</div>
			<div style="margin-bottom: 10px;" v-if="cengType==3&&typeIndex==2">
				<span style="width: 200px;display: inline-block;text-align: right;">地铁线路：</span>
				<el-input style="width:50%;" v-model="district" placeholder="请输入地铁线路"></el-input>
			</div>
			<div style="margin-bottom: 10px;" v-if="cengType==4">
				<span style="width: 200px;display: inline-block;text-align: right;">街道名：</span>
				<el-input style="width:50%;" v-model="street" placeholder="请输入街道名"></el-input>
			</div> -->
			<div style="margin-bottom: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">排序号：</span>
				<el-input style="width:50%;" v-model="sort" placeholder="请输入排序号"></el-input>
			</div>

			<div slot="footer" class="dialog-footer">
				<el-button @click="dialogFormVisible = false">取 消</el-button>
				<el-button type="primary" @click="releasNoticeTo()">确 定</el-button>
			</div>
		</el-dialog>
		<!-- 修改分类 -->
		<el-dialog :title="titles" :visible.sync="dialogFormVisible1" center>
			<el-form :model="form">
				<!-- <el-form-item label="类型：" :label-width="formLabelWidth" v-if="cengType==3">
					<el-radio-group v-model="form.type">
						<el-radio :label="1">区域</el-radio>
						<el-radio :label="2">地铁</el-radio>
					</el-radio-group>
				</el-form-item> -->
				<el-form-item label="名称：" :label-width="formLabelWidth">
					<el-input v-model="form.province" style="width:65%;" placeholder="请输入名称"></el-input>
				</el-form-item>
				<!-- <el-form-item label="城市名：" :label-width="formLabelWidth" v-if="cengType==2">
					<el-input v-model="form.city" style="width:65%;" placeholder="请输入城市名"></el-input>
				</el-form-item>
				<el-form-item label="名称：" :label-width="formLabelWidth" v-if="cengType==3">
					<el-input v-model="form.district" style="width:65%;" placeholder="请输入名称"></el-input>
				</el-form-item>
				<el-form-item label="街道名：" :label-width="formLabelWidth" v-if="cengType==4">
					<el-input v-model="form.street" style="width:65%;" placeholder="请输入街道名"></el-input>
				</el-form-item> -->
				<el-form-item label="排序号：" :label-width="formLabelWidth">
					<el-input v-model="form.sort" style="width:65%;" placeholder="请输入排序号"></el-input>
				</el-form-item>



			</el-form>
			<div slot="footer" class="dialog-footer">
				<el-button @click="dialogFormVisible1 = false">取 消</el-button>
				<el-button type="primary" @click="amendNoticeTo()">确 定</el-button>
			</div>
		</el-dialog>
		<!-- 城市列表 -->
		<el-dialog title="城市列表" :visible.sync="dialogFormVisibleCity" center>
			<div style="float: right;margin-right:2%;">
				<el-button style='margin: 10px 0;' :disabled="!isAuth('region:add')" size="mini" type="primary"
					icon="document" @click="select(2)">刷新</el-button>
				<el-button style='margin: 10px 0;' :disabled="!isAuth('region:add')" size="mini" type="primary"
					icon="document" @click="addNotice(2)">添加</el-button>
			</div>
			<el-table v-loading="tableDataLoadingEr" :data="typeDatasEr.records">
				<el-table-column prop="infoId" label="编号" width="80">
				</el-table-column>
				<el-table-column prop="name" label="城市名">
				</el-table-column>
				<el-table-column prop="sort" label="排序">
				</el-table-column>
				<el-table-column prop="createTime" label="创建时间">
				</el-table-column>
				<el-table-column label="操作" width="180">
					<template slot-scope="scope">
						<el-button size="mini" type="primary" plain :disabled="!isAuth('region:update')"
							style="margin: 3px;" @click="cityBtnsTh(scope.row,1)">区县列表
						</el-button>
						<el-button size="mini" type="primary" :disabled="!isAuth('region:update')" style="margin: 3px;"
							@click="updates(scope.row,2)">修改
						</el-button>
						<el-button size="mini" type="warning" plain :disabled="!isAuth('region:update')"
							style="margin: 3px;" @click="cityBtnsTh(scope.row,2)">地铁列表
						</el-button>
						<el-button size="mini" type="danger" :disabled="!isAuth('region:delete')" style="margin: 3px;"
							@click="deletes(scope.row,2)">删除
						</el-button>
					</template>
				</el-table-column>
			</el-table>
			<div style="text-align: center;margin-top: 10px;">
				<el-pagination :current-page="page2" :page-size="limit2" :page-sizes="[10, 20, 30, 50, 100]"
					:total="typeDatasEr.total" layout="total,sizes, prev, pager, next,jumper"
					@size-change="handleSizeChange2" @current-change="handleCurrentChange2">
				</el-pagination>
			</div>
		</el-dialog>
		<!-- 区县、地铁列表 -->
		<el-dialog :title="typeIndex==1?'区县列表':'地铁列表'" :visible.sync="dialogFormVisibleDis" center>
			<div style="float: right;margin-right:2%;">
				<el-button style='margin: 10px 0;' :disabled="!isAuth('region:add')" size="mini" type="primary"
					icon="document" @click="select(3)">刷新</el-button>
				<el-button style='margin: 10px 0;' :disabled="!isAuth('region:add')" size="mini" type="primary"
					icon="document" @click="addNotice(3)">添加</el-button>
			</div>
			<el-table v-loading="tableDataLoadingQx" :data="typeDatasQx.records">
				<el-table-column prop="infoId" label="编号" width="80">
				</el-table-column>
				<el-table-column prop="type" label="类型">
					<template slot-scope="scope">
						<div v-if="scope.row.type==1">区域</div>
						<div v-if="scope.row.type==2">地铁</div>
					</template>
				</el-table-column>
				<el-table-column prop="name" label="名称">
				</el-table-column>
				<el-table-column prop="sort" label="排序">
				</el-table-column>
				<el-table-column prop="createTime" label="创建时间">
				</el-table-column>
				<el-table-column label="操作" width="180">
					<template slot-scope="scope">
						<el-button size="mini" type="primary" plain :disabled="!isAuth('region:update')"
							style="margin: 3px;" @click="cityBtnsFo(scope.row)">{{scope.row.type==1?'街道列表':'站点列表'}}
						</el-button>
						<el-button size="mini" type="primary" :disabled="!isAuth('region:update')" style="margin: 3px;"
							@click="updates(scope.row,3)">修改
						</el-button>
						<el-button size="mini" type="danger" :disabled="!isAuth('region:delete')" style="margin: 3px;"
							@click="deletes(scope.row,3)">删除
						</el-button>
					</template>
				</el-table-column>
			</el-table>
			<div style="text-align: center;margin-top: 10px;">
				<el-pagination :current-page="page3" :page-size="limit3" :page-sizes="[10, 20, 30, 50, 100]"
					:total="typeDatasQx.total" layout="total,sizes, prev, pager, next,jumper"
					@size-change="handleSizeChange3" @current-change="handleCurrentChange3">
				</el-pagination>
			</div>
		</el-dialog>
		<!-- 街道列表 -->
		<el-dialog title="街道/站点列表" :visible.sync="dialogFormVisibleStr" center>
			<div style="float: right;margin-right:2%;">
				<el-button style='margin: 10px 0;' :disabled="!isAuth('region:add')" size="mini" type="primary"
					icon="document" @click="select(4)">刷新</el-button>
				<el-button style='margin: 10px 0;' :disabled="!isAuth('region:add')" size="mini" type="primary"
					icon="document" @click="addNotice(4)">添加</el-button>
			</div>
			<el-table v-loading="tableDataLoadingJd" :data="typeDatasJd.records">
				<el-table-column prop="infoId" label="编号" width="80">
				</el-table-column>
				<el-table-column prop="name" label="名称">
				</el-table-column>
				<el-table-column prop="sort" label="排序">
				</el-table-column>
				<el-table-column prop="createTime" label="创建时间">
				</el-table-column>
				<el-table-column label="操作" width="180">
					<template slot-scope="scope">
						<el-button size="mini" type="primary" :disabled="!isAuth('region:update')" style="margin: 3px;"
							@click="updates(scope.row,4)">修改
						</el-button>
						<el-button size="mini" type="danger" :disabled="!isAuth('region:delete')" style="margin: 3px;"
							@click="deletes(scope.row,4)">删除
						</el-button>
					</template>
				</el-table-column>
			</el-table>
			<div style="text-align: center;margin-top: 10px;">
				<el-pagination :current-page="page4" :page-size="limit4" :page-sizes="[10, 20, 30, 50, 100]"
					:total="typeDatasJd.total" layout="total,sizes, prev, pager, next,jumper"
					@size-change="handleSizeChange4" @current-change="handleCurrentChange4">
				</el-pagination>
			</div>
		</el-dialog>
	</div>
</template>

<script>
	import {
		provinceAndCityData,
		regionData,
		provinceAndCityDataPlus,
		regionDataPlus,
		CodeToText,
		TextToCode
	} from 'element-china-area-data'
	export default {
		data() {
			return {
				activeName: 'first',
				limit: 10,
				page: 1,
				limit2: 10,
				page2: 1,
				limit3: 10,
				page3: 1,
				limit4: 10,
				page4: 1,
				type: '',
				name: '',
				sort: '',
				img: '',
				street: '',
				classn: '',
				value: [],
				parentId: 0,
				parentIdnum: '',
				form: {
					id: '',
					province: '',
					city: '',
					district: '',
					parentId: '',
					sort: '',
					type: '',
					street: '',
				},
				classnum: [{
						value: '0',
						label: '一级分类'
					},
					{
						value: '1',
						label: '二级分类'
					}
				],
				formLabelWidth: '200px',
				tableDataLoading: false,
				dialogFormVisible1: false,
				dialogFormVisible: false,
				typeDatas: {},
				classDatas: [],
				storeAddress: [],
				storeAddre: '请选择城市',
				options: regionData,
				province: '', //省
				city: '', //市
				district: '', //县
				dialogFormVisibleCity: false,
				dialogFormVisibleDis: false,
				dialogFormVisibleStr: false,
				cengType: 1,
				parentIdEr: 0,
				parentIdTh: 0,
				parentIdFo: 0,
				typeIndex: 1,
				typeDatasEr: {},
				typeDatasQx: {},
				typeDatasJd: {},
				tableDataLoadingEr: false,
				tableDataLoadingQx: false,
				tableDataLoadingJd: false,
				titles: '',
			}
		},
		methods: {
			handleSizeChange(val) {
				this.limit = val
				this.dataSelect()
			},
			handleCurrentChange(val) {
				this.page = val
				this.dataSelect()
			},
			handleSizeChange2(val) {
				this.limit2 = val
				this.dataSelectCity()
			},
			handleCurrentChange2(val) {
				this.page2 = val
				this.dataSelectCity()
			},
			handleSizeChange3(val) {
				this.limit3 = val
				this.dataSelectQx()
			},
			handleCurrentChange3(val) {
				this.page3 = val
				this.dataSelectQx()
			},
			handleSizeChange4(val) {
				this.limit4 = val
				this.dataSelectJd()
			},
			handleCurrentChange4(val) {
				this.page4 = val
				this.dataSelectJd()
			},
			// 图标上传
			handleAvatarSuccess(file) {
				this.img = file.data;
			},
			// 图标上传
			handleAvatarSuccess2(file) {
				this.form.img = file.data;
			},
			handleChange(value) {
				this.value.forEach(element => {
					this.parentId = element;
				});
			},
			// 获取省市区
			handleChange55(value) {
				value = this.$refs['cascaderAddr'].currentLabels
				this.province = value[0]
				this.city = value[1]
				this.district = value[2]

				if (this.city == '市辖区') {
					this.city = this.province
				}
				console.log(this.$refs['cascaderAddr'].currentLabels)
			},
			// 添加分类弹框
			addNotice(index) {
				this.cengType = index
				this.province = ''
				this.city = ''
				this.sort = ''
				this.type = ''
				if (index == 1) {
					this.titles = '添加省份'
				}
				if (index == 2) {
					this.titles = '添加城市'
				}
				if (index == 3) {
					this.type = this.typeIndex
					if(this.typeIndex==1){
						this.titles = '添加区县'
					}else{
						this.titles = '添加地铁'
					}
					
				}
				if (index == 4) {
					this.titles = '添加街道'
					this.type = this.typeIndex
				}

				
				this.dialogFormVisible = true
			},
			// 添加分类
			releasNoticeTo() {
				if (this.province == '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请输入名称',
						type: 'warning'
					});
					return
				}
				if (this.cengType == 1) {
					var parentId = this.parentId

				}
				if (this.cengType == 2) {
					var parentId = this.parentIdEr
					// if (this.city == '') {
					// 	this.$notify({
					// 		title: '提示',
					// 		duration: 1800,
					// 		message: '请输入城市名',
					// 		type: 'warning'
					// 	});
					// 	return
					// }
				}
				if (this.cengType == 3) {
					var parentId = this.parentIdTh
					if (this.type == '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请选择类型',
							type: 'warning'
						});
						return
					}
				}
				if (this.cengType == 4) {
					var parentId = this.parentIdFo
					// if (this.street == '') {
					// 	this.$notify({
					// 		title: '提示',
					// 		duration: 1800,
					// 		message: '请输入街道名',
					// 		type: 'warning'
					// 	});
					// 	return
					// }
				}

				this.$http({
					url: this.$http.adornUrl('admin/cityInfo/saveCityInfo'),
					method: 'post',
					params: this.$http.adornParams({
						'parentId': parentId,
						'type': this.type,
						'name': this.province,
						// 'city': this.city,
						// 'district': this.district,
						// 'street': this.street,
						'sort': this.sort
					})
				}).then(({
					data
				}) => {
					if (data.code == 0) {
						this.dialogFormVisible = false
						this.$message({
							message: '操作成功',
							type: 'success',
							duration: 1500,
							onClose: () => {

								if (this.cengType == 1) {
									this.dataSelect()
								}
								if (this.cengType == 2) {
									this.dataSelectCity()
								}
								if (this.cengType == 3) {
									this.dataSelectQx()
								}
								if (this.cengType == 4) {
									this.dataSelectJd()
								}

							}
						})
					} else {
						this.$message({
							message: data.msg,
							type: 'error',
							duration: 1500,
						})
					}

				})
			},
			// 修改弹框
			updates(rows, index) {
				this.cengType = index
				if (index == 1) {
					this.titles = '修改省份'
				}
				if (index == 2) {
					this.titles = '修改城市'
				}
				if (index == 3) {
					// this.titles = '修改区县/地铁'
					if(this.typeIndex==1){
						this.titles = '修改区县'
					}else{
						this.titles = '修改地铁'
					}
				}
				if (index == 4) {
					this.titles = '修改街道'
				}
				this.form.id = rows.infoId;
				this.form.parentId = rows.parentId;
				this.form.province = rows.name;
				// this.form.city = rows.city;
				// this.form.district = rows.district;
				// this.form.street = rows.street;
				this.form.type = rows.type;
				this.form.sort = rows.sort;
				this.form.createTime = rows.createTime;
				this.dialogFormVisible1 = true;
			},
			// 修改商品类别
			amendNoticeTo() {
				this.$http({
					url: this.$http.adornUrl('admin/cityInfo/saveCityInfo'),
					method: 'post',
					params: this.$http.adornParams({
						'parentId': this.form.parentId,
						'infoId': this.form.id,
						'name': this.form.province,
						// 'city': this.form.city,
						// 'district': this.form.district,
						// 'street':this.form.street,
						'sort': this.form.sort,
						'type': this.form.type,
					})
				}).then(({
					data
				}) => {
					if (data.code == 0) {
						this.dialogFormVisible1 = false
						this.$message({
							message: '操作成功',
							type: 'success',
							duration: 1500,
							onClose: () => {
								if (this.cengType == 1) {
									this.dataSelect()
								}
								if (this.cengType == 2) {
									this.dataSelectCity()
								}
								if (this.cengType == 3) {
									this.dataSelectQx()
								}
								if (this.cengType == 4) {
									this.dataSelectJd()
								}
							}
						})
					} else {
						this.$message({
							message: data.msg,
							type: 'error',
							duration: 1500,
						})
					}

				})
			},
			// 删除分类
			deletes(row,index) {
				// if (row.children == null || row.children.length == 0) {
				// 	this.$confirm(`确定删除此条信息?`, '提示', {
				// 		confirmButtonText: '确定',
				// 		cancelButtonText: '取消',
				// 		type: 'warning'
				// 	}).then(() => {
				this.$http({
					url: this.$http.adornUrl('admin/cityInfo/deleteCity'),
					method: 'post',
					params: this.$http.adornParams({
						'infoId': row.infoId
					})
				}).then(({
					data
				}) => {
					if (data.code == 0) {
						this.$message({
							message: '删除成功',
							type: 'success',
							duration: 1500,
							onClose: () => {
								if (index == 1) {
									this.dataSelect()
								}
								if (index == 2) {
									this.dataSelectCity()
								}
								if (index == 3) {
									this.dataSelectQx()
								}
								if (index == 4) {
									this.dataSelectJd()
								}
							}
						})
					} else {
						this.$message({
							message: data.msg,
							type: 'error',
							duration: 1500,
						})
					}

				})
				// }).catch(() => {})
				// } else {
				// 	this.$message({
				// 		message: '请先删除二级分类',
				// 		type: 'error',
				// 		duration: 1500,
				// 	})
				// 	return
				// }
			},
			
			// 获取数据
			dataSelect() {
				this.tableDataLoading = true
				this.$http({
					url: this.$http.adornUrl('admin/cityInfo/getCityInfoList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.limit,
						'parentId': 0
					})
				}).then(({
					data
				}) => {
					this.tableDataLoading = false
					let returnData = data.data;
					this.typeDatas = returnData
				})
			},
			// 城市列表
			cityBtns(row) {
				this.parentIdEr = row.infoId
				this.page2 = 1
				this.dataSelectCity()
				this.dialogFormVisibleCity = true
			},
			// 二级城市列表
			dataSelectCity() {
				this.tableDataLoadingEr = true
				this.$http({
					url: this.$http.adornUrl('admin/cityInfo/getCityInfoList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page2,
						'limit': this.limit2,
						'parentId': this.parentIdEr
					})
				}).then(({
					data
				}) => {
					this.tableDataLoadingEr = false
					let returnData = data.data;
					this.typeDatasEr = returnData
				})
			},
			// 三级弹框
			cityBtnsTh(row, index) {
				this.parentIdTh = row.infoId
				this.typeIndex = index
				this.page3 = 1
				this.dataSelectQx()
				this.dialogFormVisibleDis = true
			},
			// 三级区县/地铁列表
			dataSelectQx() {
				this.tableDataLoadingQx = true
				this.$http({
					url: this.$http.adornUrl('admin/cityInfo/getCityInfoList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page3,
						'limit': this.limit3,
						'parentId': this.parentIdTh,
						'type': this.typeIndex

					})
				}).then(({
					data
				}) => {
					this.tableDataLoadingQx = false
					let returnData = data.data;
					this.typeDatasQx = returnData
				})
			},
			cityBtnsFo(row, index) {
				this.parentIdFo = row.infoId
				this.page4 = 1
				this.dataSelectJd()
				this.dialogFormVisibleStr = true
			},
			// 四级街道列表
			dataSelectJd() {
				this.tableDataLoadingJd = true
				this.$http({
					url: this.$http.adornUrl('admin/cityInfo/getCityInfoList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page4,
						'limit': this.limit4,
						'parentId': this.parentIdFo,
						'type': this.typeIndex

					})
				}).then(({
					data
				}) => {
					this.tableDataLoadingJd = false
					let returnData = data.data;
					this.typeDatasJd = returnData
				})
			},
			// 刷新
			select(index) {
				if (index == 1) {
					this.page = 1
					this.dataSelect()
				}
				if (index == 2) {
					this.page2 = 1
					this.dataSelectCity()
				}
				if (index == 3) {
					this.page3 = 1
					this.dataSelectQx()
				}
				if (index == 4) {
					this.page4 = 1
					this.dataSelectJd()
				}

			},
		},
		mounted() {
			this.dataSelect()
		}
	};
</script>

<style scoped="scoped">
	.nf-list-page {
		padding: 0;
	}

	.nf-page-hero__badge {
		display: inline-flex;
		align-items: center;
		padding: 2px 8px;
		font-size: 12px;
		font-weight: 500;
		color: #1a2433;
		background: #f9fffe;
		border-radius: 6px;
		margin-bottom: 8px;
	}

	.nf-page-hero__title {
		margin: 0 0 6px;
		font-size: 18px;
		font-weight: 600;
		color: #1A2433;
		line-height: 1.4;
	}

	.nf-page-hero__desc {
		margin: 0;
		font-size: 13px;
		color: #909399;
		line-height: 1.5;
	}

	.nf-filter-row {
		display: flex;
		flex-wrap: wrap;
		align-items: center;
		gap: 12px 16px;
	}

	.nf-filter-item {
		display: inline-flex;
		align-items: center;
		gap: 8px;
	}

	.nf-filter-item--actions .el-button + .el-button {
		margin-left: 8px !important;
		margin-top: 0 !important;
	}

	.nf-list-tabs {
		margin-bottom: 0;
	}

	.nf-list-tabs /deep/ .el-tabs__header {
		margin-bottom: 0;
		background: #fff;
		border-radius: 8px 8px 0 0;
		padding: 0 16px;
		border: 1px solid #E8EAED;
		border-bottom: none;
		box-shadow: 0 1px 4px rgba(0, 0, 0, 0.06);
	}

	.nf-list-tabs /deep/ .el-tabs__content {
		overflow: visible;
	}

	.nf-list-tabs .nf-table-card {
		margin-bottom: 0;
		border-radius: 0 0 8px 8px;
		margin-top: 0;
	}

	.nf-table-card__pagination {
		text-align: center;
		margin-top: 12px;
		padding-top: 4px;
	}

	.nf-table-card .el-button + .el-button {
		margin-left: 0 !important;
		margin-top: 5px !important;
	}
</style>