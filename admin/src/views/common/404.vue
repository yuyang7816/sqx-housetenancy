<template>
  <div class="site-wrapper site-page--not-found not-found-page">
    <div class="not-found-page__inner">
      <div class="not-found-card">
        <span class="not-found-card__badge">页面未找到</span>
        <h1 class="not-found-card__code">404</h1>
        <p class="not-found-card__desc">
          抱歉！您访问的页面<em>失联</em>啦 ...
        </p>
        <div class="not-found-card__accent"></div>
        <div class="not-found-card__actions">
          <el-button @click="$router.go(-1)">返回上一页</el-button>
          <el-button type="primary" class="not-found-btn-gohome" @click="$router.push({ name: 'home' })">
            进入首页
          </el-button>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
export default {
}
</script>

<style lang="scss">
.site-wrapper.site-page--not-found.not-found-page {
  position: absolute;
  top: 0;
  right: 0;
  bottom: 0;
  left: 0;
  overflow: hidden;
  background: var(--nf-page-bg, #f4f6fa);

  .not-found-page__inner {
    display: flex;
    align-items: center;
    justify-content: center;
    min-height: 100%;
    padding: 16px;
  }

  .not-found-card {
    position: relative;
    width: 100%;
    max-width: 480px;
    padding: 32px 28px 28px;
    text-align: center;
    background: var(--nf-card-bg, #fff);
    border: 1px solid var(--nf-border, #e8eaed);
    border-radius: 10px;
    box-shadow: 0 1px 4px rgba(0, 0, 0, 0.06);
    overflow: hidden;
  }

  .not-found-card__badge {
    display: inline-block;
    padding: 4px 12px;
    margin-bottom: 16px;
    font-size: 12px;
    font-weight: 500;
    line-height: 1.4;
    color: var(--nf-text-primary);
    background: var(--nf-brand-lite, #f9fffe);
    border: 1px solid var(--nf-brand, #d1fff7);
    border-radius: 6px;
  }

  .not-found-card__code {
    margin: 0 0 12px;
    font-size: 72px;
    font-weight: 600;
    line-height: 1;
    letter-spacing: -2px;
    color: var(--nf-text-primary, #1a2433);
  }

  .not-found-card__desc {
    margin: 0 0 20px;
    font-size: 16px;
    line-height: 1.6;
    color: var(--nf-text-regular, #303133);

    > em {
      font-style: normal;
      font-weight: 500;
      color: var(--nf-text-primary);
    }
  }

  .not-found-card__accent {
    width: 48px;
    height: 3px;
    margin: 0 auto 24px;
    background: var(--nf-brand, #d1fff7);
    border-radius: 2px;
  }

  .not-found-card__actions {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: center;
    gap: 12px;
  }

  .not-found-btn-gohome {
    margin-left: 0;
  }
}
</style>
