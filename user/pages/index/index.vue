<template>
	<view class="">
		<u-sticky h5-nav-height="0">
			<!-- 只能有一个根元素 -->
			<view class="headTop  sticky">
				<view class="headTop_city" @tap="goNav('/my/citys/citys')">
					<image src="/static/images/index/mapicon.png" style="width: 50rpx;height: 50rpx;" mode="widthFix">
					</image>
					<text>{{city}}</text>
					<image src="../../static/images/index/xiala.png"></image>
				</view>
				<view class="headTop_search" @click="goNav('/pages/index/search/index')">
					<u-search placeholder="你想住在哪里呢？" shape="round" disabled :show-action="false" :animation="true"
						bg-color="#F7F7F7" search-icon-color="#000000" border-color="#F7F7F7" height="60"
						placeholder-color="#999999"></u-search>
				</view>
			</view>
		</u-sticky>

		<view class="content">
			<!-- banner -->
			<view class="padding-lr  ">
				<swiper class="swiper" :autoplay="true" interval="2000" duration="500" :circular="true"
					style="width: 100%;height: 250rpx;">
					<swiper-item v-for="(item,index) in BannerList" :key='index'>
						<image :src="item.imageUrl" mode="scaleToFill"
							style="width: 100%;height: 250rpx;border-radius: 24rpx;"></image>
					</swiper-item>
				</swiper>
			</view>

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
							<scroll-view scroll-y="true" style="height: 700rpx;">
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


		<view class="flowListStyle " v-if="orderlist.length!=0">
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

	</view>
</template>

<script>
	import {
		getClassList,
		getClassLists,
		getDataList,
		getBannerList,
		getNoticeList,
		getSelectCity
	} from '@/apis/index.js'
	import {
		getShopList
	} from '../../apis/shop.js'
	import {
		typeList
	} from '@/apis/pages.js'
	import empty from '@/components/empty.vue'
	export default {
		components: {
			empty
		},
		data() {
			return {
				tabbarList: this.$store.state.list,
				enable: true,

				city: '',
				BannerList: [],


				orderlist: [],
				leftList: [],
				rightList: [],
				page: 1,
				pages: 1,
				limit: 10,

				lng: '',
				lat: '',
				status: 'loadmore',
				showModal: true,
				arr: [],
				myId: '',
				tuiguang: '', //推广文案
				backgroundImage: '', //推广背景图
				invitationCode: '',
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

			}
		},
		onShareAppMessage(res) {
			return {
				path: '/pages/index/index?invitation=' + this.invitationCode, //这是为了传参   onload(data){let id=data.id;} 
				title: this.tuiguang,
				imageUrl: this.backgroundImage
			}
		},
		onShareTimeline(res) {
			return {
				path: '/pages/index/index?invitation=' + this.invitationCode, //这是为了传参   onload(data){let id=data.id;} 
				title: this.tuiguang,
				imageUrl: this.backgroundImage
			}
		},
		onHide() {
			this.enable = false
		},
		onPullDownRefresh() {
			this.page = 1
			this.getFabuList()
		},
		onReachBottom() {
			if (this.page < this.pages) {
				this.page += 1
				this.status = 'loading'
				this.getFabuList()
			} else {
				this.status = 'nomore'
			}
		},
		onLoad(e) {
			this.enable = true
			//获取筛选价格
			this.getPriceist()

			//banner图
			this.getBannerImage()

			this.myId = uni.getStorageSync('userId')
			// 分享
			// 获取邀请码保存到本地
			if (e.invitation) {
				this.$queue.setData('inviterCode', e.invitation);
			}
			// #ifdef MP-WEIXIN
			if (e.scene) {
				const scene = decodeURIComponent(e.scene);
				this.$queue.setData('inviterCode', scene.split(',')[0]);
			}
			// #endif
			//获取城市
			let that = this
			if (uni.getStorageSync('city') && uni.getStorageSync('lat')) {
				that.lat = uni.getStorageSync('lat')
				that.lng = uni.getStorageSync('lng')
				that.city = uni.getStorageSync('city')
				that.getFabuList();
			} else {
				uni.getLocation({
					type: 'wgs84', //wgs84  gcj02
					success: function(res) {
						//根据定位的经纬度获取城市名称
						that.lat = res.latitude
						that.lng = res.longitude
						that.selectCity(res.longitude, res.latitude);
					},
					fail: function() {
						console.log('获取地址失败')
					}
				})
			}

		},
		onShow() {
			this.invitationCode = uni.getStorageSync('invitationCode') ? uni.getStorageSync('invitationCode') : '';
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

			let that = this
			// #ifdef MP-WEIXIN
			//订阅
			if (that.myId) {
				typeList('294').then(res => {
					if (res.code == 0) {
						if (res.data && res.data.value) {
							that.arr.push(res.data.value)
						}
					}
				})
				typeList('292').then(res => {
					if (res.code == 0) {
						if (res.data && res.data.value) {
							that.arr.push(res.data.value)
						}
					}
				})
				if (that.showModal) {
					that.openMsg()
				}
			}
			// #endif
			that.gethx() //户型
			that.getcitylist() //区域
			that.getPriceist() //价格
			that.getRoom() //获取配置
			that.getfloor() //获取楼层
			that.getpayType() // 获取押金类型列表
			that.getHighlights() //获取亮点
		},
		methods: {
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
				this.page = 1
				this.state = 1
				this.getFabuList()
				this.$refs.uDropdown.close();
			},
			gethx() { //户型
				this.$Request.get('/app/screenMoney/getScreenMoneyList?page=1&limit=1000&type=2').then(res => {
					if (res.code == 0) {
						this.hxlist = res.data.records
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
			goSwitchTab(url) {
				uni.switchTab({
					url: url
				})
			},
			goNav(url) {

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

			},
			//搜索页面
			gotoSearch() {
				if (uni.getStorageSync('token')) {
					uni.navigateTo({
						url: 'pages/index/search/index'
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
			//根据经纬度获取城市地址
			selectCity(longitude, latitude) {
				let that = this
				let data = {
					lat: latitude,
					lng: longitude
				}
				getSelectCity(data).then(res => {
					if (res.code == 0) {
						//修改当前城市
						uni.setStorageSync('lat', latitude)
						uni.setStorageSync('lng', longitude)
						uni.setStorageSync('city', res.data.city)
						that.city = res.data.city
					}
				})
			},

			//获取banner图
			getBannerImage() {
				let data = {
					classify: 1
				}
				getBannerList(data).then(res => {
					if (res && res.code == 0) {
						this.BannerList = res.data
					}
				})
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
					isRecommend: this.tabind == 0 || this.tabind == -1 ? '1' : '', //推荐传1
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


				}
				getDataList(data).then(res => {
					uni.hideLoading();
					uni.stopPullDownRefresh();
					if (res && res.code == 0) {
						this.pages = res.data.pages
						if (this.page == this.pages) {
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
			// tab切换
			change(index) {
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


				uni.showLoading({
					title: '加载中'
				})
				this.orderlist = [];
				this.page = 1
				this.getFabuList();
			},
			navTo(dataId) {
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
					url: '/pages/index/classify/detail?dataId=' + dataId
				})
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
		background: #EEEEEE;
	}

	::v-deep .u-dropdown__menu {
		padding-left: 140rpx;
	}

	::v-deep .u-placeholder-class {
		font-size: 24rpx;
	}

	.headTop {
		background: #FFFFFF;
		padding: 20rpx 30rpx;
		display: flex;
		align-items: center;

		.headTop_city {
			display: flex;
			align-items: center;

			text {
				font-family: PingFang SC;
				font-weight: bold;
				font-size: 24rpx;
				color: #1A1A1A;
				margin: 0 6rpx;
			}

			image {
				width: 20rpx;
				height: 12rpx;
			}
		}

		.headTop_search {
			flex: 1;
			margin-left: 20rpx;
		}
	}

	.content {
		background: #FFFFFF;
		padding-bottom: 30rpx;
	}

	// 筛选
	.Screenbox {
		display: flex;
		align-items: center;
		justify-content: space-between;
		// margin-top: 20rpx;
		background: #EEEEEE;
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

	.btn {
		padding: 5rpx 10rpx;
		color: #666666;
		background: #f2f2f2;
		border-radius: 4px;
		margin-right: 8rpx;
	}

	.announcement {
		// background: #ffffff;
		padding: 0px 0px 0px 10px;
	}

	.announcementbox {
		width: 712upx;
		height: 64upx;
		background: #fff0e5;
		border-radius: 32upx;
		display: flex;
		align-items: center;
		padding: 0px 24upx;
	}

	.anount {
		color: #FF6800;
		font-weight: bold;
	}

	.anounts {
		width: 80%;
		height: 60rpx;
		color: #333333;
		font-size: 24upx;
	}

	.orderbox {
		width: 333upx;
		height: 100%;
		background: #ffffff;
		border-radius: 8upx;
		margin-left: 30upx;
		margin-top: 20upx;
	}

	.phoneBtn {
		width: 157upx;
		height: 44upx;
		background: #ff6800;
		border-radius: 4upx;
		color: #fff;
		line-height: 44upx;
		text-align: center;
	}


	.actve {
		font-size: 28rpx;
		font-family: PingFang SC;
		font-weight: 500;
		color: #51D0BA;
	}
</style>