<template>
  <view class="page-container">
    <view class="header">
      <text class="header-title">活动管理</text>
    </view>

    <view class="content">
      <!-- Tabs -->
      <view class="tab-bar">
        <view
          v-for="tab in tabs"
          :key="tab"
          class="tab-item"
          :class="{ 'tab-active': activeTab === tab }"
          @click="activeTab = tab"
        >
          <text>{{ tab }}</text>
        </view>
      </view>

      <!-- Activity List -->
      <view class="activity-list">
        <view v-if="filteredActivities.length === 0" class="empty-state">
          <text class="empty-text">暂无相关活动</text>
        </view>
        <view
          v-for="item in filteredActivities"
          :key="item.id"
          class="activity-card"
          @click="goToActivity(item.id)"
        >
          <text class="activity-title">{{ item.title }}</text>
          <view class="activity-tags">
            <text class="tag" :class="getStatusClass(item.status)">{{ item.status }}</text>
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

    <view class="tabbar-placeholder"></view>
    <CustomTabbar />
  </view>
</template>

<script setup>
const activeTab = ref('全部')
const tabs = ['全部', '待开始', '进行中', '已结束']

const activities = [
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
    status: '进行中',
    count: '3/不限',
    time: '12:10 - 17:00',
    date: '2026年04月10日 - 04月10日',
    org: '肃宁义警',
  },
  {
    id: '3',
    title: '防校园欺凌宣传',
    status: '待开始',
    count: '0/不限',
    time: '10:00 - 12:00',
    date: '2026年04月15日 - 04月15日',
    org: '肃宁义警',
  },
]

const filteredActivities = computed(() => {
  if (activeTab.value === '全部') return activities
  return activities.filter((a) => a.status === activeTab.value)
})

const getStatusClass = (status) => {
  if (status === '已结束') return 'tag-gray'
  if (status === '待开始') return 'tag-orange'
  return 'tag-blue'
}

const goToActivity = (id) => {
  uni.navigateTo({ url: `/pages/activity-detail/index?id=${id}` })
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
  justify-content: center;
  align-items: center;
  border-bottom: 1rpx solid #f3f4f6;
  padding-top: calc(var(--status-bar-height, 44px) + 10rpx);
}

.header-title {
  font-size: 36rpx;
  font-weight: 500;
}

.content {
  flex: 1;
  background-color: #ffffff;
  margin-top: 16rpx;
}

.tab-bar {
  display: flex;
  border-bottom: 1rpx solid #f3f4f6;
  position: sticky;
  top: 0;
  background-color: #ffffff;
  z-index: 10;
}

.tab-item {
  flex: 1;
  padding: 24rpx 0;
  text-align: center;
  font-size: 28rpx;
  color: #6b7280;
}

.tab-active {
  font-weight: 500;
  color: #3b82f6;
  border-bottom: 4rpx solid #3b82f6;
}

.activity-list {
  padding: 0 32rpx;
}

.empty-state {
  padding: 80rpx 0;
  text-align: center;
}

.empty-text {
  color: #6b7280;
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

.tag-blue { background-color: #eff6ff; color: #3b82f6; }
.tag-gray { background-color: #f3f4f6; color: #6b7280; }
.tag-orange { background-color: #fff7ed; color: #f97316; }
.tag-yellow { background-color: #fefce8; color: #eab308; }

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
