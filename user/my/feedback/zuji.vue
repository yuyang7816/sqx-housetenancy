 <template>
 	<view style="padding-bottom: 60rpx;">
 		<view class="demo-warter" v-for="(item, index1) in list" :key="index1" v-if="item.zfRoomType"
 			@click="goNav(item.zfRoomType)">
 			<view class="demo-warterHead">
 				<view class="demo-warterHead_Title">
 					{{item.zfRoomType.title}}·{{item.zfRoomType.bedroomCount}}室{{item.zfRoomType.livingRoomCount}}厅
 				</view>
 				<view class="demo-warterHead_Price"><text>{{item.zfRoomType.money}}</text>元/月</view>
 			</view>
 			<view class="demo-warterInfo">
 				<text>{{item.zfRoomType.floor}}层</text>
 				<view class="lins"></view>
 				<text>总楼层{{item.zfRoomType.maxFloor}}层</text>
 				<view class="lins"></view>
 				<text>{{item.zfRoomType.roomArea}}m²</text>
 			</view>

 			<view class="demo-warterLable">
 				<view class="label" v-for="(itelabel,index2) in item.zfRoomType.commonFacilities" :key="index2">
 					{{itelabel}}
 				</view>
 			</view>
 			<view class="demo-warterImg">
 				<image :src="Image" v-for="(Image,index3) in item.zfRoomType.roomImg" :key="index3" mode="aspectFill">
 				</image>
 			</view>
 		</view>

 		<u-loadmore style="padding-top: 20rpx;" v-if="list.length!=0" :status="status" />
 		<empty v-if="list.length==0" style="height: 50vh;" height="50vh" />


 		<view class="flex align-center justify-center margin-top" v-if="orderlist.length!=0">
 			<u-icon name="star-fill" color="red"></u-icon>
 			<u-icon name="star-fill" color="red"></u-icon>
 			<view class="tutitle">推荐好房</view>
 			<u-icon name="star-fill" color="red"></u-icon>
 			<u-icon name="star-fill" color="red"></u-icon>
 		</view>
 		<view class="demo-warter" v-for="(item, index4) in orderlist" :key="index4" @click="goNav(item)"
 			v-if="orderlist.length!=0">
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
 				<view class="label" v-for="(itelabel,index5) in item.commonFacilities" :key="index5">
 					{{itelabel}}
 				</view>
 			</view>
 			<view class="demo-warterImg">
 				<image :src="Image" v-for="(Image,ind) in item.roomImg" :key="ind" mode="aspectFill">
 				</image>
 			</view>
 		</view>

 	</view>
 </template>

 <script>
 	import {
 		getDataList,
 	} from '@/apis/index.js'
 	import {
 		getMyBrowse,
 		deleteBrowse
 	} from '@/apis/my.js'
 	import empty from '../../components/empty.vue'
 	export default {
 		components: {
 			empty
 		},
 		data() {
 			return {
 				list: [],
 				page: 1,
 				pages: 1,
 				limit: 10,
 				status: 'loadmore',
 				orderlist: []
 			}
 		},
 		onLoad() {
 			uni.showLoading({
 				title: '加载中...'
 			})
 			this.getBrowseList()
 			this.getFabuList()
 		},
 		onPullDownRefresh() {
 			this.page = 1
 			this.getBrowseList()
 			this.getFabuList()
 		},
 		onReachBottom() {
 			if (this.page < this.pages) {
 				this.page = this.page + 1;
 				this.status = 'loading'
 				this.getBrowseList()
 				this.getFabuList()
 			} else {
 				this.status = 'nomore'
 			}
 		},
 		methods: {
 			//获取推荐列表
 			getFabuList() {
 				let data = {
 					page: this.page,
 					limit: this.limit,
 					city: uni.getStorageSync('city'),
 					isRecommend: 1, //推荐传1
 				}
 				getDataList(data).then(res => {
 					uni.hideLoading();
 					uni.stopPullDownRefresh();
 					if (res && res.code == 0) {
 						res.data.records.forEach(d => {
 							if (d.roomImg) {
 								let roomImg = d.roomImg.split(',')
 								d.roomImg = roomImg.splice(0, 3)
 							}
 							if (d.commonFacilities) {
 								d.commonFacilities = d.commonFacilities.split(
 									',')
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
 			goNav(item) {
 				if (item.status == 2 && item.isEnable == 1) {
 					uni.navigateTo({
 						url: '/pages/index/classify/detail?typeId=' + item.typeId
 					})
 				} else {
 					uni.showToast({
 						title: '当前房源已下架',
 						icon: 'none'
 					})
 				}
 			},
 			//删除浏览记录
 			deleteJilu(browseId) {
 				let that = this
 				uni.showModal({
 					title: '提示',
 					content: '确认删除吗？',
 					complete(ret) {
 						if (ret.confirm) {
 							let data = {
 								browseId: browseId
 							}
 							deleteBrowse(data).then(res => {
 								if (res.code == 0) {
 									uni.showToast({
 										title: '已删除'
 									})
 									that.getBrowseList()
 								} else {
 									uni.showToast({
 										title: res.msg,
 										icon: 'none'
 									})
 								}
 							})
 						}
 					}
 				})

 			},
 			//获取浏览记录
 			getBrowseList() {
 				let data = {
 					page: this.page,
 					limit: this.limit,
 					type: 1
 				}
 				getMyBrowse(data).then(res => {
 					uni.stopPullDownRefresh()
 					uni.hideLoading()
 					if (res.code == 0) {
 						this.pages = res.data.pages
 						if (this.page == this.pages) {
 							this.status = 'nomore'
 						} else {
 							this.status = 'loadmore'
 						}
 						res.data.records.forEach(d => {
 							if (d.zfRoomType) {
 								if (d.zfRoomType.roomImg) {
 									let roomImg = d.zfRoomType.roomImg.split(',')
 									d.zfRoomType.roomImg = roomImg.splice(0, 3)
 								}
 								if (d.zfRoomType.commonFacilities) {
 									d.zfRoomType.commonFacilities = d.zfRoomType.commonFacilities.split(
 										',')
 								}

 							}

 						})
 						if (this.page == 1) {
 							this.list = res.data.records
 						} else {
 							this.list = [...this.list, ...res.data.records]
 						}
 					} else {
 						this.list = []
 					}
 				})
 			},
 		}
 	}
 </script>

 <style lang="less">
 	page {
 		background: #F5F7FF;
 	}

 	.bg {
 		background: #ffffff;
 		/* border-bottom: 1px solid #f5f5f5; */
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
 </style>