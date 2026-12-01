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

		<!-- 证件图片 -->
		<view class="zhengjin">
			<view class="zhengjian_tit">证件图片</view>
			<view class="zhengjin_boxs">
				<view class="zhengjin_box">
					<view class="zhengjian_img">
						<image src="../static/rzup.png" @click="(form.status!=0 && form.status!=1)?addImages(1):''"
							v-if="!form.identityCardFront"></image>
						<image @click="(form.status!=0 && form.status!=1)?addImages(1):''" v-else
							:src="form.identityCardFront" style="width: 100%;height: 166rpx;border-radius: 12rpx;"
							mode="aspectFill">
						</image>
					</view>
					<view class="zhengjian_title">身份证正面</view>
				</view>

				<view class="zhengjin_box">
					<view class="zhengjian_img">
						<image src="../static/rzdown.png" @click="(form.status!=0 && form.status!=1)?addImages(2):''"
							v-if="!form.identityCardVerso"></image>
						<image @click="(form.status!=0 && form.status!=1)? addImages(2) :''" v-else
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
			<view class="">
				<u-form :model="form" ref="uForm" label-position="left" :label-style='lableStyle' labelWidth="170">
					<u-form-item label="真实姓名" :border-bottom='true'>
						<u-input :disabled="form.status==0 || form.status==1" placeholder="请输入姓名"
							v-model="form.realName" maxlength="11" />
					</u-form-item>
					<u-form-item label="身份证号" :border-bottom='true'>
						<u-input :disabled="form.status==0 || form.status==1" placeholder="请输入身份证号码"
							v-model="form.identityCardNumber" />
					</u-form-item>
					<u-form-item label="联系电话" :border-bottom='false'>
						<u-input :disabled="form.status==0 || form.status==1" placeholder="请输入电话号码" v-model="form.phone"
							type="number" maxlength="11" />
					</u-form-item>
					<!-- <u-form-item label="小区地址" :border-bottom='false'>
						<u-input :disabled="form.status==0 || form.status==1" placeholder="请输入小区地址"
							v-model="form.villageAddress" @click="(form.status!=0 && form.status!=1)?getAddress():''" />
					</u-form-item> -->
					<!-- 	<u-form-item label="周围设施" :border-bottom='false'>
						<u-input :disabled="form.status==0 || form.status==1" placeholder="请输入周围设施"
							v-model="form.scopeFacilities" />
					</u-form-item> -->
					<!-- <u-form-item label="房源描述" :border-bottom='false'>
						<u-input :disabled="form.status==0 || form.status==1" placeholder="请输入房源描述"
							v-model="form.sourceDescribe" />
					</u-form-item> -->

				</u-form>
			</view>
		</view>


		<view class="tabbar" v-if="form.status!=0 && form.status!=1&&(form.status == 2&&form.isSubmit==0)"
			@click="submit()">提交认证</view>

	</view>
</template>

<script>
	import {
		queryInsert,
		insertSm
	} from '@/apis/my.js'
	import config from '../../config.js'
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
					// remark: '',
					status: 2, //0待审核 1已通过 2未通过
					villageAddress: '', //小区地址
					phone: '', //联系电话
					identityCardFront: '', //身份证正面
					identityCardVerso: '', //身份证反面
					userType: 1, //1普通用户 2企业用户
					isSubmit: 0, //是否允许提交0是 1否
					scopeFacilities: '', //周围设施
					sourceDescribe: '', //房源描述
				},
				lableStyle: {
					color: '#000000',
					fontSize: '28upx',

				},
				userType: ''
			}
		},
		onLoad(e) {
			this.getQueryInsert()
		},
		methods: {
			//获取用户认证信息查询
			getQueryInsert() {
				queryInsert().then(res => {
					if (res.code == 0 && res.data) {
						this.form = res.data
						this.userType = res.data.userType
						delete this.form.createTime
						delete this.form.userId
						delete this.form.userEntity
						delete this.form.businessLicense
						delete this.form.businessLicenseImg
						delete this.form.enterpriseName
						delete this.form.mainBusinessScope
						delete this.form.mainVillage
						delete this.form.userType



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
						that.form.villageAddress = res.address

					}
				});
			},
			submit() {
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
				if (!this.form.realName) {
					uni.showToast({
						title: '请输入真实姓名',
						icon: 'none',
						duration: 1000
					})
					return;
				}

				if (!this.form.identityCardNumber) {
					uni.showToast({
						title: '请输入身份证号',
						icon: 'none',
						duration: 1000
					})
					return;
				}
				// let regX =
				// 	/^[1-9]\d{5}(18|19|([23]\d))\d{2}((0[1-9])|(10|11|12))(([0-2][1-9])|10|20|30|31)\d{3}[0-9Xx]$/;
				// if (!regX.test(this.form.identityCardNumber)) {
				// 	uni.showToast({
				// 		title: '请输入正确的身份证号',
				// 		icon: 'none',
				// 		duration: 1000
				// 	})
				// 	return;
				// }
				// if (!this.form.enterpriseAddress) {
				// 	uni.showToast({
				// 		title: '请选择地址',
				// 		icon: 'none',
				// 		duration: 1000
				// 	})
				// 	return;
				// }

				if (!this.form.phone) {
					uni.showToast({
						title: '请输入联系方式',
						icon: 'none',
						duration: 1000
					})
					return;
				}
				// if (!this.form.villageAddress) {
				// 	uni.showToast({
				// 		title: '请输入小区地址',
				// 		icon: 'none',
				// 		duration: 1000
				// 	})
				// 	return;
				// }

				// if (!this.form.scopeFacilities) {
				// 	uni.showToast({
				// 		title: '请输入周围设施',
				// 		icon: 'none',
				// 		duration: 1000
				// 	})
				// 	return;
				// }
				// if (!this.form.sourceDescribe) {
				// 	uni.showToast({
				// 		title: '请输入房源描述',
				// 		icon: 'none',
				// 		duration: 1000
				// 	})
				// 	return;
				// }


				if (this.form.id) {
					this.$Request.post('/app/userCertification/updateCertification', this.form).then(res => {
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
				} else {
					let data = JSON.parse(JSON.stringify(this.form))
					delete data.status
					insertSm(data).then(res => {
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
						} else {
							uni.showToast({
								title: res.msg,
								icon: 'none'
							})
						}
					})
				}


			},


			addImages(e) {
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
									if (e == 1) {
										this.form.identityCardFront = JSON.parse(uploadFileRes
											.data).data
									} else {
										this.form.identityCardVerso = JSON.parse(uploadFileRes
											.data).data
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
		border: 1px dashed #fb9c03;
		border-radius: 20upx;
		margin: 30upx auto;
	}
</style>