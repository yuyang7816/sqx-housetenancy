<template>
	<view style="padding-bottom: 200rpx;">
		<view class="bgColor">
			<view class="infobox">
				<view class="infobox_head">
					<image :src="info.avatar?info.avatar:'/static/logo.png'" mode="aspectFill"></image>
					<view class="infobox_headCot">
						<view class="infobox_headCot_Title">{{info.userName}}</view>
						<view class="infobox_headCot_Tit">平台认证，让您租房更安心</view>
					</view>
				</view>
				<!-- #ifdef MP-WEIXIN -->
				<image src="../static/shares.png" style="width:35rpx;height: 35rpx;" @click="onSaveImg"></image>
				<!-- #endif -->
				<!-- 	<view class="infobox_line"></view>
				<view class="infobox_add">小区地址：雁塔区科技二路中天花园8号楼2单元901</view>
				<view class="infobox_add padding-top-sm">周围设施：高新医院、雁塔第一、小学世纪金花商圈</view> -->
			</view>
		</view>

		<view class="fyinfo">
			<view class="fyinfo_title">房源描述</view>
			<view class="fyinfo_tit">{{info.zfDescribe}}</view>
		</view>

		<u-sticky :enable="enable">
			<view class="Screenbox " :style="isTrue?'background:#FFFFFF;':''">
				<view class="Screenbox_All" style="" @click="tabIndex(0)" :style="tabind==0?'color:#51D0BA;':''">全部
				</view>
				<u-dropdown ref="uDropdown" @open="open" @close="close" title-size="28" :iconIndex="3"
					selectIcon="grid-fill" menu-icon="arrow-down-fill" menu-icon-size="14" active-color="#51D0BA">
					<u-dropdown-item title="户型">
						<view class="slot-content  HouseType">
							<scroll-view scroll-y="true" style="height: 200rpx;">
								<view class="HouseType_box">
									<view class="hxbox" :class="hxIndex==index?'hxact':''"
										@click="changeTab(index,item)" v-for="(item,index) in hxlist" :key="index">
										<view v-if="item.minMoney&&item.maxMoney">
											<view v-if="item.minMoney==item.maxMoney">{{item.maxMoney}}室</view>
											<view v-else-if="item.maxMoney>item.minMoney">{{item.maxMoney}}室</view>
										</view>
										<view v-else-if="item.minMoney">{{item.minMoney}}室以下</view>
										<view v-else-if="item.maxMoney">{{item.maxMoney}}室以上</view>
									</view>
									<view class="hxbox" style="height: 0;border: none;margin: 0;"></view>
									<view class="hxbox" style="height: 0;border: none;margin: 0;"></view>
								</view>
							</scroll-view>
							<view style="width: 100%;height: 1rpx;background: #E6E6E6;margin-top:35rpx"></view>
							<view class="HouseType_bot">
								<view class="slotbts" @click="chongzhihuxing">重置</view>
								<view class="morbtn " style="margin:35rpx auto;" @click="Droproom">确定</view>
							</view>
						</view>
					</u-dropdown-item>

					<u-dropdown-item title="价格">
						<view class="slot-content priceCot">
							<scroll-view scroll-y="true" style="height: 400rpx;">
								<view v-for="(item,index) in pricelist" :key="index" @click="changelist(item,index)">
									<view class="priceCot_box" v-if="item.maxMoney=='不限'"
										:style="pricendex==index?'color:#51D0BA':'color:#333333'">
										{{item.maxMoney}}
									</view>
									<view class="priceCot_box" v-else
										:style="pricendex==index?'color:#51D0BA':'color:#333333'">
										{{item.minMoney}}-{{item.maxMoney}}元
									</view>
								</view>
							</scroll-view>

							<view class="pricebot">
								<view class="slotbts" @click="chongzhiprice">重置</view>
								<view class="morbtn" @click="DropPrice">确定</view>
							</view>
						</view>
					</u-dropdown-item>

					<u-dropdown-item title="区域">
						<view class="qybox">
							<view class="slot-qy ">
								<view class="slot-qyleft" style="">
									<view v-for="(item,index) in listqy" :key="index" class="slot-qyleftbox"
										:class="tabqyIndex==index?'actqy':''" @click="changeqy(index)">
										{{item.name}}
									</view>
								</view>
								<scroll-view scroll-y="true" style="height: 400rpx;width: 30%;">
									<view v-for="(item,index) in citylist" :key="index"
										:style="qyIndex==index?'color:#51D0BA':''" class=" padding-lr padding-tb-sm"
										@click="changecity(item.name,index)">
										{{item.name}}
									</view>
								</scroll-view>
								<scroll-view scroll-y="true" style="height: 400rpx;width: 60%;">
									<view v-for="(item,index) in childrenList" :key="index"
										:style="qychilderIndex==index?'color:#51D0BA':''"
										class="padding-lr padding-tb-sm" @click="changecitys(item.name,index)">
										{{item.name}}
									</view>
								</scroll-view>
							</view>
							<view class="slot-btnr">
								<view class="slotbts" @click="chongzhi">重置</view>
								<view class="morbtn" @click="closeDropdown">确定</view>
							</view>

						</view>
					</u-dropdown-item>
					<u-dropdown-item title="更多">
						<view class="slot_more ">
							<scroll-view scroll-y="true" style="height:700rpx;">
								<view class="slot_moreName">配置</view>
								<view class="slot_morebox">
									<view v-for="(item,index) in roomlist" :key="index" class="box"
										:class="item.checked?'actbox':''" @click="changeRoom(index)">
										{{item.value}}
									</view>
									<view class="box" style="height: 0;border: none;margin: 0;"></view>
								</view>

								<view class="slot_moreName">楼层</view>
								<scroll-view scroll-y="true" style="height: 400rpx;">
									<view class="slot_morebox">
										<view v-for="(item,index) in floorlist" :key="index" class="box"
											:class="item.checked?'actbox':''" @click="confirmfloor(index)">
											{{item.value}}楼
										</view>
										<view class="box" style="height: 0;border: none;margin: 0;"></view>
									</view>
								</scroll-view>


								<view class="slot_moreName padding-top">押金</view>
								<view class="slot_morebox">
									<view v-for="(item,index) in paytypelist" :key="index" class="box"
										:class="item.checked?'actbox':''" @click="confirmpaytype(index)">
										{{item.value}}
									</view>
									<view class="box" style="height: 0;border: none;margin: 0;"></view>
								</view>
								<view class="slot_moreName">亮点</view>
								<view class="slot_morebox">
									<view v-for="(item,index) in Highlightslist" :key="index" class="box"
										:class="item.checked?'actbox':''" @click="changeHighlights(index)">
										{{item.value}}
									</view>
									<view class="box" style="height: 0;border: none;margin: 0;"></view>
								</view>
							</scroll-view>

							<view class="slot-btnr">
								<view class="slotbts" @click="chongzhiMore">重置</view>
								<view class="morbtn" @click="DropMore">确定</view>
							</view>
						</view>
					</u-dropdown-item>


				</u-dropdown>
			</view>
		</u-sticky>

		<view class="flowListStyle ">
			<view class="flowListStyle-box">
				<view class="demo-warter" v-for="(item, index) in orderlist" :key="index"
					@click="goNav('/pages/index/classify/detail?typeId='+item.typeId)">
					<view class="demo-warterHead">
						<view class="demo-warterHead_Title">
							{{item.title}}·{{item.bedroomCount}}室{{item.livingRoomCount}}厅
						</view>
						<view class="demo-warterHead_Price"><text>{{item.money}}</text>元/月</view>
					</view>
					<view class="demo-warterInfo">
						<text>{{item.floor}}层</text>
						<view class="lins"></view>
						<text>总楼层{{item.maxFloor}}层</text>
						<view class="lins"></view>
						<text>{{item.roomArea}}m²</text>
					</view>
					<view class="demo-warterLable">
						<view class="label" v-for="(itelabel,indlabel) in item.commonFacilities" :key="indlabel">
							{{itelabel}}
						</view>
					</view>
					<view class="demo-warterImg">
						<image :src="Image" v-for="(Image,ind) in item.roomImg" :key="ind" mode="aspectFill"></image>
					</view>
				</view>

				<u-loadmore v-if="orderlist.length>0" :status="status" />
			</view>

		</view>
		<empty height="0" v-if="orderlist.length==0" />
		<view class="taber">
			<view class="btn" @click="myUserId?showMsg = true:bindlogin()">联系房东</view>
		</view>

		<u-popup v-model="showMsg" mode="center" border-radius="24" :closeable="true" close-icon="close-circle-fill"
			close-icon-size="48">
			<view class="popupbox">
				<view class="popupbox_title">联系方式</view>

				<view class="popupbox_info">
					<text v-if="info.phone">手机号:{{encryptPhone(info.phone) }}</text>
					<view class="popupbox_infobtn" @click="callPhone(info.phone)">拨打</view>
				</view>
				<view class="popupbox_info">
					<text>微信号:{{info.zfWxCode}}</text>
					<view class="popupbox_infobtn" @click="copyClick(info.zfWxCode)">复制</view>
				</view>

				<view class="popupbox_btn" @click="showMsg = false">确定</view>
			</view>
		</u-popup>


		<!-- #ifdef MP-WEIXIN -->
		<view @tap="hideModal" :class="modalName == 'Image' ? 'show' : ''" class="modal"
			style="text-align: center;display: flex;justify-content: center;">
			<view style="width:100%;margin: auto;">
				<image :src="h5SaveImg" mode="widthFix" style="width: 90%;"></image>
			</view>
		</view>
		<canvas canvas-id="poster" class="poster_canvas"></canvas>
		<!-- #endif -->
	</view>
</template>

<script>
	let settingWritePhotosAlbum = false;
	import config from '@/config.js'
	import empty from '@/components/empty.vue'
	import {
		typeList
	} from '@/apis/pages.js'
	export default {
		components: {
			empty
		},
		data() {
			return {
				enable: true,

				tabind: -1,
				isTrue: false,

				listqy: [{
					id: 1,
					name: '区域'
				}, {
					id: 2,
					name: '地铁'
				}],
				tabqyIndex: 0,
				citylist: [],

				childrenList: [],

				number: '',
				minNumber: '0',
				manNumber: '0',
				pricelist: [],
				pricendex: 0,
				priceState: false,

				hxlist: [],
				minBedroomCount: '',
				maxBedroomCount: '',
				hxIndex: -1,
				quyu: '',
				qyIndex: 0,
				qychilderIndex: -1,

				street: '',
				state: 0,
				roomlist: [], //配置
				floorlist: [], //楼层
				paytypelist: [], //押金
				Highlightslist: [], //亮点


				orderlist: [],
				page: 1,
				pages: 1,
				limit: 10,
				byUserId: '',
				info: {},
				showMsg: false,
				invitationCode: '',
				tuiguang: '',
				backgroundImage: '',
				myUserId: ''
			}
		},
		onShareAppMessage(res) {
			return {
				path: '/my/publish/zhuye?invitation=' + this.invitationCode + '&userId=' + this
					.byUserId, //这是为了传参   onload(data){let id=data.id;} 
				title: this.tuiguang,
				imageUrl: this.backgroundImage
			}
		},
		onShareTimeline(res) {
			return {
				path: '/my/publish/zhuye?invitation=' + this.invitationCode + '&userId=' + this
					.byUserId, //这是为了传参   onload(data){let id=data.id;} 
				title: this.tuiguang,
				imageUrl: this.backgroundImage
			}
		},
		onHide() {
			this.enable = false

		},
		onLoad(option) {
			this.invitationCode = uni.getStorageSync('invitationCode') ? uni.getStorageSync('invitationCode') : '';
			this.myUserId = uni.getStorageSync('userId') ? uni.getStorageSync('userId') : '';

			// 分享
			// 获取邀请码保存到本地
			if (option.invitation) {
				this.$queue.setData('inviterCode', option.invitation);
			}
			// #ifdef MP-WEIXIN
			if (option.scene) {
				const scene = decodeURIComponent(option.scene);
				console.log(scene)
				this.$queue.setData('inviterCode', scene.split(',')[0]);
				this.byUserId = scene.split(',')[1]
				console.log(this.byUserId)
			}
			// #endif
			this.enable = true
			if (option.userId) {
				this.byUserId = option.userId
			}
			if (this.byUserId) {
				this.getUserInfo()
				this.getFabuList()
			}

			//推广文案
			typeList('276').then(res => {
				if (res.code == 0) {
					if (res.data && res.data.value) {
						this.tuiguang = res.data.value;
					}
				}
			})
			//推广图片
			typeList('289').then(res => {
				if (res.code == 0) {
					if (res.data && res.data.value) {
						this.backgroundImage = res.data.value;
					}
				}
			})



		},
		onShow() {
			this.gethx() //户型
			this.getcitylist() //区域
			this.getPriceist() //价格
			this.getRoom() //获取配置
			this.getfloor() //获取楼层
			this.getpayType() // 获取押金类型列表
			this.getHighlights() //获取亮点
		},
		onPullDownRefresh() {
			this.page = 1
			this.getFabuList()
		},
		onReachBottom() {
			if (this.page < this.count) {
				this.page += 1
				this.status = 'loading'
				this.getFabuList()
			} else {
				this.status = 'nomore'
			}
		},
		methods: {
			bindlogin() {
				uni.navigateTo({
					url: '/pages/public/login'
				})
			},
			encryptPhone(phone) {
				return phone.replace(/(\d{3})\d{4}(\d{4})/, '$1****$2');
			},

			copyClick(copy) {
				let that = this;
				uni.setClipboardData({
					data: copy,
					success: function(res) {
						uni.getClipboardData({
							success: function(res) {
								uni.showToast({
									title: "复制成功",
									icon: 'none',
								});
								that.showMsg = false
							},
						});
					},
				});
			},
			//拨打电话
			callPhone(phone) {
				if (uni.getStorageSync('token')) {
					uni.makePhoneCall({
						phoneNumber: phone
					})
				} else {
					uni.showModal({
						title: '提示',
						content: '您还未登录,请先登录',
						success: function(res) {
							if (res.confirm) {
								console.log('用户点击确定');
								uni.navigateTo({
									url: '/pages/public/login'
								})
							} else if (res.cancel) {
								console.log('用户点击取消');
							}
						}
					})
				}
			},
			open(index) {
				console.log('open', index)
				this.tabind = -1
				this.isTrue = true
				// 展开某个下来菜单时，先关闭原来的其他菜单的高亮
				// 同时内部会自动给当前展开项进行高亮
				this.$refs.uDropdown.highlight();
			},
			close(index) {
				console.log('close', index)
				this.isTrue = false
				// 关闭的时候，给当前项加上高亮
				// 当然，您也可以通过监听dropdown-item的@change事件进行处理
				this.$refs.uDropdown.highlight(index);
			},

			tabIndex(index) { //选择推荐
				this.$refs.uDropdown.close();
				this.tabind = index
				this.priceState = false

				this.chongzhi()
			},
			chongzhihuxing() { //户型重置
				this.page = 1
				this.state = 0
				this.hxIndex = -1
				this.minBedroomCount = ''
				this.maxBedroomCount = ''
				this.getFabuList()
				this.$refs.uDropdown.close();
			},
			chongzhiprice() { //价格重置
				this.page = 1
				this.state = 0
				this.pricendex = 0
				this.minNumber = '0'
				this.manNumber = '0'
				this.getFabuList()
				this.$refs.uDropdown.close();
			},
			chongzhi() { //区域重置
				this.page = 1
				this.state = 0
				this.qyIndex = 0
				this.street = ''
				this.tabqyIndex = 0
				this.getcitylist()
				this.qychilderIndex = -1

				this.hxIndex = -1
				this.getFabuList()
				this.$refs.uDropdown.close();
			},
			closeDropdown() { //区域筛选
				this.page = 1
				this.state = 1

				this.quyu = this.citylist[this.qyIndex].name
				this.getFabuList()
				this.$refs.uDropdown.close();
			},
			changecity(name, index) { //区域选择区
				this.quyu = name
				this.qyIndex = index
				if (this.citylist[index].childrenList != null) {
					this.childrenList = this.citylist[index].childrenList
				} else {
					this.childrenList = []
				}

			},
			changecitys(name, index) { //区域选择街道
				this.street = name
				this.qychilderIndex = index

			},

			changeqy(index) { //区域地铁切换
				console.log(index)
				this.tabqyIndex = index
				this.qyIndex = 0
				this.qychilderIndex = -1
				this.street = ''

				this.getcitylist()
			},
			getcitylist() { //获取区域筛选接口
				let name = uni.getStorageSync('city')
				let type = this.listqy[this.tabqyIndex].id
				this.$Request.getT('/app/cityInfo/getCityInfoList?type=' + type + '&name=' + name).then(res => {
					if (res.code == 0) {
						this.citylist = res.data
						if (res.data && res.data[0]) {
							this.quyu = res.data[0].name
							this.childrenList = res.data[0].childrenList
						}
					}
				});
			},
			changeTab(index, item) { //选择户型
				this.hxIndex = index
				// console.log(item.minMoney != 0 && item.maxMoney != 0, item.minMoney, item.maxMoney, '=====')
				if (item.minMoney != 0 && item.maxMoney != 0) {
					this.minBedroomCount = item.minMoney
					this.maxBedroomCount = item.maxMoney
				} else if (item.minMoney == 0) {
					this.minBedroomCount = item.maxMoney
					this.maxBedroomCount = 0
				} else if (item.maxMoney == 0) {
					this.minBedroomCount = 0
					this.maxBedroomCount = item.minMoney
				}

			},
			Droproom() { //户型筛选
				this.quyu = ''
				// this.tabqyIndex = 0

				this.page = 1
				this.state = 1
				this.getFabuList()
				this.$refs.uDropdown.close();
			},
			gethx() { //户型
				this.$Request.get('/app/screenMoney/getScreenMoneyList?page=1&limit=1000&type=2').then(res => {
					if (res.code == 0) {
						this.hxlist = res.data.records
						// this.minBedroomCount = res.data.records[0].minMoney
						// this.maxBedroomCount = res.data.records[0].maxMoney
					}
				});
			},
			DropPrice() { //价格筛选
				this.quyu = ''
				this.page = 1
				this.state = 1
				this.priceState = true
				this.getFabuList()
				this.$refs.uDropdown.close();
			},
			// 获取价格
			changelist(item, index) {
				this.pricendex = index
				this.minNumber = item.minMoney
				this.manNumber = item.maxMoney
				this.number = item.maxMoney
			},
			// 获取筛选价格
			getPriceist() {
				this.$Request.get('/app/screenMoney/getScreenMoneyList?page=1&limit=1000&type=1').then(res => {
					if (res.code == 0) {
						let data = [{
							maxMoney: '不限'
						}]
						this.pricelist = [...data, ...res.data.records]
						this.minNumber = res.data.records[0].minMoney
						this.manNumber = res.data.records[0].maxMoney
						this.number = res.data.records[0].maxMoney
					}
				});
			},
			// 更多充值
			chongzhiMore() {
				this.roomlist = []
				this.floorlist = []
				this.paytypelist = []
				this.Highlightslist = []
				this.getRoom() //获取配置
				this.getfloor() //获取楼层
				this.getpayType() // 获取押金类型列表
				this.getHighlights() //获取亮点
				let that = this
				setTimeout(() => {
					that.page = 1
					that.getFabuList()
					that.$refs.uDropdown.close();
				}, 100)
			},
			DropMore() { //更多筛选
				this.page = 1
				this.getFabuList()
				this.$refs.uDropdown.close();
			},
			// 选择押金
			confirmpaytype(ind) {
				this.paytypelist.map((item, index) => {
					if (index == ind) {
						item.checked = !item.checked
					}
				})
			},
			// 获取押金类型列表
			getpayType() { //获取付款方式
				this.$Request.getT('/app/dict/getDictList?name=付款方式').then(res => {
					if (res.code == 0) {
						res.data.map(item => {
							item.label = item.value
							item.checked = false
						})
						this.paytypelist = res.data
					}
				});
			},
			// 选择楼层
			confirmfloor(ind) {
				this.floorlist.map((item, index) => {
					if (index == ind) {
						item.checked = !item.checked
					}
				})
			},
			getfloor() { //获取户型
				let arrfloor = []
				for (var i = 0; i < 34; i++) {
					let data = {
						label: i + 1 + '层',
						value: i + 1,
						checked: false
					}
					arrfloor.push(data)
				}
				this.floorlist = arrfloor
			},
			// 选择配置
			changeRoom(ind) {
				this.roomlist.map((item, index) => {
					if (index == ind) {
						item.checked = !item.checked
					}
				})
			},
			//获取配套设施
			getRoom() {
				this.$Request.getT('/app/dict/getDictList?name=配套设施').then(res => {
					if (res.code == 0) {
						res.data.map(item => {
							item.checked = false
						})
						this.roomlist = res.data

					}
				});
			},
			changeHighlights(ind) {
				this.Highlightslist.map((item, index) => {
					if (index == ind) {
						item.checked = !item.checked
					}
				})
			},
			getHighlights() { //获取亮点
				this.$Request.getT('/app/dict/getDictList?name=房型-亮点').then(res => {
					if (res.code == 0) {
						res.data.map(item => {
							item.checked = false
						})
						this.Highlightslist = res.data

					}
				});
			},
			//获取发布列表
			getFabuList() {
				let room = []
				this.roomlist.map((item, index) => {
					if (item.checked) {
						room.push(item.value)
					}
				})
				console.log(room)
				let floor = []
				this.floorlist.map((item, index) => {
					if (item.checked) {
						floor.push(item.value)
					}
				})
				console.log(floor)
				let payWay = []
				this.paytypelist.map((item, index) => {
					if (item.checked) {
						payWay.push(item.value)
					}
				})
				console.log(payWay)
				// 亮点
				let Highlights = []
				this.Highlightslist.map((item, index) => {
					if (item.checked) {
						Highlights.push(item.value)
					}
				})
				console.log(Highlights)
				let data = {
					page: this.page,
					limit: this.limit,
					city: this.city,
					isRecommend: this.tabind == 0 ? '1' : '', //推荐传1
					// dataType:    //1整租 2合租 3长租 4短租 5公寓
					city: uni.getStorageSync('city'), //市
					district: this.state == 1 && this.tabqyIndex == 0 ? this.quyu : '', //区
					street: this.state == 1 && this.tabqyIndex == 0 ? this.street : '', //街道
					metro: this.state == 1 && this.tabqyIndex == 1 ? this.street : '', //地铁
					minMoney: this.state == 1 && this.priceState ? this.minNumber : '', //最小金额
					maxMoney: this.state == 1 && this.priceState && this.number != '不限' ? this.number : '', //最大金额
					minBedroomCount: this.state == 1 ? this.minBedroomCount : '', //户型
					maxBedroomCount: this.state == 1 ? this.maxBedroomCount : '', //户型
					bedroomFacilities: room.join(), //配置
					floors: floor.join(), //楼层
					payWay: payWay.join(), //押金
					commonFacilities: Highlights.join(), //亮点
					userId: this.byUserId
				}
				this.$Request.get('/app/zfRoomType/getRoomTypeList', data).then(res => {
					// getDataList(data).then(res => {
					uni.hideLoading();
					uni.stopPullDownRefresh();
					if (res && res.code == 0) {
						this.count = res.data.pages
						if (this.page == this.count) {
							this.status = 'nomore'
						} else {
							this.status = 'loadmore'
						}
						res.data.records.forEach(d => {
							if (d.roomImg) {
								let roomImg = d.roomImg.split(',')
								d.roomImg = roomImg.splice(0, 3)
							}
							if (d.commonFacilities) {
								d.commonFacilities = d.commonFacilities.split(',')
							}

						})
						if (this.page == 1) {
							this.orderlist = res.data.records
						} else {
							this.orderlist = [...this.orderlist, ...res.data.records]
						}
					}
				})
			},
			getUserInfo() {
				let data = {
					userId: this.byUserId
				}
				this.$Request.get('/app/user/selectUserByUserId', data).then(res => {
					if (res.code == 0) {
						this.info = res.data

					}
				})
			},
			goNav(url) {
				if (uni.getStorageSync('token')) {
					if (url.indexOf('/pages/') !== -1 || url.indexOf('/my/') !== -1) {
						uni.navigateTo({
							url
						})
					} else {
						//#ifndef H5
						uni.navigateTo({
							url: '/pages/index/webView?url=' + url
						});
						//#endif
						//#ifdef H5
						window.location.href = url;
						//#endif	
					}
				} else {
					uni.showModal({
						title: '提示',
						content: '您还未登录,请先登录',
						success: function(res) {
							if (res.confirm) {
								console.log('用户点击确定');
								uni.navigateTo({
									url: '/pages/public/login'
								})
							} else if (res.cancel) {
								console.log('用户点击取消');
							}
						}
					})
				}
			},
			// 微信小程序保存图片
			async onSaveImg() {
				// #ifdef MP-WEIXIN
				let imgUrl = await this.createPoster();
				uni.showLoading({
					title: '海报下载中'
				});
				if (settingWritePhotosAlbum) {
					uni.getSetting({
						success: res => {
							if (res.authSetting['scope.writePhotosAlbum']) {
								uni.saveImageToPhotosAlbum({
									filePath: imgUrl,
									success: () => {
										uni.hideLoading();
										uni.showToast({
											title: '保存成功'
										});
									}
								});
							} else {
								uni.showModal({
									title: '提示',
									content: '请先在设置页面打开“保存相册”使用权限',
									confirmText: '去设置',
									cancelText: '算了',
									success: data => {
										if (data.confirm) {
											uni.hideLoading();
											uni.openSetting();
										}
									}
								});
							}
						}
					});
				} else {
					uni.hideLoading();
					settingWritePhotosAlbum = true;
					uni.authorize({
						scope: 'scope.writePhotosAlbum',
						success: () => {
							uni.saveImageToPhotosAlbum({
								filePath: imgUrl,
								success: () => {
									uni.hideLoading();
									uni.showToast({
										title: '保存成功'
									});
								}
							});
						}
					});
				}
				// #endif
			},
			//生成海报
			createPoster() {
				let that = this;
				return new Promise((resolve, reject) => {
					uni.showLoading({
						title: '海报生成中'
					});
					const ctx = uni.createCanvasContext('poster');
					ctx.fillRect(0, 0, 375, 673);
					ctx.setFillStyle("#FFF");
					ctx.fillRect(0, 0, 375, 673);
					let imgUrl = that.backgroundImage;
					uni.downloadFile({
						url: imgUrl,
						success: (res) => {
							if (res.statusCode === 200) {
								uni.downloadFile({
									url: config.BASE_URL +
										'app/invite/mpCreateQr?page=my/publish/zhuye&invitationCode=' +
										that.invitationCode + ',' + that.byUserId,
									// url: config.BASE_URL +'app/invite/mpCreateQr',
									success: (res2) => {
										console.log(res2)
										uni.hideLoading();
										if (res2.statusCode === 200) {
											ctx.drawImage(res.tempFilePath, 0, 0, 375,
												500);
											// 长按识别二维码访问
											let textTop = 0;
											ctx.setFontSize(19);
											ctx.setFillStyle('#333');
											ctx.fillText("长按识别图中二维码", 17, textTop + 590);
											// 二维码
											ctx.drawImage(res2.tempFilePath, 238, textTop +
												526, 120, 120);
											ctx.draw(true, () => {
												// canvas画布转成图片并返回图片地址
												uni.canvasToTempFilePath({
													canvasId: 'poster',
													width: 375,
													height: 673,
													success: (resy) => {
														console.log(
															"海报制作成功！"
														);
														console.log(
															resy
															.tempFilePath,
															'====')
														resolve(resy
															.tempFilePath
														);
													},
													fail: () => {
														uni
															.hideLoading();
														reject();
													}
												})
											});
										} else {
											uni.hideLoading();
											uni.showToast({
												title: '海报制作失败，图片下载失败',
												icon: 'none'
											});
										}
									},
									fail: err => {
										console.log(err)
										uni.hideLoading();
										uni.showToast({
											title: '海报制作失败，图片下载失败',
											icon: 'none'
										});
									},
									// complete: com => {
									// 	console.log(com)
									// 	uni.showToast({
									// 		title: com,
									// 		icon: 'none'
									// 	});
									// },
								});
							} else {
								uni.hideLoading();
								uni.showToast({
									title: '海报制作失败，图片下载失败',
									icon: 'none'
								});
							}
						},
						fail: err => {
							// that.yu.toast(err)
							console.log(err)
							uni.hideLoading();
							uni.showToast({
								title: '海报制作失败，图片下载失败',
								icon: 'none',
							});
						}
					});
				});
			},
		}
	}
</script>

<style lang="scss">
	page {
		background: #F5F7FF;
	}

	::v-deep .u-dropdown__menu {
		padding-left: 140rpx;
	}

	::v-deep .u-placeholder-class {
		font-size: 24rpx;
	}

	.bgColor {
		background: linear-gradient(to bottom, #51D0BA, #F5F7FF);
		padding: 30rpx;
	}

	.infobox {
		background: #FFFFFF;
		border-radius: 24rpx;
		padding: 30rpx;
		display: flex;
		align-items: center;
		justify-content: space-between;

		.infobox_head {
			display: flex;
			align-items: center;
			flex: 1;

			image {
				width: 80rpx;
				height: 80rpx;
				border-radius: 55%;
			}

			.infobox_headCot {
				margin-left: 15rpx;

				.infobox_headCot_Title {
					font-family: PingFang SC;
					font-weight: bold;
					font-size: 28rpx;
					color: #333333;
				}

				.infobox_headCot_Tit {
					font-family: PingFang SC;
					font-weight: 500;
					font-size: 24rpx;
					color: #999999;
				}
			}
		}

		.infobox_line {
			width: 100%;
			height: 1rpx;
			background: #E6E6E6;
			margin: 20rpx 0;
		}

		.infobox_add {
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 24rpx;
			color: #202020;
		}
	}

	.fyinfo {
		background: #FFFFFF;
		border-radius: 24rpx;
		margin: 0 30rpx;
		padding: 30rpx;

		.fyinfo_title {
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 28rpx;
			color: #333333;
		}

		.fyinfo_tit {
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 24rpx;
			color: #666666;
			line-height: 38rpx;
			margin-top: 10rpx;
		}
	}

	// 筛选
	.Screenbox {
		display: flex;
		align-items: center;
		justify-content: space-between;
		// margin-top: 20rpx;
		background: #F5F7FF;
		position: relative;

		.Screenbox_All {
			font-family: PingFang SC;
			font-weight: 800;
			font-size: 28rpx;
			color: #333333;
			position: absolute;
			left: 40rpx;
			z-index: 996;

		}

		// 户型
		.HouseType {
			background: #FFFFFF;

			.HouseType_box {
				display: flex;
				align-items: center;
				flex-wrap: wrap;
				justify-content: space-between;
				padding: 30rpx;

				.hxbox {
					width: 215rpx;
					height: 74rpx;
					border: 1px solid #A3A3A3;
					border-radius: 16rpx;
					font-size: 28rpx;
					font-family: PingFang SC;
					font-weight: 500;
					color: #333333;
					display: flex;
					align-items: center;
					justify-content: center;
					margin-bottom: 20rpx;
				}

				.hxact {
					background: #DEFFF9;
					border: 1px solid #51D0BA;
					border-radius: 16rpx;
					color: #51D0BA;
				}

			}

			.HouseType_bot {
				display: flex;
				align-items: center;
				padding: 0 30rpx;
				justify-content: space-between;
			}
		}

		// 价格
		.priceCot {
			background: #FFFFFF;
			padding: 30rpx;

			.priceCot_box {
				text-align: center;
				font-family: PingFang SC;
				font-weight: 500;
				font-size: 26rpx;
				color: #333333;
				padding-bottom: 40rpx;
			}

			.pricebot {
				display: flex;
				align-items: center;
				justify-content: space-between;
				padding-top: 30rpx;
			}
		}

		// 区域
		.qybox {
			background: #FFFFFF;

			.slot-qy {
				display: flex;

				.slot-qyleft {
					width: 200rpx;
					background: #F6F6F6;
					border-radius: 0rpx 10rpx 10rpx 0rpx;

					.slot-qyleftbox {
						padding: 30rpx;
						text-align: center;
						font-family: PingFang SC;
						font-weight: bold;
						font-size: 28rpx;
						color: #333333;
					}

					.actqy {
						font-size: 28rpx;
						font-family: PingFang SC;
						font-weight: bold;
						color: #51D0BA;
					}
				}


			}

			.slot-btnr {
				display: flex;
				align-items: center;
				justify-content: space-between;
				padding: 30rpx;
			}
		}

		// 更多筛选
		.slot_more {
			background: #FFFFFF;
			padding: 0 30rpx;

			.slot_moreName {
				font-family: PingFang SC;
				font-weight: bold;
				font-size: 28rpx;
				color: #333333;
				padding-bottom: 30rpx;
			}

			.slot_morebox {
				display: flex;
				align-items: center;
				justify-content: space-between;
				flex-wrap: wrap;

				.box {
					width: 215rpx;
					height: 60rpx;
					background: #FFFFFF;
					border-radius: 8rpx;
					border: 1px solid #A3A3A3;
					font-family: PingFang SC;
					font-weight: bold;
					font-size: 26rpx;
					color: #333333;
					display: flex;
					align-items: center;
					justify-content: center;
					margin-bottom: 20rpx;
				}

				.actbox {
					background: #DEFFF9;
					border: 1px solid #51D0BA;
					color: #51D0BA;
				}
			}

			.slot-btnr {
				display: flex;
				align-items: center;
				justify-content: space-between;
				padding: 30rpx 0;


			}
		}

		// 确认
		.morbtn {
			flex: 1;
			height: 88rpx;
			background: #51D0BA;
			border-radius: 24rpx;
			font-size: 28rpx;
			font-family: PingFang SC;
			font-weight: bold;
			color: #FFFFFF;
			display: flex;
			align-items: center;
			justify-content: center;
			margin-left: 15rpx;
		}

		// 取消按钮
		.slotbts {
			flex: 1;
			height: 88rpx;
			background: #EBEBEB;
			border-radius: 24rpx;
			font-size: 28rpx;
			font-family: PingFang SC;
			font-weight: bold;
			color: #333333;
			display: flex;
			align-items: center;
			justify-content: center;
			margin-right: 15rpx;
		}
	}



	.flowListStyle {
		width: 100%;
		height: auto;
		display: flex;
		justify-content: center;
		margin-top: 20rpx;

		.flowListStyle-box {
			width: 686rpx;
			height: 100%;

			.demo-warter {
				width: 686rpx;
				height: auto;
				background: #FFFFFF;
				border-radius: 24rpx;
				margin-bottom: 20rpx;
				padding: 30rpx;

				.demo-warterHead {
					display: flex;
					align-items: center;
					justify-content: space-between;

					.demo-warterHead_Title {
						font-family: PingFang SC;
						font-weight: 800;
						font-size: 32rpx;
						color: #333333;
					}

					.demo-warterHead_Price {
						font-family: PingFang SC;
						font-weight: 800;
						font-size: 28rpx;
						color: #FF8C86;

						text {
							font-size: 36rpx;
							font-weight: 800;
						}
					}
				}

				.demo-warterInfo {
					display: flex;
					align-items: center;


					.lins {
						width: 1rpx;
						height: 21rpx;
						background: #CCCCCC;
						margin: 0 20rpx;
					}

					text {
						font-family: PingFang SC;
						font-weight: 500;
						font-size: 26rpx;
						color: #999999;
					}
				}

				.demo-warterLable {
					display: flex;
					align-items: center;
					flex-wrap: wrap;
					margin: 10rpx 0;

					.label {
						height: 36rpx;
						border-radius: 8rpx;
						border: 1px solid #51D0BA;
						font-family: PingFang SC;
						font-weight: 500;
						font-size: 22rpx;
						color: #51D0BA;
						display: flex;
						align-items: center;
						justify-content: center;
						padding: 0 10rpx;
						margin-right: 10rpx;
						margin-bottom: 10rpx;
					}
				}

				.demo-warterImg {
					display: flex;
					align-items: center;
					justify-content: space-between;
					margin-top: 20rpx;

					image {
						width: 195rpx;
						height: 140rpx;
						border-radius: 8rpx;
					}
				}
			}
		}
	}

	.taber {
		background: #FFFFFF;
		position: fixed;
		bottom: 0;
		left: 0;
		right: 0;
		z-index: 9;
		padding: 20rpx 30rpx;

		.btn {
			height: 80rpx;
			background: #51D0BA;
			border-radius: 40rpx;
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 28rpx;
			color: #FFFFFF;
			display: flex;
			align-items: center;
			justify-content: center;
		}
	}

	.popupbox {
		width: 578rpx;
		background: #FFFFFF;
		border-radius: 24rpx;
		padding: 40rpx 50rpx;

		.popupbox_title {
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 32rpx;
			color: #202020;
			text-align: center;

		}

		.popupbox_info {
			display: flex;
			align-items: center;
			justify-content: space-between;
			padding-top: 30rpx;

			text {
				font-family: PingFang SC;
				font-weight: 500;
				font-size: 30rpx;
				color: #202020;
			}

			.popupbox_infobtn {
				width: 90rpx;
				height: 41rpx;
				background: #51D0BA;
				border-radius: 21rpx;
				font-family: PingFang SC;
				font-weight: 500;
				font-size: 24rpx;
				color: #FFFFFF;
				display: flex;
				align-items: center;
				justify-content: center;
			}
		}

		.popupbox_btn {
			width: 100%;
			height: 90rpx;
			background: #51D0BA;
			border-radius: 24rpx;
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

	.modal {
		position: fixed;
		top: 0;
		right: 0;
		bottom: 0;
		left: 0;
		z-index: 1110;
		opacity: 0;
		outline: 0;
		text-align: center;
		-ms-transform: scale(1.185);
		transform: scale(1.185);
		backface-visibility: hidden;
		perspective: 2000upx;
		/* background: rgba(0, 0, 0, 0.6); */
		background: #FFFFFF;
		transition: all 0.3s ease-in-out 0s;
		pointer-events: none;
	}

	.modal.show {
		opacity: 1;
		transition-duration: 0.3s;
		-ms-transform: scale(1);
		transform: scale(1);
		overflow-x: hidden;
		overflow-y: auto;
		pointer-events: auto;
	}

	.poster_canvas {
		width: 750upx;
		height: 1334upx;
		position: fixed;
		top: -10000upx;
		left: 0;
	}
</style>