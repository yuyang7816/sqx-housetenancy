<template>
	<view>
		<view class="headtop">
			<view class="box">
				<view class="boxs ">
					<view class="num">{{order.allCount}}</view>
					<view class="tit">累计发布</view>
				</view>
				<view class="boxs padding-lr">
					<view class="num">{{order.upCount}}</view>
					<view class="tit">累计上架</view>
				</view>
				<!-- <view class="boxs ">
					<view class="num">28</view>
					<view class="tit">累计租赁</view>
				</view> -->
			</view>
		</view>

		<view class="fabu" @click="gofabu(0)">
			<view class="fabutit">我的发布</view>
			<view class="box">
				<view class="boxs " @click.stop="gofabu(1)">
					<image src="../static/dsj.png" style="width: 52rpx;height: 52rpx;"></image>
					<view class="tit">待审核</view>
					<view class="jb" v-if="orders.waitExamine">{{orders.waitExamine}}</view>
				</view>
				<view class="boxs " style="padding: 0 110rpx;" @click.stop="gofabu(2)">
					<image src="../static/dsj.png" style="width: 52rpx;height: 52rpx;"></image>
					<view class="tit">待上架</view>
					<view class="jbxx" v-if="orders.accumulate">{{orders.accumulate}}</view>
				</view>
				<view class="boxs " @click.stop="gofabu(2)">
					<image src="../static/dsj.png" style="width: 52rpx;height: 52rpx;"></image>
					<view class="tit">已上架</view>
					<view class="jb" v-if="orders.upCount">{{orders.upCount}}</view>
				</view>

			</view>
		</view>

		<!-- <view class="margin">
			<view class="zulintit">租赁管理</view>
			<view class="zulinbox">
				<view class="zulinboxs " @click="goqy()">
					<image src="../static/qy.png" style="width: 332rpx;height: 191rpx;"></image>
					
				</view>
				<view class="zulinboxs ">
					<image src="../static/ss.png" style="width: 332rpx;height: 191rpx;"></image>
					
				</view>
			</view>
		</view> -->
	</view>
</template>

<script>
	export default {
		data() {
			return {
				order: {},
				orders: {}
			}
		},
		onLoad() {

		},
		onShow() {
			this.getnum()
			this.getnums()

		},
		methods: {
			getnum() {
				this.$Request.getT('/app/zfRoomType/getZfInfo').then(res => {
					if (res.code == 0) {
						this.order = res.data
					}
				});
			},
			getnums() { //房源发布角标
				this.$Request.getT('/app/zfRoomType/getStatistics').then(res => {
					if (res.code == 0) {
						this.orders = res.data
					}
				});
			},
			gofabu(index) {
				uni.navigateTo({
					url: '/my/publish/index?index=' + index
				})
			},
			goqy() {
				uni.navigateTo({
					url: '/my/store/contract'
				})
			}
		}
	}
</script>

<style lang="less">
	page {
		background: #F5F7FF;
	}

	.headtop {
		background: #51D0BA;
		padding-top: 50rpx;

		.box {
			background: #FFFFFF;
			border-radius: 24rpx 24rpx 0rpx 0rpx;
			margin: 0rpx 30rpx;
			padding: 40rpx 0;
			display: flex;
			align-items: center;
			justify-content: space-between;

			.boxs {
				flex: 1;
				text-align: center;

				.num {
					font-size: 40rpx;
					font-family: DINPro;
					font-weight: bold;
					color: #333333;
				}

				.tit {
					font-size: 26rpx;
					font-family: PingFang SC;
					font-weight: bold;
					color: #333333;
					margin-top: 10rpx;
				}
			}
		}
	}

	.fabu {
		width: 688rpx;
		// height: 216rpx;
		background: #FFFFFF;
		border-radius: 24rpx;
		margin: 30rpx;
		padding: 30rpx;

		.fabutit {
			font-size: 30rpx;
			font-family: PingFang SC;
			font-weight: bold;
			color: #333333;
		}

		.box {
			display: flex;
			align-items: center;
			margin-top: 30rpx;

			.boxs {
				flex: 1;
				text-align: center;
				position: relative;

				.jb {
					// width: 28rpx;
					// height: 28rpx;
					padding: 2rpx 8rpx;
					background: #FD5E4C;
					border-radius: 14rpx 14rpx 14rpx 0rpx;
					font-size: 24rpx;
					font-family: DIN;
					font-weight: 400;
					color: #FFFFFF;
					position: absolute;
					top: -15rpx;
					right: 0rpx;
				}

				.jbxx {
					padding: 2rpx 8rpx;
					background: #FD5E4C;
					border-radius: 14rpx 14rpx 14rpx 0rpx;
					font-size: 24rpx;
					font-family: DIN;
					font-weight: 400;
					color: #FFFFFF;
					position: absolute;
					top: -15rpx;
					right: 110rpx;
				}

				.tit {
					font-size: 26rpx;
					font-family: PingFang SC;
					font-weight: bold;
					color: #333333;
					margin-top: 10rpx;
				}
			}
		}
	}

	.zulintit {
		font-size: 30rpx;
		font-family: PingFang SC;
		font-weight: bold;
		color: #333333;
	}

	.zulinbox {
		display: flex;
		align-items: center;
		justify-content: space-between;
		margin-top: 20rpx;
	}
</style>