<template>
  <view class="page-container">
    <view class="header">
      <text class="back-btn" @click="goBack">‹</text>
      <text class="header-title">{{ orgName }}</text>
      <view class="header-placeholder"></view>
    </view>

    <scroll-view scroll-y class="scroll-content">
      <!-- Banner -->
      <view class="banner">
        <image
          src="https://picsum.photos/seed/community/800/400"
          mode="aspectFill"
          class="banner-img"
        />
        <view class="banner-badge">
          <image
            src="https://api.dicebear.com/7.x/shapes/svg?seed=police"
            mode="aspectFit"
            class="badge-img"
          />
        </view>
      </view>

      <!-- Title -->
      <view class="title-section">
        <text class="org-title">{{ orgName }}</text>
        <view class="like-info">
          <text class="like-icon">❤️</text>
          <text class="like-text">5人赞过</text>
        </view>
      </view>

      <!-- 组织信息 -->
      <view class="info-section">
        <view class="section-title-wrap">
          <text class="section-title">组织信息</text>
        </view>

        <view class="info-block">
          <text class="info-label">责任民辅警:</text>
          <text class="info-value">边新盼</text>
        </view>

        <view class="members-block">
          <text class="info-label">义警:</text>
          <view class="member-list">
            <view
              v-for="(member, idx) in members"
              :key="idx"
              class="member-item"
            >
              <image :src="member.avatar" mode="aspectFill" class="member-avatar" />
              <text class="member-name">{{ member.name }}</text>
            </view>
          </view>
        </view>
      </view>

      <view style="height: 130rpx;"></view>
    </scroll-view>

    <!-- Bottom Bar -->
    <view class="bottom-bar">
      <text class="action-icon">📤</text>
      <text class="action-icon">❤️</text>
      <view
        class="join-btn"
        :class="{ 'join-btn-disabled': isJoined }"
        @click="handleJoin"
      >
        <text class="join-btn-text">{{ isJoined ? '已加入' : '加入' }}</text>
      </view>
    </view>
  </view>
</template>

<script setup>
import { useAppStore } from '@/store/useAppStore'

const appStore = useAppStore()
const orgName = ref('城关镇')

onLoad((options) => {
  if (options && options.name) {
    orgName.value = decodeURIComponent(options.name)
  }
})

const isJoined = computed(() => appStore.joinedOrgs.includes(orgName.value))

const members = [
  { name: 'qwe', avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=qwe' },
  { name: '何卫国', avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=he' },
  { name: '高毅', avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=gao' },
  { name: '刘曼', avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=liu' },
  { name: '马香苓', avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=ma' },
  { name: '李雪芝', avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=li' },
  { name: '倪佳宁', avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=ni' },
  { name: '刘红凯', avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=liuh' },
  { name: '方振强', avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=fang' },
  { name: '王建芬', avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=wang' },
]

const handleJoin = () => {
  if (isJoined.value) return
  appStore.joinOrg(orgName.value)
  uni.showToast({ title: '成功加入组织！', icon: 'success' })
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
  position: relative;
}

.banner-img {
  width: 100%;
  height: 100%;
}

.banner-badge {
  position: absolute;
  top: 32rpx;
  right: 32rpx;
  width: 128rpx;
  height: 128rpx;
  background-color: #ffffff;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  box-shadow: 0 8rpx 24rpx rgba(0, 0, 0, 0.1);
}

.badge-img {
  width: 80rpx;
  height: 80rpx;
}

.title-section {
  background-color: #ffffff;
  padding: 32rpx;
  margin-bottom: 16rpx;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.org-title {
  font-size: 40rpx;
  font-weight: 500;
}

.like-info {
  display: flex;
  align-items: center;
  color: #6b7280;
  font-size: 28rpx;
}

.like-icon {
  margin-right: 8rpx;
  font-size: 28rpx;
}

.like-text {
  font-size: 28rpx;
}

.info-section {
  background-color: #ffffff;
  padding: 32rpx;
}

.section-title-wrap {
  border-left: 8rpx solid #3b82f6;
  padding-left: 16rpx;
  margin-bottom: 32rpx;
}

.section-title {
  font-size: 32rpx;
  font-weight: 500;
  line-height: 1.2;
}

.info-block {
  margin-bottom: 32rpx;
}

.info-label {
  font-size: 28rpx;
  color: #6b7280;
  margin-bottom: 8rpx;
  display: block;
}

.info-value {
  font-size: 30rpx;
  color: #1f2937;
}

.members-block {
  margin-top: 16rpx;
}

.member-list {
  margin-top: 24rpx;
}

.member-item {
  display: flex;
  align-items: center;
  margin-bottom: 24rpx;
}

.member-avatar {
  width: 64rpx;
  height: 64rpx;
  border-radius: 50%;
  background-color: #f3f4f6;
  margin-right: 24rpx;
}

.member-name {
  font-size: 30rpx;
  color: #1f2937;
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

.action-icon {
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
