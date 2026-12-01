<template>
	<div class="nf-list-page">
		<div class="nf-page-hero">
			<span class="nf-page-hero__badge">认证管理</span>
			<h2 class="nf-page-hero__title">认证审核</h2>
			<p class="nf-page-hero__desc">审核个人与企业实名认证申请，支持通过、拒绝与信息修改</p>
		</div>
		<div class="nf-filter-card">
			<div class="nf-filter-card__head">筛选条件</div>
			<div class="nf-filter-card__body">
				<div class="nf-filter-row">
					<div class="nf-filter-item">
						<span class="nf-filter-item__label">用户姓名:</span>
						<el-input class="nf-filter-input" @keydown.enter.native="select" clearable
							:placeholder="activeName === 'first' ? '请输入用户姓名' : '请输入用户昵称'"
							v-model="userName"></el-input>
					</div>
					<div class="nf-filter-item">
						<span class="nf-filter-item__label">手机号:</span>
						<el-input class="nf-filter-input" @keydown.enter.native="select" clearable placeholder="请输入手机号"
							v-model="phone"></el-input>
					</div>
					<div class="nf-filter-item">
						<span class="nf-filter-item__label">状态：</span>
						<el-select v-model="status" class="nf-filter-select" @change="select()">
							<el-option v-for="item in statesnum" :key="item.value" :label="item.label" :value="item.value">
							</el-option>
						</el-select>
					</div>
					<div class="nf-filter-item nf-filter-item--actions">
						<el-button size="mini" type="primary" icon="document" @click="select">查询</el-button>
						<el-button size="mini" type="primary" icon="document" @click="cleans">重置</el-button>
					</div>
				</div>
			</div>
		</div>
		<el-tabs v-model="activeName" @tab-click="handleClick" class="nf-list-tabs">
			<el-tab-pane label="个人认证" name="first">
				<div class="nf-table-card">
				<el-table v-loading="tableDataLoading" :data="tableData.records">
					<el-table-column prop="userId" label="编号" fixed width="80"></el-table-column>
					<el-table-column fixed prop="realName" label="用户昵称" width="100">
						<template slot-scope="scope">
							<span class="nf-link-text"
								@click="updates(scope.row)">{{scope.row.userEntity?scope.row.userEntity.userName:'未绑定'}}</span>
						</template>
					</el-table-column>
					<el-table-column fixed prop="realName" label="真实姓名" width="100">
						<!-- <template slot-scope="scope">
							<span style="color: #4f9dec;cursor: pointer;"
								@click="updates(scope.row)">{{scope.row.realName}}</span>
						</template> -->
					</el-table-column>
					<el-table-column prop="identityCardNumber" label="身份证号码" width="200"></el-table-column>
					<el-table-column prop="phone" label="认证手机号" width="150"></el-table-column>
					<el-table-column prop="identityCardFront" label="身份证正面" width="150">
						<template slot-scope="scope">
							<div style="display:flex;flex-wrap: wrap;">
								<div style="margin: 2px;">
									<el-popover placement="top-start" title="" trigger="hover">
										<img style="width: 50px; height: 50px" :src="scope.row.identityCardFront" alt=""
											slot="reference">
										<img style="width: 300px; height: 300px" :src="scope.row.identityCardFront"
											alt="">
									</el-popover>
								</div>
							</div>
						</template>
					</el-table-column>
					<el-table-column prop="identityCardVerso" label="身份证反面" width="150">
						<template slot-scope="scope">
							<div style="display:flex;flex-wrap: wrap;">
								<div style="margin: 2px;">
									<el-popover placement="top-start" title="" trigger="hover">
										<img style="width: 50px; height: 50px" :src="scope.row.identityCardVerso" alt=""
											slot="reference">
										<img style="width: 300px; height: 300px" :src="scope.row.identityCardVerso"
											alt="">
									</el-popover>
								</div>
							</div>
						</template>
					</el-table-column>
					
					<!-- <el-table-column prop="mainBusinessScope" label="主营范围" width="150"></el-table-column>
					<el-table-column prop="mainVillage" label="主营小区" width="150"></el-table-column>
					<el-table-column prop="villageAddress" label="小区地址" width="150"></el-table-column>
					<el-table-column prop="scopeFacilities" label="周围设施" width="150"></el-table-column>
					<el-table-column prop="sourceDescribe" label="房源描述" width="250">
						<template slot-scope="scope">
						  <div style="display: -webkit-box;-webkit-box-orient: vertical;-webkit-line-clamp: 3;overflow: hidden;max-height:80px;">{{scope.row.sourceDescribe}}</div>
						</template>
					</el-table-column> -->
					<!-- <el-table-column prop="enterpriseAddress" label="认证地址" width="150"></el-table-column> -->
					<el-table-column prop="remark" label="审核原因" width="150">
						<template slot-scope="scope">
							<span>{{scope.row.remark?scope.row.remark:'暂无'}}</span>
						</template>
					</el-table-column>
					<el-table-column prop="createTime" label="创建时间" width="160"></el-table-column>
					<el-table-column prop="status" label="状态">
						<template slot-scope="scope">
							<span style="color: green;" v-if="scope.row.status==0">审核中</span>
							<span style="color: green;" v-if="scope.row.status==1">已通过</span>
							<span style="color: red;" v-if="scope.row.status==2">已拒绝</span>
						</template>
					</el-table-column>
					<el-table-column fixed="right" label="操作" width="180">
						<template slot-scope="scope">
							<el-button size="mini" type="primary"
								:disabled="!isAuth('authentication:pass') || scope.row.status!==0"
								@click="tonguo(scope.row)">通过</el-button>
							<el-button size="mini" type="danger"
								:disabled="!isAuth('authentication:refuse') || scope.row.status!==0"
								@click="deleteuser(scope.row)">拒绝</el-button>
							<el-button size="mini" type="primary" :disabled="!isAuth('authentication:update')"
								@click="updateClicks(scope.row)" style="margin: 5px;">
								修改
							</el-button>
							<el-button size="mini" type="danger" :disabled="!isAuth('authentication:delete')"
								@click="deletes(scope.row)">删除</el-button>
						</template>
					</el-table-column>
				</el-table>
				<div class="nf-table-card__pagination">
					<el-pagination @size-change="handleSizeChange" @current-change="handleCurrentChange"
						:page-sizes="[5, 10, 15, 20]" :page-size="limit" :current-page="page"
						layout="total,sizes, prev, pager, next,jumper" :total="tableData.total">
					</el-pagination>
				</div>
				</div>
			</el-tab-pane>
			<el-tab-pane label="企业认证" name="second">
				<div class="nf-table-card">
				<el-table v-loading="tableDataLoading" :data="tableData.records">

					<el-table-column prop="userId" label="编号" fixed width="80"></el-table-column>
					<el-table-column fixed prop="realName" label="用户昵称" width="100">
						<template slot-scope="scope">
							<span class="nf-link-text"
								@click="updates(scope.row)">{{scope.row.userEntity?scope.row.userEntity.userName:'未绑定'}}</span>
						</template>
					</el-table-column>
					<!-- <el-table-column prop="identityCardNumber" label="法人身份证" width="200"></el-table-column> -->
					<!-- <el-table-column prop="enterprisePhone" label="认证手机号" width="150"></el-table-column> -->
					<el-table-column prop="enterpriseName" label="企业名称" width="150"></el-table-column>
					<el-table-column prop="businessLicense" label="营业执照注册号" width="150"></el-table-column>
					
					<el-table-column prop="identityCardFront" label="法人身份证正面" width="150">
						<template slot-scope="scope">
							<div style="display:flex;flex-wrap: wrap;">
								<div style="margin: 2px;">
									<el-popover placement="top-start" title="" trigger="hover">
										<img style="width: 50px; height: 50px" :src="scope.row.identityCardFront" alt=""
											slot="reference">
										<img style="width: 300px; height: 300px" :src="scope.row.identityCardFront"
											alt="">
									</el-popover>
								</div>
							</div>
						</template>
					</el-table-column>
					<el-table-column prop="identityCardVerso" label="法人身份证反面" width="150">
						<template slot-scope="scope">
							<div style="display:flex;flex-wrap: wrap;">
								<div style="margin: 2px;">
									<el-popover placement="top-start" title="" trigger="hover">
										<img style="width: 50px; height: 50px" :src="scope.row.identityCardVerso" alt=""
											slot="reference">
										<img style="width: 300px; height: 300px" :src="scope.row.identityCardVerso"
											alt="">
									</el-popover>
								</div>
							</div>
						</template>
					</el-table-column>
					<el-table-column prop="doorHeadPhoto" label="门头照片" width="150">
						<template slot-scope="scope">
								<div v-if="scope.row.doorHeadPhoto">
									<div v-for="(item,index) in scope.row.doorHeadPhoto.split(',')" :key="index"
										style="display: inline-block; margin: 3px;">
										<el-popover placement="top-start" title="" trigger="hover">
											<img style="width: 50px; height: 50px" :src="item" alt="" slot="reference">
											<img style="width: 300px; height: auto" :src="item" alt="">
										</el-popover>
									</div>
								</div>
						</template>
					</el-table-column>
					<el-table-column prop="businessLicenseImg" label="营业执照" width="150">
						<template slot-scope="scope">
								<div v-if="scope.row.businessLicenseImg">
									<div v-for="(item,index) in scope.row.businessLicenseImg.split(',')" :key="index"
										style="display: inline-block; margin: 3px;">
										<el-popover placement="top-start" title="" trigger="hover">
											<img style="width: 50px; height: 50px" :src="item" alt="" slot="reference">
											<img style="width: 300px; height: auto" :src="item" alt="">
										</el-popover>
									</div>
								</div>
						</template>
					</el-table-column>
					<el-table-column prop="mainBusinessScope" label="主营范围" width="150"></el-table-column>
					<el-table-column prop="mainVillage" label="主营小区" width="150"></el-table-column>
					<!-- <el-table-column prop="enterpriseAddress" label="企业地址" width="150"></el-table-column> -->
					<el-table-column prop="remark" label="审核原因" width="150">
						<template slot-scope="scope">
							<span>{{scope.row.remark?scope.row.remark:'暂无'}}</span>
						</template>
					</el-table-column>
					<el-table-column prop="createTime" label="创建时间" width="160"></el-table-column>
					<el-table-column prop="status" label="状态">
						<template slot-scope="scope">
							<span style="color: green;" v-if="scope.row.status==0">审核中</span>
							<span style="color: green;" v-if="scope.row.status==1">已通过</span>
							<span style="color: red;" v-if="scope.row.status==2">已拒绝</span>
						</template>
					</el-table-column>
					<el-table-column fixed="right" label="操作" width="180">
						<template slot-scope="scope">
							<el-button size="mini" type="primary"
								:disabled="!isAuth('authentication:pass') || scope.row.status!==0"
								@click="tonguo(scope.row)">通过</el-button>
							<el-button size="mini" type="danger"
								:disabled="!isAuth('authentication:refuse') || scope.row.status!==0"
								@click="deleteuser(scope.row)">拒绝</el-button>
							<el-button size="mini" type="primary" :disabled="!isAuth('authentication:update')"
								@click="updateClicks(scope.row)" style="margin: 5px;">
								修改
							</el-button>
							<el-button size="mini" type="danger" :disabled="!isAuth('authentication:delete')"
								@click="deletes(scope.row)">删除</el-button>
						</template>
					</el-table-column>
				</el-table>
				<div class="nf-table-card__pagination">
					<el-pagination @size-change="handleSizeChange" @current-change="handleCurrentChange"
						:page-sizes="[5, 10, 15, 20]" :page-size="limit" :current-page="page"
						layout="total,sizes, prev, pager, next,jumper" :total="tableData.total">
					</el-pagination>
				</div>
				</div>
			</el-tab-pane>
		</el-tabs>
		<el-dialog title="审核拒绝" :visible.sync="dialogVisible" center>
			<div style="margin-bottom: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">操作：</span>
				<el-radio-group v-model="isSubmit">
					<el-radio :label="0">下次可再次提交</el-radio>
					<el-radio :label="1">下次不可再次提交</el-radio>
				</el-radio-group>
			</div>
			<div style="margin-bottom: 10px;">
				<span
					style="width: 200px;display: inline-block;text-align: right;position: relative;bottom: 54px;">审核原因：</span>
				<el-input type="textarea" :rows="3" placeholder="请输入审核原因" v-model="remark"
					style="width:50%;display: inline-block;">
				</el-input>
			</div>
			<span slot="footer" class="dialog-footer">
				<el-button @click="dialogVisible = false">取 消</el-button>
				<el-button type="primary" @click="jujue()">确 定</el-button>
			</span>
		</el-dialog>
		<el-dialog title="修改认证信息" :visible.sync="dialogFormVisibleR" center>
			<div style="margin-bottom: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">认证类型：</span>
				<el-radio-group v-model="userType">
					<el-radio :label="1">个人认证</el-radio>
					<el-radio :label="2">企业认证</el-radio>
				</el-radio-group>
			</div>
			<div style="margin-bottom: 10px;" v-if="userType == 1">
				<span style="width: 200px;display: inline-block;text-align: right;">姓名：</span>
				<el-input style="width:50%;" v-model="realName" type="text" placeholder="请输入姓名"></el-input>
			</div>
			<!-- <div style="margin-bottom: 10px;" v-if="userType == 1">
				<span style="width: 200px;display: inline-block;text-align: right;">电话：</span>
				<el-input style="width:50%;" v-model="enterprisePhone" type="text" placeholder="请输入电话"></el-input>
			</div> -->
			<div style="margin-bottom: 10px;" v-if="userType == 1">
				<span style="width: 200px;display: inline-block;text-align: right;">身份证号：</span>
				<el-input style="width:50%;" v-model="identityCardNumber" type="text" placeholder="请输入身份证号"></el-input>
			</div>
			
			<!-- <div style="margin-bottom: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">认证地址：</span>
				<el-input style="width:50%;" v-model="enterpriseAddress" type="text" placeholder="请输入认证地址"></el-input>
			</div> -->
			<!-- <div style="margin-bottom: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">认证备注：</span>
				<el-input style="width:50%;" v-model="remark" type="text" placeholder="请输入认证备注"></el-input>
			</div> -->

			<!-- <div style="margin-bottom: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">头像：</span>
				<div style="display: inline-block;">
					<el-upload class="avatar-uploader" v-model="avatar"
						:action="$http.adornUrl('alioss/upload')" :show-file-list="false"
						:on-success="handleAvatarSuccess5">
						<img v-if="avatar" :src="avatar" class="avatar"
							style="width: 148px;height: 148px;" />
						<i v-else class="el-icon-plus avatar-uploader-icon" style="font-size: 28px;color: #8c939d"></i>
					</el-upload>
				</div>
			</div> -->
			<div style="margin-bottom: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">身份证正面图：</span>
				<div style="display: inline-block;">
					<el-upload class="avatar-uploader" v-model="identityCardFront"
						:action="$http.adornUrl('alioss/upload')" :show-file-list="false"
						:on-success="handleAvatarSuccess1">
						<img v-if="identityCardFront" :src="identityCardFront" class="avatar"
							style="width: 148px;height: 148px;" />
						<i v-else class="el-icon-plus avatar-uploader-icon" style="font-size: 28px;color: #8c939d"></i>
					</el-upload>
				</div>
			</div>
			<div style="margin-bottom: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">身份证反面图：</span>
				<div style="display: inline-block;">
					<el-upload class="avatar-uploader" v-model="identityCardVerso"
						:action="$http.adornUrl('alioss/upload')" :show-file-list="false"
						:on-success="handleAvatarSuccess2">
						<img v-if="identityCardVerso" :src="identityCardVerso" class="avatar"
							style="width: 148px;height: 148px;" />
						<i v-else class="el-icon-plus avatar-uploader-icon" style="font-size: 28px;color: #8c939d"></i>
					</el-upload>
				</div>
			</div>

			<div style="margin-bottom: 10px;" v-if="userType == 2">
				<span style="width: 200px;display: inline-block;text-align: right;">企业名称：</span>
				<el-input style="width:50%;" v-model="enterpriseName" type="text" placeholder="请输入企业名称"></el-input>
			</div>
			<div style="margin-bottom: 10px;" v-if="userType == 2">
				<span style="width: 200px;display: inline-block;text-align: right;">营业执照注册号：</span>
				<el-input style="width:50%;" v-model="businessLicense" type="text" placeholder="请输入营业执照注册号"></el-input>
			</div>
			<div style="margin-bottom: 10px;display: flex;align-items: center;" v-if="userType == 2">
				<span style="width: 200px;display: inline-block;text-align: right;">营业执照：</span>
				<div style="display: flex;align-items: center;flex-wrap: wrap;">
					<div class="imgs" v-for="(item,index) in businessLicenseImg" :key="index" style="margin: 3px;">
						<img width="100%" class="images" height="100%" :src="item" alt="">
						<span class="dels">
							<i class="el-icon-delete" @click="dels(index)"></i>
						</span>
					</div>
					<div class="imgs" style="">
						<el-upload :action="$http.adornUrl('alioss/upload')" list-type="picture-card"
							:show-file-list="false" :on-success="handleRemove">
							<i class="el-icon-plus"></i>
						</el-upload>
					</div>
				</div>
			</div>
			<div style="margin-bottom: 10px;display: flex;align-items: center;" v-if="userType == 2">
				<span style="width: 200px;display: inline-block;text-align: right;">门头照片：</span>
				<div style="display: flex;align-items: center;flex-wrap: wrap;">
					<div class="imgs" v-for="(item,index) in doorHeadPhoto" :key="index" style="margin: 3px;">
						<img width="100%" class="images" height="100%" :src="item" alt="">
						<span class="dels">
							<i class="el-icon-delete" @click="delsD(index)"></i>
						</span>
					</div>
					<div class="imgs" style="">
						<el-upload :action="$http.adornUrl('alioss/upload')" list-type="picture-card"
							:show-file-list="false" :on-success="handleRemoveD">
							<i class="el-icon-plus"></i>
						</el-upload>
					</div>
				</div>
			</div>
			
			<div style="margin-bottom: 10px;"  v-if="userType == 2">
				<span style="width: 200px;display: inline-block;text-align: right;">主营范围：</span>
				<el-input style="width:50%;" v-model="mainBusinessScope" type="text" placeholder="请输入主营范围"></el-input>
			</div>
			<div style="margin-bottom: 10px;" v-if="userType == 2">
				<span style="width: 200px;display: inline-block;text-align: right;">主营小区：</span>
				<el-input style="width:50%;" v-model="mainVillage" type="text" placeholder="请输入主营小区"></el-input>
			</div>
			<!-- <div style="margin-bottom: 10px;" v-if="userType == 1">
				<span style="width: 200px;display: inline-block;text-align: right;">小区地址：</span>
				<el-input style="width:50%;" v-model="villageAddress" type="text" placeholder="请输入小区地址"></el-input>
			</div>
			<div style="margin-bottom: 10px;" v-if="userType == 1">
				<span style="width: 200px;display: inline-block;text-align: right;">周围设施：</span>
				<el-input style="width:50%;" v-model="scopeFacilities" type="text" placeholder="请输入周围设施"></el-input>
			</div>
			<div style="margin-bottom: 10px;position: relative;" v-if="userType == 1">
				<span style="width: 200px;display: inline-block;text-align: right;position: absolute;top:0;">房源描述：</span>
				<el-input style="width:50%;margin-left:200px" v-model="sourceDescribe" type="textarea" :rows="5" placeholder="请输入房源描述"></el-input>
			</div> -->

			<div slot="footer" class="dialog-footer">
				<el-button @click="dialogFormVisibleR = false">取 消</el-button>
				<el-button type="primary" @click="refusetoUp()">确 定</el-button>
			</div>
		</el-dialog>
	</div>
</template>

<script>
	export default {
		data() {
			return {
				remark: '',
				dialogVisible: false,
				userName: '',
				phone: '',
				limit: 10,
				page: 1,
				activeName: 'first',
				tableDataLoading: true,
				tableData: {},
				id: '',
				userTypeT: 1,
				// ````
				userType: '',
				classifyIds: '',
				enterprisePhone: '',
				realName: '',
				sex: '',
				identityCardNumber: '',
				identityCardFront: '',
				identityCardVerso: '',
				enterpriseAddress: '',
				businessLicense: '',
				enterpriseName: '',
				avatar: '',
				address: '',
				userId: '',
				dialogFormVisibleR: false,
				userIds: '',
				percentage1: 0,
				businessLicenseImg: [],
				doorHeadPhoto:[],
				imagePhoto: [],
				mainBusinessScope:'',
				mainVillage:'',
				villageAddress:'',
				scopeFacilities:'',
				sourceDescribe:'',
				status:'',
				statesnum: [{
						value: '',
						label: '全部'
					},
					{
						value: 0,
						label: '待审核'
					},{
						value: 1,
						label: '已通过'
					}, {
						value: 2,
						label: '已拒绝'
					}
				],
				// info: {
				// 	stockDate: this.getNowTime(), //日期
				// },
				isSubmit:0,
			}
		},
		methods: {
			//拒绝审核
			jujue() {
				if (this.remark == '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请输入审核原因',
						type: 'warning'
					})
					return
				}
				if (this.remark.length > 100) {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '审核理由最多可输入100字',
						type: 'warning'
					})
					return
				}
				this.$http({
					url: this.$http.adornUrl('userCertification/auditorUserCertification'),
					method: 'post',
					data: this.$http.adornData({
						'status': 2,
						'id': this.id,
						'remark': this.remark,
						'isSubmit':this.isSubmit
					}, false, 'form')
				}).then(({
					data
				}) => {
					if (data.code == 0) {
						this.$message({
							type: 'success',
							message: '审核成功',
							duration: 1500,
							onClose: () => {
								this.dialogVisible = false
								this.dataSelect()
							}
						});


					} else {
						this.$message.error(data.msg);
						// this.dataSelect()
					}
				})
			},
			//拒绝审核弹窗
			deleteuser(item) {
				this.id = item.id
				this.remark = ''
				this.dialogVisible = true
			},
			//通过审核
			tonguo(item) {
				this.$confirm('确认通过审核吗?', '提示', {
					confirmButtonText: '确认',
					cancelButtonText: '取消',
					type: 'warning'
				}).then(() => {
					this.$http({
						url: this.$http.adornUrl('userCertification/auditorUserCertification'),
						method: 'post',
						data: this.$http.adornData({
							'status': 1,
							'id': item.id,
							'remark': '',

						}, false, 'form')
					}).then(({
						data
					}) => {
						if (data.code == 0) {
							this.$message({
								type: 'success',
								message: '审核成功'
							});
							this.dataSelect()

						} else {
							this.$message.error(data.msg);
							this.dataSelect()
						}
					})
				}).catch(() => {
					this.$message({
						type: 'info',
						message: '已取消审核'
					});
				});
			},
			//分页
			handleSizeChange(val) {
				this.limit = val
				this.dataSelect()
			},
			handleCurrentChange(val) {
				this.page = val
				this.dataSelect()
			},
			//重置
			cleans() {
				this.page = 1
				this.limit = 10
				this.userName = ''
				this.phone = ''
				this.status = ''
				this.dataSelect()
			},
			//查询
			select() {
				this.dataSelect()
			},
			//切换认证类型数据 //first 个人认证  second 企业认证
			handleClick(tab, event) {
				console.log(tab._props.label, '---------',event)
				
				this.page = 1
				this.userName = ''
				this.phone = ''
				if (tab._props.label == '企业认证') {
					this.userTypeT = 2
						this.dataSelect()
				}
				if (tab._props.label == '个人认证') {
					this.userTypeT = 1
					this.dataSelect()
				}

				// if (tab._props.label == '企业认证') {
				// 	this.userTypeT = 2
				// 	this.dataSelect()
				// }
			},
			// 获取认证数据列表
			dataSelect() {
				this.tableDataLoading = true
				this.$http({
					url: this.$http.adornUrl('userCertification/queryCertification'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.limit,
						'userType': this.userTypeT,
						'realName': this.userName,
						'phone': this.phone,
						'status':this.status
					})
				}).then(({
					data
				}) => {
					// console.log('---',data,this.tableDataLoading)
					this.tableDataLoading = false
					
					let returnData = data.data
					this.tableData = returnData
					console.log('---',this.tableData)
				})
			},
			// 详情跳转
			updates(row) {
				this.$router.push({
					path: '/userDetail',
					query: {
						userId: row.userId
					}
				})
			},
			updateClicks(row) {

				this.ids = row.id

				if (row.businessLicenseImg) {
					this.businessLicenseImg = row.businessLicenseImg.split(',')
				}else{
					this.businessLicenseImg = []
				}
				if (row.doorHeadPhoto) {
					this.doorHeadPhoto = row.doorHeadPhoto.split(',')
				}else{
					this.doorHeadPhoto = []
				}
				


				this.userType = row.userType
				this.realName = row.realName
				this.enterprisePhone = row.enterprisePhone
				this.identityCardNumber = row.identityCardNumber
				this.enterpriseAddress = row.enterpriseAddress
				this.identityCardFront = row.identityCardFront
				this.identityCardVerso = row.identityCardVerso
				this.remark = row.remark
				this.businessLicense = row.businessLicense
				this.enterpriseName = row.enterpriseName
				this.userId = row.userId
				this.mainBusinessScope = row.mainBusinessScope
				this.mainVillage = row.mainVillage
				this.villageAddress = row.villageAddress
				this.scopeFacilities = row.scopeFacilities
				this.sourceDescribe = row.sourceDescribe
				
				
				this.dialogFormVisibleR = true
			},
			handleAvatarSuccess1(file, fileList) {
				this.identityCardFront = file.data
			},
			handleAvatarSuccess2(file, fileList) {
				this.identityCardVerso = file.data
			},
			// 轮播图片上传
			handleRemove(file) {
				this.businessLicenseImg.push(file.data);
			},
			handleDownload(file) {
				console.log(file, this.img)
			},
			// 删除轮播图
			dels(index) {
				this.businessLicenseImg.splice(index, 1);
				console.log(this.img)
			},
			handleRemoveD(file) {
				this.doorHeadPhoto.push(file.data);
			},
			delsD(index) {
				this.doorHeadPhoto.splice(index, 1);
			},
			
			refusetoUp() {
				
				if (this.identityCardFront == '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请上传身份证正面照',
						type: 'warning'
					})
					return
				}
				if (this.identityCardVerso == '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请上传身份证背面照',
						type: 'warning'
					})
					return
				}
				
				
				
				
				if (this.userType == 1) {
					if (this.realName == '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请输入姓名',
							type: 'warning'
						})
						return
					}
					// if (this.enterprisePhone == '') {
					// 	this.$notify({
					// 		title: '提示',
					// 		duration: 1800,
					// 		message: '请输入电话',
					// 		type: 'warning'
					// 	})
					// 	return
					// }
					if (this.identityCardNumber == '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请输入身份证号',
							type: 'warning'
						})
						return
					}
					// if (this.villageAddress == '') {
					// 	this.$notify({
					// 		title: '提示',
					// 		duration: 1800,
					// 		message: '请输入小区地址',
					// 		type: 'warning'
					// 	})
					// 	return
					// }
					// if (this.scopeFacilities == '') {
					// 	this.$notify({
					// 		title: '提示',
					// 		duration: 1800,
					// 		message: '请输入周围设施',
					// 		type: 'warning'
					// 	})
					// 	return
					// }
					// if (this.sourceDescribe == '') {
					// 	this.$notify({
					// 		title: '提示',
					// 		duration: 1800,
					// 		message: '请输入房源描述',
					// 		type: 'warning'
					// 	})
					// 	return
					// }
					
					
					this.enterpriseName = ''
					this.businessLicense = ''
					this.businessLicenseImg = []
				} else {
					if (this.enterpriseName === '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请输入企业名称',
							type: 'warning'
						})
						return
					}
					if (this.businessLicense === '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请输入营业执照注册号',
							type: 'warning'
						})
						return
					}
					if (this.businessLicenseImg.length == 0) {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请上传营业执照',
							type: 'warning'
						})
						return
					}
					if (this.doorHeadPhoto.length == 0) {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请上传门头照片',
							type: 'warning'
						})
						return
					}
					if (this.mainBusinessScope == ''||this.mainBusinessScope ==null) {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请输入主营范围',
							type: 'warning'
						})
						return
					}
					if (this.mainVillage === ''||this.mainVillage ==null) {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请输入主营小区',
							type: 'warning'
						})
						return
					}
					// this.identityCardFront = ''
					// this.identityCardVerso = ''

				}
				this.$http({
					url: this.$http.adornUrl('userCertification/updateUserCertification'),
					method: 'post',
					data: this.$http.adornData({
						'userId': this.userId,
						'realName': this.realName,
						'remark': this.remark,
						'enterpriseAddress': this.enterpriseAddress,
						'businessLicense': this.businessLicense,
						'businessLicenseImg': this.businessLicenseImg.toString(),
						'enterprisePhone': this.enterprisePhone,
						'identityCardNumber': this.identityCardNumber,
						'identityCardFront': this.identityCardFront,
						'userType': this.userType,
						'identityCardVerso': this.identityCardVerso,
						'enterpriseName': this.enterpriseName,
						'id': this.ids,
						'doorHeadPhoto':this.doorHeadPhoto.toString(),
						'mainBusinessScope': this.mainBusinessScope,
						'mainVillage': this.mainVillage,
						// 'villageAddress': this.villageAddress,
						// 'scopeFacilities': this.scopeFacilities,
						// 'sourceDescribe': this.sourceDescribe,
					})
				}).then(({
					data
				}) => {
					if (data.code == 0) {
						this.$message({
							message: '操作成功',
							type: 'success',
							duration: 1500,
							onClose: () => {
								this.dialogFormVisibleR = false
								this.dataSelect()
							}
						})
					} else {
						this.$message({
							message: data.msg,
							type: 'warning',
							duration: 1500,
							onClose: () => {}
						})
					}
				})
			},
			//删除
			deletes(row) {
				let delid = row.id
				this.$confirm(`确定删除此条信息?`, '提示', {
					confirmButtonText: '确定',
					cancelButtonText: '取消',
					type: 'warning'
				}).then(() => {
					this.$http({
						url: this.$http.adornUrl('userCertification/deleteCertification?id=' + delid),
						method: 'post',
					}).then(({
						data
					}) => {
						if (data.code == 0) {
							this.$message({
								message: '删除成功',
								type: 'success',
								duration: 1500,
								onClose: () => {
									this.dataSelect()
								}
							})
						} else {
							this.$message({
								message: data.msg,
								type: 'warning',
								duration: 1500,
								onClose: () => {}
							})
						}
					})
				})
			},
			dataSelect1(){
				if( this.$route.query.status!=null){
					this.status = this.$route.query.status
				}else{
					this.status =''
				}
				this.dataSelect()
			},
		},
		mounted() {
			if(this.$route.query.status!=null){
				this.status = this.$route.query.status 
			}else{
				this.status =''
			}
			this.dataSelect()
		},
		watch: {
			'$route': 'dataSelect1'
		}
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

	.nf-filter-input {
		width: 150px;
	}

	.nf-filter-select {
		width: 150px;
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

	.nf-link-text {
		color: #1a2433;
		cursor: pointer;
	}

	.nf-link-text:hover {
		opacity: 0.85;
	}

	.el-upload {
		border: 1px dashed #d9d9d9;
		border-radius: 6px;
		cursor: pointer;
		position: relative;
		overflow: hidden;
	}

	.avatar-uploader {
		border: 1px dashed #d9d9d9;
		border-radius: 6px;
		cursor: pointer;
		position: relative;
		overflow: hidden;
		border-color: #9effee;
		width: 148px;
		height: 148px;
	}

	.el-upload:hover {
		border-color: #9effee;
	}

	.avatar-uploader-icon {
		font-size: 28px;
		color: #8c939d;
		width: 148px;
		height: 148px;
		line-height: 148px;
		text-align: center;
	}

	.avatar {
		width: 148px;
		height: 148px;
		display: block;
	}

	.nf-table-card .el-button + .el-button {
		margin-left: 0 !important;
		margin-top: 5px !important;
	}

	.imgs {
		position: relative;
		border-radius: 6px;
		width: 148px;
		height: 148px;
		margin-right: 10px;
		display: inline-block;
	}

	.dels {
		position: absolute;
		top: 0;
		left: 0;
		display: none;
	}

	.dels .el-icon-delete {
		line-height: 148px;
		padding-left: 58px;
		font-size: 25px;
		color: #fff;
	}

	.imgs:hover .dels {
		width: 100%;
		height: 100%;
		background: #000;
		display: block;
		opacity: 0.5;
	}
</style>