<template>
  <div class="nf-list-page">
    <div class="nf-page-hero">
      <span class="nf-page-hero__badge">话题论坛</span>
      <h2 class="nf-page-hero__title">话题论坛</h2>
      <p class="nf-page-hero__desc">管理平台话题内容，支持按推荐与状态筛选，新增修改删除及动态列表跳转</p>
    </div>
    <div class="nf-filter-card">
      <div class="nf-filter-card__head">筛选条件</div>
      <div class="nf-filter-card__body">
        <div class="nf-filter-row">
          <div class="nf-filter-item">
            <span class="nf-filter-item__label">是否推荐：</span>
            <el-select v-model="isChoicenesType" class="nf-filter-select" @change="selectTrigger(isChoicenesType)">
              <el-option v-for="item in isChoicenesTypeNum" :key="item.value" :label="item.label" :value="item.value">
              </el-option>
            </el-select>
          </div>
          <div class="nf-filter-item">
            <span class="nf-filter-item__label">状态：</span>
            <el-select v-model="type" class="nf-filter-select" @change="selectTrigger(type)">
              <el-option v-for="item in typeNum" :key="item.value" :label="item.label" :value="item.value">
              </el-option>
            </el-select>
          </div>
          <div class="nf-filter-item nf-filter-item--actions">
            <el-button icon="document" size="mini" type="primary" @click="select">查询</el-button>
            <el-button icon="document" size="mini" type="primary" @click="cleans">重置</el-button>
            <el-button :disabled="!isAuth('materialLink:add')" icon="document" size="mini" type="primary"
              @click="advertNotice">添加话题</el-button>
          </div>
        </div>
      </div>
    </div>
    <el-tabs v-model="activeName" class="nf-list-tabs">
      <el-tab-pane label="话题列表" name="first">
        <div class="nf-table-card">
          <el-table v-loading="tableDataLoading" :data="guangaoData.content">
            <el-table-column fixed prop="gambitId" label="编号" width="80"></el-table-column>
            <el-table-column prop="title" label="标题名称">
            </el-table-column>
            <el-table-column prop="titleImg" label="标题图片" width="100">
              <template slot-scope="scope">
                <img :src="scope.row.titleImg" alt="" width="80" height="80">
              </template>
            </el-table-column>
            <el-table-column prop="content" label="内容">
            </el-table-column>
            <el-table-column prop="imgUrl" label="内容图片" width="100">
              <template slot-scope="scope">
                <img :src="scope.row.contentImg" alt="" width="80" height="80">
              </template>
            </el-table-column>
            <el-table-column prop="imgUrl" label="是否推荐" width="150" align="center">
              <template slot-scope="scope">
                <el-switch v-model="scope.row.isChoiceness" @change="change(scope.row.isChoiceness, scope.row.gambitId)"
                  :active-value="openValue" :inactive-value="closeValue">
                </el-switch>
              </template>
            </el-table-column>
            <el-table-column prop="imgUrl" label="状态" width="150" align="center">
              <template slot-scope="scope">
                <el-switch v-model="scope.row.status" @change="change1(scope.row.status, scope.row.gambitId)"
                  :active-value="openValue1" :inactive-value="closeValue1">
                </el-switch>
              </template>
            </el-table-column>
            <el-table-column prop="counts" label="谈论次数"></el-table-column>
            <el-table-column prop="createTime" label="创建时间" width="180"></el-table-column>
            <el-table-column label="操作" width="150">
              <template slot-scope="scope">
                <el-button size="mini" type="primary" @click="talkAbout(scope.row)">动态列表</el-button>
                <el-button size="mini" type="primary" :disabled="!isAuth('materialLink:update')"
                  @click="advertUpdates(scope.row)">修改</el-button>
                <el-button size="mini" type="danger" :disabled="!isAuth('materialLink:delete')"
                  @click="advertdeletes(scope.row)">删除</el-button>
              </template>
            </el-table-column>
          </el-table>
          <div class="nf-table-card__pagination">
            <el-pagination @size-change="handleSizeChange" @current-change="handleCurrentChange"
              :page-sizes="[5, 10, 15, 20]" :page-size="size" :current-page="page"
              layout="total,sizes, prev, pager, next,jumper" :total="guangaoData.totalElements">
            </el-pagination>
          </div>
        </div>
      </el-tab-pane>
    </el-tabs>
    <!-- 添加话题 -->
    <el-dialog title="添加话题" :visible.sync="dialogFormVisible" center>
      <div style="margin-bottom: 10px;">
        <span style="width: 200px;display: inline-block;text-align: right;">标题：</span>
        <el-input style="width:50%;" v-model="title" placeholder="请输入标题" type="text"></el-input>
      </div>
      <div style="margin-bottom: 10px;display: flex;">
        <span style="width: 200px;display: inline-block;text-align: right;">话题图片：</span>
        <div style=" width:148px;height:148px;border: 1px dashed #c0ccda;border-radius: 6px;text-align: center;line-height: 148px;">
          <el-upload class="avatar-uploader" v-model="titleImg" :action="$http.adornUrl('alioss/upload')"
            :show-file-list="false" :on-success="handleAvatarSuccess">
            <img v-if="titleImg" :src="titleImg" class="avatar" style="border-radius: 6px;width:148px;height: 148px;" />
            <i v-else class="el-icon-plus avatar-uploader-icon"></i>
          </el-upload>
        </div>
      </div>
      <div style="margin-bottom: 10px;">
        <span style="width: 200px;display: inline-block;text-align: right;">内容：</span>
        <el-input style="width:50%;" v-model="content" placeholder="请输入标题" type="text"></el-input>
      </div>
      <div style="margin-bottom: 10px;display: flex;">
        <span style="width: 200px;display: inline-block;text-align: right;">内容图片：</span>
        <div style=" width:148px;height:148px;border: 1px dashed #c0ccda;border-radius: 6px;text-align: center;line-height: 148px;">
          <el-upload class="avatar-uploader" v-model="contentImg" :action="$http.adornUrl('alioss/upload')"
            :show-file-list="false" :on-success="handleAvatarSuccess1">
            <img v-if="contentImg" :src="contentImg" class="avatar" style="border-radius: 6px;width:148px;height: 148px;" />
            <i v-else class="el-icon-plus avatar-uploader-icon"></i>
          </el-upload>
        </div>
      </div>
      <div style="margin-bottom: 10px;">
        <span style="width: 200px;display: inline-block;text-align: right;">是否推荐：</span>
        <el-radio-group v-model="isChoiceness">
          <el-radio :label="1">推荐</el-radio>
          <el-radio :label="2">普通</el-radio>
        </el-radio-group>
      </div>
      <div slot="footer" class="dialog-footer">
        <el-button @click="dialogFormVisible = false">取 消</el-button>
        <el-button type="primary" @click="advertNoticeTo()">确 定</el-button>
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
        size: 10,
        title: '',
        titleImg: '',
        isChoiceness: '',
        status: '',
        content: '',
        contentImg: '',
        gambitId: '',
        createTime: '',
        isChoicenesType: 0,
        isChoicenesTypeNum: [{
            value: 0,
            label: '全部'
          },
          {
            value: 1,
            label: '精选'
          },
          {
            value: 2,
            label: '普通'
          },
        ],
        type: 0,
        typeNum: [{
            value: 0,
            label: '全部'
          },
          {
            value: 1,
            label: '正常'
          },
          {
            value: 2,
            label: '下架'
          },
        ],
        openValue: 1,
        closeValue: 2,
        openValue1: 1,
        closeValue1: 2,
        tableDataLoading: false,
        dialogFormVisible1: false,
        dialogFormVisible: false,
        guangaoData: {},
      }
    },
    methods: {
      handleAvatarSuccess(file) {
        this.titleImg = file.data
      },
      handleAvatarSuccess1(file) {
        this.contentImg = file.data
      },
      handleSizeChange(val) {
        this.size = val
        this.guangaoSelect()
      },
      handleCurrentChange(val) {
        this.page = val
        this.guangaoSelect()
      },
      select() {
        this.page = 1
        this.guangaoSelect()
      },
      cleans() {
        this.isChoicenesType = 0
        this.type = 0
        this.page = 1
        this.guangaoSelect()
      },
      refresh() {
        this.choicenSelect()
        this.handpick()
      },
      advertNotice() {
        this.content = ''
        this.contentImg = ''
        this.gambitId = ''
        this.isChoiceness = 0
        this.status = ''
        this.title = ''
        this.titleImg = ''
        this.createTime = ''
        this.dialogFormVisible = true
      },
      advertNoticeTo() {
        if (this.title == '') {
          this.$notify({
            title: '提示',
            duration: 1800,
            message: '请输入标题',
            type: 'warning'
          })
          return
        }
        if (this.titleImg == '') {
          this.$notify({
            title: '提示',
            duration: 1800,
            message: '请上传标题图片',
            type: 'warning'
          })
          return
        }
        if (this.content == '') {
          this.$notify({
            title: '提示',
            duration: 1800,
            message: '请输入内容',
            type: 'warning'
          })
          return
        }
        if (this.contentImg == '') {
          this.$notify({
            title: '提示',
            duration: 1800,
            message: '请上传内容图片',
            type: 'warning'
          })
          return
        }
        if (this.isChoiceness == '') {
          this.$notify({
            title: '提示',
            duration: 1800,
            message: '请选择是否推荐',
            type: 'warning'
          })
          return
        }
        this.$http({
          url: this.$http.adornUrl(`gambit/saveGambit`),
          method: 'post',
          data: this.$http.adornData({
            'content': this.content,
            'contentImg': this.contentImg,
            'gambitId': this.gambitId,
            'isChoiceness': this.isChoiceness,
            'status': this.status,
            'title': this.title,
            'titleImg': this.titleImg,
            'createTime': this.createTime
          })
        }).then(({
          data
        }) => {
          this.dialogFormVisible = false
          this.$message({
            message: '操作成功',
            type: 'success',
            duration: 1500,
            onClose: () => {
              this.title = ''
              this.titleImg = ''
              this.guangaoSelect()
            }
          })
        })
      },
      talkAbout(row) {
        this.$router.push({
          path: '/dynamic',
          query: {
            gambitId: row.gambitId
          }
        })
      },
      advertUpdates(rows) {
        this.content = rows.content
        this.contentImg = rows.contentImg
        this.gambitId = rows.gambitId
        this.isChoiceness = rows.isChoiceness
        this.status = rows.status
        this.title = rows.title
        this.titleImg = rows.titleImg
        this.createTime = rows.createTime
        this.dialogFormVisible = true
      },
      advertdeletes(row) {
        this.$confirm(`确定删除此条信息?`, '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        }).then(() => {
          this.$http({
            url: this.$http.adornUrl(`gambit/deleteGambitById`),
            method: 'post',
            params: this.$http.adornParams({
              'gambitId': row.gambitId
            })
          }).then(({
            data
          }) => {
            this.$message({
              message: '删除成功',
              type: 'success',
              duration: 1500,
              onClose: () => {
                this.guangaoSelect()
              }
            })
          })
        })
      },
      guangaoSelect() {
        let page = this.page - 1
        this.tableDataLoading = true
        this.$http({
          url: this.$http.adornUrl('gambit/selectGambitPage'),
          method: 'get',
          params: this.$http.adornParams({
            'page': this.page - 1,
            'size': this.size,
            'isChoiceness': this.isChoicenesType,
            'status': this.type
          })
        }).then(({
          data
        }) => {
          this.tableDataLoading = false
          let returnData = data.data
          this.guangaoData = returnData
        })
      },
      selectTrigger(type) {
        this.guangaoSelect()
      },
      change(val, id) {
        this.$http({
          url: this.$http.adornUrl(`gambit/updateGambitIsChoiceness`),
          method: 'post',
          params: this.$http.adornParams({
            'gambitId': id
          })
        }).then(({
          data
        }) => {
          this.$message({
            message: '操作成功',
            type: 'success',
            duration: 1500,
            onClose: () => {
              this.guangaoSelect()
            }
          })
        })
      },
      change1(val, id) {
        this.$http({
          url: this.$http.adornUrl(`gambit/updateGambitStatus`),
          method: 'post',
          params: this.$http.adornParams({
            'gambitId': id
          })
        }).then(({
          data
        }) => {
          this.$message({
            message: '操作成功',
            type: 'success',
            duration: 1500,
            onClose: () => {
              this.guangaoSelect()
            }
          })
        })
      },
    },
    mounted() {
      this.guangaoSelect()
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

  .nf-filter-select {
    width: 150px;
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
