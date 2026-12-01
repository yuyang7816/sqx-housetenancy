<template>
	<view style="text-align: left">
		<view v-for="(item, index) in list" :key="index" class="item">
			<view>
				<view style="color: #000000;font-size: 28upx;">
					<view style="margin-bottom: 8upx;"> 类型： {{item.title}}</view>
					<view style="margin-bottom: 8upx"> 内容： {{item.content}}</view>
					<view style="margin-bottom: 8upx"> 时间： {{item.createTime}}</view>
					<view style="margin-bottom: 8upx;text-align: right;">
						<!-- 提现金额： -->
						<text v-if="item.type==2" style="color: #e10a07;font-size: 32upx;font-weight: 600">￥ - {{item.money}}</text>
						<text v-if="item.type==1" style="color: #e10a07;font-size: 32upx;font-weight: 600">￥ + {{item.money}}</text>
					</view>
				</view>

			</view>
		</view>
		<u-loadmore v-if="list.length>0" :status="status" />
		<empty v-if="list.length==0" />
	</view>
</template>

<script>
	import {balanceDetailed} from '../../apis/my.js'
	import empty from '../../components/empty.vue'
	export default {
		components:{
			empty
		},
		data() {
			return {
				list: [],
				page:1,
				limit:10,
				pages:1,
				status: 'loadmore',
			}
		},
		onLoad: function(e) {
			this.$queue.showLoading("加载中...");
			this.getMoney();
		},
		//上拉加载更多
		onReachBottom() {
			if(this.page<this.pages){
				this.status = 'loading'
				this.page += 1
				this.getMoney();
			}else{
				this.status = 'loadmore'
			}
		},
		//下拉刷新
		onPullDownRefresh() {
			this.page = 1
			this.getMoney();
		},
		methods: {
			getMoney() {
				let that = this;
				let token = this.$queue.getData("token");
				
				let userId = this.$queue.getData("userId");
				if (token) {
					let data = {
						page:this.page,
						limit:this.limit
					}
					balanceDetailed(data).then(res=>{
						uni.stopPullDownRefresh()
						uni.hideLoading();
						if(res.code == 0){
							this.pages = res.data.totalPage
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
						}
					})
				}

			},
		},

	}
</script>

<style lang='scss'>
	/* @import "../../static/css/index.css"; */
	page {
		background: #FFFFFF;
	}
	.item {
		background: white;
		padding: 32rpx;
		margin: 32rpx;
		font-size: 28rpx;
		box-shadow: 7px 9px 34px rgba(0, 0, 0, 0.1);
		border-radius: 16upx;
	}
</style>