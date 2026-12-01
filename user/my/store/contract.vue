<template>
	<view>
		<view class="">
			<u-sticky bgColor="#51D0BA">
				<u-tabs :list="list" :is-scroll="false" active-color="#FFFFFF" inactive-color="#FFFFFF"
					:current="current" @change="change"></u-tabs>
			</u-sticky>

			<view>

				<view class="listItem" v-for="(item,index) in list" :key="index">
					<view class="itemtiit">西安雁塔中天花园8号楼2单元902</view>
					<view class="line"></view>
					<view class="flex align-center justify-between">
						<view class="tit">合同号: 12345679</view>
						<view class="state">履约中</view>
					</view>
					<view class="tits">合同号: 12345679</view>
					<view class="tits">合同号: 12345679</view>
					<view class="tits">合同号: 12345679</view>
					<view class="tits">合同号: 12345679</view>
					<view class="tits">合同号: 12345679</view>
					<view class="tits">合同号: 12345679</view>

					<view class="flex align-center justify-between padding-lr margin-tb">
						<view class="bth">退租</view>
						<view class="bth">续约</view>
						<view class="bth">取消</view>
					</view>
					<view class="line"></view>
					<view class="btn">下载电子合同</view>
				</view>
			</view>
		</view>
	</view>
</template>

<script>
	import empty from '@/components/empty.vue'
	export default {
		components: {
			empty
		},
		data() {
			return {
				list: [{
					name: '待处理',
					index: ''
				}, {
					name: '已完成',
					index: '1'
				}, {
					name: '已取消',
					index: '2'
				}],
				current: 0,
			}
		},
		onLoad() {

		},
		onShow() {

		},
		methods: {
			// tab切换
			change(index) {
				this.current = index;
				// this.getShopList()
			},
		}
	}
</script>

<style lang="less">
	page {
		background: #51D0BA;
	}

	.head {}

	::v-deep .u-tabs {
		background: #51D0BA !important;
	}

	.listItem {
		width: 686rpx;
		margin: 20rpx auto;
		padding: 30rpx;
		/* height: 700rpx; */
		background: #FFFFFF;
		border-radius: 18rpx;

		.itemtiit {
			font-size: 30rpx;
			font-family: PingFang SC;
			font-weight: bold;
			color: #333333;
		}

		.line {
			width: 100%;
			height: 1rpx;
			background: #E6E6E6;
			margin: 20rpx 0;
		}

		.tit {
			font-size: 26rpx;
			font-family: PingFang SC;
			font-weight: 500;
			color: #666666;
		}

		.state {
			font-size: 26rpx;
			font-family: PingFang SC;
			font-weight: bold;
			color: #51D0BA;
		}

		.tits {
			font-size: 26rpx;
			font-family: PingFang SC;
			font-weight: 500;
			color: #666666;
			margin: 20rpx 0;
		}

		.bth {
			width: 150rpx;
			height: 55rpx;
			background: #FFFFFF;
			border: 1px solid #51D0BA;
			border-radius: 28rpx;
			font-size: 26rpx;
			font-family: PingFang SC;
			font-weight: 500;
			color: #51D0BA;
			display: flex;
			align-items: center;
			justify-content: center;
		}

		.btn {
			width: 630rpx;
			height: 72rpx;
			background: #51D0BA;
			border-radius: 12rpx;
			font-size: 26rpx;
			font-family: PingFang SC;
			font-weight: 500;
			color: #FFFFFF;
			display: flex;
			align-items: center;
			justify-content: center;
		}
	}
</style>