<template>
  <div class="site-wrapper site-page--login login-page">
    <div class="login-bg">
      <div class="login-bg__circle login-bg__circle--1"></div>
      <div class="login-bg__circle login-bg__circle--2"></div>
      <div class="login-bg__circle login-bg__circle--3"></div>
    </div>
    <div class="login-layout">
      <div class="login-brand">
        <span class="login-brand__badge">管理端</span>
        <h1 class="login-brand__title">{{ entryName }}</h1>
        <p class="login-brand__desc">村里租房 · 安全高效的后台管理系统，数据一目了然，助力运营决策。</p>
        <ul class="login-brand__features">
          <li><i class="el-icon-check"></i><span>房源与订单统一管理</span></li>
          <li><i class="el-icon-check"></i><span>权限清晰、操作可追溯</span></li>
          <li><i class="el-icon-check"></i><span>安全可靠的权限与审核机制</span></li>
        </ul>
        <div class="login-brand__line"></div>
      </div>
      <div class="login-main">
        <div class="login-card">
          <div class="login-card__bar"></div>
          <h3 class="login-card__title">欢迎登录</h3>
          <p class="login-card__sub">请输入您的账号信息</p>
          <el-form :model="dataForm" :rules="dataRule" ref="dataForm" @keyup.enter.native="dataFormSubmit()" status-icon class="login-form" label-position="top">
            <el-form-item prop="userName" label="账号">
              <el-input v-model="dataForm.userName" placeholder="请输入账号"></el-input>
            </el-form-item>
            <el-form-item prop="password" label="密码">
              <el-input v-model="dataForm.password" type="password" placeholder="请输入密码" show-password></el-input>
            </el-form-item>
            <el-form-item prop="captcha" label="验证码">
              <div class="login-captcha-row">
                <el-input v-model="dataForm.captcha" placeholder="请输入验证码"></el-input>
                <img class="login-captcha-img" :src="captchaPath" @click="getCaptcha()" alt="验证码">
              </div>
            </el-form-item>
            <el-form-item>
              <el-button class="login-btn nf-login-submit" type="primary" @click="dataFormSubmit()">登 录</el-button>
            </el-form-item>
          </el-form>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
  import { getUUID } from '@/utils'
  import { entryName } from '@/utils/httpRequest'
  export default {
    data () {
      return {
        dataForm: {
          userName: '',
          password: '',
          uuid: '',
          captcha: '',
          entryName: '',
        },
        dataRule: {
          userName: [
            { required: true, message: '帐号不能为空', trigger: 'blur' }
          ],
          password: [
            { required: true, message: '密码不能为空', trigger: 'blur' }
          ],
          captcha: [
            { required: true, message: '验证码不能为空', trigger: 'blur' }
          ]
        },
        captchaPath: '',
        show: false,
      }
    },
    created () {
      this.entryName = entryName
      this.getCaptcha()
    },
    methods: {
      dataFormSubmit () {
        this.$refs['dataForm'].validate((valid) => {
          if (valid) {
            this.$http({
              url: this.$http.adornUrl('sys/login'),
              method: 'post',
              data: this.$http.adornData({
                'username': this.dataForm.userName,
                'password': this.dataForm.password,
                'uuid': this.dataForm.uuid,
                'captcha': this.dataForm.captcha
              })
            }).then(({data}) => {
              if (data && data.code === 0) {
                this.$cookie.set('token', data.token)
                this.getRouter()
              } else {
                this.getCaptcha()
                this.$message.error(data.msg)
              }
            })
          }
        })
      },
      getCaptcha () {
        this.dataForm.uuid = getUUID()
        this.captchaPath = this.$http.adornUrl(`/captcha.jpg?uuid=${this.dataForm.uuid}`)
      },
      getRouter () {
        this.$http({
          url: this.$http.adornUrl(`sys/menu/nav`),
          method: 'get',
          params: this.$http.adornData()
        }).then(({ data }) => {
          if (data && data.code === 0) {
            sessionStorage.setItem('menuList', JSON.stringify(data.menuList || '[]'))
            sessionStorage.setItem('permissions', JSON.stringify(data.permissions || '[]'))
            this.$router.replace({ name: 'home' })
          } else {
            sessionStorage.setItem('menuList', '[]')
            sessionStorage.setItem('permissions', '[]')
          }
        })
      },
    }
  }
</script>

<style lang="scss">
  .site-wrapper.site-page--login {
    position: fixed;
    inset: 0;
    overflow: auto;
    background: linear-gradient(160deg, #f3fffc 0%, #f4f6fa 45%, #eefaf7 100%);
  }

  .login-bg {
    position: absolute;
    inset: 0;
    pointer-events: none;
    overflow: hidden;
  }
  .login-bg__circle {
    position: absolute;
    border-radius: 50%;
    background: rgba(209, 255, 247, 0.7);
  }
  .login-bg__circle--1 {
    width: 520px;
    height: 520px;
    top: -160px;
    left: -120px;
  }
  .login-bg__circle--2 {
    width: 420px;
    height: 420px;
    bottom: -140px;
    right: -80px;
    background: rgba(158, 255, 238, 0.55);
  }
  .login-bg__circle--3 {
    width: 220px;
    height: 220px;
    top: 42%;
    left: 38%;
    background: rgba(209, 255, 247, 0.5);
  }

  .login-layout {
    position: relative;
    z-index: 1;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 80px;
    min-height: 100vh;
    padding: 48px 56px;
    box-sizing: border-box;
  }

  .login-brand {
    flex: 0 1 420px;
    max-width: 420px;
  }

  .login-brand__badge {
    display: inline-block;
    padding: 4px 12px;
    margin-bottom: 20px;
    font-size: 12px;
    font-weight: 500;
    color: var(--nf-text-primary, #1a2433);
    background: var(--nf-brand, #d1fff7);
    border-radius: 4px;
    letter-spacing: 0.5px;
  }

  .login-brand__title {
    margin: 0 0 14px;
    font-size: 30px;
    font-weight: 700;
    line-height: 1.35;
    color: var(--nf-text-primary, #1a2433);
  }

  .login-brand__desc {
    margin: 0 0 28px;
    font-size: 14px;
    line-height: 1.7;
    color: var(--nf-text-secondary, #909399);
  }

  .login-brand__features {
    list-style: none;
    margin: 0 0 28px;
    padding: 0;
  }

  .login-brand__features li {
    display: flex;
    align-items: center;
    gap: 10px;
    margin-bottom: 14px;
    font-size: 14px;
    color: var(--nf-text-regular, #303133);
    line-height: 1.4;
  }

  .login-brand__features li i {
    flex-shrink: 0;
    width: 20px;
    height: 20px;
    border-radius: 50%;
    background: var(--nf-brand-deep, #9effee);
    color: var(--nf-text-primary, #1a2433);
    font-size: 12px;
    font-weight: 700;
    display: inline-flex;
    align-items: center;
    justify-content: center;
  }

  .login-brand__line {
    width: 64px;
    height: 4px;
    background: linear-gradient(90deg, var(--nf-brand-deep, #9effee), var(--nf-brand, #d1fff7));
    border-radius: 2px;
  }

  .login-main {
    flex: 0 0 auto;
  }

  .login-card {
    position: relative;
    width: 400px;
    padding: 36px 36px 28px;
    background: #fff;
    border-radius: 10px;
    box-shadow: 0 8px 28px rgba(26, 36, 51, 0.08);
    overflow: hidden;
  }

  .login-card__bar {
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    height: 5px;
    background: linear-gradient(90deg, var(--nf-brand-deep, #9effee), var(--nf-brand, #d1fff7));
  }

  .login-card__title {
    margin: 0 0 8px;
    font-size: 24px;
    font-weight: 700;
    color: var(--nf-text-primary, #1a2433);
  }

  .login-card__sub {
    margin: 0 0 24px;
    font-size: 13px;
    color: var(--nf-text-secondary, #909399);
  }

  .login-form .el-form-item {
    margin-bottom: 18px;
  }

  .login-form .el-form-item__label {
    padding: 0 0 6px;
    line-height: 1.4;
    color: #606266;
    font-weight: 500;
  }

  .login-form .el-input__inner {
    height: 42px;
    border-radius: 6px;
    border-color: #dcdfe6;
    color: #303133;
  }

  .login-form .el-input__inner:focus {
    border-color: var(--nf-text-primary);
    box-shadow: 0 0 0 3px rgba(209, 255, 247, 0.55);
  }

  .login-captcha-row {
    display: flex;
    gap: 12px;
    align-items: stretch;
  }

  .login-captcha-row .el-input {
    flex: 1;
  }

  .login-captcha-img {
    width: 120px;
    height: 42px;
    object-fit: cover;
    cursor: pointer;
    border-radius: 6px;
    border: 1px solid #dcdfe6;
    flex-shrink: 0;
  }

  .login-btn.el-button--primary {
    width: 100%;
    height: 44px;
    margin-top: 6px;
    font-size: 15px;
    font-weight: 600;
    letter-spacing: 4px;
    border-radius: 8px;
    background-color: var(--nf-brand, #d1fff7) !important;
    border: 1px solid var(--nf-brand-deep, #9effee) !important;
    color: #1a2433 !important;
    box-shadow: 0 6px 16px rgba(158, 255, 238, 0.45);
  }
  .login-btn.el-button--primary:hover,
  .login-btn.el-button--primary:focus {
    background-color: var(--nf-brand-deep, #9effee) !important;
    border-color: var(--nf-brand-deep, #9effee) !important;
    color: #1a2433 !important;
  }
  .login-btn.el-button--primary span {
    color: #1a2433 !important;
  }

  @media (max-width: 900px) {
    .site-wrapper.site-page--login {
      min-width: 0;
    }
    .login-layout {
      flex-direction: column;
      gap: 32px;
      padding: 32px 20px;
      align-items: stretch;
    }
    .login-brand {
      max-width: none;
      text-align: center;
    }
    .login-brand__features {
      display: inline-block;
      text-align: left;
    }
    .login-brand__line {
      margin: 0 auto;
    }
    .login-main {
      display: flex;
      justify-content: center;
    }
    .login-card {
      width: 100%;
      max-width: 400px;
      padding: 28px 22px 22px;
    }
    .login-brand__title {
      font-size: 24px;
    }
    /* 避免 iOS 输入框聚焦时页面自动放大 */
    .login-form .el-input__inner {
      font-size: 16px;
    }
  }
</style>