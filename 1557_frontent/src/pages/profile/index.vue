<template>
  <view class="page-container">
    <view class="header">
      <text class="header-title">个人中心</text>
    </view>

    <!-- 义警证卡片 -->
    <view class="card-wrapper">
      <view class="id-card">
        <view class="card-circle-top"></view>
        <view class="card-circle-bottom"></view>

        <view class="card-header">
          <view class="card-logo">
            <image
              src="https://api.dicebear.com/7.x/shapes/svg?seed=police"
              mode="aspectFit"
              class="card-logo-img"
            />
          </view>
          <text class="card-badge-text">义警证</text>
        </view>

        <view class="card-body">
          <view class="card-info">
            <text class="card-info-text">姓名: 未知</text>
            <text class="card-info-text">编号: 未知</text>
            <text class="card-info-text">积分: 未知</text>
          </view>
          <view class="card-avatar">
            <image
              src="https://api.dicebear.com/7.x/avataaars/svg?seed=Felix"
              mode="aspectFill"
              class="card-avatar-img"
            />
          </view>
        </view>
      </view>
    </view>

    <!-- 菜单列表 -->
    <view class="menu-list">
      <view class="menu-item" @click="goTo('/pages/registration/index')">
        <text class="menu-icon text-blue">📋</text>
        <text class="menu-label">实名登记</text>
        <text class="menu-arrow">›</text>
      </view>
      <view class="menu-item" @click="goTo('/pages/my-organizations/index')">
        <text class="menu-icon text-green">👥</text>
        <text class="menu-label">我的组织</text>
        <text class="menu-arrow">›</text>
      </view>
      <view class="menu-item menu-item-last" @click="goTo('/pages/my-activities/index')">
        <text class="menu-icon text-yellow">📝</text>
        <text class="menu-label">我的活动</text>
        <text class="menu-arrow">›</text>
      </view>
    </view>

    <view class="tabbar-placeholder"></view>
    <CustomTabbar />
  </view>
</template>

<script setup>
const goTo = (url) => {
  uni.navigateTo({ url })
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
  padding-top: calc(var(--status-bar-height, 44px) + 10rpx);
}

.header-title {
  font-size: 36rpx;
  font-weight: 500;
}

.card-wrapper {
  padding: 32rpx;
}

.id-card {
  background-color: #3b82f6;
  border-radius: 24rpx;
  padding: 40rpx;
  color: #ffffff;
  position: relative;
  overflow: hidden;
  box-shadow: 0 8rpx 24rpx rgba(59, 130, 246, 0.3);
}

.card-circle-top {
  position: absolute;
  top: -80rpx;
  right: -80rpx;
  width: 256rpx;
  height: 256rpx;
  background-color: rgba(255, 255, 255, 0.1);
  border-radius: 50%;
}

.card-circle-bottom {
  position: absolute;
  bottom: -80rpx;
  left: -80rpx;
  width: 192rpx;
  height: 192rpx;
  background-color: rgba(255, 255, 255, 0.1);
  border-radius: 50%;
}

.card-header {
  display: flex;
  align-items: center;
  margin-bottom: 48rpx;
  position: relative;
  z-index: 1;
}

.card-logo {
  width: 80rpx;
  height: 80rpx;
  background-color: #ffffff;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-right: 24rpx;
}

.card-logo-img {
  width: 48rpx;
  height: 48rpx;
}

.card-badge-text {
  font-size: 36rpx;
  font-weight: 500;
}

.card-body {
  display: flex;
  justify-content: space-between;
  align-items: flex-end;
  position: relative;
  z-index: 1;
}

.card-info {
  display: flex;
  flex-direction: column;
}

.card-info-text {
  font-size: 28rpx;
  margin-bottom: 16rpx;
}

.card-avatar {
  width: 128rpx;
  height: 128rpx;
  background-color: #e5e7eb;
  border-radius: 16rpx;
  overflow: hidden;
  border: 4rpx solid rgba(255, 255, 255, 0.2);
}

.card-avatar-img {
  width: 100%;
  height: 100%;
}

.menu-list {
  background-color: #ffffff;
  margin-top: 16rpx;
}

.menu-item {
  display: flex;
  align-items: center;
  padding: 32rpx;
  border-bottom: 1rpx solid #f3f4f6;
}

.menu-item-last {
  border-bottom: none;
}

.menu-icon {
  font-size: 40rpx;
  margin-right: 24rpx;
}

.text-blue { color: #3b82f6; }
.text-green { color: #22c55e; }
.text-yellow { color: #eab308; }

.menu-label {
  flex: 1;
  font-size: 30rpx;
  color: #1f2937;
}

.menu-arrow {
  color: #d1d5db;
  font-size: 40rpx;
}

.tabbar-placeholder {
  height: 130rpx;
}
</style>
