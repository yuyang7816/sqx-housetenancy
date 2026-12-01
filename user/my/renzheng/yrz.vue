<template>
	<view>
		<view class="bgtop"></view>
		<view class="renzhnegbix">
			<view class="icon_yuan">
				<u-icon name="checkbox-mark" color="#FFFFFF" size="60"></u-icon>
			</view>
			<view class="renzii" v-if="form.status==0">提交成功</view>
			<view class="retit" v-if="form.status==0">认证信息已提交，等待审核</view>
			<view class="btn" @click="goback" v-if="form.status==0">返回</view>
			
			<view class="renzii" v-if="form.status==1">认证成功</view>
			<view class="retit" v-if="form.status==1">恭喜你，完成了身份认证</view>
			<view class="btn" @click="gofabu" v-if="form.status==1">去发布</view>
		</view>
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
				form: {
					status: 2, //0待审核 1已通过 2未通过
				}
			}
		},
		onLoad() {
			this.getQueryInsert()
		},
		onShow() {

		},
		methods: {
			goback(){
				uni.switchTab({
					url:'/pages/my/index'
				})
			},
			//获取用户认证信息查询
			getQueryInsert() {
				queryInsert().then(res => {
					if (res.code == 0 && res.data) {
						this.form = res.data

					}
				})
			},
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
			width: 106rpx;
			height: 106rpx;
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
			margin-top: 50rpx;
		}

		.retit {
			font-size: 26rpx;
			font-family: PingFang SC;
			font-weight: 500;
			color: #999999;
			margin-top: 27rpx;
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
</style>