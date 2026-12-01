<template>
	<view class="" v-if="isShow">

		<view class="" v-if="!isVip" style="padding-bottom: 200rpx;">
			<view class="vipbox" v-if="XCXIsSelect=='是'">
				<view class="vipbox_Item" :class="index==vipIndex?'vipbox_ItemAct':''" v-for="(item,index) in viplist"
					@click="clickVip(index)" :key="index">
					<view class="vipbox_ItemTitle">{{item.vipName}}</view>
					<view class="vipbox_ItemPrice">￥<text>{{item.money}}</text></view>
					<view class="vipbox_ItemTit">提供{{item.peopleNum}}位联系人</view>
					<view class="vipbox_ItemLabel" v-if="item.giveMonth">送{{item.giveMonth}}个月</view>
				</view>
			</view>

			<view class="plbox">
				<image src="/static/images/zf/plimg.png"></image>
			</view>

			<view class="pjbox ">
				<view class="pjboxImage">
					<image src="/static/images/zf/biImg.png"></image>
					<view class="pjbox_Head">
						<u-icon name="star-fill" color="#FFFFFF" size="28"></u-icon>
						<text>您关心的问题</text>
					</view>
				</view>

				<view v-for="(item,index) in Replylist" :key="index">
					<view class="pjbox_wt">
						<view class="pjbox_wtIndex">Q{{index+1}}</view>
						<view class="pjbox_wtTit">{{item.title}}</view>
					</view>
					<view class="pjbox_Da">{{item.content}}</view>
				</view>

			</view>

			<view class="taber" v-if="XCXIsSelect=='是'">
				<view class="btn" @click="ruzhu">立即入驻</view>
			</view>

			<u-popup v-model="showHome" mode="center" border-radius="24" :closeable="true"
				close-icon="close-circle-fill" close-icon-size="48">
				<view class="popupbox">
					<view class="popupbox_title">房东资料填写</view>

					<view class="popupbox_info">
						<view class="popupbox_infoTit">姓名</view>
						<view class="popupbox_infoInput">
							<u-input v-model="zfUserName" placeholder="请输入姓名" />
						</view>

						<view class="popupbox_infoTit">微信号</view>
						<view class="popupbox_infoInput">
							<u-input v-model="zfWxCode" placeholder="请输入微信号" />
						</view>

						<view class="popupbox_infoTit">手机号</view>
						<view class="popupbox_infoInput">
							<u-input v-model="zfPhone" placeholder="请输入手机号" />
						</view>
						<view class="popupbox_infoTit">验证码</view>
						<view class="popupbox_infoInput">
							<u-input v-model="msgCode" placeholder="请输入验证码" />
							<text class="yzm" @click="sendMsg">{{sendTime}}</text>
						</view>

						<view class="popupbox_infoTit">房源描述</view>
						<view class="popupbox_infoText">
							<u-input v-model="zfDescribe" type="textarea" :border="false" height="300"
								:auto-height="true" placeholder-style="color:#666666;"
								placeholder="遵守房源描述规范，杜绝房源下架风险  比如房源位置 房 源周边设施 房子内部设施，使用规范等。" maxlength="-1"
								:clearable="false" />
						</view>
					</view>

					<view class="popupbox_btn" @click="submit()">立即支付</view>
				</view>
			</u-popup>

			<u-popup v-model="PayShow" mode="bottom" border-radius="24" :closeable="true" close-icon="close-circle-fill"
				close-icon-size="48">
				<view class="payPopup">
					<view class="payTitle">购买{{vipName}}会员</view>
					<view class="payPrice"><text>￥</text>{{vipmoney}}</view>
					<view class="pay-select" v-for="(item,index) in payList" :key="index">
						<view class="pay-select-left">
							<image :src="item.image"></image>
							<text>{{item.name}}</text>
						</view>
						<radio-group name="openWay" @tap='selectWay(item)'>
							<label class="tui-radio">
								<radio color="#51D0BA" :checked="openWay === item.id ? true : false" />
							</label>
						</radio-group>
					</view>
					<view class="pay-sub" @click="pay()">立即支付</view>
				</view>
			</u-popup>
		</view>
		<view v-else>
			<view class="bgColor">
				<view class="info">
					<image :src="avatar?avatar:'/static/logo.png'" mode="widthFix"></image>
					<view class="info_left">
						<view class="info_title">{{userName}}</view>
						<view class="info_tit" v-if="vipEndTime">会员到期时间：{{vipEndTime}}</view>
					</view>
				</view>



				<view class="infobox">
					<view class="infoboxItem">
						<view class="infoboxItem_num">{{allCount?allCount:'0'}}</view>
						<view class="infoboxItem_tit">累计发布</view>
					</view>
					<view class="infoboxItem">
						<view class="infoboxItem_num">{{upCount?upCount:'0'}}</view>
						<view class="infoboxItem_tit">累计上架</view>
					</view>
					<view class="infoboxItem">
						<view class="infoboxItem_num">{{zuCount?zuCount:'0'}}</view>
						<view class="infoboxItem_tit">累计租赁</view>
					</view>
					<view class="infoboxItem">
						<view class="infoboxItem_num">{{browseCount?browseCount:'0'}}</view>
						<view class="infoboxItem_tit">总浏览量</view>
					</view>

				</view>
			</view>
			<view class="orderbox">
				<view class="orderbox_tit">我的发布</view>
				<view class="flex align-center justify-between padding-bottom">
					<view class="orderboxItem" @click="goNav('/my/publish/index?index=1')">
						<image src="/static/images/zf/dsj.png"></image>
						<view class="orderboxItem_tit">待上架</view>
						<view v-if="waitExamine" class="orderboxItem_badge">
							<u-badge type="error" :count="waitExamine"></u-badge>
						</view>
					</view>
					<view class="orderboxItem" @click="goNav('/my/publish/index?index=2')">
						<image src="/static/images/zf/xsz.png"></image>
						<view class="orderboxItem_tit">显示中</view>
						<view v-if="upCount" class="orderboxItem_badge">
							<u-badge type="error" :count="upCount"></u-badge>
						</view>
					</view>
					<view class="orderboxItem" @click="goNav('/my/publish/index?index=2')">
						<image src="/static/images/zf/yxj.png"></image>
						<view class="orderboxItem_tit">已下架</view>
						<view v-if="accumulate" class="orderboxItem_badge">
							<u-badge type="error" :count="accumulate"></u-badge>
						</view>
					</view>
				</view>
			</view>
			<view class="taber">
				<view class="btn" @click="goFbu">发布租房</view>
			</view>
		</view>
	</view>
</template>

<script>
	import {
		typeList
	} from '@/apis/pages.js'
	export default {
		data() {
			return {
				viplist: [],
				vipIndex: 0,
				vipid: '',
				vipName: '',
				vipmoney: '',
				isVip: false,
				vipEndTime: '',
				Replylist: [],


				showHome: false,
				zfUserName: '',
				zfDescribe: '',
				zfPhone: '',
				zfWxCode: '',
				msgCode: '',
				sendTime: '获取验证码',
				count: 60,
				PayShow: false,
				payList: [],
				openWay: 3,

				userId: '',
				userName: '',
				avatar: '',
				allCount: '', //累计发布
				upCount: '', //累计上架
				zuCount: '', //累计租赁
				waitExamine: '', //  待上架
				upCount: '', // 显示中
				accumulate: '', // 已下架
				browseCount: '',
				XCXIsSelect: '否',
				arr: [],
				showModal: true,
				isShow: false

			}
		},
		onLoad() {
			this.XCXIsSelect = uni.getStorageSync('XCXIsSelect')
			if (this.isVip) {
				uni.setNavigationBarTitle({
					title: '房屋管理'
				})
			} else {
				uni.setNavigationBarTitle({
					title: '发布租房'
				})
			}
			// #ifdef APP
			this.payList = [{
					name: '微信',
					image: '../../static/images/icon_weixin.png',
					id: 1
				},
				{
					name: '支付宝',
					image: '../../static/images/zhifubao.png',
					id: 4
				}
			]
			this.openWay = 1
			// #endif
			// #ifdef MP-WEIXIN
			this.payList = [{
				name: '微信',
				image: '../../static/images/icon_weixin.png',
				id: 3
			}]
			this.openWay = 3
			// #endif
			// #ifdef H5
			let ua = navigator.userAgent.toLowerCase();
			if (ua.indexOf('micromessenger') !== -1) {
				this.payList = [{
						name: '微信',
						image: '../../static/images/icon_weixin.png',
						id: 2
					},
					{
						name: '支付宝',
						image: '../../static/images/zhifubao.png',
						id: 5
					}
				]
				this.openWay = 2
			} else {
				this.payList = [{
					name: '支付宝',
					image: '../../static/images/zhifubao.png',
					id: 5
				}]
				this.openWay = 5
			}

			// #endif

		},
		onShow() {
			this.userId = uni.getStorageSync('userId');
			if (this.userId) {
				uni.showLoading({
					title: '加载中...'
				})
				this.getUserInfo(); //获取用户信息

				// #ifdef MP-WEIXIN
				//订阅
				typeList('294').then(res => {
					if (res.code == 0) {
						if (res.data && res.data.value) {
							this.arr.push(res.data.value)
						}
					}
				})
				typeList('292').then(res => {
					if (res.code == 0) {
						if (res.data && res.data.value) {
							this.arr.push(res.data.value)
						}
					}
				})
				if (this.showModal) {
					this.openMsg()
				}
				// #endif
			} else {
				this.isVip = false
				this.isShow = true
				this.getVipType(); //获取会员类型
				this.getReply(); //问题
			}

		},
		methods: {
			// 获取发布角标
			getZfBadge() {
				this.$Request.get('/app/zfRoomType/getStatistics').then(res => {
					if (res.code == 0) {
						this.waitExamine = res.data.waitExamine
						this.upCount = res.data.upCount
						this.accumulate = res.data.accumulate
					}
				})
			},
			// 获取发布信息
			getZfInfo() {
				this.$Request.get('/app/zfRoomType/getZfInfo').then(res => {
					if (res.code == 0) {
						this.allCount = res.data.allCount
						this.upCount = res.data.upCount
						this.zuCount = res.data.zuCount
						this.browseCount = res.data.browseCount

					}
				})
			},
			goNav(url) {
				if (!uni.getStorageSync('token')) {
					this.login();
					return
				}
				// #ifdef MP-WEIXIN
				if (uni.getStorageSync('sendMsg')) {
					console.log('授权+1')
					wx.requestSubscribeMessage({
						tmplIds: this.arr,
						success(re) {
							console.log(JSON.stringify(re), 111111111111)
							var datas = JSON.stringify(re);
							if (datas.indexOf("accept") != -1) {
								console.log(re)
							}
						},
						fail: (res) => {
							console.log(res)
						}
					})
				}
				// #endif
				uni.navigateTo({
					url
				})
			},
			// 发布房源
			goFbu() {
				if (!uni.getStorageSync('token')) {
					this.login();
					return
				}
				// #ifdef MP-WEIXIN
				if (uni.getStorageSync('sendMsg')) {
					console.log('授权+1')
					wx.requestSubscribeMessage({
						tmplIds: this.arr,
						success(re) {
							console.log(JSON.stringify(re), 111111111111)
							var datas = JSON.stringify(re);
							if (datas.indexOf("accept") != -1) {
								console.log(re)
							}
						},
						fail: (res) => {
							console.log(res)
						}
					})
				}
				// #endif
				uni.navigateTo({
					url: '/my/publish/Housing'
				})
			},
			//获取用户信息
			getUserInfo() {
				let data = {
					userId: this.userId
				}
				this.$Request.get('/app/user/selectUserById', data).then(res => {
					if (res.code == 0) {
						this.vipEndTime = res.data.vipEndTime
						this.userName = res.data.userName
						this.avatar = res.data.avatar
						// this.zfUserName = res.data.zfUserName
						// this.zfPhone = res.data.zfPhone
						if (res.data.isVip == 0) {
							this.isVip = false
							this.getVipType(); //获取会员类型
							this.getReply(); //问题
						} else {
							this.isVip = true
							this.getZfInfo(); // 获取发布信息
							this.getZfBadge(); //获取我的发布角标
						}
						this.isShow = true
					} else if (res.code == 401) {
						uni.clearStorageSync();
					}
					uni.hideLoading()
				})
			},
			// 会员选择
			clickVip(index) {
				if (!uni.getStorageSync('token')) {
					this.login();
					return
				}
				// #ifdef MP-WEIXIN
				if (uni.getStorageSync('sendMsg')) {
					console.log('授权+1')
					wx.requestSubscribeMessage({
						tmplIds: this.arr,
						success(re) {
							console.log(JSON.stringify(re), 111111111111)
							var datas = JSON.stringify(re);
							if (datas.indexOf("accept") != -1) {
								console.log(re)
							}
						},
						fail: (res) => {
							console.log(res)
						}
					})
				}
				// #endif
				this.vipIndex = index
				this.vipid = this.viplist[index].id
				this.vipName = this.viplist[index].vipName
				this.vipmoney = this.viplist[index].money

			},
			// 获取会员类型
			getVipType() {
				this.$Request.get('/app/vipDetails/getVipDetailsList').then(res => {
					if (res.code == 0) {
						this.viplist = res.data.records
						if (this.viplist.length != 0) {
							this.vipid = this.viplist[0].id
							this.vipName = this.viplist[0].vipName
							this.vipmoney = this.viplist[0].money
						}
					}
				})
			},
			// 获取问题
			getReply() {
				this.$Request.get('/app/message/selectMessageByType?state=10').then(res => {
					if (res.code == 0) {
						this.Replylist = res.data.records
					}
				})
			},
			// 入驻
			ruzhu() {
				if (!uni.getStorageSync('token')) {
					this.login();
					return
				}
				// #ifdef MP-WEIXIN
				if (uni.getStorageSync('sendMsg')) {
					console.log('授权+1')
					wx.requestSubscribeMessage({
						tmplIds: this.arr,
						success(re) {
							console.log(JSON.stringify(re), 111111111111)
							var datas = JSON.stringify(re);
							if (datas.indexOf("accept") != -1) {
								console.log(re)
							}
						},
						fail: (res) => {
							console.log(res)
						}
					})
				}
				// #endif

				if (this.zfUserName && this.zfPhone) {
					this.pay()
				} else {
					this.showHome = true
				}
			},
			countDown() {
				const {
					count
				} = this;
				if (count === 1) {
					this.count = 60;
					this.sendTime = '获取验证码'
				} else {
					this.count = count - 1;
					this.sendTime = count - 1 + '秒后重新获取';
					setTimeout(this.countDown.bind(this), 1000);
				}
			},
			sendMsg() {

				const {
					zfPhone
				} = this;
				if (!zfPhone) {
					this.$queue.showToast("请输入手机号");
				} else if (zfPhone.length !== 11) {
					this.$queue.showToast("请输入正确的手机号");
				} else {
					this.$queue.showLoading("正在发送验证码...");
					this.$Request.getT('/app/Login/sendMsg/' + zfPhone + '/bind').then(res => {
						if (res.code === 0) {
							this.$queue.showToast('验证码发送成功请注意查收');
							this.countDown();
							uni.hideLoading();
						} else {
							uni.hideLoading();
							uni.showModal({
								showCancel: false,
								title: '短信发送失败',
								content: res.msg ? res.msg : '请一分钟后再获取验证码'
							});
						}
					})
				}
			},
			login() {
				uni.navigateTo({
					url: '/pages/public/login'
				})
			},
			submit() {
				// #ifdef MP-WEIXIN
				if (uni.getStorageSync('sendMsg')) {
					console.log('授权+1')
					wx.requestSubscribeMessage({
						tmplIds: this.arr,
						success(re) {
							console.log(JSON.stringify(re), 111111111111)
							var datas = JSON.stringify(re);
							if (datas.indexOf("accept") != -1) {
								console.log(re)
							}
						},
						fail: (res) => {
							console.log(res)
						}
					})
				}
				// #endif
				if (!this.zfUserName) {
					uni.showToast({
						title: '请输入姓名',
						icon: 'none'
					})
					return
				}
				if (!this.zfWxCode) {
					uni.showToast({
						title: '请输入微信号',
						icon: 'none'
					})
					return
				}
				if (!this.zfPhone) {
					uni.showToast({
						title: '请输入手机号',
						icon: 'none'
					})
					return
				}
				if (!this.msgCode) {
					uni.showToast({
						title: '请输入验证码',
						icon: 'none'
					})
					return
				}
				if (!this.zfDescribe) {
					uni.showToast({
						title: '请输入房源描述',
						icon: 'none'
					})
					return
				}

				let data = {
					zfUserName: this.zfUserName,
					zfPhone: this.zfPhone,
					msg: this.msgCode,
					zfWxCode: this.zfWxCode,
					zfDescribe: this.zfDescribe
				}
				this.$Request.postT('/app/user/insertUserZfDetails', data).then(res => {
					if (res.code == 0) {
						this.showHome = false
						this.PayShow = true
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
			pay() {
				uni.showLoading({
					title: '支付中...'
				})

				let data = {
					id: this.vipid,
					classify: this.openWay,
				}

				this.$Request.postT('/app/vipDetails/userBuyVip', data).then(res => {
					if (res.code == 0) {
						this.zfUserName = '';
						this.zfPhone = '';
						this.msgCode = '';
						this.zfDescribe = '';
						this.zfWxCode = '';


						let that = this
						// #ifdef APP
						if (that.openWay == 1) { //微信app
							that.setPayment('wxpay', JSON.stringify(res.data));
						} else if (that.openWay == 4) { //支付宝app
							that.setPayment('alipay', res.data);
						}
						// #endif
						// #ifdef H5
						if (that.openWay == 2) { //微信公众号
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
									that.$queue.showToast('支付失败');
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
			isCheckPay(code, name, order) {
				if (code == 0) {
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
			// 开启订阅消息
			openMsg() {
				var that = this
				uni.getSetting({
					withSubscriptions: true, //是否获取用户订阅消息的订阅状态，默认false不返回
					success(ret) {
						if (ret.subscriptionsSetting.itemSettings) {
							uni.setStorageSync('sendMsg', true)
							uni.openSetting({ // 打开设置页 
								success(rea) {
									console.log(rea.authSetting)
								}
							});
						} else { // 用户没有点击“总是保持以上，不再询问”则每次都会调起订阅消息
							uni.setStorageSync('sendMsg', false)
							uni.showModal({
								title: '提示',
								content: '为了更好的体验,请绑定消息推送',
								confirmText: '确定',
								cancelText: '取消',
								success: function(res) {
									if (res.confirm) {
										wx.requestSubscribeMessage({
											tmplIds: that.arr,
											success(re) {
												var datas = JSON.stringify(re);
												if (datas.indexOf("accept") != -1) {
													console.log(re)
												}
											},
											fail: (res) => {
												console.log(res)
											}
										})
										console.log('确认')
										that.showModal = false
									} else if (res.cancel) {
										console.log('取消')
										that.showModal = true
									}
								}
							})
						}
					}
				})
			}
		}
	}
</script>

<style lang="scss">
	page {
		background: #F7F7F7;
	}

	.vipbox {
		display: flex;
		flex-wrap: wrap;
		justify-content: space-between;
		margin: 30rpx;

		.vipbox_Item {
			width: 219rpx;
			height: 260rpx;
			background: #FFFFFF;
			border-radius: 24rpx;
			display: flex;
			flex-direction: column;
			justify-content: space-between;
			align-items: center;
			padding: 45rpx 10rpx 30rpx;
			color: #26272F;
			position: relative;
		}

		.vipbox_ItemLabel {
			background: linear-gradient(60deg, #E7BD78, #EDD1A1);
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 24rpx;
			color: #755426;
			padding: 4rpx 20rpx;
			border-radius: 24rpx 0 24rpx 0;
			position: absolute;
			top: 0;
			left: 0;
		}

		.vipbox_ItemAct {
			background: linear-gradient(-32deg, #EFC69A 0%, #FCDEAC 53%, #FFE8C9 100%);
			border-radius: 24rpx;
			border: 1px solid #EFC69A;
			color: #84512A;
			// border-image: linear-gradient(0deg, #DDB97A, #DCB57C) 10 10;
		}

		.vipbox_ItemTitle {
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 32rpx;
		}

		.vipbox_ItemPrice {
			font-family: Source Han Sans CN;
			font-weight: 400;
			font-size: 30rpx;

			text {
				font-size: 64rpx;
				font-weight: 800;
			}
		}

		.vipbox_ItemTit {
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 24rpx;
		}
	}

	.plbox {
		margin: 0 30rpx;

		image {
			width: 692rpx;
			height: 838rpx;
		}
	}

	// 问题样式
	.pjbox {
		background: #FFFFFF;
		border-radius: 24rpx;
		margin: 20rpx 30rpx;
		padding-bottom: 50rpx;

		.pjboxImage {
			position: relative;

			image {
				width: 467rpx;
				height: 90rpx;
			}

			.pjbox_Head {
				height: 70rpx;
				display: inline-flex;
				align-items: center;
				position: absolute;
				top: 0;
				left: 30rpx;


				text {
					font-size: 34rpx;
					font-weight: bold;
					color: #FFFFFF;
					margin-left: 15rpx;
				}
			}
		}

		.pjbox_wt {
			background: #F7F7F7;
			display: inline-flex;
			margin: 40rpx 30rpx;
			border-radius: 0 24rpx 24rpx 0;
			padding: 0 30rpx 0 0;

			.pjbox_wtIndex {
				background: #1EBCBD;
				color: #FFFFFF;
				border-radius: 12rpx 12rpx 12rpx 0;
				padding: 6rpx 20rpx 6rpx 10rpx;
				margin-right: 10rpx;
			}

			.pjbox_wtTit {
				color: #005b44;
				font-weight: bold;
			}
		}

		.pjbox_Da {
			margin: 0 30rpx;
			font-size: 30rpx;
			font-weight: 600;
		}
	}

	.taber {
		position: fixed;
		bottom: 90rpx;
		left: 0;
		right: 0;
		z-index: 99;
		background: #F7F7F7;

		.btn {
			height: 100rpx;
			background: #51D0BA;
			border-radius: 50rpx;
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 32rpx;
			color: #FFFFFF;
			display: flex;
			align-items: center;
			justify-content: center;
			margin: 30rpx;

		}
	}

	.popupbox {
		width: 612rpx;
		background: #FFFFFF;
		border-radius: 24rpx;
		padding: 40rpx;

		.popupbox_title {
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 32rpx;
			color: #202020;
			text-align: center;

		}

		.popupbox_info {
			margin-top: 30rpx;

			.popupbox_infoTit {
				font-family: PingFang SC;
				font-weight: bold;
				font-size: 28rpx;
				color: #333333;
			}

			.popupbox_infoText {
				background: #F2F2F2;
				border-radius: 8rpx;
				padding: 0 30rpx;
				margin: 20rpx 0;
			}

			.popupbox_infoInput {
				display: flex;
				align-items: center;
				justify-content: space-between;
				height: 80rpx;
				background: #F2F2F2;
				border-radius: 8rpx;
				padding: 0 30rpx;
				margin: 20rpx 0;

				.yzm {
					font-family: PingFang SC;
					font-weight: bold;
					font-size: 24rpx;
					color: #51D0BA;
				}
			}
		}

		.popupbox_btn {
			width: 100%;
			height: 90rpx;
			background: #51D0BA;
			border-radius: 45rpx;
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 32rpx;
			color: #FFFFFF;
			display: flex;
			align-items: center;
			justify-content: center;
			margin-top: 50rpx;
		}
	}

	.bgColor {
		background: linear-gradient(to bottom, #51D0BA 30%, #F5F5F5 100%);
		padding: 30rpx 30rpx 0;
	}

	.info {
		display: flex;
		align-items: center;

		image {
			width: 100rpx;
			height: 100rpx;
			border-radius: 55rpx;
		}

		.info_left {
			margin-left: 20rpx;
			color: #FFFFFF;

			.info_tit {
				font-size: 26rpx;
			}

			.info_title {
				font-family: PingFang SC;
				font-weight: bold;
				font-size: 30rpx;


			}
		}
	}

	.infobox {
		background: #FFFFFF;
		border-radius: 24rpx;
		display: flex;
		align-items: center;
		justify-content: space-between;
		padding: 30rpx 40rpx;
		margin: 20rpx 0;

		.infoboxItem {
			text-align: center;


			.infoboxItem_num {
				font-family: PingFang SC;
				font-weight: 800;
				font-size: 38rpx;
				color: #000000;
			}

			.infoboxItem_tit {
				font-family: PingFang SC;
				font-weight: 500;
				font-size: 24rpx;
				color: #000000;
			}
		}
	}

	.orderbox {
		background: #FFFFFF;
		border-radius: 24rpx;
		margin: 0 30rpx;

		.orderbox_tit {
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 28rpx;
			color: #333333;
			padding: 30rpx;
		}

		.orderboxItem {
			text-align: center;
			padding: 0 30rpx;
			position: relative;

			image {
				width: 51rpx;
				height: 51rpx;
			}

			.orderboxItem_tit {
				font-family: PingFang SC;
				font-weight: 500;
				font-size: 24rpx;
				color: #000000;
			}

			.orderboxItem_badge {
				position: absolute;
				top: -30rpx;
				right: 0rpx;
			}
		}
	}

	.payPopup {
		padding: 30rpx;

		.payTitle {
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 32rpx;
			color: #333333;
			text-align: center;
		}

		.payPrice {
			text-align: center;
			font-size: 34rpx;
			font-weight: 600;
			margin-top: 20rpx;

			text {
				font-size: 28rpx;
				font-weight: 400;
			}
		}

		.pay-select {
			display: flex;
			align-items: center;
			justify-content: space-between;
			padding-bottom: 30rpx;

			.pay-select-left {
				display: flex;
				align-items: center;

				image {
					width: 50rpx;
					height: 50rpx;
				}

				text {
					font-family: PingFang SC;
					font-weight: bold;
					font-size: 32rpx;
					color: #26272F;
					margin-left: 10rpx;
				}
			}

		}

		.pay-sub {
			width: 686rpx;
			height: 90rpx;
			background: #51D0BA;
			border-radius: 50rpx;
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 30rpx;
			color: #FFFFFF;
			display: flex;
			align-items: center;
			justify-content: center;
			margin-top: 30rpx;
		}
	}
</style>