<template>
	<view>
		<view class="content flex justify-center align-center">
			<view class="content-box">
				<view class="content-box-title">
					举报内容
				</view>
				<view class="content-box-txt">
					<u-input v-model="value" placeholder="请输入举报内容" type="textarea" :border="false" :height="300"
						:auto-height="false" :customStyle="customStyle	" />
				</view>
				<view class="content-box-title">
					上传图片
				</view>
				<view class="content-box-img flex flex-wrap align-center justify-between">
					<view class="content-box-img-add" style="border: none;" v-for="(item,index) in imgList"
						:key="index">
						<image :src="item" style="width: 100%;height: 100%;border-radius: 20rpx;" mode=""></image>
						<u-icon @click="closeImg(index)" name="close-circle" class="close" color="red"
							size="50"></u-icon>
					</view>
					<view @click="uploudImage()" v-if="imgList.length<9"
						class="content-box-img-add flex flex-wrap justify-center">
						<u-icon name="photo" color="#999999" size="50"></u-icon>
						<view class="content-box-img-add-txt">
							上传图片
						</view>
					</view>
					<view class="content-box-img-add" style="border: none;height: 0;">

					</view>
				</view>
				<view @click="submit" class="content-box-btn flex justify-center align-center">
					提交
				</view>
			</view>
		</view>
	</view>
</template>

<script>
	import config from '../../config.js'
	import {
		insertMessage
	} from '../../apis/my.js'
	export default {
		data() {
			return {
				value: '',
				imgList: [],
				state: '', //3服务 4店铺
				dataId: '', //服务id
				shopId: '', //店铺id
				byUserId: '',
				customStyle: {
					backgroundColor: '#f1f1f1',
					borderRadius: '20rpx',
					padding: '10rpx 20rpx'
				}
			}
		},
		onLoad(e) {
			if (e.state) {
				this.state = e.state
				this.byUserId = e.byUserId
				// if (this.state == 4) {
				// 	this.dataId = e.dataId
				// } else {
				// 	this.shopId = e.shopId
				// }
			} else {
				this.byUserId = e.byUserId
			}

		},
		methods: {
			//提交投诉
			submit() {
				if (!this.value) {
					uni.showToast({
						title: '请输入投诉内容',
						icon: 'none'
					})
					return
				}
				if (this.imgList.length == 0) {
					uni.showToast({
						title: '请上传图片',
						icon: 'none'
					})
					return
				}
				let data = {

				}
				if (this.state) { //服务/店铺举报
					data = {
						content: this.value,
						image: this.imgList.join(','),
						state: this.state,
						byUserId: this.byUserId
					}
					// if (this.state == 4) {
					// 	data.dataId = this.dataId
					// } else {
					// 	data.shopId = this.shopId
					// }
				} else { //用户举报
					data = {
						content: this.value,
						state: 7,
						image: this.imgList.join(','),
						byUserId: this.byUserId
					}
				}

				insertMessage(data).then(res => {
					if (res.code == 0) {
						uni.showToast({
							title: '提交成功'
						})
						setTimeout(() => {
							uni.navigateBack()
						}, 1000)
					}
				})
			},
			//上传图片
			uploudImage() {
				uni.chooseImage({
					count: 1, //默认9
					sizeType: ['original', 'compressed'], //可以指定是原图还是压缩图，默认二者都有
					sourceType: ['album', 'camera'], //从相册选择
					success: (res) => {
						this.$queue.showLoading("上传中...");
						uni.uploadFile({ // 上传接口
						url: 'https://clzf.xianmxkj.com/sqx_fast/alioss/upload', //真实的接口地址
							// url: config.BASE_URL + 'alioss/upload', //真实的接口地址
							filePath: res.tempFilePaths[0],
							name: 'file',
							success: (uploadFileRes) => {
								this.imgList.push(JSON.parse(uploadFileRes.data).data)
								uni.hideLoading();
							}
						});
					}
				});
			},
			//删除图片
			closeImg(index) {
				this.imgList.splice(index, 1)
			},
		}
	}
</script>

<style lang="scss">
	page {
		background-color: #ffffff;
	}

	.content {
		width: 100%;

		.content-box {
			width: 686rpx;
			height: 100%;
		}

		.content-box-title {
			font-weight: bold;
			font-size: 32rpx;
			margin-top: 20rpx;
		}

		.content-box-txt {
			margin-top: 20rpx;
		}

		.content-box-btn {
			width: 100%;
			height: 88rpx;
			background-color: #51D0BA;
			margin-top: 80rpx;
			border-radius: 10rpx;
			color: #ffffff;

		}

		.content-box-img {
			width: 100%;
			height: auto;
			margin-top: 20rpx;
		}

		.content-box-img-add {
			width: 210rpx;
			height: 210rpx;
			border: 2rpx dashed #999999;
			border-radius: 20rpx;
			align-content: center;
			margin-bottom: 25rpx;
			position: relative;

			.close {
				position: absolute;
				right: -10rpx;
				top: -10rpx;
			}

			.content-box-img-add-txt {
				width: 100%;
				text-align: center;
				margin-top: 10rpx;
			}

		}
	}
</style>