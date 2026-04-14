<template>
  <view class="page-container">
    <view class="header">
      <text class="header-title">肃宁义警</text>
    </view>

    <!-- Banner -->
    <view class="community-banner">
      <view class="banner-bg"></view>
      <view class="banner-content">
        <view class="banner-logo">
          <image
            src="https://api.dicebear.com/7.x/shapes/svg?seed=police"
            mode="aspectFit"
            class="logo-img"
          />
        </view>
        <text class="banner-title">肃宁义警</text>
      </view>
    </view>

    <!-- Town List -->
    <view class="town-list">
      <view
        v-for="(town, index) in towns"
        :key="index"
        class="town-card"
        @click="goToDetail(town.name)"
      >
        <view class="town-avatar">
          <image
            src="https://api.dicebear.com/7.x/shapes/svg?seed=police"
            mode="aspectFit"
            class="town-avatar-img"
          />
        </view>
        <view class="town-info">
          <text class="town-name">{{ town.name }}</text>
          <text class="town-leader">包联所长: {{ town.leader }}</text>
        </view>
        <text class="town-arrow">›</text>
      </view>
    </view>

    <view class="tabbar-placeholder"></view>
    <CustomTabbar />
  </view>
</template>

<script setup>
const towns = [
  { name: '城关镇', leader: '边新盼' },
  { name: '尚村镇', leader: '刘友征' },
  { name: '河北留善寺镇', leader: '王永超' },
  { name: '窝北镇', leader: '王红松' },
  { name: '付佐镇', leader: '王超' },
]

const goToDetail = (name) => {
  uni.navigateTo({
    url: `/pages/community-detail/index?name=${encodeURIComponent(name)}`,
  })
}
</script>

<style scoped lang="scss">
.page-container {
  min-height: 100vh;
  background-color: #f5f5f5;
}

.header {
  background-color: #ffffff;
  padding: 24rpx 32rpx;
  display: flex;
  justify-content: center;
  align-items: center;
  border-bottom: 1rpx solid #f3f4f6;
  padding-top: calc(var(--status-bar-height, 44px) + 10rpx);
}

.header-title {
  font-size: 36rpx;
  font-weight: 500;
}

.community-banner {
  background-color: #3b82f6;
  padding: 64rpx 0;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  position: relative;
  overflow: hidden;
}

.banner-bg {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: radial-gradient(circle at center, rgba(255, 255, 255, 0.2), transparent);
}

.banner-content {
  display: flex;
  flex-direction: column;
  align-items: center;
  position: relative;
  z-index: 1;
}

.banner-logo {
  width: 160rpx;
  height: 160rpx;
  background-color: #ffffff;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-bottom: 24rpx;
  box-shadow: 0 8rpx 32rpx rgba(0, 0, 0, 0.1);
}

.logo-img {
  width: 96rpx;
  height: 96rpx;
}

.banner-title {
  color: #ffffff;
  font-size: 40rpx;
  font-weight: 500;
  letter-spacing: 4rpx;
}

.town-list {
  padding: 16rpx 24rpx;
}

.town-card {
  background-color: #ffffff;
  border-radius: 16rpx;
  padding: 32rpx;
  display: flex;
  align-items: center;
  margin-bottom: 16rpx;
  box-shadow: 0 2rpx 8rpx rgba(0, 0, 0, 0.04);
}

.town-avatar {
  width: 96rpx;
  height: 96rpx;
  background-color: #eff6ff;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-right: 32rpx;
  flex-shrink: 0;
}

.town-avatar-img {
  width: 64rpx;
  height: 64rpx;
}

.town-info {
  flex: 1;
  display: flex;
  flex-direction: column;
}

.town-name {
  color: #3b82f6;
  font-weight: 500;
  font-size: 34rpx;
  margin-bottom: 8rpx;
}

.town-leader {
  color: #6b7280;
  font-size: 28rpx;
}

.town-arrow {
  color: #bfdbfe;
  font-size: 40rpx;
}

.tabbar-placeholder {
  height: 130rpx;
}
</style>
