<template>
	<view class="">
		<!-- 	<view class="text-bold" style="font-size: 44upx;margin: 42upx 5upx 0upx 0upx;">请选择认证类型</view>
		<view style="font-size: 24upx;color: #999999;">请选择您是哪种认证用户类型</view> -->


		<view class="headtop">
			<view class="fytt">发布房源之前请先完成实名认证!</view>
			<view class="margin-top">
				<u-steps :list="numList" :current="0" active-color="#333333" mode="number" un-active-color="#999999"
					borderStyle="dotted"></u-steps>
			</view>
		</view>
		<view class="box padding-tb-xs">
			<view class="flex justify-between align-center  padding" @click="bindGeren()">
				<view class="text-lg text-bold">个人认证</view>
				<view class="flex align-center justify-center">
					<view class="" style="color: #999999;">去认证</view>
					<u-icon name="arrow-right" color="#999999" size="28"></u-icon>
				</view>
			</view>
			<view style="width: 100%;height: 1rpx;background: #F0F0F0;margin: 10rpx 0;"></view>
			<view class="flex justify-between align-center   padding" @click="bindQe()">
				<view class="text-lg text-bold">企业认证</view>
				<view class="flex align-center justify-center">
					<view class="" style="color: #999999;">去认证</view>
					<u-icon name="arrow-right" color="#999999" size="28"></u-icon>
				</view>
			</view>
		</view>
	</view>
</template>

<script>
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
			}
		},
		methods: {
			bindGeren() {
				uni.navigateTo({
					url: '/my/renzheng/index'
				})
			},
			bindQe() {
				uni.navigateTo({
					url: '/my/renzheng/company'
				})
			}
		}
	}
</script>

<style>
	page {
		background-color: #F5F7FF;
	}

	::v-deep .u-steps .u-steps__item {
		font-size: 24rpx;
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

	.box {
		/* width: 670upx;
		height: 120upx;
		background: #f2f2f2;
		border-radius: 16upx; */
		background: #FFFFFF;
		border-radius: 18rpx;
		margin: 20rpx 30rpx;
	}
</style>