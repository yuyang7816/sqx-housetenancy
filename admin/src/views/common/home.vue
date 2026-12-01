<template>
	<div class="nf-data-page">
		<div class="nf-data-top">
			<div class="nf-page-hero nf-data-hero">
				<span class="nf-page-hero__badge">数据中心</span>
				<h2 class="nf-page-hero__title">运营概览</h2>
				<p class="nf-page-hero__desc">查看用户、交易与审核等核心运营指标，支持按天/月/年筛选明细数据</p>
			</div>
			<div class="nf-filter-card nf-data-filter">
				<div class="nf-filter-card__head">数据筛选</div>
				<div class="nf-filter-card__body">
					<div class="nf-data-filter-row">
						<div class="nf-data-filter-item">
							<span class="nf-data-filter-item__label">查询维度</span>
							<el-select v-model="flag" class="nf-data-filter-select" @change="orderfenxi">
								<el-option v-for="item in flags" :key="item.value" :label="item.label" :value="item.value">
								</el-option>
							</el-select>
						</div>
						<div class="nf-data-filter-item">
							<span class="nf-data-filter-item__label">日期</span>
							<el-date-picker class="nf-data-filter-date" v-model="info.stockDate" align="right"
								type="date" format="yyyy-MM-dd" value-format="yyyy-MM-dd" placeholder="选择开始时间"
								@change="animeOrder">
							</el-date-picker>
						</div>
					</div>
				</div>
			</div>
		</div>

		<div class="nf-kpi-grid">
			<div class="nf-kpi-card">
				<div class="nf-kpi-card__icon"><i class="el-icon-user"></i></div>
				<div class="nf-kpi-card__body">
					<div class="nf-kpi-card__label">总用户数</div>
					<div class="nf-kpi-card__value">
						<span>{{ tableData.totalUsers ? tableData.totalUsers : 0 }}</span><em class="nf-kpi-card__unit">人</em>
					</div>
				</div>
			</div>
			<div class="nf-kpi-card">
				<div class="nf-kpi-card__icon"><i class="el-icon-plus"></i></div>
				<div class="nf-kpi-card__body">
					<div class="nf-kpi-card__label">今日新增</div>
					<div class="nf-kpi-card__value">
						<span>{{ tableData.newToday ? tableData.newToday : 0 }}</span><em class="nf-kpi-card__unit">人</em>
					</div>
				</div>
			</div>
			<div class="nf-kpi-card">
				<div class="nf-kpi-card__icon"><i class="el-icon-date"></i></div>
				<div class="nf-kpi-card__body">
					<div class="nf-kpi-card__label">本月新增</div>
					<div class="nf-kpi-card__value">
						<span>{{ tableData.newMonth ? tableData.newMonth : 0 }}</span><em class="nf-kpi-card__unit">人</em>
					</div>
				</div>
			</div>
			<div class="nf-kpi-card">
				<div class="nf-kpi-card__icon"><i class="el-icon-s-data"></i></div>
				<div class="nf-kpi-card__body">
					<div class="nf-kpi-card__label">本年新增</div>
					<div class="nf-kpi-card__value">
						<span>{{ tableData.newYear ? tableData.newYear : 0 }}</span><em class="nf-kpi-card__unit">人</em>
					</div>
				</div>
			</div>
			<div class="nf-kpi-card">
				<div class="nf-kpi-card__icon"><i class="el-icon-s-order"></i></div>
				<div class="nf-kpi-card__body">
					<div class="nf-kpi-card__label">今日交易订单</div>
					<div class="nf-kpi-card__value">
						<span>{{ tableData.totalRevenue ? tableData.totalRevenue : 0 }}</span><em class="nf-kpi-card__unit">元</em>
					</div>
				</div>
			</div>
			<div class="nf-kpi-card">
				<div class="nf-kpi-card__icon"><i class="el-icon-s-order"></i></div>
				<div class="nf-kpi-card__body">
					<div class="nf-kpi-card__label">本月交易订单</div>
					<div class="nf-kpi-card__value">
						<span>{{ tableData.todayRevenue ? tableData.todayRevenue : 0 }}</span><em class="nf-kpi-card__unit">元</em>
					</div>
				</div>
			</div>
			<div class="nf-kpi-card">
				<div class="nf-kpi-card__icon"><i class="el-icon-money"></i></div>
				<div class="nf-kpi-card__body">
					<div class="nf-kpi-card__label">今日收入</div>
					<div class="nf-kpi-card__value">
						<span>{{ tableData.monthRevenue ? tableData.monthRevenue : 0 }}</span><em class="nf-kpi-card__unit">元</em>
					</div>
				</div>
			</div>
			<div class="nf-kpi-card">
				<div class="nf-kpi-card__icon"><i class="el-icon-coin"></i></div>
				<div class="nf-kpi-card__body">
					<div class="nf-kpi-card__label">本月收入</div>
					<div class="nf-kpi-card__value">
						<span>{{ tableData.yearRevenue ? tableData.yearRevenue : 0 }}</span><em class="nf-kpi-card__unit">元</em>
					</div>
				</div>
			</div>
		</div>

		<el-tabs v-model="activeName" @tab-click="handleClick" class="nf-list-tabs">
				<!-- 购买分析 / 收入分析 tab 保留注释，待后续启用 -->
				<el-tab-pane label="用户分析" name="third">
					<div class="nf-detail-card">
						<div class="nf-stat-grid">
							<div class="nf-stat-tile">
								<div class="nf-stat-tile__label">总用户统计</div>
								<div class="nf-stat-tile__value">
									<span>{{ userStat.totalNumber ? userStat.totalNumber : 0 }}</span><em>人</em>
								</div>
							</div>
							<div class="nf-stat-tile">
								<div class="nf-stat-tile__label">普通用户</div>
								<div class="nf-stat-tile__value">
									<span>{{ userStat.userNumber ? userStat.userNumber : 0 }}</span><em>人</em>
								</div>
							</div>
							<div class="nf-stat-tile">
								<div class="nf-stat-tile__label">vip用户</div>
								<div class="nf-stat-tile__value">
									<span>{{ userStat.vipUserNumber ? userStat.vipUserNumber : 0 }}</span><em>人</em>
								</div>
							</div>
						</div>
					</div>
				</el-tab-pane>
				<el-tab-pane label="支付统计" name="sixth">
					<div class="nf-detail-card">
						<div class="nf-stat-grid">
							<div class="nf-stat-tile">
								<div class="nf-stat-tile__label">支付会员总金额</div>
								<div class="nf-stat-tile__value">
									<span>{{ chongzhiData.allMoney ? chongzhiData.allMoney : 0 }}</span><em>元</em>
								</div>
							</div>
							<div class="nf-stat-tile">
								<div class="nf-stat-tile__label">小程序支付会员金额</div>
								<div class="nf-stat-tile__value">
									<span>{{ chongzhiData.wxAppMoney ? chongzhiData.wxAppMoney : 0 }}</span><em>元</em>
								</div>
							</div>
							<div class="nf-stat-tile">
								<div class="nf-stat-tile__label">APP支付会员金额</div>
								<div class="nf-stat-tile__value">
									<span>{{ chongzhiData.appMoney ? chongzhiData.appMoney : 0 }}</span><em>元</em>
								</div>
							</div>
							<div class="nf-stat-tile">
								<div class="nf-stat-tile__label">微信二维码支付会员金额</div>
								<div class="nf-stat-tile__value">
									<span>{{ chongzhiData.wxRwmMoney ? chongzhiData.wxRwmMoney : 0 }}</span><em>元</em>
								</div>
							</div>
							<div class="nf-stat-tile">
								<div class="nf-stat-tile__label">支付宝APP支付会员金额</div>
								<div class="nf-stat-tile__value">
									<span>{{ chongzhiData.zfbMoney ? chongzhiData.zfbMoney : 0 }}</span><em>元</em>
								</div>
							</div>
							<div class="nf-stat-tile">
								<div class="nf-stat-tile__label">支付宝H5支付会员金额</div>
								<div class="nf-stat-tile__value">
									<span>{{ chongzhiData.zfbH5Money ? chongzhiData.zfbH5Money : 0 }}</span><em>元</em>
								</div>
							</div>
						</div>
					</div>
				</el-tab-pane>
				<el-tab-pane label="待审核统计" name="seven">
					<div class="nf-detail-card">
						<div class="nf-stat-grid">
							<div class="nf-stat-tile">
								<div class="nf-stat-tile__label">房源待审核</div>
								<div class="nf-stat-tile__value">
									<span class="nf-stat-link" @click="btnDsh(2)">{{ chatNumFw ? chatNumFw : 0 }}</span><em>个</em>
								</div>
							</div>
							<div class="nf-stat-tile">
								<div class="nf-stat-tile__label">推广申请待审核</div>
								<div class="nf-stat-tile__value">
									<span class="nf-stat-link" @click="btnDsh(1)">{{ chatNumRz ? chatNumRz : 0 }}</span><em>个</em>
								</div>
							</div>
						</div>
					</div>
				</el-tab-pane>
			</el-tabs>
	</div>
</template>

<script>
	export default {
		data() {
			return {
				limit: 5,
				page: 1,
				tableData: {},
				tableData2: {
					list: [],
					totalCount: 0
				},
				colonelData: [],
				commodityData: [],
				userjfData: [],
				incomeData: [],
				activeName: 'third',
				tableDataLoading: true,
				flag: 1,
				usersumData: {},
				taskStat: {},
				data: '',
				time: '',
				platform: '',
				type: '',
				balance: -1,
				flag: 1,
				info: {
					stockDate: this.getNowTime(), //日期
				},
				flags: [{
					value: 1,
					label: '按天查询'
				}, {
					value: 2,
					label: '按月查询'
				}, {
					value: 3,
					label: '按年查询'
				}],
				rechgeData:{},
				chongzhiData: {},
				userStat: {},
				
				chatNumRz: 0,
				chatNumDp: 0,
				chatNumFw: 0,
			}
		},
		mounted() {
			// this.colonel()
			// this.taskData()
			this._getData() //用户统计
			this.userData()
			// this.incomeSelect()//收入
			setInterval(() => {
				if (this.$cookie.get('numberFw')) {
					this.chatNumFw = this.$cookie.get('numberFw')
				}
				if (this.$cookie.get('numberDp')) {
					this.chatNumDp = this.$cookie.get('numberDp')
				}
				// if (this.$cookie.get('numberRz')) {
				// 	this.chatNumRz = this.$cookie.get('numberRz')
					
				// }
			
			}, 1000)
		},
		methods: {
			// 详情跳转
			updates(row) {
				this.$router.push({
					path: '/userDetail',
					query: {
						userId: row.userId
					}
				})
			},
			updates1(row) {
				this.$router.push({
					path: '/userDetail',
					query: {
						userId: row.userId1
					}
				})
			},
			updates2(row) {
				this.$router.push({
					path: '/userDetail',
					query: {
						userId: row.userId2
					}
				})
			},
			handleSizeChange(val) {
				this.limit = val;
				this.colonel();
			},
			handleCurrentChange(val) {
				this.page = val;
				this.colonel();
			},
			// 用户分析选择日期
			animeDat() {
				this._getData()
			},
			// 订单分析选择日期
			animeOrder() {
				// this.taskData()
				// this.colonel()
				this.userData()
				this.rechSelect()
			},
			// 订单分析年月日
			orderfenxi(value) {
				let vanumber = value
				if (vanumber === 1) {
					this.flag = 1
					// this.taskData()
					// this.colonel()
					this.userData()
					this.rechSelect()
				}
				if (vanumber === 2) {
					this.flag = 2
					// this.taskData()
					// this.colonel()
					this.userData()
					this.rechSelect()
				}
				if (vanumber === 3) {
					this.flag = 3
					// this.taskData()
					// this.colonel()
					this.userData()
					this.rechSelect()
				}
			},
			// Tabs点击事件
			handleClick(tab, event) {
				if (tab._props.label == '购买分析') {
					this.taskData()
				}
				if (tab._props.label == '收入分析') {
					this.colonel()
				}
				if (tab._props.label == '用户分析') {
					this.info.stockDate = this.getNowTime()
					this.userData()
					
				}
				if (tab._props.label == '支付统计') {
					this.info.stockDate = this.getNowTime()
					this.rechSelect()
				}
			},
			//处理默认选中当前日期
			getNowTime() {
				var now = new Date();
				var year = now.getFullYear(); //得到年份
				var month = now.getMonth(); //得到月份
				var date = now.getDate(); //得到日期
				var hh = now.getHours() < 10 ? "0" + now.getHours() : now.getHours();
				var mm = now.getMinutes() < 10 ? "0" + now.getMinutes() : now.getMinutes();
				var ss = now.getSeconds() < 10 ? "0" + now.getSeconds() : now.getSeconds();
				month = month + 1;
				month = month.toString().padStart(2, "0");
				date = date.toString().padStart(2, "0");
				var defaultDate = `${year}-${month}-${date}`;
				// var defaultDate = `${year}-${month}-${date} ${hh}:${mm}:${ss}`;
				return defaultDate;
				this.$set(this.info, "stockDate", defaultDate);
			},
			// 用户统计
			_getData() {
				this.$http({
					url: this.$http.adornUrl('user/homeMessage'),
					method: 'get',
					params: this.$http.adornParams({})
				}).then(({
					data
				}) => {
					if (data.code == 0) {
						let returnData = data.data;
						this.tableData = returnData
					}
				})
			},
			// 收入统计
			//  incomeSelect(){
			//  this.$http({
			// url: this.$http.adornUrl('statistical/income'),
			// method: 'get',
			// params: this.$http.adornParams({
			// })
			//  }).then(({data}) => {
			//   if(data.code == 0){
			// 	  let returnData = data.data;
			// 	  this.incomeData = returnData
			//   }
			//  })
			//  },
			//购买分析
			taskData() {
				this.$http({
					url: this.$http.adornUrl('admin/order/buyAnalysis'),
					method: 'get',
					params: this.$http.adornParams({
						'dateTime': this.info.stockDate,
						'flag': this.flag,
					})
				}).then(({
					data
				}) => {
					let returnData = data.data;
					this.rechgeData = returnData
				})
			},
			// 购买商品分析
			colonel() {
				this.tableDataLoading = true
				this.$http({
					url: this.$http.adornUrl('admin/order/incomeStatistics'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.limit,
						'dateTime': this.info.stockDate,
						'flag': this.flag,
					})
				}).then(({
					data
				}) => {
					this.tableDataLoading = false
					if (data.code == 0) {
						let returnData = data.data
						this.tableData2 = returnData
					}
				})
			},
			// 用户分析
						userData(platform, type) {
							this.$http({ 
								url: this.$http.adornUrl('user/userMessage'),
								method: 'get',
								params: this.$http.adornParams({
									'data': this.info.stockDate,
									'type': this.flag,
								})
							}).then(({
								data
							}) => {
								let returnData = data.data;
								this.userStat = returnData
								
							})
			},
			// 支付统计
			rechSelect() {
				this.$http({  
					url: this.$http.adornUrl('user/payMessage'),
					method: 'get',
					params: this.$http.adornParams({
						'date': this.info.stockDate,
						'type': this.flag
					})
				}).then(({
					data
				}) => {
					if (data.code == 0) {
						let returnData = data.data
						this.chongzhiData = returnData
					}
				})
			},
			// 待审核跳转
			btnDsh(index){
				if(index==1){
					this.$router.replace({
						name: 'merchantEnter',
						query: {
							status: 1
						}
					})
				}
				if(index==2){
					this.$router.replace({
						name: 'autonym',
						query: {
							status: 1
						}
					})
				}
				if(index==3){
					this.$router.replace({
						name: 'shopManage',
						query: {
							status: 1
						}
					})
				}
				
				
			},
		}
	}
</script>

<style scoped>
	.nf-data-page {
		padding: 0;
	}

	.nf-data-top {
		display: flex;
		align-items: stretch;
		gap: 12px;
		margin-bottom: 12px;
	}

	.nf-data-hero {
		flex: 1;
		margin-bottom: 0;
	}

	.nf-data-filter {
		width: 300px;
		flex-shrink: 0;
		margin-bottom: 0;
	}

	.nf-page-hero__badge {
		display: inline-flex;
		align-items: center;
		padding: 2px 8px;
		font-size: 12px;
		font-weight: 500;
		color: #1a2433;
		background: #f9fffe;
		border-radius: 6px;
		margin-bottom: 8px;
	}

	.nf-page-hero__title {
		margin: 0 0 6px;
		font-size: 18px;
		font-weight: 600;
		color: #1A2433;
		line-height: 1.4;
	}

	.nf-page-hero__desc {
		margin: 0;
		font-size: 13px;
		color: #909399;
		line-height: 1.5;
	}

	.nf-data-filter-row {
		display: flex;
		flex-direction: column;
		gap: 12px;
	}

	.nf-data-filter-item {
		display: flex;
		flex-direction: column;
		gap: 6px;
	}

	.nf-data-filter-item__label {
		font-size: 13px;
		color: #303133;
	}

	.nf-data-filter-select,
	.nf-data-filter-date {
		width: 100%;
	}

	.nf-kpi-grid {
		display: grid;
		grid-template-columns: repeat(4, 1fr);
		gap: 12px;
		margin-bottom: 12px;
	}

	.nf-kpi-card {
		display: flex;
		align-items: flex-start;
		gap: 12px;
		padding: 16px;
		background: #fff;
		border: 1px solid #E8EAED;
		border-radius: 8px;
		box-shadow: 0 1px 4px rgba(0, 0, 0, 0.06);
	}

	.nf-kpi-card__icon {
		flex-shrink: 0;
		width: 40px;
		height: 40px;
		display: flex;
		align-items: center;
		justify-content: center;
		font-size: 20px;
		color: #1a2433;
		background: #f9fffe;
		border-radius: 8px;
	}

	.nf-kpi-card__body {
		min-width: 0;
		flex: 1;
	}

	.nf-kpi-card__label {
		margin-bottom: 4px;
		font-size: 13px;
		color: #909399;
		line-height: 1.4;
	}

	.nf-kpi-card__value {
		font-size: 22px;
		font-weight: 600;
		color: #1a2433;
		line-height: 1.3;
	}

	.nf-kpi-card__value span {
		margin-right: 2px;
	}

	.nf-kpi-card__unit {
		font-style: normal;
		font-size: 13px;
		font-weight: 400;
		color: #909399;
	}

	.nf-list-tabs {
		margin-bottom: 0;
	}

	.nf-list-tabs /deep/ .el-tabs__header {
		margin-bottom: 0;
		background: #fff;
		border-radius: 8px 8px 0 0;
		padding: 0 16px;
		border: 1px solid #E8EAED;
		border-bottom: none;
		box-shadow: 0 1px 4px rgba(0, 0, 0, 0.06);
	}

	.nf-list-tabs /deep/ .el-tabs__content {
		overflow: visible;
	}

	.nf-detail-card {
		background: #fff;
		border: 1px solid #E8EAED;
		border-radius: 0 0 8px 8px;
		padding: 16px;
		box-shadow: 0 1px 4px rgba(0, 0, 0, 0.06);
		margin-bottom: 0;
	}

	.nf-stat-grid {
		display: grid;
		grid-template-columns: repeat(2, 1fr);
		gap: 12px;
	}

	.nf-stat-tile {
		padding: 16px;
		background: #fff;
		border: 1px solid #E8EAED;
		border-radius: 8px;
	}

	.nf-stat-tile__label {
		margin-bottom: 8px;
		font-size: 13px;
		color: #909399;
		line-height: 1.4;
	}

	.nf-stat-tile__value {
		font-size: 20px;
		font-weight: 600;
		color: #1a2433;
		line-height: 1.3;
	}

	.nf-stat-tile__value span {
		margin-right: 2px;
	}

	.nf-stat-tile__value em {
		font-style: normal;
		font-size: 13px;
		font-weight: 400;
		color: #909399;
	}

	.nf-stat-link {
		color: #f56c6c;
		cursor: pointer;
	}

	.nf-stat-link:hover {
		opacity: 0.85;
	}

	@media (max-width: 1200px) {
		.nf-kpi-grid {
			grid-template-columns: repeat(2, 1fr);
		}
	}

	@media (max-width: 768px) {
		.nf-data-top {
			flex-direction: column;
		}

		.nf-data-filter {
			width: 100%;
		}

		.nf-kpi-grid {
			grid-template-columns: 1fr;
		}

		.nf-stat-grid {
			grid-template-columns: 1fr;
		}
	}
</style>
