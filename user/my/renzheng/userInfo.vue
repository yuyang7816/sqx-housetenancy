<template>
	<view style="padding-bottom: 150rpx;">
		<view class="head"></view>
		<view style="position: relative;z-index: 99;">
			<view class="box">
				<view class="flex align-center">
					<image :src="info.avatar?info.avatar:'../../static/logo.png'"
						style="width: 88rpx;height: 88rpx;border-radius: 50%;"></image>
					<view class="margin-left-sm">
						<view class="flex">
							<view>{{info.userName}}</view>
							<view class="rz">已认证</view>
						</view>
						<view class="text-cut text-sm " style="width: 410rpx;color: #999999;margin-top:8rpx;"
							v-if="info.userType==2">
							{{info.enterpriseName}}
						</view>
						<view class="text-cut text-sm " style="width: 410rpx;color: #999999;margin-top:8rpx;"
							v-if="info.userType==1">
							平台已认证，让您租房更安心
						</view>

					</view>
				</view>
				<view class="margin-tb-sm" style="width: 100%;height: 1rpx;background: #E6E6E6;"></view>
				<view v-if="info.userType==1&&orderlist.length!=0">
					<view class="flex  " >
						<view class="addtit">小区地址：</view>
						<view class="flex-sub">{{orderlist[0].address}}</view>
					</view>
					<view class="flex  margin-top-sm">
						<view class="addtit">周围设施：</view>
						<view class="flex-sub">{{orderlist[0].metro}}</view>
					</view>

				</view>
				<view v-if="info.userType==2">
					<view class="flex  ">
						<view class="addtit">主营范围：</view>
						<view class="flex-sub">{{list.mainBusinessScope}}</view>
					</view>
					<view class="flex  margin-top-sm">
						<view class="addtit">主营小区：</view>
						<view class="flex-sub">{{list.mainVillage}}</view>
					</view>

				</view>
			</view>

			<view class="box" v-if="info.businessLicenseImg&&info.userType==2">
				<image :src="info.businessLicenseImg" style="width: 561rpx;height: 400rpx;"></image>
				<view class="text-center margin-top-xs" style="color: #999999;">企业信息展示</view>
			</view>

			<view class="box" v-if="info.userType==1&&orderlist.length!=0">
				<view class="datut">房源描述：</view>
				<view style="color: #666666;letter-spacing: 2rpx;line-height: 43rpx;">{{orderlist[0].zfDescribe}}</view>
			</view>

			<view class="title">在租房源</view>

			<view>

				<view class="itembox" v-for="(item,index) in orderlist" :key="index"
					@click="goNav('/pages/index/classify/detail?typeId='+item.typeId)">
					<image :src="item.titleImg?item.titleImg:'../../static/logo.png'"
						style="width: 211rpx;height:210rpx;border-radius: 8rpx;"></image>
					<view class="margin-left-sm">
						<view class="tit text-cut">{{item.title}}</view>
						<view class="labs">{{item.roomArea}}m² / {{item.bedroomCount}}室{{item.livingRoomCount}}厅 /
							{{item.floor}}层
						</view>
						<view class="lab">{{item.checkRoomTime}}看房</view>
						<view class="price">{{item.money}}/月</view>
					</view>
				</view>
			</view>
			<u-loadmore v-if="orderlist.length>0" :status="status" />

			<view class="taber" v-if="info.userId!=byuserId">
				<view class="btns" @click="goChat()">在线联系</view>
				<view class="btn" @click="callPhone(info.phone)">电话呼叫</view>
			</view>
		</view>
	</view>
</template>

<script>
	import {
		insertChatConversation
	} from '../../apis/shop.js'
	export default {
		data() {
			return {
				info: {},
				list: {},
				userId: '',
				byuserId: '',
				page: 1,
				limit: 10,
				orderlist: [],
				count: 0,
				status: 'loadmore',
			}
		},
		onLoad(option) {
			this.userId = option.userId
			if (this.userId) {
				uni.showLoading({
					title: '加载中'
				})
				this.getInfo();

			}
		},
		onShow() {
			this.byuserId = uni.getStorageSync('userId')
			this.page = 1
			this.getlist()
		},
		methods: {
			//去聊天
			goChat() {
				if (uni.getStorageSync('token')) {
					let data = {
						userId: uni.getStorageSync('userId'),
						focusedUserId: this.info.userId
					}
					insertChatConversation(data).then(res => {
						if (res.code == 0) {
							uni.navigateTo({
								url: '/my/setting/chat?chatConversationId=' + res.data.chatConversationId +
									'&focusedUserId=' + res.data.focusedUserId + '&typeId=' + this.typeId
							});
						}
					})
				} else {
					this.noLogin()
				}

			},
			//拨打电话
			callPhone(phone) {
				if (uni.getStorageSync('token')) {
					uni.makePhoneCall({
						phoneNumber: phone
					})
				} else {
					this.noLogin()
				}
			},
			//获取服务详情
			getInfo() {
				let data = {
					userId: this.userId,
				}
				this.$Request.getT('/app/user/getUserInfo', data).then(res => {
					uni.hideLoading()
					if (res && res.code == 0) {
						this.info = res.data.userEntity
						this.list = res.data.certification
					}
				})
			},
			getlist() {
				let data = {
					page: this.page,
					limit: this.limit,
					userId: this.userId,
				}
				this.$Request.getT('/app/zfRoomType/getRoomTypeList', data).then(res => {
					uni.hideLoading()
					if (res && res.code == 0) {
						this.count = res.data.pages
						if (this.page == this.count) {
							this.status = 'nomore'
						} else {
							this.status = 'loadmore'
						}
						if (this.page == 1) {
							this.orderlist = res.data.records
						} else {
							this.orderlist = [...this.orderlist, ...res.data.records]
						}
					}
				})
			},
			goNav(url) {
				uni.navigateTo({
					url
				})
			}
		},
		onPullDownRefresh() {
			this.page = 1
			this.getlist()
		},
		onReachBottom() {
			if (this.page < this.count) {
				this.page += 1
				this.status = 'loading'
				this.getlist()
			} else {
				this.status = 'nomore'
			}
		},
	}
</script>

<style lang="less">
	page {
		background: #F5F7FF;

	}

	.head {
		width: 100%;
		height: 577rpx;
		background: linear-gradient(0deg, #F5F7FF 0%, #51D0BA 100%);
		position: fixed;
		/* #ifdef H5 */
		top: 80rpx;
		/* #endif */
		/* #ifndef H5 */
		top: 0rpx;
		/* #endif */
		left: 0;
		right: 0;
		// z-index: 99;
	}

	.box {
		background: #FFFFFF;
		border-radius: 24rpx;
		padding: 30rpx;
		margin: 30rpx;

		.rz {
			color: #7594FF;
			border: 1rpx solid #7594FF;
			font-size: 24rpx;
			padding: 2rpx 10rpx;
			margin-left: 10rpx;
		}
	}

	.datut {
		font-size: 32rpx;
		font-family: PingFang SC;
		font-weight: bold;
		color: #51D0BA;
		margin-bottom: 10rpx;
	}

	.title {
		font-size: 32rpx;
		font-family: PingFang SC;
		font-weight: 800;
		color: #333333;
		padding: 15rpx 25rpx;
	}

	.itembox {
		background: #FFFFFF;
		margin: 30rpx;
		padding: 30rpx;
		border-radius: 24rpx;
		display: flex;

		.tit {
			width: 380rpx;
			font-size: 30rpx;
			font-family: PingFang SC;
			font-weight: bold;
			color: #333333;
		}

		.labs {
			font-size: 28rpx;
			font-family: PingFang SC;
			font-weight: 500;
			color: #666666;
			margin-top: 10rpx;
		}

		.price {
			font-size: 30rpx;
			font-family: PingFang SC;
			font-weight: bold;
			color: #FF0000;
			margin-top: 20rpx;

			text {
				font-size: 26rpx;

			}
		}

		.lab {
			background: #F6F6F6;
			border-radius: 4rpx;
			font-size: 22rpx;
			font-family: PingFang SC;
			font-weight: 500;
			color: #333333;
			display: inline-flex;
			padding: 8rpx 15rpx;
			margin-top: 10rpx;
		}
	}

	.taber {
		width: 750rpx;
		// height: 160rpx;
		background: #FFFFFF;
		box-shadow: 0rpx -2rpx 3rpx 0rpx rgba(153, 153, 153, 0.05);
		position: fixed;
		bottom: 0;
		left: 0;
		right: 0;
		z-index: 99;
		display: flex;
		align-items: center;
		justify-content: space-between;
		padding: 30rpx;

		.btns {
			width: 335rpx;
			height: 80rpx;
			background: #02B418;
			border-radius: 40rpx;
			font-size: 26rpx;
			font-family: PingFang SC;
			font-weight: bold;
			color: #FEFEFF;
			display: flex;
			align-items: center;
			justify-content: center;
		}

		.btn {
			width: 335rpx;
			height: 80rpx;
			background: #51D0BA;
			border-radius: 40rpx;
			font-size: 26rpx;
			font-family: PingFang SC;
			font-weight: bold;
			color: #FEFEFF;
			display: flex;
			align-items: center;
			justify-content: center;
		}
	}

	.addtit {

		font-size: 26rpx;
		font-family: PingFang SC;
		font-weight: 500;
		color: #666666;
	}
</style>