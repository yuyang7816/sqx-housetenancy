<template>
	<view style="padding-bottom: 100upx;">
		<view class="text-center text-red bg-white" v-if="form.status == 2&&form.remark">{{form.remark}}</view>
		<view class="text-center text-green bg-white" v-if="form.status == 0">审核中</view>

		<view class="headtop">
			<view class="fytt">发布房源之前请先完成实名认证!</view>
			<view class="margin-top">
				<u-steps :list="numList" :current="0" active-color="#333333" mode="number" un-active-color="#999999"
					borderStyle="dotted"></u-steps>
			</view>
		</view>

		<view class=" padding bg radius margin-lr margin-tb-sm">
			<view class=" text-bold" style="font-size: 30rpx;">营业执照</view>
			<view class="imagebox">
				<view style="text-align: center;margin: 60upx auto 0;"
					@click="(form.status!=0 && form.status!=1)?addImages(1):''" v-if="!form.businessLicenseImg">
					<view class="flex justify-center align-center"
						style="width: 95rpx;height: 95rpx;border-radius: 50%;background-color: #6696FF;margin: 0 auto;">
						<u-icon name="camera-fill" color="#ffffff" size="50"></u-icon>
					</view>
					<view class=" margin-top-sm">上传营业执照证件</view>
				</view>
				<image @click="(form.status!=0 && form.status!=1)? addImages(1):''" v-else
					:src="form.businessLicenseImg" style="width: 100%;height: 320rpx;">
				</image>
			</view>
		</view>

		<view class=" padding bg radius margin-lr margin-tb-sm">
			<view class=" text-bold" style="font-size: 30rpx;">门头照片</view>
			<view class="imagebox">
				<view style="text-align: center;margin: 60upx auto 0;"
					@click="(form.status!=0 && form.status!=1)?addImages(2):''" v-if="!form.doorHeadPhoto">
					<view class="flex justify-center align-center"
						style="width: 95rpx;height: 95rpx;border-radius: 50%;background-color: #6696FF;margin: 0 auto;">
						<u-icon name="camera-fill" color="#ffffff" size="50"></u-icon>
					</view>
					<view class=" margin-top-sm">上传真实门头照片</view>
				</view>
				<image @click="(form.status!=0 && form.status!=1)? addImages(2):''" v-else :src="form.doorHeadPhoto"
					style="width: 100%;height: 320rpx;">
				</image>
			</view>
		</view>

		<!-- 法人证件 -->
		<view class="zhengjin">
			<view class="zhengjian_tit">法人证件</view>
			<view class="zhengjin_boxs">
				<view class="zhengjin_box">
					<view class="zhengjian_img">
						<image src="../static/rzup.png" @click="(form.status!=0 && form.status!=1)?addImages(3):''"
							v-if="!form.identityCardFront"></image>
						<image @click="(form.status!=0 && form.status!=1)?addImages(3):''" v-else
							:src="form.identityCardFront" style="width: 100%;height: 166rpx;border-radius: 12rpx;"
							mode="aspectFill">
						</image>
					</view>
					<view class="zhengjian_title">身份证正面</view>
				</view>

				<view class="zhengjin_box">
					<view class="zhengjian_img">
						<image src="../static/rzdown.png" @click="(form.status!=0 && form.status!=1)?addImages(4):''"
							v-if="!form.identityCardVerso"></image>
						<image @click="(form.status!=0 && form.status!=1)? addImages(4) :''" v-else
							:src="form.identityCardVerso" style="width: 100%;height: 166rpx;border-radius: 12rpx;"
							mode="aspectFill">
						</image>
					</view>
					<view class="zhengjian_title">身份证背面</view>
				</view>
			</view>
		</view>

		<view class="infobox">
			<view class="infobox_tit">身份信息</view>
			<u-form :model="form" ref="uForm" label-position="left" :label-style='lableStyle' labelWidth="170">
				<!-- <u-form-item label="法人姓名" :border-bottom='false'>
					<u-input :disabled="form.status==0 || form.status==1" placeholder="请输入法人姓名" v-model="form.realName"
						maxlength="11" />
				</u-form-item> -->
				<!-- <u-form-item label="法人身份证" :border-bottom='false'>
					<u-input :disabled="form.status==0 || form.status==1" placeholder="请输入身份证号码"
						v-model="form.identityCardNumber" />
				</u-form-item> -->
				<!-- 	<u-form-item label="联系电话" :border-bottom='false'>
					<u-input :disabled="form.status==0 || form.status==1" placeholder="请输入电话号码"
						v-model="form.enterprisePhone" type="number" maxlength="11" />
				</u-form-item> -->
				<u-form-item label="企业名称" :border-bottom='true'>
					<u-input :disabled="form.status==0 || form.status==1" placeholder="请输入企业名称"
						v-model="form.enterpriseName" type="text" />
				</u-form-item>
				<u-form-item label="营业执照号" :border-bottom='true'>
					<u-input :disabled="form.status==0 || form.status==1" placeholder="请输入营业执照号"
						v-model="form.businessLicense" type="text" />
				</u-form-item>
				<u-form-item label="主营范围" :border-bottom='true'>
					<u-input :disabled="form.status==0 || form.status==1" placeholder="请输入主营范围"
						v-model="form.mainBusinessScope" type="text" />
				</u-form-item>
				<u-form-item label="主营小区" :border-bottom='true'>
					<u-input :disabled="form.status==0 || form.status==1" placeholder="请输入主营小区"
						v-model="form.mainVillage" type="text" />
				</u-form-item>
				<!-- <u-form-item label="所属行业" :border-bottom='false'>
					<u-input :disabled="form.status==0 || form.status==1" placeholder="请选择"
						v-model="form.enterpriseAddress" @click="(form.status!=0 && form.status!=1)?openSelsct():''" />
					<image src="../static/renzhengup.png" style="width: 22rpx;height: 12rpx;" v-if="show"></image>
					<image src="../static/renzhengdown.png" style="width: 22rpx;height: 12rpx;" v-else></image>
				</u-form-item> -->
				<!-- <u-form-item label="详细地址" :border-bottom='false'>
					<u-input :disabled="form.status==0 || form.status==1" placeholder="请输入详细地址"
						v-model="form.enterpriseAddress" @click="(form.status!=0 && form.status!=1)?getAddress():''" />
				</u-form-item> -->
			</u-form>
		</view>


		<view class="tabbar" v-if="form.status!=0 && form.status!=1&&(form.status == 2&&form.isSubmit==0)"
			@click="submit()">提交认证</view>

		<u-select v-model="show" :list="list" @confirm="confirmSelect"></u-select>
	</view>
</template>

<script>
	import config from '../../config.js'
	import {
		queryInsert,
		insertSm
	} from '@/apis/my.js'
	export default {
		data() {
			return {
				numList: [{
					name: '实名认证'
				}, {
					name: '发布房源'
				}, {
					name: '平台审核'
				}],
				form: {
					realName: '', //真实姓名
					identityCardNumber: '', //证件号码
					remark: '',
					enterpriseName: '', //企业名称
					businessLicense: '', //营业执照注册号
					status: 2, //0待审核 1已通过 2未通过
					enterpriseAddress: '', //地址
					enterprisePhone: '', //联系电话
					doorHeadPhoto: '', //门头照
					businessLicenseImg: '', //营业执照
					userType: 2, //1普通用户 2企业用户
					isSubmit: 0, //是否允许提交0是 1否
					mainBusinessScope: '', //主营范围
					mainVillage: '', //主营小区
					identityCardFront: '',
					identityCardVerso: '',
				},
				lableStyle: {
					color: '#000000',
					fontSize: '28upx'
				},
				show: false,
				list: [{
						value: '1',
						label: '江'
					},
					{
						value: '2',
						label: '湖'
					}
				],
			}
		},
		onLoad(e) {
			this.getQueryInsert()
		},
		methods: {
			confirmSelect(e) {
				console.log(e, '行业选择')
			},
			// 选择行业弹框
			openSelsct() {
				this.show = true
			},
			//获取用户认证信息查询
			getQueryInsert() {
				queryInsert().then(res => {
					if (res.code == 0 && res.data) {
						this.form = res.data
						this.isSubmit = res.data.isSubmit
						this.form.userType = 2
						delete this.form.createTime
						delete this.form.userId
						delete this.form.userEntity


					}
				})
			},
			//选择地址
			getAddress() {
				let that = this
				uni.chooseLocation({
					success: function(res) {
						console.log('位置名称：' + res.name);
						console.log('详细地址：' + res.address);
						console.log('纬度：' + res.latitude);
						console.log('经度：' + res.longitude);
						that.form.enterpriseAddress = res.address
					}
				});
			},
			submit() {
				if (!this.form.businessLicenseImg) {
					uni.showToast({
						title: '请上传营业执照',
						icon: 'none',
						duration: 1000
					})
					return;
				}
				if (!this.form.doorHeadPhoto) {
					uni.showToast({
						title: '请上传门头照',
						icon: 'none',
						duration: 1000
					})
					return;
				}

				if (!this.form.identityCardFront) {
					uni.showToast({
						title: '请上传身份证正面',
						icon: 'none',
						duration: 1000
					})
					return;
				}
				if (!this.form.identityCardVerso) {
					uni.showToast({
						title: '请上传身份证反面',
						icon: 'none',
						duration: 1000
					})
					return;
				}

				if (!this.form.enterpriseName) {
					uni.showToast({
						title: '请输入企业名称',
						icon: 'none',
						duration: 1000
					})
					return;
				}
				if (!this.form.businessLicense) {
					uni.showToast({
						title: '请输入营业执照注册号',
						icon: 'none',
						duration: 1000
					})
					return;
				}
				if (!this.form.mainBusinessScope) {
					uni.showToast({
						title: '请输入主营范围',
						icon: 'none',
						duration: 1000
					})
					return;
				}
				if (!this.form.mainVillage) {
					uni.showToast({
						title: '请输入主营小区',
						icon: 'none',
						duration: 1000
					})
					return;
				}
				this.form.status = -1
				if (this.form.id) {
					this.$Request.post('/app/userCertification/updateCertification',this.form).then(res => {
						if (res.code == 0) {
							uni.showToast({
								title: '提交成功'
							})
							setTimeout(() => {
								uni.redirectTo({
									url: '/my/renzheng/yrz'
								})
							}, 1000)

							// this.getQueryInsert()
						}
					})
				} else {
					insertSm(this.form).then(res => {
						if (res.code == 0) {
							uni.showToast({
								title: '提交成功'
							})
							setTimeout(() => {
								uni.redirectTo({
									url: '/my/renzheng/yrz'
								})
							}, 1000)
						}
					})
				}
			},


			addImages(index) {
				uni.chooseImage({
					count: 1,
					sourceType: ['album', 'camera'],
					success: res => {
						for (let i = 0; i < 1; i++) {
							this.$queue.showLoading("上传中...");
							uni.uploadFile({ // 上传接口
								url: config.BASE_URL + 'alioss/upload', //真实的接口地址
								filePath: res.tempFilePaths[i],
								name: 'file',
								success: (uploadFileRes) => {
									if (index == 1) {
										this.form.businessLicenseImg = JSON.parse(uploadFileRes
												.data)
											.data
									} else if (index == 2) {
										this.form.doorHeadPhoto = JSON.parse(uploadFileRes.data)
											.data
									} else if (index == 3) {
										this.form.identityCardFront = JSON.parse(uploadFileRes
												.data)
											.data
									} else if (index == 4) {
										this.form.identityCardVerso = JSON.parse(uploadFileRes
												.data)
											.data
									}
									uni.hideLoading();
								}
							});
						}
					}
				})
			},
		}
	}
</script>

<style lang="less">
	page {
		background-color: #F5F7FF;
	}

	.headtop {
		width: 100%;
		margin-top: 20rpx;
		padding: 47rpx 0;
		background: #FFFFFF;
	}

	.fytt {
		padding: 0 38rpx;
		font-size: 28rpx;
		font-family: PingFang SC;
		font-weight: 500;
		color: #999999;
	}

	.bg {
		background-color: #FFFFFF;
	}

	.zhengjin {
		width: 686rpx;
		// height: 419rpx;
		background: #FFFFFF;
		border-radius: 18rpx;
		margin: 20rpx auto;
		padding: 30rpx 27rpx;


		.zhengjian_tit {
			font-size: 30rpx;
			font-family: PingFang SC;
			font-weight: 800;
			color: #333333;
			padding: 10rpx 8rpx;
		}

		.zhengjin_boxs {
			display: flex;
			align-items: center;
			justify-content: space-between;

			.zhengjin_box {
				width: 306rpx;
				// height: 280rpx;
				background: #F6F8FC;
				border-radius: 12rpx;

				// position: relative;


				.zhengjian_img {
					width: 239rpx;
					// height: 166rpx;
					margin: 40rpx auto 28rpx;

					image {
						width: 239rpx;
						height: 166rpx;
					}
				}

				.zhengjian_title {
					// width: 304rpx;
					// height: 46rpx;
					color: #FFFFFF;
					text-align: center;
					background: #51D0BA;
					padding: 8rpx 0;
					border-radius: 0 0 12rpx 12rpx;
					// position: absolute;
					// bottom: 0;
					// left: 0;
					// right: 0;
				}
			}
		}
	}

	.infobox {
		// width: 686rpx;
		// height: 363rpx;
		background: #FFFFFF;
		border-radius: 18rpx;
		margin: 20rpx 30rpx;
		padding: 30rpx 30rpx 0rpx 30rpx;

		.infobox_tit {
			font-size: 30rpx;
			font-family: PingFang SC;
			font-weight: 800;
			color: #333333;
		}
	}

	.u-input__input {
		color: balck !important;
	}

	.title_btn {
		height: 78upx;
		line-height: 78upx;
		/* background: #f7f7f7; */
	}

	.tabbar {
		width: 250rpx;
		height: 72rpx;
		background: #51D0BA;
		border-radius: 14rpx;
		font-size: 24rpx;
		font-family: PingFang SC;
		font-weight: 500;
		color: #FFFFFF;
		margin: 60rpx auto;
		text-align: center;
		line-height: 72rpx;
	}

	.imagebox {
		width: 530upx;
		height: 300upx;
		border: 1px dashed #6696FF;
		border-radius: 20upx;
		margin: 30upx auto;
	}
</style>