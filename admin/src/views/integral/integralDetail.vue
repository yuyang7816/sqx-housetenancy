<template>
	<div class="nf-list-page">
		<div class="nf-detail-back">
			<a href="#" @click.prevent="prev" class="nf-detail-back__link">
				<icon-svg name="jiantou" class="nf-detail-back__icon"></icon-svg>
				返回
			</a>
			<span class="nf-detail-back__sep">|</span>
			<span class="nf-detail-back__current">活动详情</span>
		</div>
		<div class="nf-page-hero">
			<span class="nf-page-hero__badge">积分管理</span>
			<h2 class="nf-page-hero__title">活动详情</h2>
			<p class="nf-page-hero__desc">查看积分推送活动的领取明细，包含用户昵称、活动信息与创建时间</p>
		</div>
		<div class="nf-filter-card">
			<div class="nf-filter-card__head">筛选条件</div>
			<div class="nf-filter-card__body">
				<div class="nf-filter-row">
					<div class="nf-filter-item">
						<span class="nf-filter-item__label">活动编号：</span>
						<span class="nf-filter-item__hint">{{ sendMoneyId || '—' }}</span>
					</div>
				</div>
			</div>
		</div>
		<el-tabs v-model="activeName" class="nf-list-tabs">
			<el-tab-pane label="领取明细" name="first">
				<div class="nf-table-card">
					<el-table v-loading="tableDataLoading" :data="tableData.list">
						<el-table-column prop="nickName" label="昵称" width="150">
							<template slot-scope="scope">
								<span class="nf-link-text">{{ scope.row.nickName ? scope.row.nickName : '未绑定' }}</span>
							</template>
						</el-table-column>
						<el-table-column prop="integralName" label="活动名称" width="150">
						</el-table-column>
						<el-table-column prop="describes" label="活动描述">
						</el-table-column>
						<el-table-column prop="money" label="活动金额">
						</el-table-column>
						<el-table-column prop="createTime" label="创建时间" width="160">
						</el-table-column>
					</el-table>
					<div class="nf-table-card__pagination">
						<el-pagination @size-change="handleSizeChange" @current-change="handleCurrentChange"
							:page-sizes="[10, 20, 30, 50, 100]" :page-size="limit" :current-page="page"
							layout="total,sizes, prev, pager, next,jumper" :total="tableData.totalCount">
						</el-pagination>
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
				activeName: 'first',
				limit: 10,
				page: 1,
				tableDataLoading: true,
				tableData: []
			}
		},
		computed: {
			sendMoneyId() {
				return this.$route.query.sendMoneyId || ''
			}
		},
		methods: {
			// 返回上一级
			prev() {
				this.$router.back()
			},
			// 详情跳转
			updates(row) {
				this.$router.push({
					path: '/userDetail',
					query: {
						userId: row.userId
					}
				})
			},
			handleSizeChange(val) {
				this.limit = val
				this.dataSelect()
			},
			handleCurrentChange(val) {
				this.page = val
				this.dataSelect()
			},
			// 获取数据列表
			dataSelect() {
				let sendMoneyId = this.$route.query.sendMoneyId
				this.tableDataLoading = true
				this.$http({
					url: this.$http.adornUrl('integral/selectSendMoneyDetailsList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.limit,
						'sendMoneyId': sendMoneyId,
					})
				}).then(({
					data
				}) => {
					this.tableDataLoading = false
					let returnData = data.data
					this.tableData = returnData
				})
			}
		},
		mounted() {
			this.dataSelect()
		}
	}
</script>

<style scoped="scoped">
	.nf-list-page {
		padding: 0;
	}

	.nf-detail-back {
		display: flex;
		align-items: center;
		gap: 12px;
		margin-bottom: 12px;
		font-size: 14px;
	}

	.nf-detail-back__link {
		display: inline-flex;
		align-items: center;
		gap: 4px;
		color: #1a2433;
		text-decoration: none;
	}

	.nf-detail-back__link:hover {
		opacity: 0.85;
	}

	.nf-detail-back__icon {
		width: 1.2em;
		height: 1.2em;
	}

	.nf-detail-back__sep {
		color: #D9D9D9;
	}

	.nf-detail-back__current {
		font-size: 16px;
		font-weight: 500;
		color: #1A2433;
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

	.nf-filter-row {
		display: flex;
		flex-wrap: wrap;
		align-items: center;
		gap: 12px 16px;
	}

	.nf-filter-item {
		display: inline-flex;
		align-items: center;
		gap: 8px;
	}

	.nf-filter-item__label {
		font-size: 14px;
		color: #303133;
		white-space: nowrap;
	}

	.nf-filter-item__hint {
		font-size: 14px;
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

	.nf-list-tabs .nf-table-card {
		margin-bottom: 0;
		border-radius: 0 0 8px 8px;
		margin-top: 0;
	}

	.nf-table-card__pagination {
		text-align: center;
		margin-top: 12px;
		padding-top: 4px;
	}

	.nf-link-text {
		color: #1a2433;
	}

	.nf-link-text:hover {
		opacity: 0.85;
	}
</style>
