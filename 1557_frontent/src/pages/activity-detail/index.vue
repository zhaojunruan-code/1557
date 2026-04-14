<template>
  <view class="page-container">
    <!-- Header -->
    <view class="header">
      <text class="back-btn" @click="goBack">‹</text>
      <text class="header-title">活动详情</text>
      <view class="header-placeholder"></view>
    </view>

    <scroll-view scroll-y class="scroll-content">
      <!-- Banner -->
      <view class="banner">
        <image
          src="https://picsum.photos/seed/activity1/800/400"
          mode="aspectFill"
          class="banner-img"
        />
      </view>

      <!-- Title Section -->
      <view class="detail-section">
        <view class="detail-title-wrap">
          <text class="detail-title">参加听证会</text>
        </view>

        <view class="contact-row">
          <view class="contact-btn">
            <text class="contact-icon">📞</text>
            <text class="contact-text">联系负责人</text>
          </view>
          <text class="status-tag">进行中</text>
        </view>

        <view class="detail-info">
          <view class="detail-row">
            <text class="detail-label">开始时间</text>
            <text class="detail-value">2026-04-01 09:00:00</text>
          </view>
          <view class="detail-row">
            <text class="detail-label">结束时间</text>
            <text class="detail-value">2026-04-01 11:00:00</text>
          </view>
          <view class="detail-row">
            <text class="detail-label">活动地点</text>
            <text class="detail-value">综治中心</text>
          </view>
          <view class="detail-row">
            <text class="detail-label">发起组织</text>
            <text class="detail-value">肃宁义警</text>
          </view>
        </view>

        <view class="participants-section">
          <view class="participant-row">
            <view class="avatar-group">
              <image
                src="https://api.dicebear.com/7.x/avataaars/svg?seed=1"
                class="mini-avatar"
                mode="aspectFill"
              />
            </view>
            <text class="participant-count">{{ isJoined ? '2' : '1' }}人参加</text>
          </view>
          <view class="participant-row">
            <view class="avatar-group">
              <image
                src="https://api.dicebear.com/7.x/avataaars/svg?seed=1"
                class="mini-avatar"
                mode="aspectFill"
              />
            </view>
            <text class="participant-count">1人签到</text>
          </view>
          <view class="participant-row">
            <view class="avatar-group">
              <image
                src="https://api.dicebear.com/7.x/avataaars/svg?seed=1"
                class="mini-avatar"
                mode="aspectFill"
              />
            </view>
            <text class="participant-count">1人签退</text>
          </view>
        </view>
      </view>

      <!-- 活动详情 -->
      <view class="desc-section">
        <text class="desc-title">活动详情</text>
        <text class="desc-content">参加听证会，协助维持秩序，提供必要的指引服务。</text>
      </view>

      <view style="height: 130rpx;"></view>
    </scroll-view>

    <!-- Bottom Action Bar -->
    <view class="bottom-bar">
      <text class="share-icon">📤</text>
      <view
        class="join-btn"
        :class="{ 'join-btn-disabled': isJoined }"
        @click="handleJoin"
      >
        <text class="join-btn-text">{{ isJoined ? '已报名' : '报名' }}</text>
      </view>
    </view>
  </view>
</template>

<script setup>
import { useAppStore } from '@/store/useAppStore'

const appStore = useAppStore()
const activityId = ref('1')

onLoad((options) => {
  if (options && options.id) {
    activityId.value = options.id
  }
})

const isJoined = computed(() => appStore.joinedActivities.includes(activityId.value))

const handleJoin = () => {
  if (isJoined.value) return
  appStore.joinActivity(activityId.value)
  uni.showToast({ title: '报名成功！', icon: 'success' })
}

const goBack = () => {
  uni.navigateBack()
}
</script>

<style scoped lang="scss">
.page-container {
  min-height: 100vh;
  background-color: #f5f5f5;
  display: flex;
  flex-direction: column;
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

.scroll-content {
  flex: 1;
}

.banner {
  width: 100%;
  height: 360rpx;
  background-color: #e5e7eb;
}

.banner-img {
  width: 100%;
  height: 100%;
}

.detail-section {
  background-color: #ffffff;
  padding: 32rpx;
  margin-bottom: 16rpx;
}

.detail-title-wrap {
  border-left: 8rpx solid #3b82f6;
  padding-left: 16rpx;
  margin-bottom: 32rpx;
}

.detail-title {
  font-size: 40rpx;
  font-weight: 500;
  line-height: 1.2;
}

.contact-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 32rpx;
}

.contact-btn {
  display: flex;
  align-items: center;
}

.contact-icon {
  width: 64rpx;
  height: 64rpx;
  background-color: #dcfce7;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 32rpx;
  margin-right: 16rpx;
}

.contact-text {
  font-size: 28rpx;
  color: #374151;
}

.status-tag {
  font-size: 24rpx;
  padding: 4rpx 16rpx;
  background-color: #eff6ff;
  color: #3b82f6;
  border-radius: 8rpx;
}

.detail-info {
  display: flex;
  flex-direction: column;
}

.detail-row {
  display: flex;
  margin-bottom: 24rpx;
  font-size: 28rpx;
}

.detail-label {
  width: 160rpx;
  color: #6b7280;
}

.detail-value {
  color: #1f2937;
}

.participants-section {
  margin-top: 32rpx;
  padding-top: 32rpx;
  border-top: 1rpx solid #f3f4f6;
}

.participant-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 24rpx;
  font-size: 28rpx;
}

.avatar-group {
  display: flex;
}

.mini-avatar {
  width: 48rpx;
  height: 48rpx;
  border-radius: 50%;
  background-color: #e5e7eb;
  border: 2rpx solid #ffffff;
}

.participant-count {
  color: #6b7280;
}

.desc-section {
  background-color: #ffffff;
  padding: 32rpx;
  margin-bottom: 16rpx;
}

.desc-title {
  font-size: 32rpx;
  font-weight: 500;
  margin-bottom: 24rpx;
  display: block;
}

.desc-content {
  font-size: 28rpx;
  color: #4b5563;
  line-height: 1.6;
}

.bottom-bar {
  position: fixed;
  bottom: 0;
  left: 0;
  width: 100%;
  background-color: #ffffff;
  border-top: 1rpx solid #e5e7eb;
  padding: 16rpx 32rpx;
  display: flex;
  align-items: center;
  z-index: 50;
  padding-bottom: calc(16rpx + env(safe-area-inset-bottom));
  box-sizing: border-box;
}

.share-icon {
  font-size: 44rpx;
  color: #4b5563;
  margin-right: 32rpx;
}

.join-btn {
  flex: 1;
  background-color: #3b82f6;
  padding: 20rpx 0;
  border-radius: 16rpx;
  text-align: center;
}

.join-btn-disabled {
  background-color: #d1d5db;
}

.join-btn-text {
  color: #ffffff;
  font-weight: 500;
  font-size: 30rpx;
}

.join-btn-disabled .join-btn-text {
  color: #4b5563;
}
</style>
