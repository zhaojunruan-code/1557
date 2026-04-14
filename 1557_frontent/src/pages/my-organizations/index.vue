<template>
  <view class="page-container">
    <view class="header">
      <text class="back-btn" @click="goBack">‹</text>
      <text class="header-title">我的组织</text>
      <view class="header-placeholder"></view>
    </view>

    <view class="list-wrapper">
      <view v-if="appStore.joinedOrgs.length === 0" class="empty-state">
        <text class="empty-text">暂未加入任何组织</text>
      </view>

      <view
        v-for="(org, index) in appStore.joinedOrgs"
        :key="index"
        class="org-card"
        @click="goToDetail(org)"
      >
        <view class="org-avatar">
          <image
            src="https://api.dicebear.com/7.x/shapes/svg?seed=police"
            mode="aspectFit"
            class="org-avatar-img"
          />
        </view>
        <view class="org-info">
          <text class="org-name">{{ org }}</text>
          <text class="org-status">已加入</text>
        </view>
        <text class="org-arrow">›</text>
      </view>
    </view>
  </view>
</template>

<script setup>
import { useAppStore } from '@/store/useAppStore'

const appStore = useAppStore()

const goToDetail = (name) => {
  uni.navigateTo({
    url: `/pages/community-detail/index?name=${encodeURIComponent(name)}`,
  })
}

const goBack = () => {
  uni.navigateBack()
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
  align-items: center;
  border-bottom: 1rpx solid #f3f4f6;
  position: sticky;
  top: 0;
  z-index: 10;
  padding-top: calc(var(--status-bar-height, 44px) + 10rpx);
}

.back-btn {
  font-size: 48rpx;
  color: #374151;
  width: 48rpx;
}

.header-title {
  flex: 1;
  text-align: center;
  font-size: 36rpx;
  font-weight: 500;
}

.header-placeholder {
  width: 48rpx;
}

.list-wrapper {
  padding: 24rpx;
}

.empty-state {
  padding: 80rpx 0;
  text-align: center;
}

.empty-text {
  color: #6b7280;
}

.org-card {
  background-color: #ffffff;
  border-radius: 16rpx;
  padding: 32rpx;
  display: flex;
  align-items: center;
  margin-bottom: 16rpx;
  box-shadow: 0 2rpx 8rpx rgba(0, 0, 0, 0.04);
}

.org-avatar {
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

.org-avatar-img {
  width: 64rpx;
  height: 64rpx;
}

.org-info {
  flex: 1;
  display: flex;
  flex-direction: column;
}

.org-name {
  color: #3b82f6;
  font-weight: 500;
  font-size: 34rpx;
  margin-bottom: 8rpx;
}

.org-status {
  color: #6b7280;
  font-size: 28rpx;
}

.org-arrow {
  color: #bfdbfe;
  font-size: 40rpx;
}
</style>
