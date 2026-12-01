<!-- 菜单悬浮的原理: 通过给菜单添加position:sticky实现, 用法超简单, 仅APP端的低端机不兼容 https://caniuse.com/#feat=css-sticky -->
<template>
	<view>
		<u-sticky h5-nav-height="0">
			<!-- 只能有一个根元素 -->
			<u-tabs :list="list" :is-scroll="false" active-color="#51D0BA" :current="current" @change="change"></u-tabs>
		</u-sticky>

		<view class="demo-warter" v-for="(item, index) in myDataList" :key="index" @click.stop="goNav('/pages/index/classify/detail?typeId='+item.typeId)">
			<view class="demo-warterState">
				<view class="demo-warterState_Data">{{item.createTime}}</view>
				<view v-if="item.status==1" class="demo-warterState_Tit">审核中</view>
				<view v-if="item.status==2" class="demo-warterState_Tit">已通过</view>
				<view v-if="item.status==3" class="demo-warterState_Tit" style="color: red;">审核失败</view>
				<view v-if="item.status==4" class="demo-warterState_Tit" style="color: red;">已封禁</view>
				<view v-if="item.status==5" class="demo-warterState_Tit">已租赁</view>
			</view>
			<view class="demo-warterHead">
				<view class="demo-warterHead_Title">{{item.title}}·{{item.bedroomCount}}室{{item.livingRoomCount}}厅
				</view>
				<view class="demo-warterHead_Price"><text>{{item.money}}</text>元/月</view>
			</view>
			<view class="demo-warterInfo">
				<text>{{item.floor}}层</text>
				<view class="lins"></view>
				<text>总楼层{{item.maxFloor}}层</text>
				<view class="lins"></view>
				<text>{{item.roomArea}}m²</text>
				<view class="lins" v-if="item.inventory"></view>
				<text v-if="item.inventory">现库存{{item.inventory}}</text>
				<view class="lins" v-if="item.browseCount"></view>
				<text v-if="item.browseCount">{{item.browseCount}}人浏览</text>
				
			</view>

			<view class="demo-warterLable">
				<view class="label" v-for="(itelabel,indlabel) in item.commonFacilities" :key="indlabel">
					{{itelabel}}
				</view>
			</view>
			<view class="demo-warterImg">
				<image :src="Image" v-for="(Image,ind) in item.roomImg" :key="ind" mode="aspectFill"></image>
			</view>
			<view v-if="item.examineRemarks&&item.status==3" style="color: red;margin-top:15rpx;">
				拒绝理由：{{item.examineRemarks}}</view>
			<view class="flex justify-end margin-top flex-wrap">
				<view class="btn " v-if="item.isEnable==1&&item.status==2" @click.stop="rentFu(item.typeId,item.status)">租赁
				</view>
				<view class="btn " v-if="item.status==5" @click="rentFu(item.typeId,item.status)">取消租赁</view>

				<view class="btn1" v-if="item.isEnable==1&&item.status==2" @click.stop="downFu(item.typeId,item.isEnable)">下架
				</view>
				<view class="btn" v-if="item.isEnable==0&&item.status==2" @click.stop="downFu(item.typeId,item.isEnable)">上架
				</view>
				<view class="btn margin-left-sm" v-if="item.status!=1" @click.stop="updateHouse(item,1)">编辑</view>
				<view class="btn1" v-if="item.status!=2" @click="deleteFw(item.typeId)">删除</view>
				<view class="btn margin-left-sm" @click.stop="openSku(item)">修改库存</view>
				<view class="btn margin-left-sm" @click.stop="updateHouse(item,2)">复制房源</view>

			</view>
		</view>

		<view v-if="myDataList.length==0" style="background: #FFFFFF;">
			<view class="centre">
				<image src="../../static/images/empty.png" mode=""></image>
				<view class="tips">
					暂无房源
				</view>
				<view class="fabubtns" @click="gotoFabu">立即发布</view>
			</view>
		</view>

		<u-popup v-model="show" mode="center" border-radius="24" width="650rpx" :closeable="true">
			<view class="padding">
				<view class=" text-lg text-bold margin-bottom text-center">修改库存</view>
				<view class="guigbox">
					<u-input v-model="inventory" type="number" />
				</view>

				<view class="guigbtn " @click="updeteSku">确认</view>
			</view>
		</u-popup>


		<!-- <view class="fabuBtn" @click="gotoFabu()">
			<image src="../static/task/fabu1.png" style="width: 148upx;height: 149upx;"></image>
		</view> -->
	</view>
</template>

<script>
	import {
		getMyDataList,
		getClassList,
		submit,
		deleteData,
		cancelShow
	} from '@/apis/fabu.js'
	import empty from '@/components/empty.vue'
	export default {
		components: {
			empty
		},
		data() {
			return {
				list: [{
					name: '全部',
					index: ''
				}, {
					name: '审核中',
					index: '1'
				}, {
					name: '已通过',
					index: '2'
				}, {
					name: '审核失败',
					index: '3'
				}, {
					name: '已封禁',
					index: '4'
				}, {
					name: '已租赁',
					index: '5'
				}],
				current: 0,

				tabIndex: 0, // tab下标
				page: 1,
				limit: 10,
				classId: '',
				typeList: [],
				myDataList: [],
				count: '',
				maxfabu: 0,
				show: false,
				inventory: '',
				typeId:''
			}
		},
		onLoad(option) {
			if (option.index) {
				this.current = option.index
				this.getFabuList();
			}
		},
		onShow() {
			this.maxfabu = this.$queue.getData('maxfabu')
			//分类列表
			uni.showLoading({
				title: '加载中'
			})
			this.getFabuList();

		},
		onPullDownRefresh() {
			this.page = 1
			this.getFabuList();
		},
		onReachBottom() {
			if (this.count == this.page) {
				uni.showToast({
					title: '没有更多了',
					icon: 'none'
				})
			} else {
				this.page += 1
				this.getFabuList();
			}
		},
		methods: {
			// 打开修改规格弹框
			openSku(e){
				this.inventory = e.inventory?e.inventory:''
				this.typeId = e.typeId
				this.show = true
			},
			// 修改规格
			updeteSku(){
				console.log(this.inventory)
				if(this.inventory==''){
					uni.showToast({
						title:'请输入库存',
						icon:'none'
					})
					return
				}
				this.show = false
				let _this = this
				uni.showModal({
					title: '提示',
					content: '确认修改房源库存吗',
					complete(ret) {
						if (ret.confirm) {
							let data = {
								typeId: _this.typeId,
								inventory:_this.inventory 
							}
							_this.$Request.postT('/app/zfRoomType/updateRoomTypeInventory', data).then(res => {
								// cancelShow(data).then(res => {
								if (res && res.code == 0) {
									_this.page = 1
									_this.getFabuList();
								} else {
									uni.showToast({
										title: res.msg,
										icon: 'error'
									})
								}
							})
						}
					}
				})
			},
			// 跳转详情
			goNav(url){
				uni.navigateTo({
					url
				})
			},
			rentFu(typeId, status) {
				let _this = this
				let content = ''
				if (status == 2) {
					content = '确认房源已租吗？'
				} else {
					content = '确定取消租赁吗？'
				}
				uni.showModal({
					title: '提示',
					content: content,
					complete(ret) {
						if (ret.confirm) {
							let data = {
								typeId: typeId
							}
							_this.$Request.postT('/app/zfRoomType/updateRoomStatus', data).then(res => {
								// cancelShow(data).then(res => {
								if (res && res.code == 0) {
									if (status == 2) {
										uni.showToast({
											title: '已租赁'
										})
									} else {
										uni.showToast({
											title: '取消租赁'
										})
									}
									_this.page = 1
									_this.getFabuList();
								} else {
									uni.showToast({
										title: res.msg,
										icon: 'error'
									})
								}
							})
						}
					}
				})
			},
			// tab切换
			change(index) {
				console.log(index)
				this.current = index;
				this.page = 1
				this.getFabuList()
			},
			//下架服务index
			downFu(typeId, index) {
				let _this = this
				let content = ''
				if (index == 1) {
					content = '确定要下架房源吗？'
				} else {
					content = '确定要上架房源吗？'
				}
				uni.showModal({
					title: '提示',
					content: content,
					complete(ret) {
						if (ret.confirm) {
							let data = {
								typeId: typeId
							}
							cancelShow(data).then(res => {
								if (res && res.code == 0) {
									if (index == 1) {
										uni.showToast({
											title: '已下架'
										})
									} else {
										uni.showToast({
											title: '已上架'
										})
									}
									_this.page = 1
									_this.getFabuList();
								} else {
									uni.showToast({
										title: res.msg,
										icon: 'error'
									})
								}
							})
						} else {
							// uni.showToast({
							// 	title:'已取消',
							// 	icon:'none'
							// })
						}
					}
				})
			},
			//删除服务
			deleteFw(typeId) {
				let _this = this
				uni.showModal({
					title: '提示',
					content: '确定要删除此服务吗？',
					complete(ret) {
						if (ret.confirm) {
							let data = {
								typeId: typeId
							}
							deleteData(data).then(res => {
								if (res && res.code == 0) {
									uni.showToast({
										title: '已删除'
									})
									_this.page = 1
									_this.getFabuList();
								} else {
									uni.showToast({
										title: res.msg,
										icon: 'error'
									})
								}
							})
						} else {
							// uni.showToast({
							// 	title:'已取消',
							// 	icon:'none'
							// })
						}
					}
				})
			},
			//提交
			submitSh(dataId) {
				let data = {
					dataId: dataId
				}
				submit(data).then(res => {
					if (res && res.code == 0) {
						uni.showToast({
							title: '提交成功'
						})
						this.page = 1
						this.getFabuList();
					} else {
						uni.showToast({
							title: res.msg,
							icon: 'error'
						})
					}
				})
			},
			updateHouse(e, type) {
				console.log(e)
				uni.navigateTo({
					url: '/my/publish/Housing?typeId=' + e.typeId + '&type=' + type
				})
			},
			gotoFabu() {
				this.$Request.getT('/app/zfRoomType/getZfInfo').then(res => {
					if (res.code == 0 && res.data) {
						if (res.data.allCount < this.maxfabu) {
							uni.navigateTo({
								url: '/my/publish/Housing'
							})
						} else {
							uni.showModal({
								title: '提示',
								content: '您的免费发布次数已达上线,开通会员可享受更多特权',
								success: function(res) {
									if (res.confirm) {
										console.log('用户点击确定');
										uni.navigateTo({
											url: '/my/vip/index'
										})
									} else if (res.cancel) {
										console.log('用户点击取消');
									}
								}
							})
						}
					}
				});

			},

			//获取发布列表
			getFabuList() {
				let status = this.list[this.current].index
				let data = {
					page: this.page,
					limit: this.limit,
					status: status,
				}
				getMyDataList(data).then(res => {
					uni.hideLoading();
					uni.stopPullDownRefresh();
					if (res && res.code == 0) {
						this.count = res.data.pages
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
							this.myDataList = res.data.records
						} else {
							this.myDataList = [...this.myDataList, ...res.data.records]
						}
					}
				})
			},

		}
	}
</script>

<style lang="scss">
	page {
		background-color: #F7F7F7;
	}

	.demo-warter {
		width: 686rpx;
		height: auto;
		background: #FFFFFF;
		border-radius: 24rpx;
		margin: 20rpx auto;
		padding: 30rpx;

		.demo-warterState {
			display: flex;
			align-items: center;
			justify-content: space-between;
			padding-bottom: 20rpx;

			.demo-warterState_Data {
				font-family: PingFang SC;
				font-weight: 500;
				font-size: 26rpx;
				color: #999999;
			}

			.demo-warterState_Tit {
				font-family: PingFang SC;
				font-weight: 800;
				font-size: 32rpx;
				color: #51D0BA;
			}
		}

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


	.btn {
		// width: 113rpx;
		padding: 0 20rpx;
		height: 53rpx;
		background: #51D0BA;
		border-radius: 27rpx;
		font-size: 24rpx;
		font-family: PingFang SC;
		font-weight: 500;
		color: #FFFFFF;
		display: flex;
		align-items: center;
		justify-content: center;
		margin-bottom: 20rpx;
	}


	.btn1 {
		width: 113rpx;
		height: 53rpx;
		background: #CCCCCC;
		border-radius: 27rpx;
		font-size: 24rpx;
		font-family: PingFang SC;
		font-weight: 500;
		color: #FFFFFF;
		display: flex;
		align-items: center;
		justify-content: center;
		margin-left: 30rpx;
	}

	.centre {
		position: absolute;
		left: 0;
		top: 400rpx;
		right: 0;
		bottom: 0;
		margin: auto;
		text-align: center;

		font-size: 32rpx;

		image {
			width: 340rpx;
			height: 270rpx;
			margin: 0 auto 20rpx;
		}

		.tips {
			font-size: 32rpx;
			color: #2F3044;
			margin-top: 20rpx;
			font-weight: 700;
		}

		.btn {
			margin: 80rpx auto;
			width: 600rpx;
			border-radius: 32rpx;
			line-height: 90rpx;
			color: #ffffff;
			font-size: 34rpx;
			background: #51D0BA;
		}

		.fabubtns {
			width: 335rpx;
			height: 88rpx;
			background: #51D0BA;
			border-radius: 12rpx;
			color: #FFFFFF;
			display: flex;
			align-items: center;
			justify-content: center;
			margin: 30rpx auto;
		}
	}
	.guigbox{
		background: #f4f4f4;
		border-radius: 12rpx;
		padding: 6rpx 20rpx;
	}
	.guigbtn{
		width: 100%;
		height: 88rpx;
		background: #51D0BA;
		border-radius: 12rpx;
		color: #FFFFFF;
		display: flex;
		align-items: center;
		justify-content: center;
		margin: 60rpx 0 0;
	}
</style>