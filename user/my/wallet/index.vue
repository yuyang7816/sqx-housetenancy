<template>
	<view class="content">
		<view class="bg">
			<view class="view1">
				<view class="view_top">
					<view class="view_name">账户余额(元)</view>
					<view style="font-size: 29px;">{{ money }}<text style="font-size: 31rpx;margin-left: 15rpx;">元</text></view>
				</view>
				<view style="display: flex;justify-content: space-between;width: 85%;margin: 0 auto;margin-top: 15rpx;">
					<view @click="ketixian">
						<view style="font-size: 27upx;">可提现金额</view>
						<view style="font-size: 47rpx; margin-top: 10upx;">{{ money?money:'0' }}</view>
					</view>
					<!-- <view style="background-color: #FFFFFF;width: 1upx; height: 70upx;margin: 80upx 0 0 10upx;"></view> -->
					<view @click="leijitixian">
						<view style="font-size: 27upx;">累计提现金额</view>
						<view style="font-size: 47rpx; margin-top: 10upx;">{{ totalMoney?totalMoney:"0" }}</view>
					</view>
				</view>
			</view>
			<view class="view2-views">
				<view class="view2_box">
					<view class="name">账户余额(元)</view>
					<view class="money">0.00</view>
				</view>
				<view class="btn" @tap="getOut">提现</view>
			</view>
		</view>

		<view class="view2">
			<view class="view2-view" @tap="moneyList">
				<image src="../static/wallet/mingxi.png" class="view2-view-image"></image>
				<view class="view2-view1">
					<view class="view2-view-text">钱包明细</view>
					<image src="https://api.shengqianxiong.com.cn/file/uploadPath/2021/10/08/9a7ea5f18fae76c2f9c9d5b3e8323f4e.png" class="view2-view-image-right"></image>
				</view>
			</view>
			<view class="view2-view" @click="goZhifuBao">
				<image src="../static/wallet/pay.png" class="view2-view-image"></image>
				<view class="view2-view1">
					<view class="view2-view-text">提现账号</view>
					<image src="https://api.shengqianxiong.com.cn/file/uploadPath/2021/10/08/9a7ea5f18fae76c2f9c9d5b3e8323f4e.png" class="view2-view-image-right"></image>
				</view>
			</view>
			<view class="view2-view" @tap="list">
				<image src="../static/wallet/julv.png" class="view2-view-image"></image>
				<view class="view2-view1">
					<view class="view2-view-text">提现记录</view>
					<image src="https://api.shengqianxiong.com.cn/file/uploadPath/2021/10/08/9a7ea5f18fae76c2f9c9d5b3e8323f4e.png" class="view2-view-image-right"></image>
				</view>
			</view>
		</view>
	</view>
</template>

<script>
	export default {
		data() {
			return {
				money: '0.00',
				zhifubao: '',
				walletmoney: '0.00',
				totalMoney: '0.00',
				zhifubaoName: '',
			}
		},
		onShow: function(e) {
			
		},
		methods: {
			// ketixian() {
			// 	uni.showModal({
			// 		showCancel: false,
			// 		confirmColor: '#e10a07',
			// 		title: '可提现金额说明',
			// 		content: '可提现金额是我们通过在商城中购买商品后返利的佣金，这个金额是可提现的'
			// 	});
			// },
			// leijitixian() {
			// 	uni.showModal({
			// 		showCancel: false,
			// 		confirmColor: '#e10a07',
			// 		title: '累计提现金额说明',
			// 		content: '累计提现金额是我们过往提现成功金额的总计'
			// 	});
			// },
			moneyList() {
				uni.navigateTo({
					url: '/my/wallet/moneyList'
				})
			},
			list() {
				uni.navigateTo({
					url: '/my/wallet/cashList'
				})
			},
			goZhifuBao() {
				uni.navigateTo({
					url: "/my/wallet/zhifubao"
				})
			},
			getOut() {
				uni.navigateTo({
					url: '/my/wallet/cashDetail'
				});
			},
		},
	}
</script>

<style lang='less'>
	page{
		background: #F5F5F5;
	}
	.bg{
		background-color: #FFFFFF;
	}
	.view_top {
		padding: 35rpx 55rpx;
	}
	
	.view_name {
		font-size: 32rpx;
		letter-spacing: 2rpx;
		font-family: serif;
		margin-bottom: 10rpx;
	}
	
	.view1 {
		width: 90%;
		margin: 0 auto;
		height: 320rpx;
		border-radius: 16upx;
		color: #FFFFFF;
		/* background: linear-gradient(to right, #f63c53 0, #f76654 100%); */
		background: linear-gradient(#94abff 0%, #51D0BA 100%);
	}
	
	.view2 {
		background-color: #ffffff;
		margin-top: 30rpx;
	
	}
	
	.name {
		font-size: 28rpx;
	}
	
	.money {
		margin-top: 12rpx;
		font-size: 48rpx;
	}
	
	.btn {
		background: #51D0BA;
		color: white;
		text-align: center;
		width: 24%;
		padding: 16rpx 0rpx;
		border-radius: 6rpx;
	}
	
	.view2-view {
		display: flex;
		width: 100%;
		height: 110rpx;
		align-items: center;
	}
	
	.view2-views {
		display: flex;
		width: 90%;
		margin: 0 auto;
		height: 140rpx;
		align-items: center;
		justify-content: space-between;
		margin-top: 30rpx;
	}
	
	.view2-view1 {
		display: flex;
		flex-direction: row;
		width: 90%;
		align-items: center;
	}
	
	.view2-view-image {
		margin-left: 40upx;
		width: 50upx;
		height: 50upx;
	}
	
	.view2-view-text {
		font-size: 14px;
		color: #000000;
		margin-left: 40upx;
		width: 80%;
	}
	
	.view2-view-image-right {
		width: 19rpx;
		height: 31rpx;
		margin-left: 30rpx;
	}
</style>