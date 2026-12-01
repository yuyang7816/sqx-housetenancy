<template>
	<view>
		<view class="bgtop"></view>
		<view class="renzhnegbix">
			<view class="icon_yuan">
				<image src="../static/sheh.png" style="width: 100%;height: 100%;"></image>
			</view>
			<view class="renzii">审核通过</view>
			<view class="retit">恭喜您的房源审核通过</view>
			<view class="btn" @click="payShow = true">缴纳服务费，上架房源</view>
		</view>



		<!-- 付费上架 -->
		<u-popup v-model="payShow" mode="bottom" border-radius="24" width="500rpx" :closeable="true" close-icon-color="#999999">
			<view class="padding">
				<view class="pay-select">
					<view class="pay-select-item flex align-center justify-between" v-for="(item,index) in payList"
						:key="index">
						<view class="pay-select-left flex align-center">
							<u-icon style="margin-right: 20rpx;" :name="item.icon" :color="item.color"
								size="80"></u-icon>
							{{item.name}}
						</view>
						<view class="pay-select-right">
							<radio-group name="openWay" style="margin-left: 45upx;" @tap='selectWay(item)'>
								<label class="tui-radio">
									<radio color="#51D0BA" :checked="openWay === item.id ? true : false" />
								</label>
							</radio-group>
						</view>
					</view>
				</view>
				<view class="text-center margin-top-xl">
					<u-checkbox-group>
						<u-checkbox v-model="checked" shape="circle" active-color="#51D0BA" size="28">
							<view class="text-sm" style="color: #999999;">
								我同意
								<text style="color: #51D0BA;">《平台付费协议》</text>
								及
								<text style="color: #51D0BA;">《隐私保护》</text>
							</view>
						</u-checkbox>
					</u-checkbox-group>

				</view>
				<view class="paybtn">确认支付 ¥1000.00</view>
			</view>
		</u-popup>
	</view>
</template>

<script>
	export default {
		data() {
			return {
				payShow: false,
				payList: [{
						name: '微信',
						icon: 'weixin-circle-fill',
						color: '#5ecc72',
						id: 3
					},
					{
						name: '支付宝',
						icon: 'zhifubao-circle-fill',
						color: '#4279f3',
						id: 5
					}
				],
				show: false
			}
		},
		onLoad() {
			// #ifdef APP
			this.payList = [{
					name: '微信',
					icon: 'weixin-circle-fill',
					color: '#5ecc72',
					id: 1
				},
				{
					name: '支付宝',
					icon: 'zhifubao-circle-fill',
					color: '#4279f3',
					id: 4
				}
			]
			this.openWay = 1
			// #endif
			// #ifdef MP-WEIXIN
			this.payList = [{
				name: '微信',
				icon: 'weixin-circle-fill',
				color: '#5ecc72',
				id: 3
			}]
			this.openWay = 3
			// #endif
			// #ifdef H5
			let ua = navigator.userAgent.toLowerCase();
			if (ua.indexOf('micromessenger') !== -1) {
				this.payList = [{
						name: '微信',
						icon: 'weixin-circle-fill',
						color: '#5ecc72',
						id: 2
					},
					{
						name: '支付宝',
						icon: 'zhifubao-circle-fill',
						color: '#4279f3',
						id: 5
					}
				]
				this.openWay = 2
			} else {
				this.payList = [{
					name: '支付宝',
					icon: 'zhifubao-circle-fill',
					color: '#4279f3',
					id: 5
				}]
				this.openWay = 5
			}

			// #endif
		},
		onShow() {

		},
		methods: {
			gofabu() {
				uni.navigateTo({
					url: '/my/publish/Housing'
				})
			}
		}
	}
</script>

<style lang="less">
	page {
		background: #FFFFFF;
	}

	.bgtop {
		background: #F5F7FF;
		width: 100%;
		height: 20rpx;
	}

	.renzhnegbix {
		margin-top: 111rpx;
		width: 100%;
		text-align: center;

		.icon_yuan {
			width: 387rpx;
			height: 260rpx;
			background: #51D0BA;
			border-radius: 50%;
			display: flex;
			align-items: center;
			justify-content: center;
			margin: 0 auto;
		}

		.renzii {
			font-size: 36rpx;
			font-family: PingFang SC;
			font-weight: 500;
			color: #333333;

		}

		.retit {
			font-size: 26rpx;
			font-family: PingFang SC;
			font-weight: 500;
			color: #999999;
			margin-top: 10rpx;
		}

		.btn {
			width: 686rpx;
			height: 83rpx;
			background: #51D0BA;
			border-radius: 12rpx;
			font-size: 28rpx;
			font-family: PingFang SC;
			font-weight: bold;
			color: #FFFFFF;
			margin: 120rpx auto;
			display: flex;
			align-items: center;
			justify-content: center;

		}
	}

	.pay-select {

		margin-top: 50rpx;

		.pay-select-item {
			margin-top: 20rpx;
		}
	}

	.paybtn {
		width: 686rpx;
		height: 83rpx;
		background: #51D0BA;
		border-radius: 12rpx;
		font-size: 28rpx;
		font-family: PingFang SC;
		font-weight: bold;
		color: #FFFFFF;
		display: flex;
		align-items: center;
		justify-content: center;
		margin-top: 10rpx;
	}
</style>