<template>
  <div class="nf-list-page">
    <div class="nf-page-hero">
      <span class="nf-page-hero__badge">账号安全</span>
      <h2 class="nf-page-hero__title">修改密码</h2>
      <p class="nf-page-hero__desc">修改当前登录账号密码，需验证原密码后设置新密码并确认一致</p>
    </div>
    <div class="nf-filter-card">
      <div class="nf-filter-card__head">安全提示</div>
      <div class="nf-filter-card__body">
        <p class="nf-filter-tip">请妥善保管密码，建议使用字母与数字组合；新密码与确认密码须一致，修改成功后请使用新密码重新登录。</p>
      </div>
    </div>
    <el-tabs v-model="activeTab" class="nf-list-tabs">
      <el-tab-pane label="密码设置" name="form">
        <div class="nf-table-card nf-form-card">
          <div class="nf-form-row">
            <span class="nf-form-label">原密码：</span>
            <el-input v-model="password" class="nf-form-input" type="password" placeholder="请输入原密码"></el-input>
          </div>
          <div class="nf-form-row">
            <span class="nf-form-label">新密码：</span>
            <el-input v-model="newPassword" class="nf-form-input" type="password" placeholder="请输入新密码"></el-input>
          </div>
          <div class="nf-form-row">
            <span class="nf-form-label">确认密码：</span>
            <el-input v-model="qurrenPassword" class="nf-form-input" type="password" placeholder="请输入确认密码"></el-input>
          </div>
          <div class="nf-form-footer">
            <el-button type="primary" @click="releasNoticeTo()" :disabled="!isAuth('updatePasswordRm:update')">确 定</el-button>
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
        activeTab: 'form',
        password: '',
        newPassword: '',
        qurrenPassword: '',
      }
    },
    methods: {

      //添加会员配置
      releasNoticeTo() {

        if (this.password == '') {
          this.$notify({
            title: '提示',
            duration: 1800,
            message: '请输入原密码',
            type: 'warning'
          });
          return
        }

        if (this.newPassword == '') {
          this.$notify({
            title: '提示',
            duration: 1800,
            message: '请输入新密码',
            type: 'warning'
          });
          return
        }
        if (this.qurrenPassword == '') {
          this.$notify({
            title: '提示',
            duration: 1800,
            message: '请输入确认密码',
            type: 'warning'
          });
          return
        } else {
          if (this.newPassword != this.qurrenPassword) {
            this.$notify({
              title: '提示',
              duration: 1800,
              message: '新密码与确认密码不一致，请重新输入',
              type: 'warning'
            });
            return
          }
        }

        this.$http({
          url: this.$http.adornUrl('sys/user/password'),
          method: 'post',
          data: this.$http.adornData({
            'password': this.password,
            'newPassword': this.newPassword
          })
        }).then(({
          data
        }) => {
          if (data.code == 0) {
            var that = this
            that.$message({
              message: '操作成功',
              type: 'success',
              duration: 1500,
              onClose: () => {
                that.password = ''
                that.newPassword = ''
                that.qurrenPassword = ''
              }
            })
          } else {
            this.$message({
              message: data.msg,
              type: 'warning',
              duration: 1500,
              onClose: () => {
              }
            })
          }

        })
      },

    },
    mounted() {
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

  .nf-filter-tip {
    margin: 0;
    font-size: 13px;
    color: #606266;
    line-height: 1.6;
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

  .nf-form-card {
    padding: 16px;
  }

  .nf-form-row {
    display: flex;
    align-items: center;
    margin-bottom: 12px;
  }

  .nf-form-label {
    flex-shrink: 0;
    width: 200px;
    padding-right: 12px;
    font-size: 14px;
    color: #303133;
    text-align: right;
    line-height: 32px;
  }

  .nf-form-input {
    width: 45%;
    max-width: 480px;
  }

  .nf-form-footer {
    margin-top: 24px;
    padding-top: 16px;
    padding-left: 212px;
    border-top: 1px solid #E8EAED;
  }
</style>
