 <template>
	<view>
		<view v-for="(item,index) in list" :key="index" class="bg padding">
			<!-- <view style="color:#666666;" class="text-lg">{{item.updateTime}}</view> -->
			<view class="flex ">
				<view style="width: 80upx;height: 80upx;">
					<image :src="item.avatar?item.avatar:'../../static/logo.png'" style="width:100%;height:100%"></image>
				</view>
				<view class="margin-left-sm flex align-center">
					<view class="text-lg text-bold text-cut">{{item.userName}}</view>
					<view class="" style="margin-left: 20rpx;">
						{{item.sex==1?'男':'女'}}
					</view>
				</view>
			</view>
		</view>
		<u-loadmore style="padding-top: 20rpx;" v-if="list.length>0" :status="status" />
		<empty v-if="list.length==0" />
	</view>
</template>

<script>
	import {getMyFansList} from '@/apis/my.js'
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
			//获取我的粉丝
			getFollowList(){
				let data =  {
					page:this.page,
					limit:this.limit
				}
				getMyFansList(data).then(res=>{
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
