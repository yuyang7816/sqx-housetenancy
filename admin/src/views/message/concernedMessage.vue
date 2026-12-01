<template>
	<div class="nf-list-page">
		<div class="nf-page-hero">
			<span class="nf-page-hero__badge">消息管理</span>
			<h2 class="nf-page-hero__title">问答配置</h2>
			<p class="nf-page-hero__desc">管理常见问题与答案，支持新增、修改与删除问答条目</p>
		</div>
		<div class="nf-filter-card">
			<div class="nf-filter-card__head">快捷操作</div>
			<div class="nf-filter-card__body">
				<div class="nf-filter-row">
					<div class="nf-filter-item nf-filter-item--actions">
						<el-button :disabled="!isAuth('concernedMessage:add')" size="mini" type="primary"
							icon="document" @click="magNotice()">添加</el-button>
					</div>
				</div>
			</div>
		</div>
		<el-tabs v-model="activeName" @tab-click="handleClick" class="nf-list-tabs">
			<el-tab-pane label="问答列表" name="seventh">
				<div class="nf-table-card">
					<el-table v-loading="tableDataLoading" :data="tableData.records">
						<el-table-column fixed prop="id" label="编号" width="80">
						</el-table-column>
						<el-table-column prop="title" label="问题" width="280">
						</el-table-column>
						<el-table-column prop="content" label="答案">
						</el-table-column>
						<el-table-column prop="createAt" label="创建时间" width="160">
						</el-table-column>
						<el-table-column label="操作" width="160">
							<template slot-scope="scope">
								<el-button size="mini" type="primary"
									:disabled="!isAuth('concernedMessage:update')" icon="document"
									@click="magNotice(scope.row)">修改</el-button>
								<el-button icon="document" size="mini" plain type="danger"
									@click="deleteBtn(scope.row)" :disabled="!isAuth('concernedMessage:delete')">删除
								</el-button>
							</template>
						</el-table-column>
					</el-table>
					<div class="nf-table-card__pagination">
						<el-pagination @size-change="handleSizeChange" @current-change="handleCurrentChange"
							:page-sizes="[10, 20, 30, 50, 100]" :page-size="limit" :current-page="page"
							layout="total,sizes, prev, pager, next,jumper" :total="tableData.total">
						</el-pagination>
					</div>
				</div>
			</el-tab-pane>
		</el-tabs>
		<!-- 消息推送 -->
		<el-dialog :title="titles" :visible.sync="dialogFormVisible2" center>
			<div style="margin-bottom: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">问题：</span>
				<el-input style="width: 50%;" v-model="title" placeholder="请输入问题"></el-input>
			</div>
			<div style="margin-bottom: 10px;">
				<span
					style="width: 200px;display: inline-block;text-align: right;position: relative;top: -65px;">答案：</span>
				<el-input style="width: 50%;" type="textarea" rows="4" v-model="content"
					placeholder="请输入答案"></el-input>
			</div>
			<div slot="footer" class="dialog-footer">
				<el-button @click="dialogFormVisible2 = false">取 消</el-button>
				<el-button type="primary" @click="magNoticeTo()">确 定</el-button>
			</div>
		</el-dialog>
	</div>
</template>

<script>
	export default {
		data() {
			return {
				limit: 10,
				page: 1,
				state: 10,
				title: '',
				type: '',
				id: '',
				content: '',
				titles:'',
				formLabelWidth: '200px',
				activeName: 'seventh',
				tableDataLoading: false,
				dialogFormVisible2: false,
				dialogFormVisible: false,
				tableData: [],
				
			}
		},
		methods: {
			// 详情跳转
			updataDetails(row) {
				this.$router.push({
					path: '/userDetail',
					query: {
						userId: row.userId
					}
				});
			},
			handleSizeChange(val) {
				this.limit = val;
				this.dataSelect()
			},
			handleCurrentChange(val) {
				this.page = val;
				this.dataSelect()
			},
			handleClick(tab, event) {
				
				if (tab._props.label == '问答列表') {
					this.page = 1
					this.limit = 5
					this.state = 10
					this.dataSelect()
				}
			},
			// 消息推送
			magNotice(row) {
				if(row){
					this.id = row.id
					this.title = row.title
					this.content = row.content
					this.titles = '修改'
				}else{
					this.title = ''
					this.content = ''
					this.id = ''
					this.titles = '添加'
				}
				this.dialogFormVisible2 = true
			},
			// 消息推送
			magNoticeTo() {
				
				if (this.title == '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请输入问题',
						type: 'warning'
					});
					return
				}
				if (this.content == '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请输入答案',
						type: 'warning'
					});
					return
				}
				if(this.titles == '添加'){
					var url = 'message/add'
				}else{
					var url = 'message/update'
				}
				
					this.$http({
						url: this.$http.adornUrl(url),
						method: 'post',
						data: this.$http.adornData({
							'title': this.title,
							'content': this.content,
							'id': this.id,
							'state': this.state,
						})
					}).then(({
						data
					}) => {
						this.dialogFormVisible2 = false
						if (data.code == 0) {
							this.$message({
								message: '操作成功',
								type: 'success',
								duration: 1500,
								onClose: () => {
									this.dataSelect()
								}
							})
						}else{
							this.$message.error(data.msg);
						}
					})
			},
			// 删除
			deleteBtn(row){
				this.$confirm('确定删除该数据吗？', '提示', {
					confirmButtonText: '确定',
					cancelButtonText: '取消',
					type: 'warning'
				}).then(() => {
					this.$http({
						url: this.$http.adornUrl('message/delete/'+row.id),
						method: 'get',
						params: this.$http.adornParams({
						})
					}).then(({
						data
					}) => {
						if (data.code == 0) {
							this.$message({
								message: '操作成功',
								type: 'success'
							});
							this.dataSelect()
						} else {
							this.$message.error(data.msg);
						}
					})
				}).catch(() => {
					that.$message({
						type: 'info',
						message: '已取消'
					});
				});
			},
			// 获取数据列表
			dataSelect() {
				this.tableDataLoading = true
				this.$http({
					url: this.$http.adornUrl(`message/selectMessageByType`),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.limit,
						'state': this.state,
						'platform': ''
					})
				}).then(({
					data
				}) => {
					this.tableDataLoading = false
					for (var i in data.data.records) {
						if (data.data.records[i].image) {
							data.data.records[i].image = data.data.records[i].image.split(',')
						}

					}

					let returnData = data.data;
					this.tableData = returnData

				})
			},
			
			animeDat4() {
				this.dataSelect()
			}
		},
		mounted() {
			this.dataSelect()
		}
	};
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

	.nf-table-card .el-button + .el-button {
		margin-left: 8px !important;
	}
</style>
