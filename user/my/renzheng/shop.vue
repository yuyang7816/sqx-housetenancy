<template>
	<view style="padding-bottom: 100upx;">
		<view class="text-center text-green bg-white padding-bottom-xs" v-if="form.status == 1">审核中</view>
		<view class="text-center text-red bg-white padding-bottom-xs" v-if="form.status == 3">未通过</view>
		<view class="text-center text-red bg-white padding-bottom-xs" v-if="form.status == 4">已封禁</view>
		<view class="text-center text-red bg-white padding-bottom-xs" v-if="form.status == 3">{{form.remarks}}</view>
		<view class="text-center text-red bg-white padding-bottom-xs" v-if="form.status == 4">封禁理由：{{form.banRemark}}
		</view>
		<view class=" padding bg radius margin">
			<u-form :model="form" ref="uForm" label-position="top" :label-style='lableStyle'>
				<u-form-item label="店铺名称" :border-bottom='false'>
					<u-input placeholder="请输入店铺名称" v-model="form.shopName" maxlength="11" />
				</u-form-item>
				<u-form-item label="营业时间" :border-bottom='false'>
					<u-input placeholder="请输入营业时间" v-model="form.businessData" />
				</u-form-item>
				<u-form-item label="每天开始营业时间" right-icon="arrow-right" :border-bottom='false'>
					<u-input disabled placeholder="请选择每天开始营业时间" @click="startTime = true" v-model="form.statTime" />
				</u-form-item>
				<u-form-item label="每天结束营业时间" right-icon="arrow-right" :border-bottom='false'>
					<u-input disabled placeholder="请选择每天结束营业时间" @click="endTime = true" v-model="form.entTime" />
				</u-form-item>
				<u-form-item label="店铺标签" :border-bottom='false'>
					<view class="flex flex-wrap">
						<view class="labels flex justify-center align-center" v-for="(item,index) in form.shopLabel"
							:key="index">
							{{item}}
							<u-icon @click="deleteLabel(index)" name="close" color="#000" size="10"
								style="margin-left: 10rpx;"></u-icon>
						</view>
						<view @click="show = true;label = ''" class="labels flex justify-center align-center">
							+添加
						</view>
					</view>

				</u-form-item>
				<u-form-item label="店铺详细地址" :border-bottom='false'>
					<u-input disabled placeholder="请选择店铺详细地址" v-model="form.shopAddress" @click="getAddress()" />
				</u-form-item>
				<u-form-item label="店铺介绍" :border-bottom='false'>
					<view style="background: #f5f5f5;padding: 20rpx;border-radius: 20rpx;width: 100%;">
						<u-input placeholder="请输入店铺介绍" type="textarea" height="200" v-model="form.introduce" />
					</view>
				</u-form-item>
			</u-form>
		</view>
		<view class=" padding bg radius margin">
			<view class="text-lg">上传店铺主图</view>
			<view class="imagebox">
				<view style="text-align: center;margin: 60upx auto 0;" @click="addImages()" v-if="!form.shopTitleImg">
					<view class="flex justify-center align-center"
						style="width: 75rpx;height: 75rpx;border-radius: 50%;background-color: #FB9C03;margin: 0 auto;">
						<u-icon name="camera-fill" color="#ffffff" size="45"></u-icon>
					</view>
					<view class="text-lg margin-top-sm">上传店铺主图</view>
				</view>
				<image @click="addImages()" v-else :src="form.shopTitleImg" style="width: 100%;height: 320rpx;">
				</image>
			</view>
		</view>
		<view class=" padding bg radius margin">
			<view class="text-lg">上传详情图</view>
			<view class="imageUploud flex flex-wrap">
				<view class="imageUploud-img" v-for="(item,index) in form.shopImg" :key="index">
					<image :src="item" mode=""></image>
					<u-icon class="imageUploud-img-icon" name="close-circle-fill" @click="deleteImg(index)"
						color="#ff7d26" size="40"></u-icon>
				</view>
				<view v-if="form.shopImg.length<9" @click="uploudImgs()"
					class="imageUploud-up flex justify-center align-center">
					<view class="imageUploud-up-yuan flex justify-center align-center">
						<u-icon name="camera-fill" color="#ffffff" size="40"></u-icon>
					</view>
				</view>
			</view>
		</view>

		<view class="tabbar" v-if="!shopId" @click="submit()">提交</view>
		<view class="tabbar" v-else @click="submit()">修改</view>
		<!-- 开始时间 -->
		<u-picker v-model="startTime" mode="time" @confirm="confirmStart" :params="params"></u-picker>
		<!-- 结束时间 -->
		<u-picker v-model="endTime" mode="time" @confirm="confirmEnd" :params="params"></u-picker>
		<!-- 添加标签弹窗 -->
		<u-popup v-model="show" mode="center" width="80%" height="350rpx" border-radius="20" closeable>
			<view class="addlabel">
				<view class="addlabel-title">
					添加标签
				</view>
				<view class="addlabel-input">
					<u-input placeholder="请输入标签" border v-model="label" />
				</view>
				<view @click="addlabel()" class="addlabel-btn flex justify-center align-center">
					保存
				</view>
			</view>
		</u-popup>
	</view>
</template>

<script>
	import config from '../../config.js'
	import {
		insertGoods,
		getShopInfoById,
		updateGoods
	} from '@/apis/my.js'
	export default {
		data() {
			return {
				label: '',
				show: false,
				endTime: false,
				params: {
					year: false,
					month: false,
					day: false,
					hour: true,
					minute: true,
					second: false
				},
				startTime: false,
				form: {
					shopName: '', //店铺名称
					shopAddress: '', //店铺详细地址
					businessData: '', //营业时间
					statTime: '', //每天开始营业时间
					entTime: '', //每天结束营业时间
					introduce: '', //店铺介绍
					shopLabel: [], //店铺标签
					shopLng: '', //店铺经度坐标
					shopLat: '', //店铺纬度坐标
					province: '', //省
					city: '', //市
					district: '', //区
					shopTitleImg: '', //店铺主图
					shopImg: [], //店铺轮播图

				},
				lableStyle: {
					color: '#000000',
					fontSize: '31upx'
				},
				shopId: '',
			}
		},
		onLoad(e) {
			if (e.shopId) {
				this.shopId = e.shopId
				this.getShopInfo()
			}
		},
		methods: {
			//使用shopId获取店铺详细
			getShopInfo() {
				let data = {
					shopId: this.shopId,
					userId: uni.getStorageSync('userId')
				}
				getShopInfoById(data).then(res => {
					if (res.code == 0) {
						this.form = res.data
						this.form.shopLabel = this.form.shopLabel.split(',')
						this.form.shopImg = this.form.shopImg.split(',')
						//去除不需要的属性
						delete this.form.browseCount
						delete this.form.businessLicense
						delete this.form.createTime
						delete this.form.businessLicense
						// delete this.form.status
						delete this.form.updateTime
						delete this.form.userId
						delete this.form.userName

					}
				})

			},
			//删除标签
			deleteLabel(index) {
				this.form.shopLabel.splice(index, 1)
			},
			//添加标签
			addlabel() {
				if (!this.label) {
					uni.showToast({
						title: '请输入标签',
						icon: 'none'
					})
					return
				}
				this.form.shopLabel.push(this.label)
				this.show = false
			},
			//选择结束时间
			confirmEnd(e) {
				this.form.entTime = e.hour + ':' + e.minute + ':00'
			},
			//选择开始时间
			confirmStart(e) {
				this.form.statTime = e.hour + ':' + e.minute + ':00'
			},
			//删除图片
			deleteImg(index) {
				this.form.shopImg.splice(index, 1)
			},
			//上传图片
			uploudImgs() {
				uni.chooseImage({
					count: 9,
					sourceType: ['album', 'camera'],
					success: res => {
						//根据选择的图片循环上传图片
						for (let i = 0; i < res.tempFilePaths.length; i++) {
							this.$queue.showLoading("上传中...");
							uni.uploadFile({ // 上传接口
								url: config.BASE_URL + 'alioss/upload', //真实的接口地址
								filePath: res.tempFilePaths[i],
								name: 'file',
								success: (uploadFileRes) => {
									this.form.shopImg.push(JSON.parse(uploadFileRes.data).data)
									uni.hideLoading();
								}
							});
						}
					}
				})
			},
			//选择地址
			getAddress() {
				let that = this
				uni.chooseLocation({
					success: function(res) {
						that.form.shopAddress = res.address
						that.form.shopLng = res.longitude
						that.form.shopLat = res.latitude
						// 解析省市区
						let reg = /.+?(省|市|自治区|自治州|县|区)/g // 省市区的正则
						let address = res.address.match(reg)
						if (address.length >= 3) { //正常的省市区
							that.form.province = address[0]
							that.form.city = address[1]
							that.form.district = address[2]
						} else { //自治州/直辖市
							that.form.province = address[0]
							that.form.city = address[0]
							that.form.district = address[1]
						}
						console.log(that.form, '1111')
					}
				});
			},
			submit() {

				if (!this.form.shopName) {
					uni.showToast({
						title: '请输入店铺名称',
						icon: 'none',
						duration: 1000
					})
					return;
				}
				if (!this.form.businessData) {
					uni.showToast({
						title: '请输入营业时间',
						icon: 'none',
						duration: 1000
					})
					return;
				}
				if (!this.form.statTime) {
					uni.showToast({
						title: '请选择每天开始营业时间',
						icon: 'none',
						duration: 1000
					})
					return;
				}
				if (!this.form.entTime) {
					uni.showToast({
						title: '请选择每天结束营业时间',
						icon: 'none',
						duration: 1000
					})
					return;
				}
				if (this.form.shopLabel.length == 0) {
					uni.showToast({
						title: '请添加店铺标签',
						icon: 'none',
						duration: 1000
					})
					return;
				}
				if (!this.form.shopAddress) {
					uni.showToast({
						title: '请选择店铺详细地址',
						icon: 'none',
						duration: 1000
					})
					return;
				}
				if (!this.form.introduce) {
					uni.showToast({
						title: '请输入店铺介绍',
						icon: 'none',
						duration: 1000
					})
					return;
				}
				if (!this.form.shopTitleImg) {
					uni.showToast({
						title: '请上传店铺主图',
						icon: 'none',
						duration: 1000
					})
					return;
				}
				if (this.form.shopImg.length == 0) {
					uni.showToast({
						title: '请上传详情图',
						icon: 'none',
						duration: 1000
					})
					return;
				}
				let data = JSON.parse(JSON.stringify(this.form))
				data.shopLabel = this.form.shopLabel.join(',')
				data.shopImg = this.form.shopImg.join(',')
				// data.statTime = this.form.statTime+':00'
				// data.entTime = this.form.entTime+':00'
				if (!this.shopId) {
					uni.showModal({
						title: '提示',
						content: '确认提交吗？',
						complete(ret) {
							if (ret.confirm) {
								insertGoods(data).then(res => {
									if (res.code == 0) {
										uni.showToast({
											title: '提交成功'
										})
										setTimeout(() => {
											uni.redirectTo({
												url: '/my/store/index'
											})
										}, 1000)

									} else {
										uni.showToast({
											title: res.msg,
											icon: 'none'
										})
									}
								})
							}
						}
					})
				} else {
					uni.showModal({
						title: '提示',
						content: '确认修改吗？',
						complete(ret) {
							if (ret.confirm) {
								updateGoods(data).then(res => {
									if (res.code == 0) {
										uni.showToast({
											title: '提交成功'
										})
										setTimeout(() => {
											uni.navigateBack()
										}, 1000)

									}
								})
							}
						}
					})
				}



			},


			addImages() {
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
									this.form.shopTitleImg = JSON.parse(uploadFileRes.data)
										.data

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

<style lang="scss">
	page {
		background-color: #F7F7F7;
	}

	.bg {
		background-color: #FFFFFF;
	}

	.addlabel {
		width: 100%;
		padding: 0 40rpx;

		.addlabel-title {
			width: 100%;
			text-align: center;
			margin-top: 30rpx;
		}

		.addlabel-input {
			width: 100%;
			height: 80rpx;
			margin-top: 40rpx;
		}

		.addlabel-btn {
			width: 100%;
			height: 80rpx;
			margin-top: 40rpx;
			background-color: #ff7d26;
			color: #FFFFFF;
			border-radius: 40rpx;
			font-weight: bold;
		}
	}

	.u-input__input {
		color: balck !important;
	}

	.labels {
		padding: 0 20rpx;
		height: 60rpx;
		border: 1px dashed #000;
		border-radius: 40rpx;
		font-size: 20rpx;
		margin-right: 10rpx;
		margin-bottom: 10rpx;
	}

	.imageUploud {
		width: 100%;
		margin-top: 20rpx;

		.imageUploud-img {
			width: 190rpx;
			height: 190rpx;
			border-radius: 20rpx;
			margin-bottom: 20rpx;
			margin-right: 20rpx;
			position: relative;

			image {
				width: 100%;
				height: 100%;
				border-radius: 20rpx;
			}

			.imageUploud-img-icon {
				position: absolute;
				right: -10rpx;
				top: -10rpx;
			}
		}

		.imageUploud-up {
			width: 190rpx;
			height: 190rpx;
			border: 1px dashed #fb9c03;
			border-radius: 20rpx;

			.imageUploud-up-yuan {
				width: 80rpx;
				height: 80rpx;
				background-color: #fb9c03;
				border-radius: 50%;
			}
		}
	}

	.title_btn {
		height: 78upx;
		line-height: 78upx;
		/* background: #f7f7f7; */
	}

	.tabbar {
		width: 710upx;
		height: 88upx;
		background: #ff7d26;
		border-radius: 15upx;
		margin: 0 auto;
		text-align: center;
		line-height: 88upx;
		color: #FFFFFF;
		font-size: 32upx;
		font-weight: bold;
	}

	.imagebox {
		width: 530upx;
		height: 300upx;
		border: 1px dashed #fb9c03;
		border-radius: 20upx;
		margin: 30upx auto;
	}
</style>