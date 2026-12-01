<template>
  <div
    class="site-wrapper site-wrapper--nf nf-main-shell"
    :class="{ 'site-sidebar--fold': sidebarFold }"
    v-loading.fullscreen.lock="loading"
    element-loading-text="拼命加载中">
    <template v-if="!loading">
      <main-navbar />
      <main-sidebar />
      <div class="site-content__wrapper nf-main-shell__content" :style="{ 'min-height': documentClientHeight + 'px' }">
        <main-content v-if="!$store.state.common.contentIsNeedRefresh" />
      </div>
    </template>
  </div>
</template>

<script>
  import MainNavbar from './main-navbar'
  import MainSidebar from './main-sidebar'
  import MainContent from './main-content'
  export default {
    provide () {
      return {
        // 刷新
        refresh () {
          this.$store.commit('common/updateContentIsNeedRefresh', true)
          this.$nextTick(() => {
            this.$store.commit('common/updateContentIsNeedRefresh', false)
          })
        }
      }
    },
    data () {
      return {
        loading: true
      }
    },
    components: {
      MainNavbar,
      MainSidebar,
      MainContent
    },
    computed: {
      documentClientHeight: {
        get () { return this.$store.state.common.documentClientHeight },
        set (val) { this.$store.commit('common/updateDocumentClientHeight', val) }
      },
      sidebarFold: {
        get () { return this.$store.state.common.sidebarFold }
      },
      userId: {
        get () { return this.$store.state.user.id },
        set (val) { this.$store.commit('user/updateId', val) }
      },
      userName: {
        get () { return this.$store.state.user.name },
        set (val) { this.$store.commit('user/updateName', val) }
      }
    },
    created () {
      this.getUserInfo()
    },
    mounted () {
      this.resetDocumentClientHeight()
    },
    methods: {
      // 重置窗口可视高度
      resetDocumentClientHeight () {
        this.documentClientHeight = document.documentElement['clientHeight']
        window.onresize = () => {
          this.documentClientHeight = document.documentElement['clientHeight']
        }
      },
      // 获取当前管理员信息
      getUserInfo () {
        this.$http({
          url: this.$http.adornUrl('/sys/user/info'),
          method: 'get',
          params: this.$http.adornParams()
        }).then(({data}) => {
          if (data && data.code === 0) {
            this.loading = false
            this.userId = data.user.userId
            this.userName = data.user.username
          }
        })
      }
    }
  }
</script>

<style lang="scss" scoped>
.site-wrapper.site-wrapper--nf.nf-main-shell {
  position: relative;
  min-height: 100vh;
  background: var(--nf-page-bg, #f4f6fa);
  overflow-x: hidden;
}

.site-wrapper--nf.nf-main-shell .nf-main-shell__content {
  background: var(--nf-page-bg, #f4f6fa);
  transition: margin-left 0.3s;
}

.site-wrapper--nf.nf-main-shell ::v-deep .site-content {
  padding: var(--nf-space-md, 16px);
}

.site-wrapper--nf.nf-main-shell ::v-deep .site-content > .el-card {
  border: 1px solid var(--nf-border, #e8eaed);
  border-radius: var(--nf-radius-md, 8px);
  box-shadow: var(--nf-shadow-card, 0 1px 4px rgba(0, 0, 0, 0.06));
  background: var(--nf-card-bg, #ffffff);
}

.site-wrapper--nf.nf-main-shell ::v-deep .site-content > .el-card > .el-card__body {
  padding: var(--nf-space-md, 16px);
}

.site-wrapper--nf.nf-main-shell ::v-deep .site-content--tabs {
  padding-top: var(--nf-navbar-height, 56px);
}

.site-wrapper--nf.nf-main-shell ::v-deep .site-content--tabs > .el-tabs > .el-tabs__header {
  margin-bottom: 0;
  border-bottom: 1px solid var(--nf-border, #e8eaed);
  box-shadow: var(--nf-shadow-navbar, 0 1px 0 rgba(0, 0, 0, 0.06));
  background: var(--nf-card-bg, #ffffff);
}

.site-wrapper--nf.nf-main-shell ::v-deep .site-content--tabs > .el-tabs > .el-tabs__content {
  padding: var(--nf-space-md, 16px);
}

.site-wrapper--nf.nf-main-shell ::v-deep .site-content--tabs > .el-tabs > .el-tabs__content > .site-tabs__tools {
  background: var(--nf-card-bg, #ffffff);
  border-left: 1px solid var(--nf-border, #e8eaed);
}

.site-wrapper--nf.nf-main-shell ::v-deep .el-loading-mask {
  background-color: rgba(244, 246, 250, 0.85);
}

.site-wrapper--nf.nf-main-shell ::v-deep .el-loading-spinner .path {
  stroke: var(--nf-brand-deep, #9effee);
}

.site-wrapper--nf.nf-main-shell ::v-deep .el-loading-text {
  color: var(--nf-text-regular, #303133);
  font-size: 14px;
}
</style>
