<template>
	<div class="nf-list-page">
		<div class="nf-page-hero">
			<span class="nf-page-hero__badge">推广管理</span>
			<h2 class="nf-page-hero__title">推广申请</h2>
			<p class="nf-page-hero__desc">审核用户推广入驻申请，支持按状态、手机号与姓名筛选及处理审核</p>
		</div>
		<div class="nf-filter-card">
			<div class="nf-filter-card__head">筛选条件</div>
			<div class="nf-filter-card__body">
				<div class="nf-filter-row">
					<div class="nf-filter-item">
						<span class="nf-filter-item__label">状态：</span>
						<el-select v-model="storeType" class="nf-filter-select" placeholder="请选择入状态"
							@change="select()">
							<el-option v-for="item in storeTypes" :key="item.value" :label="item.label"
								:value="item.value">
							</el-option>
						</el-select>
					</div>
					<div class="nf-filter-item">
						<span class="nf-filter-item__label">手机号：</span>
						<el-input class="nf-filter-input" @keydown.enter.native="select" clearable
							placeholder="请输入手机号" v-model="legalPhone"></el-input>
					</div>
					<div class="nf-filter-item">
						<span class="nf-filter-item__label">姓名：</span>
						<el-input class="nf-filter-input" @keydown.enter.native="select" clearable
							placeholder="请输入姓名筛选" v-model="storeName"></el-input>
					</div>
					<div class="nf-filter-item nf-filter-item--actions">
						<el-button size="mini" type="primary" icon="document" @click="select">查询</el-button>
						<el-button size="mini" type="primary" icon="document" @click="cleans">重置</el-button>
					</div>
				</div>
			</div>
		</div>
		<el-tabs v-model="activeName" @tab-click="handleClick" class="nf-list-tabs">
			<el-tab-pane label="申请列表" name="first">
				<div class="nf-table-card">
					<el-table v-loading="tableDataLoading" :data="tableData.list">
						<el-table-column prop="applyId" label="编号" width="80">
						</el-table-column>
						<el-table-column prop="userName" label="用户名称" width="150">
							<template slot-scope="scope">
								<span class="nf-link-text" v-if="scope.row.user"
									@click="updataDetails(scope.row.userId)">
									{{ scope.row.user.userName ? scope.row.user.userName : '未绑定' }}
								</span>
								<span v-else>-</span>
							</template>
						</el-table-column>
						<el-table-column prop="applyName" label="姓名">
						</el-table-column>
						<el-table-column prop="applyPhone" label="手机号">
						</el-table-column>
						<el-table-column prop="address" label="地址" width="300">
						</el-table-column>
						<el-table-column prop="auditContent" label="审核内容" width="200">
						</el-table-column>
						<el-table-column prop="createTime" label="创建时间" width="160">
						</el-table-column>
						<el-table-column label="状态" width="80">
							<template slot-scope="scope">
								<span v-if="scope.row.status == 1">待审核</span>
								<span v-if="scope.row.status == 2">通过</span>
								<span v-if="scope.row.status == 3">拒绝</span>
							</template>
						</el-table-column>
						<el-table-column label="操作" width="120">
							<template slot-scope="scope">
								<el-button size="mini" type="primary" v-if="scope.row.status == 1"
									@click="dispose(scope.row)">处理
								</el-button>
							</template>
						</el-table-column>
					</el-table>
					<div class="nf-table-card__pagination">
						<el-pagination @size-change="handleSizeChange" @current-change="handleCurrentChange"
							:page-sizes="[10, 20, 30, 50, 100]" :page-size="size" :current-page="page"
							layout="total,sizes, prev, pager, next" :total="tableData.totalCount">
						</el-pagination>
					</div>
				</div>
			</el-tab-pane>
		</el-tabs>
		<!-- 处理弹框-->
		<el-dialog title="处理审核" :visible.sync="dialogFormVisible" center>
			<div style="margin-bottom: 10px;display: flex;">
				<span
					style="width: 200px;display: inline-block;text-align: right;position: relative;top: -5px;">入驻处理：</span>
				<el-radio-group v-model="status">
					<el-radio :label="1">通过</el-radio>
					<el-radio :label="2">拒绝</el-radio>
				</el-radio-group>
			</div>
			<div style="margin-bottom: 10px;" v-if="status==1">
				<span style="width: 200px;display: inline-block;text-align: right;">一级代理佣金：</span>
				<el-input style="width:50%;" v-model="zhiRate"
					placeholder="请输入一级代理佣金"></el-input>
			</div>
			<div style="margin-bottom: 10px;" v-if="status==1">
				<span style="width: 200px;display: inline-block;text-align: right;">二级代理佣金：</span>
				<el-input style="width:50%;" v-model="feiRate"
					placeholder="请输入二级代理佣金"></el-input>
			</div>
			<div style="margin-bottom: 10px;">
				<span
					style="width: 200px;display: inline-block;text-align: right;position:relative;top: -70px;">审核理由：</span>
				<el-input style="width:50%;" type="textarea" :rows="4" v-model="refundReason"
					placeholder="请输入审核理由"></el-input>
			</div>
			<div slot="footer" class="dialog-footer">
				<el-button @click="dialogFormVisible = false">取 消</el-button>
				<el-button type="primary" @click="disposeNoticeTo()">确 定</el-button>
			</div>
		</el-dialog>
	</div>
</template>

<script>
	export default {
		data() {
			return {
				size: 10,
				page: 1,
				storeName: '',
				legalPhone: '',
				activeName: 'first',
				storeType: '',
				storeTypes: [{
						value: '',
						label: '全部'
					},
					{
						value: 1,
						label: '审核中'
					}, {
						value: 2,
						label: '通过'
					}, {
						value: 3,
						label: '拒绝'
					}
				],
				status: 1,
				info: {
					stockDate: this.getNowTime(), //日期
				},
				id: '',
				createTimeStart: '',
				createTimeEnd: '',
				refundReason: '',
				auditTime: '',
				auditYears: '',
				isshow: true,
				tableDataLoading: true,
				dialogFormVisible: false,
				tableData: [],
				applyId: '',
				zhiRate:'',
				feiRate:'',
			}
		},
		methods: {
			formatDate(row) {
				let date = new Date(row['create_time'] * 1000);
				let Y = date.getFullYear() + '-';
				let M = date.getMonth() + 1 < 10 ? '0' + (date.getMonth() + 1) + '-' : date.getMonth() + 1 + '-';
				let D = date.getDate() < 10 ? '0' + date.getDate() + ' ' : date.getDate() + ' ';
				let h = date.getHours() < 10 ? '0' + date.getHours() + ':' : date.getHours() + ':';
				let m = date.getMinutes() < 10 ? '0' + date.getMinutes() + ':' : date.getMinutes() + ':';
				let s = date.getSeconds() < 10 ? '0' + date.getSeconds() : date.getSeconds();
				return Y + M + D + h + m + s;
			},
			//处理默认选中当前日期
			getNowTime() {
				var now = new Date();
				var year = now.getFullYear(); //得到年份
				var month = now.getMonth(); //得到月份
				var date = now.getDate(); //得到日期
				month = month + 1;
				month = month.toString().padStart(2, "0");
				date = date.toString().padStart(2, "0");
				var defaultDate = `${year}-${month}-${date}`;
				return defaultDate;
				this.$set(this.info, "stockDate", defaultDate);
			},
			// 团长跳转详情页
			handleSizeChange(val) {
				this.size = val
				this.dataSelect()
			},
			handleCurrentChange(val) {
				this.page = val
				this.dataSelect()
			},
			updataDetails(userId) {
				if (userId != null) {
					this.$router.push({
						path: '/userDetail',
						query: {
							userId: userId
						}
					});
				}
			
			},
			handleClick(tab, event) {
				if (tab._props.label == '申请列表') {

					this.size = 10
					this.page = 1
					this.dataSelect()
				}
				
			},
			// select自动选择
			selectTrigger() {
				this.dataSelect()
			},
			// 查询
			select() {
				this.page = 1
				this.dataSelect()
			},
			// 重置
			cleans() {
				this.storeName = ''
				this.legalPhone = ''
				this.storeType = ''
				this.page = 1
				this.dataSelect()
			},
			
			//修改跳转
			couponUpdates(row) {
				this.$router.push({
					path: '/merchDetails',
					query: {
						id: row.id
					}
				})
			},
			// 获取数据列表
			dataSelect() {
				this.tableDataLoading = true
				this.$http({
					url: this.$http.adornUrl('apply/selectApplyList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.size,
						'applyName': this.storeName,
						'applyPhone': this.legalPhone,
						'status': this.storeType,
					})
				}).then(({
					data
				}) => {
					this.tableDataLoading = false
					let returnData = data.data
					this.tableData = returnData
				})
			},
			// 处理弹框
			dispose(row) {
				this.applyId = row.applyId
				this.status = 1
				this.refundReason = ''
				this.zhiRate = ''
				this.feiRate = ''
				this.dialogFormVisible = true
			},
			disposeNoticeTo() {
				if(this.status==1){
					if (this.zhiRate === '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请输入一级代理佣金',
							type: 'warning'
						});
						return
					}
					if (this.feiRate === '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请输入二级代理佣金',
							type: 'warning'
						});
						return
					}
				}else{
					if (this.refundReason == '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请输入审核理由',
							type: 'warning'
						});
						return
					}
				}
				
				let id = this.$route.query.id
				this.$http({
					url: this.$http.adornUrl('apply/auditApply'),
					method: 'post',
					params: this.$http.adornParams({
						'ids': this.applyId,
						'status': this.status,
						'content': this.refundReason,
						'zhiRate': this.zhiRate,
						'feiRate': this.feiRate,
					})
				}).then(({
					data
				}) => {
					if (data.code == 0) {
						this.$message({
							message: '提交成功',
							type: 'success',
							duration: 1500,
						})
						this.dataSelect()
						this.dialogFormVisible = false
						
					}else{
						this.$message({
							message: data.msg,
							type: 'warning',
							duration: 1500,
						})
					}
				})
			},
			dataSelect1(){
				if (this.$route.query.status) {
					this.storeType = Number(this.$route.query.status)
				} else {
					this.storeType = ''
				}
				this.dataSelect()
			}
		},
		activated() {
			if (this.$route.query.status) {
				this.storeType = Number(this.$route.query.status)
			} else {
				this.storeType = ''
			}
			this.dataSelect()
		},
		watch: {
			'$route': 'dataSelect1'
		}
	}
</script>

<style scoped="scoped">
	.nf-list-page {
		padding: 0;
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

	.nf-filter-input,
	.nf-filter-select {
		width: 200px;
	}

	.nf-filter-item--actions .el-button + .el-button {
		margin-left: 8px !important;
		margin-top: 0 !important;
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
		cursor: pointer;
	}

	.nf-link-text:hover {
		opacity: 0.85;
	}

	.nf-table-card .el-button + .el-button {
		margin-left: 8px !important;
	}
</style>
