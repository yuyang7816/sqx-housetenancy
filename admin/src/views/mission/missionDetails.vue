<template>
	<div class="nf-list-page">
		<div class="nf-detail-back">
			<a href="#" @click.prevent="prev" class="nf-detail-back__link">
				<icon-svg name="jiantou" class="nf-detail-back__icon"></icon-svg>
				返回
			</a>
			<span class="nf-detail-back__sep">|</span>
			<span class="nf-detail-back__current">派单详情</span>
		</div>
		<div class="nf-page-hero">
			<span class="nf-page-hero__badge">任务管理</span>
			<h2 class="nf-page-hero__title">派单详情</h2>
			<p class="nf-page-hero__desc">查看派单基础信息与接单明细，支持分页浏览与接单记录查看</p>
		</div>
		<div class="nf-filter-card">
			<div class="nf-filter-card__head">任务信息</div>
			<div class="nf-filter-card__body">
				<div class="nf-detail-table-wrap">
					<table class="nf-detail-table">
						<tbody>
							<tr>
								<th>用户名称</th>
								<td>{{ tableData.nickName }}</td>
								<th>标题</th>
								<td>{{ tableData.title }}</td>
								<th class="nf-detail-table__col-wide">任务要求</th>
								<td class="border-rt">{{ tableData.content }}</td>
							</tr>
							<tr>
								<th>验证信息</th>
								<td>{{ tableData.verifyContent }}</td>
								<th>打开内容</th>
								<td class="nf-detail-table__col-wide">{{ tableData.openContent }}</td>
								<th>编号</th>
								<td class="border-rt">{{ tableData.id }}</td>
							</tr>
							<tr>
								<th>数量</th>
								<td>{{ tableData.taskNum }}</td>
								<th>接单数量</th>
								<td>{{ tableData.endNum }}</td>
								<th>发布时间</th>
								<td class="border-rt">{{ tableData.createTime }}</td>
							</tr>
							<tr>
								<th>截至时间</th>
								<td>{{ tableData.endTime }}</td>
								<th>审核时间（按分）</th>
								<td>{{ tableData.auditTime }}</td>
								<th>任务限时（按分）</th>
								<td class="border-rt">{{ tableData.restrictTime }}</td>
							</tr>
							<tr>
								<th>状态</th>
								<td v-if="tableData.state == 0">待审核</td>
								<td v-if="tableData.state == 1">进行中</td>
								<td v-if="tableData.state == 2">已结束</td>
								<td v-if="tableData.state == 3">已拒绝</td>
								<td v-if="tableData.state == 4">已结算</td>
								<th>打开方式</th>
								<td>
									<span v-if="tableData.openType == 1">链接打开</span>
									<span v-if="tableData.openType == 2">口令打开</span>
									<span v-if="tableData.openType == 3">扫码打开</span>
								</td>
								<th>打开app分类</th>
								<td class="border-rt">{{ tableData.openApp }}</td>
							</tr>
							<tr>
								<th class="border-bt">验证信息</th>
								<td class="border-bt">{{ tableData.verifyContent }}</td>
								<th class="border-bt">价格(原价)</th>
								<td class="border-bt">{{ tableData.taskOriginalPrice }}</td>
							</tr>
						</tbody>
					</table>
				</div>
			</div>
		</div>
		<el-tabs v-model="activeName" class="nf-list-tabs">
			<el-tab-pane label="接单明细" name="first">
				<div class="nf-table-card">
					<el-table v-loading="tableDataLoading" :data="taskData.list">
						<el-table-column fixed prop="id" label="接单id">
						</el-table-column>
						<el-table-column prop="nickName" label="接单人名称" width="150">
						</el-table-column>
						<el-table-column prop="content" label="提交内容" width="150">
							<template slot-scope="scope">
								<span>{{ scope.row.content }}</span>
							</template>
						</el-table-column>
						<el-table-column prop="money" label="价格(接单时收取的价格)" width="180">
						</el-table-column>
						<el-table-column prop="zhiMoney" label="直属收益">
						</el-table-column>
						<el-table-column prop="feiMoney" label="非直属收益" width="150">
						</el-table-column>
						<el-table-column prop="pingMoney" label="平台收益">
						</el-table-column>
						<el-table-column prop="auditContent" label="拒绝原因" width="160">
						</el-table-column>
						<el-table-column prop="category" label="拒绝类型" width="160">
						</el-table-column>
						<el-table-column prop="createTime" label="创建时间" width="160">
						</el-table-column>
						<el-table-column prop="auditTime" label="审核时间" width="160">
						</el-table-column>
						<el-table-column fixed="right" prop="state" label="状态" width="100">
							<template slot-scope="scope">
								<span class="nf-link-text" v-if="scope.row.state === 0">接单成功</span>
								<span class="nf-link-text" v-if="scope.row.state === 1">提交待审核</span>
								<span class="nf-link-text" v-if="scope.row.state === 2">审核成功</span>
								<span class="nf-link-text" v-if="scope.row.state === 3">已拒绝</span>
								<span class="nf-link-text" v-if="scope.row.state === 4">已维权</span>
								<span class="nf-link-text" v-if="scope.row.state === 5">已放弃</span>
							</template>
						</el-table-column>
						<el-table-column fixed="right" label="操作">
							<template slot-scope="scope">
								<el-button size="mini" type="primary" @click="check(scope.$index, scope.row)">查看
								</el-button>
							</template>
						</el-table-column>
					</el-table>
					<div class="nf-table-card__pagination">
						<el-pagination @size-change="handleSizeChange" @current-change="handleCurrentChange"
							:page-sizes="[5, 10, 15, 20]" :page-size="limit" :current-page="page"
							layout="total,sizes, prev, pager, next,jumper" :total="taskData.totalCount">
						</el-pagination>
					</div>
				</div>
			</el-tab-pane>
		</el-tabs>
		<!-- 任务查看弹框 -->
		<el-dialog title="查看" :visible.sync="dialogFormVisible" center>
			<div v-for="(item, index) in helpTaskData" :key="index" class="nf-dialog-step">
				<span>步骤 {{ index + 1 }}</span>
				<p class="nf-dialog-step__label">验证图</p>
				<img :src="item.picture" alt="" width="260" height="460">
			</div>
			<div v-if="helpTaskData == ''" class="nf-dialog-empty">暂无内容</div>
			<div slot="footer" class="dialog-footer">
				<el-button @click="dialogFormVisible = false">取 消</el-button>
				<el-button type="primary" @click="dialogFormVisible = false">确 定</el-button>
			</div>
		</el-dialog>
	</div>
</template>

<script>
export default {
	data() {
		return {
			activeName: 'first',
			state: 0,
			limit: 5,
			page: 1,
			dialogFormVisible: false,
			tableDataLoading: true,
			tableData: {},
			taskData: [],
			helpTaskData: []
		}
	},
	methods: {
		prev() {
			this.$router.back()
		},
		handleSizeChange(val) {
			this.limit = val
			this.taskSelect()
		},
		handleCurrentChange(val) {
			this.page = val
			this.taskSelect()
		},
		check(index, rows) {
			this.$http({
				url: this.$http.adornUrl('helpTask/selectSendOrderDetailsById'),
				method: 'get',
				params: this.$http.adornParams({
					'id': rows.id
				})
			}).then(({ data }) => {
				if (data.code === 0) {
					let returnData = data.data
					this.dialogFormVisible = true
					this.helpTaskData = returnData
				}
			})
		},
		dataSelect() {
			let id = this.$route.query.id
			this.$http({
				url: this.$http.adornUrl('helpTask/selectTakeOrderDetails'),
				method: 'get',
				params: this.$http.adornParams({
					'id': id
				})
			}).then(({ data }) => {
				if (data.code === 0) {
					let returnData = data.data
					this.tableData = returnData
				}
			})
		},
		taskSelect() {
			this.tableDataLoading = true
			let page = this.page - 1
			let id = this.$route.query.id
			this.$http({
				url: this.$http.adornUrl('helpTask/selectSendOrderByTaskList'),
				method: 'get',
				params: this.$http.adornParams({
					'page': page,
					'limit': this.limit,
					'id': id
				})
			}).then(({ data }) => {
				if (data.code === 0) {
					this.tableDataLoading = false
					let returnData = data.data
					this.taskData = returnData
				}
			})
		}
	},
	mounted() {
		this.dataSelect()
		this.taskSelect()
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

.nf-detail-table-wrap {
	overflow-x: auto;
}

.nf-detail-table {
	width: 100%;
	border-collapse: collapse;
	border: 1px solid #E8EAED;
}

.nf-detail-table tr {
	border-bottom: 1px solid #E8EAED;
}

.nf-detail-table th {
	background-color: #F7F8FA;
	padding: 12px 16px;
	border-right: 1px solid #E8EAED;
	border-bottom: 1px solid #E8EAED;
	color: #303133;
	font-weight: 400;
	font-size: 14px;
	line-height: 1.5;
	white-space: nowrap;
}

.nf-detail-table td {
	padding: 12px 16px;
	border-right: 1px solid #E8EAED;
	border-bottom: 1px solid #E8EAED;
	color: #303133;
	font-size: 14px;
	line-height: 1.5;
	background: #fff;
}

.nf-detail-table__col-wide {
	width: 180px;
}

.border-rt {
	border-right: none !important;
}

.border-bt {
	border-bottom: none !important;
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

.nf-table-card .el-button + .el-button {
	margin-left: 8px !important;
}

.nf-dialog-step {
	text-align: center;
}

.nf-dialog-step__label {
	color: #f56c6c;
	margin: 8px 0;
}

.nf-dialog-empty {
	text-align: center;
}
</style>
