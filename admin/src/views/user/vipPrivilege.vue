<template>
  <div class="nf-list-page">
    <div class="nf-page-hero">
      <span class="nf-page-hero__badge">用户管理</span>
      <h2 class="nf-page-hero__title">会员特权</h2>
      <p class="nf-page-hero__desc">管理会员特权展示项，支持图片、名称、说明配置及启用状态切换</p>
    </div>
    <div class="nf-filter-card">
      <div class="nf-filter-card__head">快捷操作</div>
      <div class="nf-filter-card__body">
        <div class="nf-filter-row">
          <div class="nf-filter-item">
            <span class="nf-filter-hint">维护会员特权图标与说明，前台会员页将按启用状态展示</span>
          </div>
          <div class="nf-filter-item nf-filter-item--actions">
            <el-button size="mini" type="primary" icon="document" :disabled="!isAuth('bannerList:add')"
              @click="addNotice">添加会员特权</el-button>
          </div>
        </div>
      </div>
    </div>
    <el-tabs v-model="activeName" class="nf-list-tabs">
      <el-tab-pane label="会员特权列表" name="first">
        <div class="nf-table-card">
          <el-table v-loading="tableDataLoading" :data="tableData.list">
            <el-table-column fixed prop="id" label="编号" width="50">
            </el-table-column>
            <el-table-column prop="imageUrl" label="图片">
              <template slot-scope="scope">
                <img :src="scope.row.imageUrl" width="60" height="60" />
              </template>
            </el-table-column>
            <el-table-column prop="name" label="特权名称">
            </el-table-column>
            <el-table-column prop="describes" label="说明">
            </el-table-column>
            <el-table-column prop="state" label="是否启用">
              <template slot-scope="scope">
                <el-switch v-model="scope.row.state" @change="change(scope.row.state,scope.row)"
                  :disabled="!isAuth('bannerList:update')" :active-value="openValue" :inactive-value="closeValue">
                </el-switch>
              </template>
            </el-table-column>
            <el-table-column label="操作" width="180">
              <template slot-scope="scope">
                <el-button size="mini" type="primary" :disabled="!isAuth('bannerList:update')"
                  @click="amendBanner(scope.row)">修改
                </el-button>
                <el-button size="mini" type="danger" :disabled="!isAuth('bannerList:delete')"
                  @click="deletes(scope.row)">删除
                </el-button>
              </template>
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
    <el-dialog :title="title" :visible.sync="dialogFormVisible" center>
      <div style="margin-bottom: 10px;display: flex;">
        <span style="width: 200px;display: inline-block;text-align: right;">图片：</span>
        <div
          style=" width:148px;height:148px;border: 1px dashed #c0ccda;border-radius: 6px;text-align: center;line-height: 148px;">
          <el-upload class="avatar-uploader" v-model="memberImg" :action="$http.adornUrl('alioss/upload')"
            :show-file-list="false" :on-success="handleAvatarSuccess">
            <img v-if="memberImg" :src="memberImg" class="avatar"
              style="border-radius: 6px;width: 148px;height: 148px;" />
            <i v-else class="el-icon-plus avatar-uploader-icon"></i>
          </el-upload>
        </div>
      </div>
      <div style="margin-bottom: 10px;">
        <span style="width: 200px;display: inline-block;text-align: right;">名称：</span>
        <el-input style="width:50%;" v-model="memberName" placeholder="请输入名称"></el-input>
      </div>
      <div style="margin-bottom: 10px;">
        <span style="width: 200px;display: inline-block;text-align: right;">说明：</span>
        <el-input style="width:50%;" v-model="describes" placeholder="请输入说明"></el-input>
      </div>
      <div slot="footer" class="dialog-footer">
        <el-button @click="dialogFormVisible = false">取 消</el-button>
        <el-button type="primary" @click="addNoticeTo()">确 定</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
  export default {
    data() {
      return {
        activeName: 'first',
        page: 1,
        limit: 10,
        tableDataLoading: true,
        dialogFormVisible: false,
        tableData: [],
        memberName: '',
        memberImg: '',
        memberId: '',
        describes: '',
        sort: '',
        title: '添加',
        state: '',
        openValue: 1,
        closeValue: 2,
      }
    },
    methods: {
      // 获取数据列表
      dataSelect() {
        this.tableDataLoading = true
        this.$http({
          url: this.$http.adornUrl('banner/selectBannerPage'),
          method: 'get',
          params: this.$http.adornParams({
            'page': this.page,
            'limit': this.limit,
            'state': -1,
            'classify': 10,
            'type': ''
          })
        }).then(({
          data
        }) => {
          if (data && data.code === 0) {
            console.log('会员列表', data)
            this.tableDataLoading = false
            let returnData = data.data;
            this.tableData = returnData;
          }

        })
      },
      //上传成功
      handleAvatarSuccess(file) {
        this.memberImg = file.data
      },
      addNotice() {
        this.memberImg = ''
        this.memberId = ''
        this.memberName = ''
        this.describes = ''
        this.sort = ''
        this.title = '添加'
        this.dialogFormVisible = true
      },
      handleCurrentChange(val) {
        this.page = val
        this.dataSelect()
      },
      handleSizeChange(val) {
        this.limit = val
        this.dataSelect()
      },
      // 添加banner图
      addNoticeTo() {
        if (this.memberImg == '') {
          this.$notify({
            title: '提示',
            duration: 1800,
            message: '请上传图片',
            type: 'warning'
          });
          return
        }
        if (this.memberName == '') {
          this.$notify({
            title: '提示',
            duration: 1800,
            message: '请输入名称',
            type: 'warning'
          });
          return
        }
        if (this.describes == '') {
          this.$notify({
            title: '提示',
            duration: 1800,
            message: '请输入说明',
            type: 'warning'
          });
          return
        }

        // this.classify = 1
        if (this.title == '添加') {
          var url = 'banner/insertBanner'
        } else {
          var url = 'banner/updateBannerById'
        }
        this.$http({

          url: this.$http.adornUrl(url),
          method: 'post',
          data: this.$http.adornData({
            'classify': 10,
            'imageUrl': this.memberImg,
            'state': 1,
            'url': '',
            'name': this.memberName,
            'describes': this.describes,
            'id': this.memberId
          })

        }).then(({
          data
        }) => {
          if (data.code == 0) {
            this.dialogFormVisible = false
            this.$message({
              message: '操作成功',
              type: 'success',
              duration: 1500,
              onClose: () => {

                this.dataSelect()
              }
            })
          } else {
            this.$message({
              message: data.msg,
              type: 'warning',
              duration: 1500,
              onClose: () => {}
            })
          }

        })
      },
      // 修改
      amendBanner(rows) {

        this.dialogFormVisible = true
        this.id = rows.id
        this.memberImg = rows.imageUrl
        this.memberId = rows.id
        this.sort = rows.sort
        this.memberName = rows.name
        this.describes = rows.describes
        this.title = '修改'
      },
      //删除一级
      deletes(row) {
        let delid = row.id
        this.$confirm(`确定删除此条信息?`, '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        }).then(() => {
          this.$http({
            url: this.$http.adornUrl(`banner/deleteBannerById?ids=${delid}`),
            method: 'get',
            data: this.$http.adornData({})
          }).then(({
            data
          }) => {
            if (data.code == 0) {
              this.$message({
                message: '删除成功',
                type: 'success',
                duration: 1500,
                onClose: () => {
                  this.dataSelect()
                }
              })
            } else {
              this.$message({
                message: data.msg,
                type: 'warning',
                duration: 1500,
                onClose: () => {}
              })
            }

          })
        }).catch(() => {})
      },
      // 是否启用
      change(val, row) {
        this.$http({
          url: this.$http.adornUrl(`banner/updateBannerStateById?id=${row.id}`),
          method: 'post',
          params: this.$http.adornParams({})
        }).then(({
          data
        }) => {
          if (data.code == 0) {
            this.$message({
              message: '操作成功',
              type: 'success',
              duration: 1500,
              onClose: () => {
                this.dataSelect()
              }
            })
          } else {
            this.$message({
              message: data.msg,
              type: 'warning',
              duration: 1500,
              onClose: () => {
                this.dataSelect()
              }
            })
          }

        })
      },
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
    justify-content: space-between;
    gap: 12px 16px;
  }

  .nf-filter-item {
    display: inline-flex;
    align-items: center;
    gap: 8px;
  }

  .nf-filter-hint {
    font-size: 13px;
    color: #909399;
    line-height: 1.5;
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
    margin-top: 5px !important;
  }

  .avatar-uploader {
    border: 1px dashed #d9d9d9;
    border-radius: 6px;
    cursor: pointer;
    position: relative;
    overflow: hidden;
    border-color: #9effee;
    width: 148px;
    height: 148px;
  }

  .avatar-uploader-icon {
    font-size: 28px;
    color: #8c939d;
    width: 148px;
    height: 148px;
    line-height: 148px;
    text-align: center;
  }

  .avatar {
    width: 148px;
    height: 148px;
    display: block;
  }
</style>
