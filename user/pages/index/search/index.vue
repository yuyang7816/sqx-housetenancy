<template>
	<view class="content">
		<u-sticky :enable="enable">
			<view class="padding-lr" style="background: #FFFFFF;">
				<u-search style="width: 100%;" placeholder="你想住在哪里呢" :focus="true" v-model="keyword" :show-action="true"
					:animation="true" shape="round" bg-color="#F2F2F2" color="" action-text="取消" @custom="goBack()"
					@search="doSearch(false)" search-icon-color="#333333" height="70"></u-search>
			</view>
			<!-- 原样式 end -->
			<view class="Screenbox " v-show="isShowKeywordList">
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
							<scroll-view scroll-y="true" style="height: 800rpx;">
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
		<view class="search-keyword">
			<scroll-view class="keyword-list-box" v-show="isShowKeywordList" scroll-y>
				<view class="demo-warter" v-for="(item, index) in keywordList" :key="index" @click="goOrder(item)">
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
				<!-- <view class="margin-lr padding-bottom  flex flex-wrap justify-between">
					<view class="margin-bottom bg-white  " v-for="(item, index) in keywordList" :key="index"
						@click="goOrder(item)" style="border-radius: 24rpx;">
						<image :src="item.titleImg?item.titleImg: '../../../static/logo.png'"
							style="width: 333rpx;height: 323rpx;border-radius: 0 0 10rpx 10rpx;"></image>
						<view class="padding-sm ">
							<view class=" title text-cut" style="width: 300rpx;">
								{{item.title}}
							</view>
							<view class="labs">{{item.roomArea}}m² /
								{{item.bedroomCount}}室{{item.livingRoomCount}}厅/ {{item.floor}}层
							</view>
							<view class="price  padding-bottom-sm">{{item.money}}元/月</view>
						</view>
					</view>

				</view> -->
				<empty v-if="keywordList.length == 0"></empty>
				<u-loadmore v-if="keywordList.length > 0" :status="status" />
			</scroll-view>
			<view class="" v-show="!isShowKeywordList" style="height: 95vh;background: #FFFFFF;">

				<scroll-view class="keyword-box" scroll-y>
					<view class="keyword-block" v-if="oldKeywordList.length>0">
						<view class="keyword-list-header">
							<view>历史记录</view>
							<view @tap="oldDelete">
								<image src="../../../static/images/index/searchDete.png"
									style="width:32rpx;height: 34rpx;">
								</image>
							</view>
						</view>
						<view class="keyword">
							<view v-for="(keyword,index) in oldKeywordList" @tap="doSearch(keyword.keyWord)"
								:key="index">
								{{keyword.keyWord}}
							</view>
						</view>
					</view>
				</scroll-view>

				<scroll-view class="keyword-box" scroll-y>
					<view class="keyword-block" v-if="hotKeywordList.length>0">
						<view class="keyword-list-header">
							<view class="flex align-center">
								<view class="margin-right-xs">热门搜索</view>
								<image src="../../../static/images/index/huo.png" style="width: 22rpx;height: 28rpx;">
								</image>
							</view>
						</view>
						<view class="keyword">
							<view v-for="(keyword,index) in hotKeywordList" @tap="doSearch(keyword.key_word)"
								:key="index">
								{{keyword.key_word}}
							</view>
						</view>
					</view>
				</scroll-view>

			</view>
		</view>
	</view>
</template>

<script>
	import empty from '@/components/empty.vue'
	import {
		selectUserSearchList,
		deleteAppSearch,
		selectUserSearchLists
	} from '../../../apis/search.js'
	import {
		getDataList
	} from '../../../apis/index.js'
	export default {
		components: {
			empty
		},
		data() {
			return {
				defaultKeyword: "",
				keyword: "",
				oldKeywordList: [], //历史记录
				hotKeywordList: [], //热搜
				keywordList: [], //搜索列表
				forbid: '',
				isShowKeywordList: false,
				limit: 10,
				page: 1,
				userId: '',
				isVip: false,
				pages: 1,
				status: 'loadmore',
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
				citylistchilder: [],
				childrenList: [],
				number: '',
				minNumber: '0',
				manNumber: '0',
				pricelist: [],
				pricendex: 0,

				hxlist: [],
				minBedroomCount: '',
				maxBedroomCount: '',
				hxIndex: -1,
				quyu: '',
				qyIndex: 0,
				qychilderIndex: -1,
				dtchilderIndex: -1,
				street: '',
				state: 0,
				priceState: false,

				roomlist: [], //配置
				floorlist: [], //楼层
				paytypelist: [], //押金
				Highlightslist: [], //亮点
				enable: true,
			}
		},
		onLoad() {
			this.enable = true
			this.userId = uni.getStorageSync('userId')
			this.gethx() //户型
			this.getcitylist() //区域
			this.getPriceist() //价格

			this.getRoom() //获取配置
			this.getfloor() //获取楼层
			this.getpayType() // 获取押金类型列表
			this.getHighlights() //获取亮点

			if (this.userId) {
				this.getSearchList()
				this.getSearchLists()
			}


		},
		onHide() {
			this.enable = false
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
				this.priceState = false

				this.tabind = index
				this.chongzhi()
			},
			chongzhihuxing() { //户型重置
				this.page = 1
				this.state = 0
				this.hxIndex = -1
				this.minBedroomCount = ''
				this.maxBedroomCount = ''
				this.doSearch(false);
				this.$refs.uDropdown.close();
			},
			chongzhiprice() { //价格重置
				this.page = 1
				this.state = 0
				this.pricendex = 0
				this.minNumber = '0'
				this.manNumber = '0'
				this.doSearch(false);
				this.$refs.uDropdown.close();
			},
			chongzhi() { //区域重置
				this.page = 1
				this.state = 0
				this.street = ''
				this.tabqyIndex = 0
				this.qyIndex = 0
				this.getcitylist()
				this.qychilderIndex = -1
				this.dtchilderIndex = -1
				this.hxIndex = -1
				this.doSearch(false);
				this.$refs.uDropdown.close();
			},
			closeDropdown() { //区域筛选
				this.page = 1
				this.state = 1
				this.quyu = this.citylist[this.qyIndex].name
				this.doSearch(false);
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
			changecitydts(name, index) { //区域选择地铁站点
				this.street = name
				this.dtchilderIndex = index
			},
			changeqy(index) { //区域地铁切换
				this.tabqyIndex = index
				this.street = ''
				this.qyIndex = 0
				this.qychilderIndex = -1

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
				this.page = 1
				this.state = 1
				this.doSearch(false);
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
				this.page = 1
				this.state = 1
				this.priceState = true
				this.doSearch(false);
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
					that.doSearch()
					that.$refs.uDropdown.close();
				}, 100)
			},
			DropMore() { //更多筛选
				this.page = 1
				this.doSearch()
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
			// 获取搜索历史
			getSearchList() {
				selectUserSearchList().then(res => {
					if (res.code == 0) {
						this.oldKeywordList = res.data
					}
				})
			},
			// 获取热门搜索历史
			getSearchLists() {
				selectUserSearchLists().then(res => {
					if (res.code == 0) {
						this.hotKeywordList = res.data
					}
				})
			},
			//清除历史搜索
			oldDelete() {
				uni.showModal({
					content: '确定清除历史搜索记录？',
					success: (res) => {
						if (res.confirm) {
							console.log('用户点击确定');
							let data = {
								userId: uni.getStorageSync('userId'),
								type: 1
							}
							deleteAppSearch(data).then(res => {
								if (res.code == 0) {
									uni.showToast({
										title: '已清除'
									})
									this.getSearchList()
								}
							})
						} else if (res.cancel) {
							console.log('用户点击取消');
						}
					}
				});
			},
			//执行搜索
			doSearch(keyword) {
				this.keyword = keyword === false ? this.keyword : keyword;
				this.isShowKeywordList = true;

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
					title: this.keyword,
					limit: this.limit,
					page: this.page,
					// searchId: this.userId,
					isRecommend: '', //推荐传1
					city: uni.getStorageSync('city'), //市
					district: this.state == 1 && this.tabqyIndex == 0 ? this.quyu : '', //区
					street: this.state == 1 && this.tabqyIndex == 0 ? this.street : '', //街道
					metro: this.state == 1 && this.tabqyIndex == 1 ? this.street : '', //地铁
					minMoney: this.state == 1 && this.priceState ? this.minNumber : '', //最小金额
					maxMoney: this.state == 1 && this.priceState && this.number != '不限' ? this.number : '', //最大金额
					
					minBedroomCount: this.state == 1 ? this.minBedroomCount : '',
					maxBedroomCount: this.state == 1 ? this.maxBedroomCount : '',
					bedroomFacilities: room.join(), //配置
					floors: floor.join(), //楼层
					payWay: payWay.join(), //押金
					commonFacilities: Highlights.join(), //亮点

					searchUserId: uni.getStorageSync('userId')
				}
				getDataList(data).then(res => {
					uni.stopPullDownRefresh()
					if (res.code == 0) {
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
							this.keywordList = res.data.records
						} else {
							this.keywordList = [...this.keywordList, ...res.data.records]
						}
					}
				})
			},
			// 点击取消返回首页
			goBack() {
				uni.navigateBack()
			},
			//热门搜索开关
			hotToggle() {
				this.forbid = this.forbid ? '' : '_forbid';
			},
			// 跳转订单
			goOrder(e) {
				uni.navigateTo({
					url: '/pages/index/classify/detail?typeId=' + e.typeId
				})
			},

		},
		onReachBottom: function() {
			if (this.page < this.pages) {
				this.page = this.page + 1;
				this.status = 'loading'
				this.doSearch(false);
			} else {
				this.status = 'nomore'
			}

		},
		onPullDownRefresh: function() {
			this.page = 1;
			this.doSearch(false);
		},
	}
</script>
<style lang="less">
	page {
		background: #F2F2F2;
	}

	::v-deep .u-dropdown__menu {
		padding-left: 140rpx;
	}

	::v-deep .u-placeholder-class {
		font-size: 24rpx;
	}

	// 筛选
	.Screenbox {
		display: flex;
		align-items: center;
		justify-content: space-between;
		// margin-top: 20rpx;
		background: #FFFFFF;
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


	.demo-warter {
		width: 686rpx;
		height: auto;
		background: #FFFFFF;
		border-radius: 24rpx;
		margin: 20rpx auto;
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

	// .search-box {
	// 	width: 100%;
	// 	/* background-color: rgb(242, 242, 242); */
	// 	padding: 15upx 0;
	// 	/* 	display: flex;
	// 	justify-content: space-between;
	// 	position: sticky; */
	// 	top: 0;
	// 	background-color: #ffffff;
	// }

	// .search-box .mSearch-input-box {
	// 	width: 100%;
	// }

	// .search-box .input-box {
	// 	width: 85%;
	// 	flex-shrink: 1;
	// 	display: flex;
	// 	justify-content: center;
	// 	align-items: center;
	// }

	// .search-box .search-btn {
	// 	width: 15%;
	// 	margin: 0 0 0 2%;
	// 	display: flex;
	// 	justify-content: center;
	// 	align-items: center;
	// 	flex-shrink: 0;
	// 	font-size: 28upx;
	// 	color: #fff;
	// 	background: linear-gradient(to right, #ff9801, #ff570a);
	// 	border-radius: 60upx;
	// }

	// .search-box .input-box>input {
	// 	width: 100%;
	// 	height: 60upx;
	// 	font-size: 32upx;
	// 	border: 0;
	// 	border-radius: 60upx;
	// 	-webkit-appearance: none;
	// 	-moz-appearance: none;
	// 	appearance: none;
	// 	padding: 0 3%;
	// 	margin: 0;
	// 	background-color: #ffffff;
	// }

	// .placeholder-class {
	// 	color: #9e9e9e;
	// }

	// .search-keyword {
	// 	width: 100%;
	// 	background-color: #fff;
	// }

	// .keyword-list-box {
	// 	height: calc(100vh - 110upx);
	// 	padding-top: 10upx;
	// 	background: #f1f1f1;
	// 	/* border-radius: 20upx 20upx 0 0; */
	// 	/* background-color: #fff; */
	// }

	// .keyword-entry-tap {
	// 	background-color: #eee;
	// }

	// .keyword-entry {
	// 	width: 94%;
	// 	height: 80upx;
	// 	margin: 0 3%;
	// 	font-size: 30upx;
	// 	color: #333;
	// 	display: flex;
	// 	justify-content: space-between;
	// 	align-items: center;
	// 	border-bottom: solid 1upx #e7e7e7;
	// }

	// .keyword-entry image {
	// 	width: 60upx;
	// 	height: 60upx;
	// }

	// .keyword-entry .keyword-text,
	// .keyword-entry .keyword-img {
	// 	height: 80upx;
	// 	display: flex;
	// 	align-items: center;
	// }

	// .keyword-entry .keyword-text {
	// 	width: 90%;
	// }

	// .keyword-entry .keyword-img {
	// 	width: 10%;
	// 	justify-content: center;
	// }

	.keyword-box {
		background-color: #FFFFFF;

		.keyword-block {
			padding: 10upx 0;

			.keyword-list-header {
				padding: 20rpx 30rpx;
				font-size: 27upx;
				font-weight: 700;
				display: flex;
				align-items: center;
				justify-content: space-between;
			}

			.keyword {
				width: 94%;
				padding: 0 30rpx;
				// padding: 3px 3%;
				display: flex;
				flex-flow: wrap;
				justify-content: flex-start;

				view {
					display: flex;
					justify-content: center;
					align-items: center;
					border-radius: 40upx;
					padding: 0 30upx;
					margin: 10upx 20upx 10upx 0;
					height: 60upx;
					font-size: 26upx;
					background-color: #F2F2F2;
					color: #333333;
				}
			}
		}
	}
</style>