<template>
  <view class="page-container">
    <!-- Header -->
    <view class="header">
      <text class="header-title">肃宁义警</text>
    </view>

    <!-- Banner -->
    <view class="banner">
      <image
        src="https://picsum.photos/seed/police1/800/400"
        mode="aspectFill"
        class="banner-img"
      />
    </view>

    <!-- 通知 -->
    <view class="notice-bar">
      <view class="notice-label">
        <text>通知</text>
        <text>通报</text>
      </view>
      <text class="notice-text">关于开展2026年度义警招募的通知...</text>
    </view>

    <!-- 导航宫格 -->
    <view class="nav-grid">
      <view
        v-for="(item, index) in navItems"
        :key="index"
        class="nav-item"
        @click="handleNavClick(item.path)"
      >
        <view class="nav-icon" :class="item.colorClass">
          <text class="nav-icon-text">{{ item.icon }}</text>
        </view>
        <text class="nav-label">{{ item.label }}</text>
      </view>
    </view>

    <!-- 义警风采 -->
    <view class="section">
      <view class="section-header">
        <view class="section-title-wrap">
          <text class="section-title">义警风采</text>
        </view>
        <view class="section-more" @click="goTo('/pages/gallery/index')">
          <text class="section-more-text">查看所有</text>
          <text class="section-more-arrow">›</text>
        </view>
      </view>
      <scroll-view scroll-x class="gallery-scroll">
        <view class="gallery-list">
          <view v-for="i in 3" :key="i" class="gallery-item">
            <image
              :src="`https://picsum.photos/seed/style${i}/300/200`"
              mode="aspectFill"
              class="gallery-img"
            />
          </view>
        </view>
      </scroll-view>
    </view>

    <!-- 统计 -->
    <view class="stats-row">
      <view class="stat-card">
        <text class="stat-label">义警志愿者总数</text>
        <text class="stat-value text-blue">1,851</text>
        <text class="stat-bg-icon">👥</text>
      </view>
      <view class="stat-card">
        <text class="stat-label">总浏览量</text>
        <text class="stat-value text-light-blue">179,961</text>
        <text class="stat-bg-icon">👁️</text>
      </view>
    </view>

    <!-- 公益活动 -->
    <view class="activity-section">
      <view class="activity-tab-bar">
        <view class="activity-tab active">
          <text>公益活动</text>
        </view>
      </view>

      <!-- 区域筛选 -->
      <scroll-view scroll-x class="town-filter">
        <view class="town-list">
          <text
            v-for="(town, idx) in towns"
            :key="idx"
            class="town-item"
            :class="{ 'town-active': idx === 0 }"
          >{{ town }}</text>
        </view>
      </scroll-view>

      <!-- 活动列表 -->
      <view class="activity-list">
        <view
          v-for="item in activityList"
          :key="item.id"
          class="activity-card"
          @click="goToActivity(item.id)"
        >
          <text class="activity-title">{{ item.title }}</text>
          <view class="activity-tags">
            <text class="tag tag-blue">{{ item.status }}</text>
            <text class="tag tag-yellow">{{ item.count }}</text>
          </view>
          <view class="activity-info">
            <view class="info-row">
              <text class="info-icon">⏱️</text>
              <text class="info-label">任务时间</text>
              <text class="info-value">{{ item.time }}</text>
            </view>
            <view class="info-row">
              <text class="info-icon">📅</text>
              <text class="info-label">任务日期</text>
              <text class="info-value">{{ item.date }}</text>
            </view>
            <view class="info-row">
              <text class="info-icon">🏢</text>
              <text class="info-label">组织单位</text>
              <text class="info-value">{{ item.org }}</text>
            </view>
          </view>
        </view>
      </view>
    </view>

    <!-- Tabbar 占位 -->
    <view class="tabbar-placeholder"></view>
    <CustomTabbar />
  </view>
</template>

<script setup>
const navItems = [
  { icon: '📝', label: '义警注册', path: '/pages/registration/index', colorClass: 'bg-orange' },
  { icon: '🏢', label: '协会介绍', path: '', colorClass: 'bg-blue' },
  { icon: '👥', label: '教育培训', path: '/pages/education/index', colorClass: 'bg-green' },
  { icon: '🗺️', label: '任务管理', path: '/pages/activities/index', colorClass: 'bg-emerald' },
  { icon: '🏆', label: '积分排名', path: '/pages/ranking/index', colorClass: 'bg-yellow' },
  { icon: '🛡️', label: '义警风采', path: '/pages/gallery/index', colorClass: 'bg-cyan' },
  { icon: '🏅', label: '荣誉墙', path: '/pages/honors/index', colorClass: 'bg-amber' },
  { icon: '🏘️', label: '1+N社区警务', path: '/pages/community/index', colorClass: 'bg-indigo' },
]

const towns = ['肃宁', '城关镇', '尚村镇', '河北留善寺镇', '窝北镇', '付佐镇']

const activityList = [
  {
    id: '1',
    title: '参加听证会',
    status: '已结束',
    count: '1/不限',
    time: '09:00 - 11:00',
    date: '2026年04月01日 - 04月01日',
    org: '肃宁义警',
  },
  {
    id: '2',
    title: '未成年嫌疑人李同学心理疏导',
    status: '已结束',
    count: '3/不限',
    time: '12:10 - 17:00',
    date: '2026年03月30日 - 03月30日',
    org: '肃宁义警',
  },
]

const handleNavClick = (path) => {
  if (!path) return
  if (
    path === '/pages/activities/index' ||
    path === '/pages/community/index'
  ) {
    uni.switchTab({ url: path })
  } else {
    uni.navigateTo({ url: path })
  }
}

const goTo = (url) => {
  uni.navigateTo({ url })
}

const goToActivity = (id) => {
  uni.navigateTo({ url: `/pages/activity-detail/index?id=${id}` })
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
  position: sticky;
  top: 0;
  z-index: 10;
  padding-top: calc(var(--status-bar-height, 44px) + 10rpx);
}

.header-title {
  font-size: 36rpx;
  font-weight: 500;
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

.notice-bar {
  background-color: #ffffff;
  padding: 24rpx 32rpx;
  display: flex;
  align-items: center;
  margin-bottom: 16rpx;
}

.notice-label {
  color: #3b82f6;
  font-weight: bold;
  line-height: 1.2;
  border-right: 1rpx solid #e5e7eb;
  padding-right: 24rpx;
  margin-right: 24rpx;
  display: flex;
  flex-direction: column;
}

.notice-text {
  font-size: 28rpx;
  color: #4b5563;
  flex: 1;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.nav-grid {
  background-color: #ffffff;
  display: flex;
  flex-wrap: wrap;
  padding: 32rpx 0;
  margin-bottom: 16rpx;
}

.nav-item {
  width: 25%;
  display: flex;
  flex-direction: column;
  align-items: center;
  margin-bottom: 32rpx;
}

.nav-icon {
  width: 96rpx;
  height: 96rpx;
  border-radius: 24rpx;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-bottom: 12rpx;
}

.nav-icon-text {
  font-size: 44rpx;
}

.nav-label {
  font-size: 24rpx;
  color: #374151;
}

.bg-orange { background-color: #fff7ed; }
.bg-blue { background-color: #dbeafe; }
.bg-green { background-color: #dcfce7; }
.bg-emerald { background-color: #d1fae5; }
.bg-yellow { background-color: #fef9c3; }
.bg-cyan { background-color: #cffafe; }
.bg-amber { background-color: #fef3c7; }
.bg-indigo { background-color: #e0e7ff; }

.section {
  background-color: #ffffff;
  padding: 24rpx 0;
  margin-bottom: 16rpx;
}

.section-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 0 32rpx;
  margin-bottom: 24rpx;
}

.section-title-wrap {
  border-left: 8rpx solid #3b82f6;
  padding-left: 16rpx;
}

.section-title {
  color: #3b82f6;
  font-weight: 500;
  font-size: 34rpx;
}

.section-more {
  display: flex;
  align-items: center;
}

.section-more-text {
  font-size: 24rpx;
  color: #6b7280;
}

.section-more-arrow {
  font-size: 28rpx;
  color: #6b7280;
  margin-left: 4rpx;
}

.gallery-scroll {
  white-space: nowrap;
}

.gallery-list {
  display: flex;
  padding: 0 32rpx;
}

.gallery-item {
  flex-shrink: 0;
  width: 320rpx;
  height: 224rpx;
  border-radius: 16rpx;
  overflow: hidden;
  margin-right: 24rpx;
}

.gallery-img {
  width: 100%;
  height: 100%;
}

.stats-row {
  display: flex;
  padding: 0 32rpx;
  margin-bottom: 16rpx;
}

.stat-card {
  flex: 1;
  background-color: #ffffff;
  border-radius: 16rpx;
  padding: 32rpx;
  position: relative;
  overflow: hidden;
}

.stat-card:first-child {
  margin-right: 24rpx;
}

.stat-label {
  font-size: 28rpx;
  color: #4b5563;
  margin-bottom: 8rpx;
  position: relative;
  z-index: 1;
}

.stat-value {
  font-size: 48rpx;
  font-weight: bold;
  position: relative;
  z-index: 1;
}

.text-blue {
  color: #3b82f6;
}

.text-light-blue {
  color: #60a5fa;
}

.stat-bg-icon {
  position: absolute;
  right: 16rpx;
  bottom: 16rpx;
  font-size: 80rpx;
  opacity: 0.2;
}

.activity-section {
  background-color: #ffffff;
  min-height: 600rpx;
}

.activity-tab-bar {
  display: flex;
  border-bottom: 1rpx solid #f3f4f6;
}

.activity-tab {
  flex: 1;
  padding: 24rpx 0;
  text-align: center;
  font-weight: 500;
  font-size: 30rpx;
}

.activity-tab.active {
  color: #3b82f6;
  border-bottom: 4rpx solid #3b82f6;
}

.town-filter {
  white-space: nowrap;
  border-bottom: 1rpx solid #f9fafb;
}

.town-list {
  display: flex;
  padding: 24rpx 32rpx;
}

.town-item {
  font-size: 28rpx;
  color: #4b5563;
  margin-right: 32rpx;
  flex-shrink: 0;
}

.town-active {
  color: #3b82f6;
  border-bottom: 2rpx solid #3b82f6;
  padding-bottom: 8rpx;
}

.activity-list {
  padding: 0 32rpx;
}

.activity-card {
  padding: 32rpx 0;
  border-bottom: 1rpx solid #f3f4f6;
}

.activity-title {
  font-weight: 500;
  font-size: 32rpx;
  margin-bottom: 16rpx;
  display: block;
}

.activity-tags {
  display: flex;
  align-items: center;
  margin-bottom: 24rpx;
}

.tag {
  font-size: 24rpx;
  padding: 4rpx 16rpx;
  border-radius: 8rpx;
  margin-right: 16rpx;
}

.tag-blue {
  background-color: #eff6ff;
  color: #3b82f6;
}

.tag-yellow {
  background-color: #fefce8;
  color: #eab308;
}

.activity-info {
  display: flex;
  flex-direction: column;
}

.info-row {
  display: flex;
  align-items: center;
  margin-bottom: 16rpx;
  font-size: 28rpx;
  color: #4b5563;
}

.info-icon {
  color: #3b82f6;
  margin-right: 16rpx;
}

.info-label {
  width: 160rpx;
}

.tabbar-placeholder {
  height: 130rpx;
}
</style>
