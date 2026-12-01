<template>
	<view style="padding-bottom: 60rpx;">
		<!-- <swiper class="swiper" :autoplay="true" interval="2000" duration="500" :circular="true"
			style="width: 100%;height: 200rpx;">
			<swiper-item v-for="(item,index) in BannerList" :key='index'>
				<image :src="item.imageUrl" mode="scaleToFill" style="width: 100%;height: 200rpx;"></image>
			</swiper-item>
		</swiper> -->
		<view style="width: 100%;height: 200rpx;">
			<image :src="bgImg" style="width: 100%;height: 200rpx;"></image>
		</view>

		<view class="houseType">
			<view class="name">租房类型</view>
			<scroll-view class="scroll-view_H" scroll-x="true" scroll-left="0" @scroll="scroll"
				:scroll-into-view="intoIndex" scroll-with-animation>
				<view :id="'item'+index" class="scroll-view-item_H " v-for="(item,index) in typelist" :key="index"
					:class="dataType==item.id?'scroll-view-item_Act':''" @click="tabtype(index,item)">{{item.name}}
				</view>
			</scroll-view>
		</view>

		<view class="housefy">
			<view class="name">房源信息</view>

			<view class="houseinfo">
				<view class="title ">
					<text>*</text>
					小区名称
				</view>
				<u-input placeholder="请填写" v-model="fromJson.title" />
				<view style="width: 100%;height: 1rpx;background: #E6E6E6;"></view>
			</view>

			<view class="houseinfo">
				<view class="title ">
					<text>*</text>
					小区地址
				</view>
				<u-input placeholder="请填写" v-model="fromJson.address" @click="openMap" />
				<view style="width: 100%;height: 1rpx;background: #E6E6E6;"></view>
			</view>

			<view class="houseinfo">
				<view class="title ">
					<text>*</text>
					房屋面积（m²）
				</view>
				<u-input placeholder="请填写" v-model="fromJson.roomArea" />
				<view style="width: 100%;height: 1rpx;background: #E6E6E6;"></view>
			</view>
			<view class="houseinfo">
				<view class="title flex align-center">
					<text>*</text>
					<view class="flex align-center">
						户型
					</view>
				</view>
				<u-input placeholder="请填写" v-model="roomCount" :disabled="true" @click="hxshow = true" />
				<view style="width: 100%;height: 1rpx;background: #E6E6E6;"></view>
			</view>
			<view class="houseinfo">
				<view class="title flex align-center">
					<text>*</text>
					<view class="flex align-center">
						朝向
					</view>
				</view>
				<u-input placeholder="请填写" v-model="fromJson.toward" :disabled="true" @click="fxshow = true" />
				<view style="width: 100%;height: 1rpx;background: #E6E6E6;"></view>
			</view>

			<view class="houseinfo">
				<view class="title flex align-center">
					<text>*</text>
					<view class="flex align-center">
						楼层
					</view>
				</view>
				<u-input placeholder="请填写" type="number" v-model="fromJson.floor" />
				<view style="width: 100%;height: 1rpx;background: #E6E6E6;"></view>
			</view>
			<view class="houseinfo">
				<view class="title flex align-center">
					<text>*</text>
					<view class="flex align-center">
						总楼层
					</view>
				</view>
				<u-input placeholder="请填写" type="number" v-model="fromJson.maxFloor" />
				<view style="width: 100%;height: 1rpx;background: #E6E6E6;"></view>
			</view>


			<view class="houseinfo">
				<view class=" flex align-center justify-between">
					<view class="title flex align-center">
						<text>*</text>
						月租金（元）
					</view>
					<view class="text-sm" style="color:#333333;" :disabled="true" @click="priceShow = true">
						包含费用
						<u-icon name="arrow-right" size="22" color="#999999"></u-icon>
					</view>
				</view>
				<u-input placeholder="请填写" v-model="fromJson.money" />
				<view style="width: 100%;height: 1rpx;background: #E6E6E6;"></view>
			</view>
			<view class="houseinfo">
				<view class="title flex align-center">
					<text>*</text>
					<view class="flex align-center">
						看房时间
					</view>
				</view>
				<u-input placeholder="请填写" v-model="fromJson.checkRoomTime" :disabled="true" @click="kfshow = true" />
				<view style="width: 100%;height: 1rpx;background: #E6E6E6;"></view>
			</view>
			<view class="houseinfo">
				<view class="title flex align-center">
					<text>*</text>
					<view class="flex align-center">
						入住时间
					</view>
				</view>
				<u-input placeholder="请填写" v-model="fromJson.checkTime" :disabled="true" @click="zhushow = true" />
				<view style="width: 100%;height: 1rpx;background: #E6E6E6;"></view>
			</view>
			<view class="houseinfo">
				<view class="title flex align-center">
					<text>*</text>
					<view class="flex align-center">
						付款方式
					</view>
				</view>
				<u-input placeholder="请填写" v-model="fromJson.payWay" :disabled="true" @click="paytypeshow = true" />
				<view style="width: 100%;height: 1rpx;background: #E6E6E6;"></view>
			</view>
			<view class="houseinfo">
				<view class="title flex align-center">
					<text>*</text>
					<view class="flex align-center">
						配套设施
					</view>
				</view>
				<u-input placeholder="请填写" v-model="bedroomFacilities" :disabled="true" @click="roomShow = true" />
				<view style="width: 100%;height: 1rpx;background: #E6E6E6;"></view>
			</view>
			<!-- <view class="houseinfo">
				<view class="title flex align-center">
					<text>*</text>
					<view class="flex align-center">
						公共设施
					</view>
				</view>
				<u-input placeholder="请填写" v-model="commonFacilities" :disabled="true" @click="openggShow()" />
				<view style="width: 100%;height: 1rpx;background: #E6E6E6;"></view>
			</view> -->
			<view class="houseinfo">
				<view class="title flex align-center">
					<text>*</text>
					<view class="flex align-center">
						所在街道
					</view>
				</view>
				<u-input placeholder="请填写" v-model="fromJson.street" :disabled="true" @click="streetshow = true" />
				<view style="width: 100%;height: 1rpx;background: #E6E6E6;"></view>
			</view>
			<view class="houseinfo">
				<view class="title flex align-center">
					<text>*</text>
					<view class="flex align-center">
						附近地铁站
					</view>
				</view>
				<u-input placeholder="请填写" v-model="fromJson.metro" :disabled="true" @click="metroshow = true" />
				<view style="width: 100%;height: 1rpx;background: #E6E6E6;"></view>
			</view>
		</view>

		<view class="houseImage">
			<view class="flex align-center justify-between">
				<view class="name">房源信息</view>
				<view class="text-sm" style="color:#333333;" @click="houseShow = true">
					查看图片规范
					<u-icon name="arrow-right" size="22" color="#999999"></u-icon>
				</view>
			</view>
			<view class="tit">遵守图片上传规范，杜绝房源下架风险</view>
			<view class="imageboxs">
				<view class="text-center" @click="titleImage" v-if="titleImg.length==0">
					<image src="../static/phto.png" style="width: 52rpx;height: 44rpx;"></image>
					<view class="imgtit"><text>*</text>添加封面图</view>
				</view>
				<view class="" @click="ViewTitleImage" v-else style="position: relative;">
					<image :src="titleImg" style="width: 220rpx;height:220rpx;border-radius: 12rpx;"></image>
					<view class="closeicon" @click="DelTitleImg">
						<u-icon name="close-circle" color="#51D0BA" size="40"></u-icon>
					</view>
				</view>
			</view>

			<view class="flex flex-wrap align-end">
				<view class="flex flex-wrap" v-if="img.length!=0">
					<view v-for="(item,index) in img" :key="index" style="position: relative;"
						@click="ViewImage(index,img)" class="margin-right-xs margin-top-sm">
						<image :src="item" style="width: 220rpx;height:220rpx;border-radius: 12rpx;"></image>
						<view class="closeicon" @click.stop="DelImg">
							<u-icon name="close-circle" color="#51D0BA" size="40"></u-icon>
						</view>
					</view>
				</view>
				<view class="imageboxs " @click="ChooseImage" v-if="img.length<=5">
					<view class="text-center">
						<image src="../static/phto.png" style="width: 52rpx;height: 44rpx;"></image>
						<view class="imgtit"><text>*</text>添加室内图</view>
					</view>
				</view>
			</view>

		</view>

		<view class="houseremk">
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
		</view>

		<view class="margin-left margin-top-xl">
			<u-checkbox-group>
				<u-checkbox v-model="checked" shape="circle" active-color="#51D0BA" size="28">
					<view class="text-sm" style="color: #999999;">
						我承诺房源真实并同意
						<text style="color: #51D0BA;" @click="goNav('/my/setting/zfxieyi')">《个人用户租房房源推广服务协议》</text>
					</view>
				</u-checkbox>
			</u-checkbox-group>

		</view>
		<view class="margin-top-xs">
			<button @click.stop="submit" class="cu-btn"
				style="width: 92%;margin: 0 4%;background: #51D0BA;">发布房源</button>
		</view>


		<!-- 包含费用弹框 -->
		<u-popup v-model="priceShow" mode="bottom" border-radius="24" width="500rpx" :closeable="true">
			<view class="padding">
				<view class=" text-lg text-bold margin-bottom">选择费用包含</view>
				<scroll-view :scroll-top="scrollTop" scroll-y="true" class="scroll-Y">
					<view v-for="(item,index) in prcelist" :key="index" class="popibox">
						<view class="title">{{item.value}}</view>
						<view>
							<u-checkbox-group>
								<u-checkbox v-model="item.checked" shape="circle" active-color="#51D0BA" size="42">
								</u-checkbox>
							</u-checkbox-group>
						</view>
					</view>
				</scroll-view>

				<view class="flex align-center justify-between margin-top-sm">
					<view class="qx" @click="priceShow = false">取消</view>
					<view class="sure" @click="submitpl">确定</view>
				</view>
			</view>
		</u-popup>

		<!-- 卧室设施弹框  配套设施-->
		<u-popup v-model="roomShow" mode="bottom" border-radius="24" width="500rpx" :closeable="true">
			<view class="padding">
				<view class=" text-lg text-bold margin-bottom">选择配套设施</view>
				<scroll-view :scroll-top="scrollTop" scroll-y="true" class="scroll-Y">
					<view v-for="(item,index) in roomlist" :key="index" class="popibox">
						<view class="title">{{item.value}}</view>
						<view>
							<u-checkbox-group>
								<u-checkbox v-model="item.checked" shape="circle" active-color="#51D0BA" size="42">
								</u-checkbox>
							</u-checkbox-group>
						</view>
					</view>
				</scroll-view>

				<view class="flex align-center justify-between margin-top-sm">
					<view class="qx" @click="roomShow = false">取消</view>
					<view class="sure" @click="submitRoom">确定</view>
				</view>
			</view>
		</u-popup>
		<!-- 公共设施弹框 -->
		<!-- <u-popup v-model="ggshow" mode="bottom" border-radius="24" width="500rpx" :closeable="true">
			<view class="padding">
				<view class=" text-lg text-bold margin-bottom">选择公共设施</view>
				<scroll-view :scroll-top="scrollTop" scroll-y="true" class="scroll-Y">
					<view v-for="(item,index) in gglist" :key="index" class="popibox">
						<view class="title">{{item.value}}</view>
						<view>
							<u-checkbox-group>
								<u-checkbox v-model="item.checked" shape="circle" active-color="#51D0BA" size="42">
								</u-checkbox>
							</u-checkbox-group>
						</view>
					</view>
				</scroll-view>

				<view class="flex align-center justify-between margin-top-sm">
					<view class="qx" @click="ggshow = false">取消</view>
					<view class="sure" @click="submitgg">确定</view>
				</view>
			</view>
		</u-popup> -->


		<!-- 房源图片上传规范 弹框 -->
		<u-popup v-model="houseShow" mode="bottom" border-radius="24" width="500rpx" :closeable="true">
			<view class="padding">
				<view class=" text-lg text-bold margin-bottom">房源图片上传规范</view>
				<view style="width: 100%;height: 1rpx;background: #E6E6E6;"></view>
				<!-- <view class="redtit">请上传真实房源图片信息，违规和虚假信息将面 临房源下架风险。 拷贝</view> -->
				<scroll-view :scroll-top="scrollTop" scroll-y="true" class="scroll-Y">
					<view v-html="fangyuan"></view>
				</scroll-view>

				<view class="imageback" @click="houseShow = false">返回</view>
			</view>
		</u-popup>

		<!-- 房源描述填写规范 弹框 -->
		<u-popup v-model="houseremkShow" mode="bottom" border-radius="24" width="500rpx" :closeable="true">
			<view class="padding">
				<view class=" text-lg text-bold margin-bottom">房源描述填写规范</view>
				<view style="width: 100%;height: 1rpx;background: #E6E6E6;"></view>
				<scroll-view :scroll-top="scrollTop" scroll-y="true" class="scroll-Y margin-top">
					<view class="margin-bottom" v-html="dycontent"></view>

				</scroll-view>

				<view class="imageback margin-top" @click="houseremkShow = false">返回</view>
			</view>
		</u-popup>
		<!-- 朝向 -->
		<u-select v-model="fxshow" mode="mutil-column" :list="fxlist" @confirm="confirmfx"></u-select>
		<!-- 户型 -->
		<u-select v-model="hxshow" mode="mutil-column" :list="hxlist" @confirm="confirmhx"></u-select>
		<!-- 看房时间 -->
		<u-select v-model="kfshow" mode="mutil-column" :list="kflist" @confirm="confirmkf"></u-select>
		<!-- 入住时间 -->
		<u-picker v-model="zhushow" mode="time" @confirm="confirmzhu"></u-picker>
		<!-- 付款方式 -->
		<u-select v-model="paytypeshow" mode="mutil-column" :list="paytypelist" @confirm="confirmpaytype"></u-select>

		<!-- 街道 -->
		<u-select v-model="streetshow" mode="mutil-column-auto" :list="streetlist" @confirm="confirmstreet"
			label-name="name" child-name="childrenList"></u-select>

		<!-- 地铁 -->
		<u-select v-model="metroshow" mode="mutil-column-auto" :list="metrolist" @confirm="confirmmetro"
			label-name="name" child-name="childrenList" value-name="infoId"></u-select>

	</view>
</template>

<script>
	// import shmilyDragImage from '@/components/shmily-drag-image/shmily-drag-image.vue'
	import config from '@/config.js';
	const host = config.BASE_URL;
	import {
		getTableByClassId,
		insertData
	} from '@/apis/fabu.js'
	import {
		getSelectCity
	} from '@/apis/index.js'
	export default {
		components: {
			// shmilyDragImage
		},
		data() {
			return {
				BannerList: [{
					imageUrl: '../static/banner.png'
				}],
				scrollTop: 0,
				old: {
					scrollTop: 0
				},
				typelist: [{
					name: '整租',
					id: 1,
				}, {
					name: '合租',
					id: 2
				}, {
					name: '长租',
					id: 3
				}, {
					name: '短租',
					id: 4
				}, {
					name: '公寓',
					id: 5
				}],

				typeIndex: 1,
				intoIndex: '',
				value: '',
				checked: false,
				priceShow: false, //包含费用弹框
				prcelist: [],
				houseShow: false, //房源规范弹框
				houseremkShow: false, //房源描述填写弹框

				// show3: false,
				// show: false,
				// show2: false,
				// textarea: '',
				// from: [],
				dataType: 1,
				fromJson: {
					dataType: 1,
				},
				roomCount: '',
				typeId: '',

				// classId: 0, //分类
				// className: '', //分类名称
				titleImg: [], //封面图
				img: [], //详情图
				// userId: '', //用户id
				// typeList: [],
				// optionJson: [],
				// index: '',
				// selectlists: [],
				// labelshow: false,
				labels: '',
				// label: [],
				// citys: ''
				bgImg: '',
				fxlist: [],
				fxshow: false,
				hxshow: false,
				hxlist: [],
				kfshow: false,
				kflist: [],
				zhushow: false,
				paytypeshow: false,
				paytypelist: [],
				roomShow: false,
				roomlist: [],
				bedroomFacilities: '',
				ggshow: false,
				gglist: [],
				commonFacilities: '',
				fangyuan: '', //房源图片
				dycontent: '', //房源文本规范
				containCost: '', //月租包含费用
				streetshow: false,
				streetlist: [],
				metroshow: false,
				metrolist: [],

			}
		},
		onLoad(option) {
			this.typeId = option.typeId
			if (option.typeId) {
				this.getMubanlist()
			}
			// this.className = option.className
			// if (option.className) {
			// 	uni.setNavigationBarTitle({
			// 		title: option.className
			// 	})
			// }
			this.userId = uni.getStorageSync('userId')

			// 是否允许用户创建活动	416
			this.$Request.getT('/app/common/type/416').then(res => {
				if (res.code == 0) {
					if (res.data && res.data.value) {
						this.bgImg = res.data.value
					}
				}
			});
			// 房源图片上传规范:310
			this.$Request.getT('/app/common/type/310').then(res => {
				if (res.code == 0) {
					if (res.data && res.data.value) {
						this.fangyuan = res.data.value
						this.fangyuan = res.data.value.replace("img",
							'img style="width:100%;height:auto"');
					}
				}
			});
			// 房源描述填写规范:311
			this.$Request.getT('/app/common/type/311').then(res => {
				if (res.code == 0) {
					if (res.data && res.data.value) {
						this.dycontent = res.data.value
					}
				}
			});
		},
		onShow() {
			this.getfx()
			this.gethx()

			this.getdatakf()
			this.getpayType()
			if (!this.typeId) {
				this.getroom()
				this.getprice()
			}


			// this.getgg()
			this.getstreet()
			this.getmetro()

		},
		methods: {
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
			goNav(url) {
				uni.navigateTo({
					url: url
				})
			},
			submitpl() { //选择包含费用
				let arr = []
				this.prcelist.map(item => {
					if (item.checked) {
						arr.push(item.value)
						console.log(item.value)
					}
				})
				this.containCost = arr
				// this.fromJson.containCost = arr
				this.priceShow = false
				this.updete(1)
			},
			submitRoom() {
				let arr = []
				this.roomlist.map(item => {
					if (item.checked) {
						arr.push(item.value)
						console.log(item.value)
					}
				})
				this.bedroomFacilities = arr.toString()
				// this.fromJson.bedroomFacilities = arr
				this.roomShow = false
				this.updete(2)
				// this.fromJson.bedroomFacilities 
			},
			getroom() { //获取配套设施
				this.$Request.getT('/app/dict/getDictList?name=配套设施').then(res => {
					if (res.code == 0) {
						console.log(this.fromJson)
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
							console.log(this.roomlist)
						} else {
							res.data.map(item => {
								item.checked = false
							})
							this.roomlist = res.data
						}

					}
				});
			},
			submitgg() {
				let arr = []
				this.gglist.map(item => {
					if (item.checked) {
						arr.push(item.value)
						console.log(item.value)
					}
				})
				this.commonFacilities = arr.toString()
				// this.fromJson.commonFacilities = arr
				this.ggshow = false
			},
			openggShow() {
				this.ggshow = true

			},
			// getgg() { //获取公共设施
			// 	this.$Request.getT('/app/dict/getDictList?name=公共设施').then(res => {
			// 		if (res.code == 0) {
			// 			res.data.map(item => {
			// 				item.checked = false
			// 			})
			// 			this.gglist = res.data
			// 		}
			// 	});
			// },
			confirmpaytype(e) {
				console.log(e)
				this.fromJson.payWay = e[0].label
			},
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
			confirmzhu(e) { //选择入驻时间
				console.log(e)
				this.fromJson.checkTime = e.year + '-' + e.month + '-' + e.day
			},
			confirmkf(e) {
				console.log(e)
				this.fromJson.checkRoomTime = e[0].label
			},
			getdatakf() { //看房时间
				this.$Request.getT('/app/dict/getDictList?name=看房时间').then(res => {
					if (res.code == 0) {
						res.data.map(item => {
							item.label = item.value
						})
						this.kflist = [res.data]
					}
				});
			},
			getprice() {
				this.$Request.getT('/app/dict/getDictList?name=租金包含费用').then(res => {
					if (res.code == 0) {
						if (this.fromJson && this.fromJson.containCost) {
							let arr = []
							let prcelist = res.data
							let containCost = this.fromJson.containCost.split(',')

							for (var i = 0; i < prcelist.length; i++) {
								prcelist[i].checked = false
								for (var a = 0; a < containCost.length; a++) {
									if (prcelist[i].value == containCost[a]) {
										prcelist[i].checked = true
									}
								}
							}
							this.prcelist = prcelist
						} else {
							res.data.map(item => {
								item.checked = false
							})
							this.prcelist = res.data
						}
					}
				});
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
			confirmfx(e) {
				console.log(e)
				this.fromJson.toward = e[0].label
			},
			getfx() { //获取朝向
				this.$Request.getT('/app/dict/getDictList?name=朝向').then(res => {
					if (res.code == 0) {
						res.data.map(item => {
							item.label = item.value
						})
						this.fxlist = [res.data]
					}
				});
			},
			// 切换租房类型
			tabtype(index, item) {
				this.fromJson.dataType = item.id
				this.dataType = item.id
				this.intoIndex = 'item' + index
			},
			scroll: function(e) {
				console.log(e)
				this.old.scrollTop = e.detail.scrollTop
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
				getSelectCity(data).then(res => {
					if (res.code == 0 && res.data) {
						that.fromJson.province = res.data.province
						that.fromJson.city = res.data.city
						// that.fromJson.district = res.data.district

						// that.fromJson.citys = res.data.province + ' ' + res.data.city + ' ' + res.data.district
						// that.citys = res.data.province + ' ' + res.data.city + ' ' + res.data.district
						// console.log(that.fromJson.citys, '----------')
					}
				})
			},
			//获取并处理数据
			getMubanlist() {
				let data = {
					typeId: this.typeId
				}
				getTableByClassId(data).then(res => {
					if (res.code === 0) {
						this.fromJson = res.data
						if (this.fromJson.imgOrVideoUrl) {
							this.img = this.fromJson.imgOrVideoUrl.split(',')
						}

						if (this.fromJson.imgOrVideoUrl) {
							this.img = this.fromJson.imgOrVideoUrl.split(',')
						}
						if (this.fromJson.titleImg) {
							this.titleImg = this.fromJson.titleImg
						}
						this.roomCount = this.fromJson.bedroomCount + '室' + this.fromJson.livingRoomCount + '厅' +
							this.fromJson.toiletCount + '卫'

						if (this.fromJson.imgOrVideoUrl) {
							this.img = this.fromJson.imgOrVideoUrl.split(',')
						}
						this.bedroomFacilities = this.fromJson.bedroomFacilities
						this.commonFacilities = this.fromJson.commonFacilities
						if (this.fromJson.containCost) {
							this.containCost = this.fromJson.containCost.split(',')
						}
						if (this.fromJson.dataType) {
							this.dataType = this.fromJson.dataType
						}
						this.getprice()
						this.getroom()
					}
				})
			},
			//主图上传
			titleImage() {
				uni.chooseImage({
					count: 1, //默认9
					sizeType: ['original', 'compressed'], //可以指定是原图还是压缩图，默认二者都有
					sourceType: ['album', 'camera'], //从相册选择
					success: (res) => {
						this.$queue.showLoading("上传中...");
						uni.uploadFile({ // 上传接口
							// url: host + 'alioss/upload', //真实的接口地址
							url: 'https://clzf.xianmxkj.com/sqx_fast/alioss/upload', //真实的接口地址
							filePath: res.tempFilePaths[0],
							name: 'file',
							success: (uploadFileRes) => {
								console.log(uploadFileRes)
								this.titleImg.push(JSON.parse(uploadFileRes.data).data)
								this.fromJson.titleImg = this.titleImg.join(',')
								uni.hideLoading();
							}
						});
					}
				});
			},
			//主图删除
			DelTitleImg(e) {
				uni.showModal({
					// title: '召唤师',
					content: '确定要删除吗？',
					cancelText: '取消',
					confirmText: '确定',
					success: res => {
						if (res.confirm) {
							this.titleImg = []
						}
					}
				})
			},
			//预览主图
			ViewTitleImage(e) {
				uni.previewImage({
					urls: this.titleImg,
					current: e.currentTarget.dataset.url
				});
			},
			//详情图上传
			ChooseImage() {
				uni.chooseImage({
					count: 1, //默认9
					sizeType: ['original', 'compressed'], //可以指定是原图还是压缩图，默认二者都有
					sourceType: ['album', 'camera'], //从相册选择
					success: (res) => {
						console.log('`````````````', res)
						this.$queue.showLoading("上传中...");
						uni.uploadFile({ // 上传接口
							url: 'https://clzf.xianmxkj.com/sqx_fast/alioss/upload', //真实的接口地址
							// url: host + 'alioss/upload', //真实的接口地址
							filePath: res.tempFilePaths[0],
							name: 'file',
							success: (uploadFileRes) => {
								this.img.push(JSON.parse(uploadFileRes.data).data)
								this.fromJson.imgOrVideoUrl = this.img.join(',')
								console.log(this.img)
								uni.hideLoading();
							}
						});

					}
				});
			},
			//详情图删除
			DelImg(e) {
				uni.showModal({
					// title: '召唤师',
					content: '确定要删除吗？',
					cancelText: '取消',
					confirmText: '确定',
					success: res => {
						if (res.confirm) {
							this.img.splice(e.currentTarget.dataset.index, 1)
							this.fromJson.rotationImg = this.img.join(',')
						}
					}
				})
			},
			//预览详情图
			ViewImage(index, url) {
				// uni.previewImage({
				// 	urls: item,
				// 	current: e.currentTarget.dataset.url
				// });
				uni.previewImage({
					current: index,
					urls: url
				})
			},
			submit() {

				this.fromJson.imgOrVideoUrl = this.img
				this.fromJson.imgOrVideoUrl = this.fromJson.imgOrVideoUrl.toString()
				this.fromJson.containCost = this.containCost
				this.fromJson.containCost = this.fromJson.containCost.toString()
				this.fromJson.bedroomFacilities = this.bedroomFacilities
				this.fromJson.commonFacilities = this.commonFacilities


				// let phoneFag = /^1(3[0-9]|4[01456879]|5[0-35-9]|6[2567]|7[0-8]|8[0-9]|9[0-35-9])\d{8}$/;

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
				if (!this.fromJson.toward) {
					uni.showToast({
						title: '请选择朝向',
						icon: 'none'
					})
					return
				}


				if (!this.fromJson.floor) {
					uni.showToast({
						title: '请输入楼层',
						icon: 'none'
					})
					return
				}
				if (!this.fromJson.maxFloor) {
					uni.showToast({
						title: '请输入总楼层',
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

				// if (!this.fromJson.containCost) {
				// 	uni.showToast({
				// 		title: '请选择租金包含费用',
				// 		icon: 'none'
				// 	})
				// 	return
				// }


				if (!this.fromJson.checkRoomTime) {
					uni.showToast({
						title: '请输入看房时间',
						icon: 'none'
					})
					return
				}
				if (!this.fromJson.checkTime) {
					uni.showToast({
						title: '请输入入住时间',
						icon: 'none'
					})
					return
				}

				if (!this.fromJson.payWay) {
					uni.showToast({
						title: '请选择付款方式',
						icon: 'none'
					})
					return
				}
				if (!this.fromJson.bedroomFacilities) {
					uni.showToast({
						title: '请选择配套设施',
						icon: 'none'
					})
					return
				}
				// if (!this.fromJson.commonFacilities) {
				// 	uni.showToast({
				// 		title: '请选择公共设施',
				// 		icon: 'none'
				// 	})
				// 	return
				// }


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

				if (!this.titleImg) {
					uni.showToast({
						title: '请添加封面图',
						icon: 'none'
					})
					return
				}
				if (!this.fromJson.imgOrVideoUrl) {
					uni.showToast({
						title: '请添加室内图',
						icon: 'none'
					})
					return
				}
				if (!this.fromJson.zfDescribe) {
					uni.showToast({
						title: '请输入房源描述信息',
						icon: 'none'
					})
					return
				}

				if (!this.checked) {
					uni.showToast({
						title: '请同意并阅读个人用户租房房源推广服务协议',
						icon: 'none'
					})
					return
				}

				let data = JSON.parse(JSON.stringify(this.fromJson))
				// data.lng = uni.getStorageSync('lng')
				// data.lat = uni.getStorageSync('lat')
				insertData(data).then(res => {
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
				})
			},
			updete(index) {

				// this.fromJson.imgOrVideoUrl = this.img
				// this.fromJson.imgOrVideoUrl = this.fromJson.imgOrVideoUrl.toString()
				if (index == 1) {
					this.fromJson.containCost = this.containCost
					this.fromJson.containCost = this.fromJson.containCost.toString()
				}else if (index == 2) {
					this.fromJson.bedroomFacilities = this.bedroomFacilities
					this.fromJson.commonFacilities = this.commonFacilities

				}

				let data = JSON.parse(JSON.stringify(this.fromJson))
				// data.lng = uni.getStorageSync('lng')
				// data.lat = uni.getStorageSync('lat')
				insertData(data).then(res => {
					if (res && res.code == 0) {

					} else {
						uni.showToast({
							title: res.msg,
							icon: 'error'
						})
					}
				})
			}
		}
	}
</script>

<style lang="less">
	page {
		background: #F5F7FF;
	}

	.houseType {
		background: #FFFFFF;
		padding: 30rpx;
		margin-top: 20rpx;

		.name {
			font-size: 32rpx;
			font-family: PingFang SC;
			font-weight: 800;
			color: #333333;
		}

		.scroll-view_H {
			margin-top: 20rpx;
			white-space: nowrap;
			width: 100%;

			.scroll-view-item_H {
				display: inline-block;
				width: 190rpx;
				height: 70rpx;
				border: 1rpx solid #CCCCCC;
				border-radius: 35rpx;
				text-align: center;
				line-height: 70rpx;
				margin-right: 30rpx;
			}

			.scroll-view-item_Act {
				background: #51D0BA;
				color: #FFFFFF;
				border: none;

			}
		}


	}

	.housefy {
		background: #FFFFFF;
		margin: 20rpx 0;
		padding: 30rpx;

		.name {
			font-size: 32rpx;
			font-family: PingFang SC;
			font-weight: 800;
			color: #333333;
		}

		.houseinfo {
			margin-top: 25rpx;

			.title {
				font-size: 28rpx;
				font-family: PingFang SC;
				font-weight: bold;
				color: #333333;

				text {
					font-size: 30rpx;
					font-family: PingFang SC;
					font-weight: bold;
					color: #51D0BA;
					margin-right: 10rpx;
				}
			}
		}
	}

	.houseImage {
		background: #FFFFFF;
		padding: 30rpx;
		margin: 20rpx 0;

		.name {
			font-size: 32rpx;
			font-family: PingFang SC;
			font-weight: 800;
			color: #333333;
		}

		.tit {
			font-size: 26rpx;
			font-family: PingFang SC;
			font-weight: 500;
			color: #666666;
			margin-top: 10rpx;
		}

		.imageboxs {
			width: 220rpx;
			height: 220rpx;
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

		.imagebox {
			width: 686rpx;
			height: 172rpx;
			background: #F0F0F0;
			border-radius: 12rpx;
			margin-top: 20rpx;
			display: flex;
			align-items: center;
			justify-content: center;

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
		margin: 20rpx 0;

		.name {
			font-size: 32rpx;
			font-family: PingFang SC;
			font-weight: 800;
			color: #333333;
		}
	}

	.cu-btn {
		width: 686rpx;
		height: 90rpx;
		background: #51D0BA;
		border-radius: 18rpx;
		font-size: 30rpx;
		font-family: PingFang SC;
		font-weight: bold;
		color: #FFFFFF;
	}

	.scroll-Y {
		height: 600rpx;

		.popibox {
			display: flex;
			align-items: center;
			justify-content: space-between;
			padding: 25rpx 0;


			.title {
				font-size: 28rpx;
				font-family: PingFang SC;
				font-weight: 500;
				color: #333333;
			}
		}
	}



	.qx {
		width: 330rpx;
		height: 88rpx;
		background: #F5F5F5;
		border-radius: 18rpx;
		font-size: 28rpx;
		font-family: PingFang SC;
		font-weight: bold;
		color: #333333;
		display: flex;
		align-items: center;
		justify-content: center;
	}


	.sure {
		width: 330rpx;
		height: 88rpx;
		background: #EFF3FF;
		border-radius: 18rpx;
		font-size: 28rpx;
		font-family: PingFang SC;
		font-weight: bold;
		color: #51D0BA;
		display: flex;
		align-items: center;
		justify-content: center;
	}

	.redtit {
		font-size: 28rpx;
		font-family: PingFang SC;
		font-weight: bold;
		color: #FF0D29;
		margin-top: 20rpx;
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

	.closeicon {
		position: absolute;
		top: -10rpx;
		right: -10rpx;
		z-index: 999;
	}

	// .cu-btns {
	// 	background: #fd6f4b;
	// 	color: #FFFFFF;
	// 	margin-top: 30rpx;
	// 	display: flex;
	// 	align-items: center;
	// 	justify-content: center;
	// 	padding: 18rpx 0;
	// 	border-radius: 12rpx;
	// }

	// .cu-form-group {
	// 	border-radius: 24rpx;
	// }

	// .labes {
	// 	border: 1rpx solid #999999;
	// 	border-radius: 40rpx;
	// 	padding: 10rpx 20rpx 10rpx 30rpx;
	// }

	// .labes1 {
	// 	border: 1rpx solid #999999;
	// 	border-radius: 40rpx;
	// 	padding: 10rpx 30rpx;
	// }
</style>