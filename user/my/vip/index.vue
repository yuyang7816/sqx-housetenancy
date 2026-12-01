<template>
	<view style="position: relative;">
		<!-- 	<view style="width: 100%;height:280upx;">
			<image src="../static/vip/bg.png" style="width:100%;height:100%;"></image>
		</view> -->
		<view class="margin-lr">
			<image src="../static/vip/vpbg.png" style="width: 100%;height: 294rpx;" v-if="isVip!=1"></image>
			<image src="../static/vip/vipbg.png" style="width: 100%;height: 294rpx;" v-else></image>
		</view>
		<view class="margin bg  radius">
			<view class="flex flex-wrap  padding-tb text-center">
				<view v-for="(item,index) in gridData" :key='index' style="width:33%;text-center" class="margin-tb-sm">
					<view style="width:90rpx;height:90rpx;margin: 0 auto;">
						<image :src="item.imageUrl" style="width:100%;height:100%;"></image>
					</view>
					<view class="margin-top-xs text-df" style="color: #F8D8B2;">{{item.name}}</view>
					<!-- <view style="color:#999999;font-size:22upx">{{item.describes}}</view> -->
				</view>
			</view>


		</view>

		<view class="taber">
			<view v-if="isVip!=1" class="btn" @click="show = true">{{money}}元开通</view>
			<view v-else class="btn" @click="show = true">{{vipEndTime.slice(0,10)}} 到期 {{money}}元续费</view>
			<!-- <view class="titd">购买即同意《VIP权益条款》和《自动续费服务规则》</view> -->
		</view>
		<!-- <view class="margin bg padding-bottom-xl radius" style="position: absolute;top: 75rpx;">
			<view class="flex flex-wrap padding text-center">
				<view v-for="(item,index) in gridData" :key='index' style="width:32%;" class="margin-tb-sm">
					<view style="width:60upx;height:60upx">
						<image :src="item.imageUrl" style="width:100%;height:100%;margin-left: 39px;"></image>
					</view>
					<view class="text-bold text-df">{{item.name}}</view>
					<view style="color:#999999;font-size:22upx">{{item.describes}}</view>
				</view>
			</view>
			<view class="flex padding justify-around flex-wrap">
				<view v-for="(item,index) in vipList" :key='index' class="box text-center"
					:class="count == index?'boxs':''" @click="binqie(index)">
					<view class="text-bold text-df margin-top-xl">{{item.vipName}}</view>
					<view class="text-df margin-top-xs"><text
							style="font-size:56upx;font-weighht:bold;">{{item.money}}</text>元</view>
		
				</view>
				<view style="height: 0;border: none;" class="box text-center">
		
				</view>
				<view style="height: 0;border:  none;" class="box text-center">
		
				</view>
			</view>
			<view v-if="isVip!=1" class="btn" @click="show = true">{{money}}元开通</view>
			<view v-else class="btn" @click="show = true">{{vipEndTime.slice(0,10)}} 到期 {{money}}元续费</view>
		</view> -->
		<u-popup v-model="show" mode="bottom" border-radius="14">
			<view class="payTitle">
				购买{{title}}
			</view>
			<view class="payTitle" style="margin-top: 20rpx;">
				￥:{{money}}
			</view>
			<view class="pay-select">
				<view class="pay-select-item flex align-center justify-between" v-for="(item,index) in payList"
					:key="index">
					<view class="pay-select-left flex align-center">
						<u-icon style="margin-right: 20rpx;" :name="item.icon" :color="item.color" size="80"></u-icon>
						{{item.name}}
					</view>
					<view class="pay-select-right">
						<radio-group name="openWay" style="margin-left: 45upx;" @tap='selectWay(item)'>
							<label class="tui-radio">
								<radio color="#ff6800" :checked="openWay === item.id ? true : false" />
							</label>
						</radio-group>
					</view>
				</view>
			</view>
			<view class="pay-sub" @click="pay()">
				<view class="pay-sub-box flex justify-center align-center">
					立即支付
				</view>
			</view>
		</u-popup>
	</view>
</template>

<script>
	import {
		userInfo
	} from '@/apis/login.js'
	import {
		getVipDetailsList,
		userBuyVip,
		selectBannerList
	} from '@/apis/my.js'
	export default {
		data() {
			return {
				title: '',
				openWay: 3,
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
				show: false,
				customStyle: {
					width: '250rpx',
					color: '#402321',
					background: "#DFC5A7",
					border: 0,
					fontWeight: '700'
				},
				gridData: [],
				// gridData: [{
				// 		title: '专属客服',
				// 		image: '../static/vip/kefu.png',
				// 		tit: '专属客服服务'
				// 	},
				// 	{
				// 		title: '专属标识',
				// 		image: '../static/vip/biaoshi.png',
				// 		tit: '尊贵会员标识'
				// 	},
				// 	{
				// 		title: '专属折扣',
				// 		image: '../static/vip/zhkou.png',
				// 		tit: '专属服务9.8折'
				// 	},
				// 	{
				// 		title: '发布秒审',
				// 		image: '../static/vip/shenhe.png',
				// 		tit: '专用快速审核通道'
				// 	},
				// 	{
				// 		title: '无限发布',
				// 		image: '../static/vip/fabu.png',
				// 		tit: '发布无上限'
				// 	},
				// 	{
				// 		title: '家政优惠',
				// 		image: '../static/vip/jiazheng.png',
				// 		tit: '专享私人管家服务'
				// 	}
				// ],
				vipList: [],
				money: 0,
				isVip: '',
				vipEndTime: '',
				count: 0,
				isPay: true,
			}
		},
		onLoad() {
			this.getVipList()
			this.getUserInfo()
			this.getBannerList()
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
		methods: {
			getBannerList() {
				let data = {
					page: 1,
					limit: 10,
					classify: 10,
					type: ''
				}
				selectBannerList(data).then(res => {
					if (res.code == 0) {
						let arr = []
						res.data.forEach(ret => {
							if (ret.state == 1) {
								arr.push(ret)
							}
						})
						this.gridData = arr
					}
				})
			},
			//获取用户信息
			getUserInfo() {
				let data = {
					userId: uni.getStorageSync('userId')
				}
				userInfo(data).then(res => {
					if (res.code == 0) {
						this.vipEndTime = res.data.vipEndTime
						this.isVip = res.data.isVip
					}
				})
			},
			//支付
			pay() {
				let that = this
				let id = ''
				that.vipList.map((item, index) => {
					if (index == that.count) {
						id = item.id
					}
				})
				uni.hideLoading({
					title: '支付中...',
					icon: 'none'
				})
				that.show = false
				let data = {
					id: id,
					classify: that.openWay,
					type: that.openWay,
				}
				userBuyVip(data).then(res => {
					if (res.code == 0) {
						console.log(res, '++++++')
						// #ifdef APP
						if (that.openWay == 1) { //微信app
							that.setPayment('wxpay', JSON.stringify(res.data));
						} else if (that.openWay == 4) { //支付宝app
							that.setPayment('alipay', res.data);
						}
						// #endif
						// #ifdef H5
						if (that.openWay == 2) { //微信公众号
							console.log(that.openWay, '1111111111111111')
							that.callPay(res.data);
						} else if (that.openWay == 5) { //支付宝h5
							const div = document.createElement('div')
							div.innerHTML = res.data //此处form就是后台返回接收到的数据
							document.body.appendChild(div)
							document.forms[0].submit()
						}
						// #endif
						// #ifdef MP-WEIXIN
						if (that.openWay == 3) { //微信小程序
							uni.requestPayment({
								provider: 'wxpay',
								timeStamp: res.data.timestamp,
								nonceStr: res.data.noncestr,
								package: res.data.package,
								signType: res.data.signType,
								paySign: res.data.sign,
								success: function(redd) {
									uni.hideLoading();
									uni.showToast({
										title: '支付成功'
									})
									that.getUserInfo()
								},
								fail: function(err) {
									uni.hideLoading();
									that.$queue.showToast(
										'支付失败');
								}
							});
						}
						// #endif
					} else {
						uni.showToast({
							title: res.msg,
							icon: 'none'
						})
					}
				})
			},
			selectWay(item) {
				this.openWay = item.id
			},
			//tab切换
			binqie(index) {
				this.count = index
				this.money = this.vipList[index].money
				this.title = this.vipList[index].vipName
			},
			//获取VIP列表
			getVipList() {
				getVipDetailsList().then(res => {
					if (res.code == 0) {
						this.vipList = res.data.records
						this.money = this.vipList[0].money
						this.title = this.vipList[0].vipName
					} else {
						this.vipList = []
					}
				})
			},
			isCheckPay(code, name, order) {
				if (code == 0) {
					console.log('999999999999')
					this.setPayment(name, order);
				} else {
					uni.hideLoading();
					uni.showToast({
						title: '支付信息有误'
					});
				}
			},
			setPayment(name, order) {
				let that = this
				uni.requestPayment({
					provider: name,
					orderInfo: order, //微信、支付宝订单数据
					success: function(res) {
						uni.hideLoading();
						uni.showToast({
							title: '支付成功'
						})
						that.getUserInfo()
					},
					fail: function(err) {
						uni.hideLoading();
					},
					complete() {
						uni.hideLoading();
					}
				});
			},
			callPay: function(response) {
				if (typeof WeixinJSBridge === "undefined") {
					if (document.addEventListener) {
						document.addEventListener('WeixinJSBridgeReady', this.onBridgeReady(response), false);
					} else if (document.attachEvent) {
						document.attachEvent('WeixinJSBridgeReady', this.onBridgeReady(response));
						document.attachEvent('onWeixinJSBridgeReady', this.onBridgeReady(response));
					}
				} else {
					this.onBridgeReady(response);
				}
			},
			onBridgeReady: function(response) {
				let that = this;
				if (!response.package) {
					return;
				}
				console.log("response)))):" + JSON.stringify(response))
				WeixinJSBridge.invoke(
					'getBrandWCPayRequest', {
						"appId": response.appid, //公众号名称，由商户传入
						"timeStamp": response.timestamp, //时间戳，自1970年以来的秒数
						"nonceStr": response.noncestr, //随机串
						"package": response.package,
						"signType": response.signType, //微信签名方式：
						"paySign": response.sign //微信签名
					},
					function(res) {
						if (res.err_msg === "get_brand_wcpay_request:ok") {
							// 使用以上方式判断前端返回,微信团队郑重提示：
							//res.err_msg将在用户支付成功后返回ok，但并不保证它绝对可靠。
							uni.hideLoading();
							uni.showToast({
								title: '支付成功'
							})
							that.getUserInfo()
						} else {
							uni.hideLoading();
						}
						WeixinJSBridge.log(response.err_msg);
					}
				);
			},
		},

	}
</script>

<style>
	page {
		background: linear-gradient(0deg, #181818 0%, #212329 100%);
		/* background: #f7f4f2; */
	}

	.payTitle {
		width: 100%;
		margin-top: 30rpx;
		text-align: center;
		font-weight: bold;
	}

	.pay-select {
		padding: 0 20rpx;
	}

	.pay-select-item {
		margin-top: 20rpx;
	}

	.pay-sub {
		width: 100%;
		height: 80rpx;
		padding: 0 20rpx;
		margin: 40rpx 0;
	}

	.pay-sub-box {
		width: 100%;
		height: 80rpx;
		background: linear-gradient(0deg, #181818 0%, #212329 100%);
		color: #ffffff;
		border-radius: 14rpx;
	}

	.bg {
		background: #3B3B3D;
	}

	.box {
		width: 202upx;
		height: 240upx;
		/* background: #fff7f2; */
		border: 4upx solid #E6E6E6;
		border-radius: 8upx;
		margin-bottom: 10rpx;
	}

	.boxs {
		width: 202upx;
		height: 240upx;
		background: #fff7f2;
		border: 4upx solid #ff6800;
		border-radius: 8upx;

	}

	.btn {
		width: 638upx;
		height: 88upx;
		background: linear-gradient(90deg, #F1D7BE 0%, #E3B895 100%);
		border-radius: 44rpx;
		margin: 0 auto;
		font-size: 30rpx;
		font-family: PingFang SC;
		font-weight: bold;
		color: #78521E;
		text-align: center;
		line-height: 88rpx;
		letter-spacing: 3rpx;
	}

	.active {
		border: 1px solid #cab49c !important;
		border-radius: ;
		background: black !important;
	}

	.taber {
		position: fixed;
		bottom: 30rpx;
		left: 0;
		right: 0;
		z-index: 99;
	}

	.titd {
		font-size: 24rpx;
		font-family: PingFang SC;
		font-weight: 500;
		color: #FFF9F0;
		text-align: center;
		margin-top: 10rpx;
	}
</style>