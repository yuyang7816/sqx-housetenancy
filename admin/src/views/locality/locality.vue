<template>
	<div class="nf-list-page">
		<div class="nf-page-hero">
			<span class="nf-page-hero__badge">筛选配置</span>
			<h2 class="nf-page-hero__title">筛选配置</h2>
			<p class="nf-page-hero__desc">管理价格筛选与户型筛选区间，支持按类型筛选查询及增删改操作</p>
		</div>
		<div class="nf-filter-card">
			<div class="nf-filter-card__head">筛选条件</div>
			<div class="nf-filter-card__body">
				<div class="nf-filter-row">
					<div class="nf-filter-item">
						<span class="nf-filter-item__label">类型：</span>
						<el-select v-model="typeT" class="nf-filter-select" @change="select()">
							<el-option v-for="(item,index) in statuss" :key="index" :label="item.title"
								:value="item.value">
							</el-option>
						</el-select>
					</div>
					<div class="nf-filter-item nf-filter-item--actions">
						<el-button icon="document" size="mini" type="primary" @click="phoneSelect">查询</el-button>
						<el-button :disabled="!isAuth('locality:add')" icon="document" size="mini" type="primary"
							@click="openDialog(null,1)">添加</el-button>
					</div>
				</div>
			</div>
		</div>
		<div class="nf-table-card">
			<el-table v-loading="tableDataLoading" :data="classList.records">
				<el-table-column label="编号" prop="screenId" width="80">
				</el-table-column>
				<el-table-column label="类型" prop="type">
					<template slot-scope="scope">
						<div v-if="scope.row.type==1">价格筛选</div>
						<div v-if="scope.row.type==2">户型筛选</div>
					</template>
				</el-table-column>
				<el-table-column label="最小值" prop="minMoney">
				</el-table-column>
				<el-table-column label="最大值" prop="maxMoney">
				</el-table-column>
				<el-table-column label="排序" prop="sort">
				</el-table-column>
				<el-table-column label="创建时间" prop="createTime" width="160">
				</el-table-column>
				<el-table-column align="center" fixed='right' label="操作" prop="id" width="240">
					<template slot-scope="scope">
						<el-button :disabled="!isAuth('locality:update')" size="mini" type="primary"
							@click="openDialog(scope.row,2)">修改
						</el-button>
						<el-button :disabled="!isAuth('locality:delete')" size="mini" type="danger"
							@click="kongtoudelete(scope.row)">删除
						</el-button>
					</template>
				</el-table-column>
			</el-table>
			<div class="nf-table-card__pagination">
				<el-pagination :current-page="page" :page-size="limit" :page-sizes="[10, 20, 30, 50, 100]"
					:total="classList.total" layout="total,sizes, prev, pager, next,jumper"
					@size-change="handleSizeChange" @current-change="handleCurrentChange">
				</el-pagination>
			</div>
		</div>
		<!--新增分类弹窗-->
		<el-dialog :title="title" :visible.sync="dialogVisible" width="60%" center>
			<el-form ref="dynamicValidateForm" :model="dynamicValidateForm" class="demo-dynamic" label-width="100px">
				<el-form-item label="类型" prop="minMoney">
					<el-radio-group v-model="dynamicValidateForm.type">
						<el-radio :label="1">价格筛选</el-radio>
						<el-radio :label="2">户型筛选</el-radio>
					</el-radio-group>
				</el-form-item>
				<el-form-item label="最小值" prop="minMoney">
					<el-input v-model="dynamicValidateForm.minMoney" placeholder="请输入最小值"></el-input>
				</el-form-item>
				<el-form-item label="最大值" prop="maxMoney">
					<el-input v-model="dynamicValidateForm.maxMoney" placeholder="请输入最大值"></el-input>
				</el-form-item>
				<el-form-item label="排序" prop="sort">
					<el-input v-model="dynamicValidateForm.sort" placeholder="请输入排序" type="number"></el-input>
				</el-form-item>
			</el-form>
			<span slot="footer" class="dialog-footer">
				<el-button @click="dialogVisible = false">取 消</el-button>
				<el-button type="primary" @click="submitForm('dynamicValidateForm')">确 定</el-button>
			</span>
		</el-dialog>
	</div>
</template>

<script>
	export default {
		data() {
			return {
				mubanData2: [],
				mubanData: [],
				typeT: '',
				show: false,
				dynamicValidateForm: {
					minMoney: '',
					maxMoney: '',
					sort: '',
					type: 1,
				},
				title: '新增',
				dialogVisible: false,
				closeValue: 0,
				openValue: 1,
				statusKt: '',
				statuss: [{
						value: '',
						title: '全部'
					},
					{
						value: 1,
						title: '价格筛选'
					},
					{
						value: 2,
						title: '户型筛选'
					}
				],
				search: '',
				page: 1,
				limit: 10,
				classList: {},
				tableDataLoading: false,
				show2: false,
				columnId: '',
				classId: '',
			}
		},
		mounted() {
			this.getClassList()
		},
		methods: {
			//新增/修改分类
			submitForm(formName) {

				if (this.dynamicValidateForm.type === '' || this.dynamicValidateForm.type == null) {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请选择类型',
						type: 'warning'
					})
					return
				}
				if (this.dynamicValidateForm.minMoney === '' && this.dynamicValidateForm.maxMoney === '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '最小值和最大值不能同时为空',
						type: 'warning'
					})
					return
				}
				this.$refs[formName].validate((valid) => {
					if (valid) {
						if (this.title == '修改') {
							this.$http({
								url: this.$http.adornUrl('admin/screenMoney/saveScreenMoney'),
								method: 'post',
								params: this.$http.adornParams(this.dynamicValidateForm)
							}).then(({
								data
							}) => {
								if (data.code == 0) {
									this.$message({
										type: 'success',
										message: '修改成功!'
									})
									this.dialogVisible = false
									this.getClassList()
								} else {
									this.$message({
										type: 'error',
										message: data.msg
									})
								}
							})
						} else {
							this.$http({
								url: this.$http.adornUrl('admin/screenMoney/saveScreenMoney'),
								method: 'post',
								params: this.$http.adornParams(this.dynamicValidateForm)
							}).then(({
								data
							}) => {
								if (data.code == 0) {
									this.$message({
										type: 'success',
										message: '新增成功!'
									})
									this.dialogVisible = false
									this.getClassList()
								} else {
									this.$message({
										type: 'error',
										message: data.msg
									})
								}
							})
						}

					} else {
						console.log('error submit!!')
						return false
					}
				})
			},
			//打开弹窗
			openDialog(row, type) {
				if (type == 1) {
					this.title = '新增'
					this.dynamicValidateForm = {
						minMoney: '',
						maxMoney: '',
						sort: '',
						screenId: '',
					}
				} else {
					this.title = '修改'
					this.dynamicValidateForm = {
						minMoney: row.minMoney,
						maxMoney: row.maxMoney,
						sort: row.sort,
						screenId: row.screenId
					}
				}
				this.dialogVisible = true
			},

			//删除分类
			kongtoudelete(row) {
				this.$http({
					url: this.$http.adornUrl('admin/screenMoney/deleteScreenMoney'),
					method: 'post',
					params: this.$http.adornParams({
						'screenId': row.screenId,
					})
				}).then(({
					data
				}) => {
					if (data.code == 0) {
						this.$message({
							type: 'success',
							message: '删除成功!'
						})
						this.getClassList()
					} else {
						this.$message({
							showClose: true,
							message: data.msg,
							type: 'error'
						})
					}
				})
			},
			//查询
			phoneSelect() {
				this.page = 1
				this.getClassList()
			},
			//获取分类列表数据
			getClassList() {
				this.tableDataLoading = true
				this.$http({
					url: this.$http.adornUrl('admin/screenMoney/getScreenMoneyList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.limit,
						'type': this.typeT
					})
				}).then(({
					data
				}) => {
					this.tableDataLoading = false
					if (data.code == 0) {
						this.classList = data.data
					}
				})
			},
			//分页
			handleSizeChange(val) {
				this.limit = val
				this.getClassList()
			},
			handleCurrentChange(val) {
				this.page = val
				this.getClassList()
			},
			select() {
				this.page = 1
				this.getClassList()
			},
		},

	}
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

	.nf-filter-item__label {
		font-size: 14px;
		color: #303133;
		white-space: nowrap;
	}

	.nf-filter-select {
		width: 150px;
	}

	.nf-filter-item--actions .el-button + .el-button {
		margin-left: 8px !important;
		margin-top: 0 !important;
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
