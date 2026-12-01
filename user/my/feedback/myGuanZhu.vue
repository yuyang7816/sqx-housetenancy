 <template>
	<view>
		<view v-for="(item,index) in list" :key="index" class="bg padding" @click="goNav('/pages/haodian/classify/detail?shopId='+item.shopId)">
			<view style="color:#666666;" class="text-lg">{{item.createTime}}</view>
			<view class="flex margin-top" v-if="item.scShop">
				<view style="width: 180upx;height: 160upx;">
					<image :src="item.scShop.shopTitleImg?item.scShop.shopTitleImg:'../../static/logo.png'" style="width:100%;height:100%"></image>
				</view>
				<view class="margin-left-sm">
					<view class="text-lg text-bold text-cut" style="width:480rpx">{{item.scShop.shopName}}</view>
					<view class="flex" v-if="item.scShop.shopAddress" style="margin-top: 20rpx;">
						<image src="../static/vip/fabu.png" style="width: 26upx;height: 30upx;"></image>
						<text style="color:#999999;" class="text-sm" >{{item.scShop.shopAddress}}</text>
					</view>
					<view style="color:#FD6416;margin-top: 20rpx;" class="flex flex-wrap">
						<view class="" style="padding: 5rpx 10rpx; border: 1px solid #FD6416;border-radius: 10rpx;margin-right: 10rpx;margin-bottom: 10rpx;" v-for="(it,ind) in item.scShop.shopLabel.split(',')">
							{{it}}
						</view>
					</view>
				</view>
			</view>
		</view>
		<u-loadmore style="padding-top: 20rpx;" v-if="list.length>0" :status="status" />
		<empty v-if="list.length==0" />
	</view>
</template>

<script>
	import {getMyFollowList} from '@/apis/my.js'
	import empty from '../../components/empty.vue'
	export default {
		components:{
			empty
		},
		data() {
			return {
				list: [],
				page:1,
				pages:1,
				limit:10,
				status:'loadmore'
			}
		},
		onShow() {
			this.getFollowList()
		},
		onLoad() {
			uni.showLoading({
				title:'加载中...'
			})
			this.getFollowList()
		},
		onPullDownRefresh() {
			this.page = 1
			this.getFollowList()
		},
		onReachBottom() {
			if(this.page < this.pages){
				this.page = this.page + 1;
				this.status = 'loading'
				this.getFollowList()
			}else{
				this.status = 'nomore'
			}
		},
		methods:{
			goNav(url){
				uni.navigateTo({
					url:url
				})
			},
			//获取我的关注
			getFollowList(){
				let data =  {
					page:this.page,
					limit:this.limit,
					type:2
					
				}
				getMyFollowList(data).then(res=>{
					uni.stopPullDownRefresh()
					uni.hideLoading()
					if(res.code == 0){
						this.pages = res.data.pages
						if(this.page==this.pages){
							this.status = 'nomore'
						}else{
							this.status = 'loadmore'
						}
						if(this.page == 1){
							this.list = res.data.records
						}else{
							this.list = [...this.list,...res.data.records]
						}
					}else{
						this.list = []
					}
				})
			},
		}
	}
</script>

<style>
	page {
		background: #f2efed;
	}

	.bg {
		background: #ffffff;
		border-bottom: 1px solid #f5f5f5;
	}
</style>
