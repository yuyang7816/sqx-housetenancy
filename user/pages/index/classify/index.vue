<template>
	<view>
		<u-sticky>

			<view class="flex align-center justify-between " style="background: #FFFFFF;position: relative;">
				<view style="color: #666666;position: absolute;left: 40rpx;z-index:999;font-size: 30rpx;"
					@click="tabIndex(0)" :style="tabind==0?'color:#51D0BA;font-weight:800;':''">推荐</view>
				<u-dropdown ref="uDropdown" @open="open" @close="close" title-size="30" menu-icon="arrow-down-fill"
					menu-icon-size="20">
					<u-dropdown-item title="区域">
						<view class="" style="background-color: #FFFFFF;">
							<view class="slot-qy ">
								<view class="" style="width: 200rpx;background: #F5F5F5;border-radius: 0rpx 10rpx 10rpx 0rpx;">
									<view v-for="(item,index) in listqy" :key="index" class=" padding text-center"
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
								<scroll-view scroll-y="true" style="height: 400rpx;width: 60%;" >
									<view v-for="(item,index) in childrenList" :key="index"
										:style="qychilderIndex==index?'color:#51D0BA':''" class="padding-lr padding-tb-sm"
										@click="changecitys(item.name,index)">
										{{item.name}}
									</view>
								</scroll-view>
							</view>
							<view class="slot-btnr">
								<view class="slotbts" @click="chongzhi">重置</view>
								<view class="slotbt" @click="closeDropdown">确定</view>
							</view>

						</view>
					</u-dropdown-item>
					<u-dropdown-item title="价格">
						<view class="slot-content" style="background-color: #FFFFFF;">
							<view class=" padding-lr padding-top">
								<scroll-view scroll-y="true" style="height: 400rpx;">
									<view v-for="(item,index) in pricelist" :key="index"
										@click="changelist(item,index)">
										<view class="text-center padding-bottom-xl"
											:style="pricendex==index?'color:#51D0BA':'color:#333333'">
											{{item.minMoney}}-{{item.maxMoney}}元
										</view>
									</view>
								</scroll-view>
								<view class="padding-tb">
									<view class="flex align-center justify-center margin-bottom-sm text-lg ">
										{{number}}元
									</view>
									<uv-slider v-model="number" :min="minNumber" :max="manNumber"></uv-slider>
								</view>
					
							</view>
							<view class="flex align-center padding-lr-xl justify-between padding-bottom-xl">
								<view class="slotbts" @click="chongzhiprice">重置</view>
								<view class="morbtn" @click="DropPrice">确定</view>
							</view>
						</view>
					</u-dropdown-item>
					<u-dropdown-item title="户型">
						<view class="slot-content padding-bottom" style="background-color: #FFFFFF;">
							<scroll-view scroll-y="true" style="height: 200rpx;">
								<view class="flex align-center flex-wrap padding ">
									<view class="hxbox" :class="hxIndex==index?'hxact':''"
										@click="changeTab(index,item)" v-for="(item,index) in hxlist" :key="index">
										<view v-if="item.minMoney&&item.maxMoney">
											<view v-if="item.minMoney==item.maxMoney">{{item.maxMoney}}室</view>
											<view v-else-if="item.maxMoney>item.minMoney">{{item.maxMoney}}室</view>
										</view>
										<view v-else-if="item.minMoney">{{item.minMoney}}室以下</view>
										<view v-else-if="item.maxMoney">{{item.maxMoney}}室以上</view>
									</view>
								</view>
							</scroll-view>
							<view style="width: 100%;height: 1rpx;background: #E6E6E6;margin-top:35rpx"></view>
							<view class="flex align-center padding-lr-xl justify-between ">
								<view class="slotbts" @click="chongzhihuxing">重置</view>
								<view class="morbtn " style="margin:35rpx auto;" @click="Droproom">确定</view>
							</view>
						</view>
					</u-dropdown-item>
				</u-dropdown>
			</view>
		</u-sticky>
		<view class="margin-top-sm margin-lr flex flex-wrap justify-between">
			<view class="radius bg-white margin-bottom-sm" v-for="(item,index) in list" :key="index"
				style="width: 330rpx;overflow: hidden;" @click="goDet(item.typeId)">
				<image :src="item.titleImg" style="width: 333rpx;height: 323rpx;" mode="">
				</image>
				<view class="padding-sm">
					<view class="u-line-1 title">{{item.title}}</view>
					<view class="labs">{{item.roomArea}}m² /
						{{item.bedroomCount}}室{{item.livingRoomCount}}厅/ {{item.floor}}层
					</view>
					<view class="price  padding-top-xs">{{item.money}}元/月</view>
				</view>
			</view>
		</view>
		<u-loadmore :status="status" v-if="list.length>0" />
		<empty v-if="list.length==0" />

	</view>
</template>

<script>
	import {
		getDataList
	} from '../../../apis/index.js'
	import empty from '../../../components/empty.vue'
	export default {
		components: {
			empty
		},
		data() {
			return {
				time: '1', //时间
				price: '1', //价格
				juli: '1', //距离
				optionsTime: [{
						label: '由近到远',
						value: '1',
					}, {
						label: '由远到近',
						value: '2',
					}

				],
				optionsPrice: [{
						label: '从低到高',
						value: '1',
					},
					{
						label: '从高到低',
						value: '2',
					},
				],
				optionsJuli: [{
						label: '由近及远',
						value: '1',
					},
					{
						label: '由远及近',
						value: '2',
					},
				],
				classId: '', //分类id
				list: [], //服务list
				page: 1,
				limit: 10,
				pages: 1,
				status: 'loadmore',
				tabind: -1,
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
				priceState:false,
			}
		},
		onLoad(e) {
			this.classId = e.classId
			uni.setNavigationBarTitle({
				title: e.className
			})
			this.gethx()
			this.getcitylist()
			this.getPriceist()
			this.getFabuList()

		},
		//下拉刷新
		onPullDownRefresh() {
			this.page = 1
			this.getFabuList()
		},
		//上拉加载更多
		onReachBottom() {
			if (this.page < this.pages) {
				this.page += 1
				this.status = 'loading'
				this.getFabuList()
			} else {
				this.status = 'loadmore'
			}
		},
		methods: {
			open(index) {
				console.log('open', index)
				this.tabind = -1
				// 展开某个下来菜单时，先关闭原来的其他菜单的高亮
				// 同时内部会自动给当前展开项进行高亮
				this.$refs.uDropdown.highlight();
			},
			close(index) {
				console.log('close', index)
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
			chongzhihuxing(){//户型重置
				this.page = 1
				this.state = 0
				
				this.hxIndex = -1
				this.minBedroomCount = ''
				this.maxBedroomCount =''
				this.getFabuList()
				this.$refs.uDropdown.close();
			},
			chongzhiprice(){//价格重置
				this.page = 1
				this.state = 0
				this.pricendex = 0
				this.minNumber = '0'
				this.manNumber =  '0'
				this.getFabuList()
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
			changecitydts(name, index) { //区域选择地铁站点
				this.street = name
				this.dtchilderIndex = index
			},
			changeqy(index) { //区域地铁切换
				this.tabqyIndex = index
				this.street = ''
				this.qyIndex= 0
				this.qychilderIndex =-1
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
							this.childrenList= res.data[0].childrenList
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
				this.page = 1
				this.state = 1
				this.quyu = ''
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
						this.pricelist = res.data.records
						this.minNumber = res.data.records[0].minMoney
						this.manNumber = res.data.records[0].maxMoney
						this.number = res.data.records[0].maxMoney
					}
				});
			},

			//获取发布列表
			getFabuList() {
				let data = {
					page: this.page,
					limit: this.limit,
					dataType: this.classId, //1整租 2合租 3长租 4短租 5公寓
					isRecommend: this.tabind == 0 ? '1' : '', //推荐传1

					city: uni.getStorageSync('city'), //市
					district: this.state == 1 && this.tabqyIndex == 0 ? this.quyu : '', //区
					street: this.state == 1 && this.tabqyIndex == 0 ? this.street : '', //街道
					metro: this.state == 1 && this.tabqyIndex == 1 ? this.street : '', //地铁
					minMoney: this.state == 1&&this.priceState ? this.minNumber : '', //最小金额
					maxMoney: this.state == 1 &&this.priceState ?this.number : '', //最大金额
					minBedroomCount: this.state == 1 ? this.minBedroomCount : '',
					maxBedroomCount: this.state == 1 ? this.maxBedroomCount : ''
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
						if (this.page == 1) {
							this.list = res.data.records
						} else {
							this.list = [...this.list, ...res.data.records]
						}
					}
				})
			},
			//跳转详情
			goDet(e) {
				uni.navigateTo({
					url: '/pages/index/classify/detail?typeId=' + e
				})
			}
		}
	}
</script>

<style lang="less">
	page {
		background: #F5F7FF;
	}

	::v-deep .u-dropdown__menu {
		padding-left: 140rpx;
	}

	.title {
		font-size: 30rpx;
		font-family: PingFang SC;
		font-weight: bold;
		color: #1A1A1A;
	}

	.labs {
		font-size: 26rpx;
		font-family: PingFang SC;
		font-weight: 500;
		color: #666666;
		margin-top: 10rpx;

	}

	.price {
		font-size: 30rpx;
		font-family: PingFang SC;
		font-weight: bold;
		color: #FF0000;
		margin-top: 10rpx;

		text {
			font-size: 26rpx;

		}
	}

	.btn {
		padding: 5rpx 16rpx;
		color: #666666;
		background: #f2f2f2;
		border-radius: 4px;
		margin-right: 10rpx;
		margin-bottom: 10rpx;
	}

	.slot-qy {
		display: flex;

		.actqy {
			font-size: 28rpx;
			font-family: PingFang SC;
			font-weight: bold;
			color: #51D0BA;
			background: #FFFFFF;
		}
	}

	.slot-btnr {
		display: flex;
		align-items: center;
		justify-content: space-between;
		padding: 30rpx;

		.slotbts {
			width: 300rpx;
			height: 88rpx;
			background: #EBEBEB;
			border-radius: 12rpx;
			font-size: 28rpx;
			font-family: PingFang SC;
			font-weight: bold;
			color: #333333;
			display: flex;
			align-items: center;
			justify-content: center;
		}

		.slotbt {
			width: 300rpx;
			height: 88rpx;
			background: #51D0BA;
			border-radius: 12rpx;
			font-size: 28rpx;
			font-family: PingFang SC;
			font-weight: bold;
			color: #FFFFFF;
			display: flex;
			align-items: center;
			justify-content: center;
		}
	}


	.morbtn {
		width: 300rpx;
		height: 88rpx;
		background: #51D0BA;
		border-radius: 12rpx;
		font-size: 28rpx;
		font-family: PingFang SC;
		font-weight: bold;
		color: #FFFFFF;
		display: flex;
		align-items: center;
		justify-content: center;
		// margin: 20rpx auto;
	}
	
	.slotbts {
		width: 300rpx;
		height: 88rpx;
		background: #EBEBEB;
		border-radius: 12rpx;
		font-size: 28rpx;
		font-family: PingFang SC;
		font-weight: bold;
		color: #333333;
		display: flex;
		align-items: center;
		justify-content: center;
	}

	.hxbox {
		width: 215rpx;
		height: 74rpx;
		border: 1px solid #b9b9b9;
		border-radius: 10rpx;
		font-size: 28rpx;
		font-family: PingFang SC;
		font-weight: 500;
		color: #333333;
		display: flex;
		align-items: center;
		justify-content: center;
		margin-right: 15rpx;
		margin-bottom: 20rpx;
	}

	.hxact {
		background: #E3E9FF;
		border: 1px solid #51D0BA;
		border-radius: 10rpx;
		color: #51D0BA;
	}
</style>