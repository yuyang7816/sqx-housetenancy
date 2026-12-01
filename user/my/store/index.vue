<template>
	<view>
		<view class="head">
			<u-tabs :list="list" :is-scroll="false" active-color="#51D0BA" :current="current" @change="change"></u-tabs>
		</view>
		<view style="margin-top:120rpx;" v-if="shopList.length!=0">
			<view v-for="(item,index) in shopList" :key="index" class="margin padding bg ad radius">
				<!-- <view class="flex justify-between align-center">
					<view class=""
						:style="item.status==1?'color:#FF6800;':(item.status==2?'color:green;':'color:red;')">
						{{item.status==1?'审核中':(item.status==2?'已通过':(item.status==3?'未通过':'已封禁'))}}
					</view>
					<view class="flex align-center" style="color: #999999;">
						{{item.createTime}}
						<view v-if="item.status==2" class="flex align-center" style="margin-left: 20rpx;"
							:style="item.isEnable==1?'color:green;':'color:red;'">
							{{item.isEnable==1?'已上架':'已下架'}}
						</view>
					</view>
				</view> -->
				<view class="flex">
					<view>
						<image :src="item.shopTitleImg?item.shopTitleImg:'../../static/logo.png'"
							style="width:211upx;height:210upx;border-radius: 12rpx;"></image>
					</view>
					<view class="margin-left-sm">
						<view class="titname">{{item.shopName}}</view>
						<!-- <view style="color:#999999;" class="text-sm margin-top-sm">发布于：{{item.createTime}}</view>
						<view style="color:#999999;" class="text-sm margin-top-xs">浏览<text
								style="color:#FF6800;">{{item.browseCount}}</text>次
						</view> -->
						<view class="labs">99.66m2 / 三室两厅 / 18层</view>
						<view class="price">1150<text>/月</text></view>
						<view class="flex align-center justify-end margin-top-sm">
							<view class="btn" @click="uploudShop(item)">修改</view>
							<view class="btn" @click="upDateIsEnable(item.shopId,item.isEnable)"
								v-if="item.isEnable==0 && item.status==2">上架</view>
							<view class="btns" @click="deleteShop(item)">删除</view>
							<view class="btns" @click="upDateIsEnable(item.shopId)"
								v-if="item.status==2 && item.isEnable==1">下架
							</view>
						

						</view>
					</view>
				</view>

				<!-- <view v-if="item.status==4&&item.banRemark">封禁理由：{{item.banRemark}}</view> -->
			</view>
		</view>
		<view v-if="shopList.length==0" style="background: #FFFFFF;">
			<!-- <empty v-if="shopList.length==0" style="top:120rpx;" /> -->
			<view class="centre">
				<image src="../../static/images/empty.png" mode=""></image>
				<view class="tips">
					暂无待上架房源
				</view>
				<view class="fabubtns" @click="gotoFabu">立即发布</view>
			</view>
			
		</view>

		<!-- <view class="fabuBtn" @click="gotoFabu()">
			<image src="../static/ruzhu.png" style="width: 120upx;height: 120upx;"></image>
		</view> -->
	</view>
</template>

<script>
	import {
		getShopList,
		updateShopEnable
	} from '@/apis/my.js'
	import {
		deleteShop
	} from '../../apis/shop.js'
	import empty from '@/components/empty.vue'
	export default {
		components: {
			empty
		},
		data() {
			return {
				list: [{
						name: '全部',
						index: ''
					}, {
						name: '审核中',
						index: '1'
					}, {
						name: '已通过',
						index: '2'
					}, {
						name: '审核失败',
						index: '3'
					},
					{
						name: '已封禁',
						index: '4'
					}
				],
				current: 0,
				page: 1,
				limit: 10,
				pages: 1,
				lng: '',
				lat: '',
				shopList: [],

			}
		},
		onLoad() {

		},
		onShow() {
			// uni.showLoading({
			// 	title: '加载中'
			// })
			// this.getShopList()
		},
		//下拉刷新
		onPullDownRefresh() {
			this.page = 1
			this.getShopList()
		},
		//上拉加载更多
		onReachBottom() {
			if (this.page < this.pages) {
				this.page += 1
				this.getShopList()
			}
		},
		methods: {
			gotoFabu() {
				uni.navigateTo({
					url: '/my/publish/Housing'
				})
				// uni.navigateTo({
				// 	url: '/my/renzheng/shop'
				// })
			},
			//删除店铺
			deleteShop(info) {
				let that = this
				uni.showModal({
					title: '提示',
					content: '确认删除店铺吗?',
					complete(ret) {
						if (ret.confirm) {
							let data = {
								shopId: info.shopId
							}
							deleteShop(data).then(res => {
								if (res.code == 0) {
									uni.showToast({
										title: '已删除'
									})
									that.page = 1
									that.getShopList()
								}
							})
						}
					}
				})

			},
			//店铺上下架
			upDateIsEnable(shopId, status) {
				let that = this
				let data = {
					shopId: shopId
				}
				updateShopEnable(data).then(res => {
					if (res.code == 0) {
						uni.showToast({
							title: status == 0 ? '已上架' : '已下架'
						})
						that.page = 1
						that.getShopList()
					}
				})
			},
			//修改店铺
			uploudShop(item) {
				// shopId
				uni.navigateTo({
					url: '/my/renzheng/shop?shopId=' + item.shopId
				})
			},
			//获取店铺列表
			getShopList() {
				let data = {
					page: this.page,
					limit: this.limit,
					status: this.current == 0 ? '' : this.current
				}
				getShopList(data).then(res => {
					uni.stopPullDownRefresh()
					uni.hideLoading()
					if (res.code == 0) {
						this.pages = res.data.pages
						if (this.page == 1) {
							this.shopList = res.data.records
						} else {
							this.shopList = [...this.shopList, ...res.data.records]
						}

					} else {
						this.shopList = []
					}

				})
			},
			// tab切换
			change(index) {
				this.current = index;
				this.getShopList()
			},
		}
	}
</script>

<style lang="less" scoped>
	page {
		background: #F5F7FF;
	}

	.bg {
		background: #FFFFFF;
	}

	.titname {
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
		margin-top: 20rpx;
	}

	.price {
		font-size: 30rpx;
		font-family: PingFang SC;
		font-weight: bold;
		color: #FF0000;
		margin-top: 10rpx;

		text {
			font-size: 26rpx;

		}
	}

	.btn {
		width: 113rpx;
		height: 53rpx;
		background: #51D0BA;
		border-radius: 27rpx;
		font-size: 24rpx;
		font-family: PingFang SC;
		font-weight: 500;
		color: #FFFFFF;
		display: flex;
		align-items: center;
		justify-content: center;
	}


	.btns {
		width: 113rpx;
		height: 53rpx;
		background: #CCCCCC;
		border-radius: 27rpx;
		font-size: 24rpx;
		font-family: PingFang SC;
		font-weight: 500;
		color: #FFFFFF;
		display: flex;
		align-items: center;
		justify-content: center;
		margin-left: 30rpx;
	}

	.fabuBtn {
		position: fixed;
		bottom: 70rpx;
		right: 25rpx;
	}

	.head {
		width: 100%;
		background: #FFFFFF;
		padding-bottom: 20rpx;
		position: fixed;
		/* #ifdef H5 */
		top: 80rpx;
		/* #endif */
		/* #ifndef H5 */
		top: 0rpx;
		/* #endif */
		right: 0;
		left: 0;
		z-index: 99;
	}

	.ad {
		margin-top: 100rpx;
	}

	
	.centre {
		position: absolute;
		left: 0;
		top:400rpx;
		right: 0;
		bottom: 0;
		margin: auto;
		text-align: center;
		
		font-size: 32rpx;
		image {
			width: 340rpx;
			height: 270rpx;
			margin: 0 auto 20rpx;
		}
		.tips {
			font-size: 32rpx;
			color: #2F3044;
			margin-top: 20rpx;
			font-weight: 700;
		}
		.btn {
			margin: 80rpx auto;
			width: 600rpx;
			border-radius: 32rpx;
			line-height: 90rpx;
			color: #ffffff;
			font-size: 34rpx;
			background: #51D0BA;
		}
		.fabubtns{
			width: 335rpx;
			height: 88rpx;
			background: #51D0BA;
			border-radius: 12rpx;
			color: #FFFFFF;
			display: flex;
			align-items: center;
			justify-content: center;
			margin:30rpx auto;
		}
	}
</style>