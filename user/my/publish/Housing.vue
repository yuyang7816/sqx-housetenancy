<template>
	<view style="padding-bottom: 160rpx;">
		<view class="box">
			<view class="boxItem">
				<view class="boxItem_title">小区名称</view>
				<view class="boxItem_Input">
					<u-input v-model="fromJson.title" placeholder="请输入小区名称" input-align="right" />
				</view>
			</view>
			<view class="boxItem">
				<view class="boxItem_title">小区地址</view>
				<view class="boxItem_Input padding-tb-sm" @click="openMap">
					<view v-if="fromJson.address">{{fromJson.address}}</view>
					<view class="input-placeholder" v-else>请选择小区地址</view>
					<u-icon name="arrow-right" color="#CCCCCC" size="28"></u-icon>
					<!-- <u-input v-model="fromJson.address" placeholder="请选择小区地址" input-align="right" @click="openMap" /> -->
				</view>
			</view>
			<view class="boxItem">
				<view class="boxItem_title">房屋面积（m²）</view>
				<view class="boxItem_Input">
					<u-input v-model="fromJson.roomArea" placeholder="请输入房屋面积" input-align="right" />
				</view>
			</view>
			<view class="boxItem">
				<view class="boxItem_title">户型</view>
				<view class="boxItem_Input padding-tb-sm" @click="hxshow = true">
					<view v-if="roomCount">{{roomCount}}</view>
					<view class="input-placeholder" v-else>请选择户型</view>
					<!-- <u-input v-model="roomCount" placeholder="请选择户型" input-align="right" /> -->
					<u-icon name="arrow-right" color="#CCCCCC" size="28"></u-icon>
				</view>
			</view>
			<view class="boxItem">
				<view class="boxItem_title">楼层/总楼层</view>
				<view class="boxItem_Input padding-tb-sm" @click="floorShow = true">
					<view v-if="floor">{{floor}}</view>
					<view class="input-placeholder" v-else>请选择楼层</view>
					<!-- <u-input v-model="floor" placeholder="请选择楼层高低" input-align="right" /> -->
					<u-icon name="arrow-right" color="#CCCCCC" size="28"></u-icon>
				</view>
			</view>
			<view class="boxItem">
				<view class="boxItem_title">月租金（元）</view>
				<view class="boxItem_Input">
					<u-input v-model="fromJson.money" placeholder="请输入月租金" input-align="right" />
				</view>
			</view>
			<view class="boxItem">
				<view class="boxItem_title">押金</view>
				<view class="boxItem_Input padding-tb-sm" @click="paytypeshow = true">
					<view v-if="fromJson.payWay">{{fromJson.payWay}}</view>
					<view class="input-placeholder" v-else>请选择押金类型</view>
					<!-- <u-input v-model="fromJson.payWay" placeholder="请选择押金类型" input-align="right" /> -->
					<u-icon name="arrow-right" color="#CCCCCC" size="28"></u-icon>
				</view>
			</view>
			<view class="boxItem">
				<view class="boxItem_title">总库存</view>
				<view class="boxItem_Input">
					<u-input v-model="fromJson.sumInventory" placeholder="请输入总库存" input-align="right" />
				</view>
			</view>
			<view class="boxItem">
				<view class="boxItem_title">现库存</view>
				<view class="boxItem_Input">
					<u-input v-model="fromJson.inventory" placeholder="请输入库存" input-align="right" />
				</view>
			</view>
			<view class="boxItem">
				<view class="boxItem_title">所在街道</view>
				<view class="boxItem_Input padding-tb-sm" @click="streetshow = true">
					<view v-if="fromJson.street">{{fromJson.street}}</view>
					<view class="input-placeholder" v-else>请选择</view>
					<u-icon name="arrow-right" color="#CCCCCC" size="28"></u-icon>
				</view>
			</view>
			<view class="boxItem" style="border-bottom: none;">
				<view class="boxItem_title">附近地铁站</view>
				<view class="boxItem_Input padding-tb-sm" @click="metroshow = true">
					<view v-if="fromJson.metro">{{fromJson.metro}}</view>
					<view class="input-placeholder" v-else>请选择</view>
					<u-icon name="arrow-right" color="#CCCCCC" size="28"></u-icon>
				</view>
			</view>
		</view>


		<view class="labelbox">
			<view class="labelbox_title">配置</view>
			<view class="labelbox_box">
				<view v-for="(item,index) in roomlist" :key="index" class="labelbox_boxItem"
					:class="item.checked?'labelbox_boxAct':''" @click="changeRoom(index)">
					{{item.value}}
				</view>
				<view class="labelbox_boxItem" style="height: 0;margin: 0;border: none;"></view>
			</view>
		</view>

		<view class="labelbox">
			<view class="labelbox_title">亮点</view>
			<view class="labelbox_box">
				<view v-for="(item,index) in Highlightslist" :key="index" class="labelbox_boxItem"
					:class="item.checked?'labelbox_boxAct':''" @click="changeHighlights(index)">
					{{item.value}}
				</view>
			</view>
		</view>
		<!-- <view class="houseremk">
			<view class="flex align-center justify-between">
				<view class="name">房源描述</view>
				<view class="text-sm" style="color:#333333;" @click="houseremkShow = true">
					查看填写规范
					<u-icon name="arrow-right" size="22" color="#999999"></u-icon>
				</view>
			</view>
			<view>
				<u-input v-model="fromJson.zfDescribe" type="textarea" :border="false" height="200" :auto-height="true"
					placeholder-style="color:#666666;" placeholder="遵守房源描述规范，杜绝房源下架风险  比如房源位置 房 源周边设施 房子内部设施，使用规范等。"
					maxlength="-1" :clearable="false" />
			</view>
		</view> -->

		<view class="imagebox">
			<view class="imagebox_title">房源图片</view>
			<view class="imagebox_tit">遵守图片上传规范，杜绝房源下架风险</view>
			<view class="flex flex-wrap align-end">
				<view class="flex flex-wrap" v-if="RoomImg.length!=0">
					<view v-for="(item,index) in RoomImg" :key="index" style="position: relative;"
						@click="ViewImage(index,img)" class="margin-right-xs margin-top-sm">
						<image :src="item" style="width: 200rpx;height:200rpx;border-radius: 12rpx;"></image>
						<view class="closeicon" @click.stop="DelImg(index)">
							<u-icon name="close-circle" color="#d00d0d" size="40"></u-icon>
						</view>
					</view>
				</view>
				<view class="imageboxs " @click="ChooseImage" v-if="RoomImg.length<=8">
					<view class="text-center">
						<image src="../static/phto.png" style="width: 52rpx;height: 44rpx;"></image>
						<view class="imgtit"><text>*</text>添加室内图</view>
					</view>
				</view>
			</view>

			<view class="flex flex-wrap align-end">
				<view class="flex flex-wrap" v-if="fromJson.roomVideoUrl">
					<view style="position: relative;" class="margin-right-xs margin-top-sm">
						<video :src="fromJson.roomVideoUrl"
							style="width: 200rpx;height:200rpx;border-radius: 12rpx;"></video>
						<view class="closeicon" @click.stop="DelVideo">
							<u-icon name="close-circle" color="#d00d0d" size="40"></u-icon>
						</view>
					</view>
				</view>
				<view class="imageboxs " @click="ViewVideo" v-else>
					<view class="text-center">
						<image src="../static/phto.png" style="width: 52rpx;height: 44rpx;"></image>
						<view class="imgtit">添加视频(选传)</view>
					</view>
				</view>
			</view>

		</view>

		<view class="taber">
			<view class="btn" @click="submit()">发布房源</view>
		</view>

		<!-- 户型 -->
		<u-select v-model="hxshow" mode="mutil-column" :list="hxlist" @confirm="confirmhx"></u-select>

		<!-- 楼层 -->
		<u-select v-model="floorShow" mode="mutil-column" :list="floorlist" @confirm="confirmfloor"></u-select>

		<!-- 押金 -->
		<u-select v-model="paytypeshow" mode="mutil-column" :list="paytypelist" @confirm="confirmpaytype"></u-select>

		<!-- 街道 -->
		<u-select v-model="streetshow" mode="mutil-column-auto" :list="streetlist" @confirm="confirmstreet"
			label-name="name" child-name="childrenList"></u-select>

		<!-- 地铁 -->
		<u-select v-model="metroshow" mode="mutil-column-auto" :list="metrolist" @confirm="confirmmetro"
			label-name="name" child-name="childrenList" value-name="infoId"></u-select>

		<!-- 房源描述填写规范 弹框 -->
		<u-popup v-model="houseremkShow" mode="bottom" border-radius="24" width="500rpx" :closeable="true">
			<view class="padding">
				<view class=" text-lg text-bold margin-bottom">房源描述填写规范</view>
				<view style="width: 100%;height: 1rpx;background: #E6E6E6;"></view>
				<scroll-view  scroll-y="true" class="scroll-Y margin-top">
					<view class="margin-bottom" v-html="dycontent"></view>

				</scroll-view>

				<view class="imageback margin-top" @click="houseremkShow = false">返回</view>
			</view>
		</u-popup>
	</view>
</template>

<script>
	export default {
		data() {
			return {
				fromJson: {
					title: '', //小区名称
					address: '', //小区地址
					lat: '', //经度
					lng: '', //纬度
					province: '', //省
					city: '', //市
					district: '', //区
					roomArea: '', //房屋面积
					bedroomCount: '', //室数量
					livingRoomCount: '', //厅数量
					toiletCount: '', //卫数量
					floor: '', //楼层
					maxFloor: '', //总楼层
					money: '', //月租金
					payWay: '', //押金
					bedroomFacilities: '',
					commonFacilities: '',
					roomImg: '', //室内图
					roomVideoUrl: '', //视频
					metroLine: '', //地铁id
					metro: '', //地铁
					district: '', //街道id
					street: '', //街道
					zfDescribe:'',
					sumInventory:'',//总库存
					inventory:'',//库存

				},
				roomCount: '', //户型
				hxshow: false,
				hxlist: [],
				floor: '', //楼层
				floorShow: false,
				floorlist: [],
				paytypeshow: false, //押金弹框
				paytypelist: [],

				roomlist: [], //配置
				Highlightslist: [], //亮点

				RoomImg: [], //室内图
				streetshow: false,
				streetlist: [],
				metroshow: false,
				metrolist: [],
				typeId: '',
				houseShow: false, //房源规范弹框
				houseremkShow: false, //房源描述填写弹框
				dycontent: '', //房源文本规范
				type:''

			}
		},
		onLoad(option) {
			this.typeId = option.typeId
			this.type = option.type
			if (option.typeId) {
				this.getMubanlist()
			}
			// 房源描述填写规范:311
			this.$Request.getT('/app/common/type/311').then(res => {
				if (res.code == 0) {
					if (res.data && res.data.value) {
						this.dycontent = res.data.value
					}
				}
			});
			this.gethx() //获取户型
			this.getfloor() //获取楼层
			this.getpayType() // 获取押金类型列表
			this.getRoom() //获取配置
			this.getHighlights() //获取亮点
			this.getmetro() //获取地铁
			this.getstreet() //获取街道
		},
		onShow() {
			
		},
		methods: {
			//获取并处理数据
			getMubanlist() {
				let data = {
					typeId: this.typeId
				}
				this.$Request.getT('/app/zfRoomType/getRoomTypeById', data).then(res => {
					// getTableByClassId(data).then(res => {
					if (res.code === 0) {
						this.fromJson = res.data
						
						if (this.fromJson.roomImg) {
							this.RoomImg = this.fromJson.roomImg.split(',')
						}
						this.floor = this.fromJson.floor + '层/' + this.fromJson.maxFloor + '层'
						this.roomCount = this.fromJson.bedroomCount + '室' + this.fromJson.livingRoomCount + '厅' +
							this.fromJson.toiletCount + '卫'

						this.bedroomFacilities = this.fromJson.bedroomFacilities
						this.commonFacilities = this.fromJson.commonFacilities

						if (this.fromJson.dataType) {
							this.dataType = this.fromJson.dataType
						}
						this.getRoom()
						this.getHighlights()
					}
				})
			},
			confirmmetro(e) {
				console.log(e)
				this.fromJson.metroLine = e[0].value //  地铁线路的id
				this.fromJson.metro = e[1].label
			},
			getmetro() { //获取地铁
				let name = uni.getStorageSync('city')
				this.$Request.getT('/app/cityInfo/getCityInfoList?type=2&name=' + name).then(res => {
					if (res.code == 0) {
						let childrenList = res.data
						childrenList.map((item, index) => {
							item.label = item.name
							item.value = index
						})

						this.metrolist = childrenList
					}
				});
			},
			confirmstreet(e) {
				console.log(e)
				this.fromJson.district = e[0].label
				this.fromJson.street = e[1].label
			},
			getstreet() { //获取街道
				let name = uni.getStorageSync('city')
				this.$Request.getT('/app/cityInfo/getCityInfoList?type=1&name=' + name).then(res => {
					if (res.code == 0) {
						res.data.map((item, index) => {
							item.label = item.name
							item.value = index
						})

						this.streetlist = res.data
					}
				});
			},
			//预览图片
			ViewImage(index, url) {
				uni.previewImage({
					current: index,
					urls: url
				})
			},
			openMap() {
				let that = this
				uni.chooseLocation({
					success: function(res) {
						console.log('位置名称：' + res.name);
						console.log('详细地址：' + res.address);
						console.log('纬度：' + res.latitude);
						console.log('经度：' + res.longitude);
						that.fromJson.address = res.address
						that.fromJson.lat = res.latitude
						that.fromJson.lng = res.longitude
						that.selectCity(res.longitude, res.latitude)
					}
				});
			},
			//根据经纬度获取城市地址
			selectCity(longitude, latitude) {
				let that = this
				let data = {
					lat: latitude,
					lng: longitude
				}
				that.$Request.getT('/app/Login/selectCity', data).then(res => {
					// getSelectCity(data).then(res => {
					if (res.code == 0 && res.data) {
						that.fromJson.province = res.data.province
						that.fromJson.city = res.data.city
						that.fromJson.district = res.data.district

					}
				})
			},
			confirmhx(e) {
				console.log(e)
				this.roomCount = e[0].label + e[1].label + e[2].label
				this.fromJson.bedroomCount = e[0].value
				this.fromJson.livingRoomCount = e[1].value
				this.fromJson.toiletCount = e[2].value
			},
			gethx() { //获取户型
				this.$Request.getT('/app/dict/getDictList?name=房型-室数量').then(res => {
					if (res.code == 0) {
						res.data.map(item => {
							item.label = item.value + '室'

						})
						this.$Request.getT('/app/dict/getDictList?name=房型-厅数量').then(red => {
							if (red.code == 0) {
								red.data.map(item => {
									item.label = item.value + '厅'
								})
								this.$Request.getT('/app/dict/getDictList?name=房型-卫数量').then(rea => {
									if (rea.code == 0) {
										rea.data.map(item => {
											item.label = item.value + '卫'
										})
										this.hxlist = [res.data, red.data, rea.data]
									}
								});
							}
						});
					}
				});
			},
			// 选择楼层
			confirmfloor(e) {
				console.log(e)
				this.floor = e[0].label + '/' + e[1].label
				this.fromJson.floor = e[0].value
				this.fromJson.maxFloor = e[1].value
			},
			getfloor() { //获取户型
				let arrfloor = []
				for (var i = 0; i < 34; i++) {
					let data = {
						label: i + 1 + '层',
						value: i + 1
					}
					arrfloor.push(data)
				}
				this.floorlist = [arrfloor, arrfloor]
				// console.log(this.floorlist )
			},
			// 选择押金
			confirmpaytype(e) {
				console.log(e)
				this.fromJson.payWay = e[0].label
			},
			// 获取押金类型列表
			getpayType() { //获取付款方式
				this.$Request.getT('/app/dict/getDictList?name=付款方式').then(res => {
					if (res.code == 0) {
						res.data.map(item => {
							item.label = item.value
						})
						this.paytypelist = [res.data]


					}
				});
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
						if (this.fromJson && this.fromJson.bedroomFacilities) {
							let room = res.data
							let bedroomFacilities = this.fromJson.bedroomFacilities.split(',')

							for (var i = 0; i < room.length; i++) {
								room[i].checked = false
								for (var a = 0; a < bedroomFacilities.length; a++) {
									if (room[i].value == bedroomFacilities[a]) {
										room[i].checked = true
									}
								}
							}
							this.roomlist = room

						} else {
							res.data.map(item => {
								item.checked = false
							})
							this.roomlist = res.data
						}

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
						if (this.fromJson && this.fromJson.commonFacilities) {
							let Highlights = res.data
							let commonFacilities = this.fromJson.commonFacilities.split(',')

							for (var i = 0; i < Highlights.length; i++) {
								Highlights[i].checked = false
								for (var a = 0; a < commonFacilities.length; a++) {
									if (Highlights[i].value == commonFacilities[a]) {
										Highlights[i].checked = true
									}
								}
							}
							this.Highlightslist = Highlights

						} else {
							res.data.map(item => {
								item.checked = false
							})
							this.Highlightslist = res.data
						}

					}
				});
			},
			//详情图上传
			ChooseImage() {
				uni.chooseImage({
					count: 8 - this.RoomImg.length, //默认9
					sizeType: ['original', 'compressed'], //可以指定是原图还是压缩图，默认二者都有
					sourceType: ['album', 'camera'], //从相册选择
					success: (res) => {
						this.$queue.showLoading("上传中...");
						for (let i = 0; i < res.tempFilePaths.length; i++) {
							uni.uploadFile({ // 上传接口
								url: 'https://clzf.xianmxkj.com/sqx_fast/alioss/upload', //真实的接口地址
								// url: host + 'alioss/upload', //真实的接口地址
								filePath: res.tempFilePaths[i],
								name: 'file',
								success: (uploadFileRes) => {
									this.RoomImg.push(JSON.parse(uploadFileRes.data).data)
									this.fromJson.roomImg = this.RoomImg.join(',')
									uni.hideLoading();
								}
							});
						}
					}
				});
			},
			//详情图删除
			DelImg(e) {
				uni.showModal({
					content: '确定要删除吗？',
					cancelText: '取消',
					confirmText: '确定',
					success: res => {
						if (res.confirm) {
							this.RoomImg.splice(e, 1)
							this.fromJson.RoomImg = this.RoomImg.join(',')
						}
					}
				})
			},
			// 上传视频
			ViewVideo() {
				uni.chooseVideo({
					count: 1,
					sourceType: ['album', 'camera'],
					success: res => {
						console.log(res)
						uni.showLoading({
							title: '上传中...'
						});
						uni.uploadFile({ // 上传接口
							url: 'https://clzf.xianmxkj.com/sqx_fast/alioss/upload', //真实的接口地址
							// url: that.config("APIHOST1") + '/alioss/uploads', //真实的接口地址
							filePath: res.tempFilePath,
							name: 'file',
							success: (uploadFileRes) => {
								uni.hideLoading();
								this.fromJson.roomVideoUrl = JSON.parse(uploadFileRes.data).data

							}
						});
					}
				})
			},
			DelVideo() {
				this.fromJson.roomVideoUrl = ''
			},
			submit() {
				uni.showLoading({
					title:'加载中...'
				})
				// 配置
				let room = []
				this.roomlist.map((item, index) => {
					if (item.checked) {
						room.push(item.value)
					}
				})
				this.fromJson.bedroomFacilities = room.join()
				console.log(room, this.fromJson.bedroomFacilities)
				// 亮点
				let Highlights = []
				this.Highlightslist.map((item, index) => {
					if (item.checked) {
						Highlights.push(item.value)
					}
				})
				this.fromJson.commonFacilities = Highlights.join()
				console.log(Highlights, this.fromJson.commonFacilities)

				if (!this.fromJson.title) {
					uni.showToast({
						title: '请输入小区名称',
						icon: 'none'
					})
					return
				}
				if (!this.fromJson.address) {
					uni.showToast({
						title: '请输入小区地址',
						icon: 'none'
					})
					return
				}
				if (!this.fromJson.roomArea) {
					uni.showToast({
						title: '请输入房屋面积',
						icon: 'none'
					})
					return
				}
				if (!this.roomCount) {
					uni.showToast({
						title: '请选择户型',
						icon: 'none'
					})
					return
				}

				if (!this.floor) {
					uni.showToast({
						title: '请输入楼层',
						icon: 'none'
					})
					return
				}

				if (!this.fromJson.money) {
					uni.showToast({
						title: '请输入月租金',
						icon: 'none'
					})
					return
				}

				if (!this.fromJson.payWay) {
					uni.showToast({
						title: '请选择押金',
						icon: 'none'
					})
					return
				}
				if (!this.fromJson.sumInventory) {
					uni.showToast({
						title: '请输入总库存',
						icon: 'none'
					})
					return
				}
				if (!this.fromJson.inventory) {
					uni.showToast({
						title: '请输入现库存',
						icon: 'none'
					})
					return
				}
				
				
				if (!this.fromJson.street) {
					uni.showToast({
						title: '请选择所在街道',
						icon: 'none'
					})
					return
				}
				if (!this.fromJson.metro) {
					uni.showToast({
						title: '请选择附近地铁站',
						icon: 'none'
					})
					return
				}

				if (!this.fromJson.bedroomFacilities) {
					uni.showToast({
						title: '请选择配置',
						icon: 'none'
					})
					return
				}
				if (!this.fromJson.commonFacilities) {
					uni.showToast({
						title: '请选择亮点',
						icon: 'none'
					})
					return
				}



				if (!this.RoomImg) {
					uni.showToast({
						title: '请添加室内图',
						icon: 'none'
					})
					return
				}
				if (this.RoomImg.length < 3) {
					uni.showToast({
						title: '室内图不能小于3张',
						icon: 'none'
					})
					return
				}
				// if (!this.checked) {
				// 	uni.showToast({
				// 		title: '请同意并阅读个人用户租房房源推广服务协议',
				// 		icon: 'none'
				// 	})
				// 	return
				// }
				let data
				if(this.type==2){
					data = JSON.parse(JSON.stringify(this.fromJson))
					data.typeId = '';
				}else{
					data = JSON.parse(JSON.stringify(this.fromJson))
				}
				this.$Request.postJson('/app/zfRoomType/saveRoomType', data).then(res => {
					// insertData(data).then(res => {
					if (res && res.code == 0) {
						uni.showToast({
							title: '发布成功'
						})
						setTimeout(() => {
							uni.redirectTo({
								url: '/my/publish/index'
							})
						}, 1500)
					} else {
						uni.showToast({
							title: res.msg,
							icon: 'error'
						})
					}
					uni.hideLoading()
				})
			},
		}
	}
</script>

<style lang="less">
	page {
		background: #F5F7FF;
	}

	.box {
		background: #FFFFFF;
		border-radius: 24rpx;
		margin: 20rpx 30rpx;
		padding: 10rpx 30rpx;

		.boxItem {
			display: flex;
			align-items: center;
			justify-content: space-between;
			border-bottom: 1px solid #F2F2F2;
			padding: 20rpx 0;

			.boxItem_title {
				font-family: PingFang SC;
				font-weight: bold;
				font-size: 32rpx;
				color: #333333;
			}

			.boxItem_Input {
				display: flex;
				align-items: center;
			}

			.input-placeholder {
				font-family: PingFang SC;
				font-weight: 500;
				font-size: 26rpx;
				color: #999999 !important;
			}
		}
	}

	.labelbox {
		background: #FFFFFF;
		border-radius: 24rpx;
		margin: 20rpx 30rpx;
		padding: 0 30rpx;

		.labelbox_title {
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 28rpx;
			color: #333333;
			padding: 30rpx 0;

		}

		.labelbox_box {
			display: flex;
			flex-wrap: wrap;
			align-items: center;
			justify-content: space-between;
			padding-bottom: 20rpx;

			.labelbox_boxItem {
				width: 200rpx;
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

			.labelbox_boxAct {
				background: #DEFFF9;
				border: 1px solid #51D0BA;
				color: #51D0BA;
			}
		}
	}

	.imagebox {
		background: #FFFFFF;
		border-radius: 24rpx;
		margin: 20rpx 30rpx;
		padding: 30rpx;

		.imagebox_title {
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 32rpx;
			color: #333333;
		}

		.imagebox_tit {
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 24rpx;
			color: #999999;
		}

		.closeicon {
			position: absolute;
			top: -10rpx;
			right: -10rpx;
			z-index: 999;
		}

		.imageboxs {
			width: 200rpx;
			height: 200rpx;
			border-radius: 12rpx;
			background: #F0F0F0;
			display: flex;
			align-items: center;
			justify-content: center;
			margin-top: 20rpx;

			.imgtit {
				font-size: 26rpx;
				font-family: PingFang SC;
				font-weight: 500;
				color: #333333;

				text {
					font-size: 30rpx;
					font-family: PingFang SC;
					font-weight: bold;
					color: #51D0BA;
					margin-right: 8rpx;
				}
			}
		}

	}

	.houseremk {
		background: #FFFFFF;
		padding: 30rpx;
		margin: 20rpx 30rpx;
		border-radius: 24rpx;

		.name {
			font-size: 32rpx;
			font-family: PingFang SC;
			font-weight: 800;
			color: #333333;
		}
	}

	.taber {
		background: #F5F7FF;
		padding: 20rpx 30rpx;
		position: fixed;
		bottom: 0;
		left: 0;
		right: 0;
		z-index: 9;

		.btn {
			width: 100%;
			height: 90rpx;
			background: #51D0BA;
			border-radius: 24rpx;
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 28rpx;
			color: #FFFFFF;
			display: flex;
			align-items: center;
			justify-content: center;
		}
	}
	
	
	.imageback {
		width: 686rpx;
		height: 90rpx;
		background: #51D0BA;
		border-radius: 18rpx;
		font-size: 30rpx;
		font-family: PingFang SC;
		font-weight: bold;
		color: #FFFFFF;
		display: flex;
		align-items: center;
		justify-content: center;
	}
</style>