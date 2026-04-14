<template>
  <view class="page-container">
    <view class="header">
      <text class="back-btn" @click="goBack">‹</text>
      <text class="header-title">我的活动</text>
      <view class="header-placeholder"></view>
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
          v-for="id in filteredActivities"
          :key="id"
          class="activity-card"
          @click="goToActivity(id)"
        >
          <text class="activity-title">{{ getActivity(id).title }}</text>
          <view class="activity-row">
            <view class="activity-tags">
              <text class="tag" :class="getStatusClass(getActivity(id).status)">
                {{ getActivity(id).status }}
              </text>
              <text class="tag tag-green">已报名</text>
            </view>

            <!-- 签到/签退按钮 -->
            <view v-if="getActivity(id).status === '进行中'" class="sign-btns">
              <view
                class="sign-btn"
                :class="getSignStatus(id) !== 'none' ? 'sign-btn-disabled' : 'sign-btn-blue'"
                @click.stop="handleSignIn(id)"
              >
                <text class="sign-btn-text">{{ getSignStatus(id) !== 'none' ? '已签到' : '签到' }}</text>
              </view>
              <view
                class="sign-btn"
                :class="getSignOutBtnClass(id)"
                @click.stop="handleSignOut(id)"
              >
                <text class="sign-btn-text">{{ getSignStatus(id) === 'signedOut' ? '已签退' : '签退' }}</text>
              </view>
            </view>
          </view>

          <view class="activity-info">
            <view class="info-row">
              <text class="info-icon">⏱️</text>
              <text class="info-label">任务时间</text>
              <text class="info-value">{{ getActivity(id).time }}</text>
            </view>
            <view class="info-row">
              <text class="info-icon">📅</text>
              <text class="info-label">任务日期</text>
              <text class="info-value">{{ getActivity(id).date }}</text>
            </view>
            <view class="info-row">
              <text class="info-icon">🏢</text>
              <text class="info-label">组织单位</text>
              <text class="info-value">{{ getActivity(id).org }}</text>
            </view>
          </view>
        </view>
      </view>
    </view>
  </view>
</template>

<script setup>
import { useAppStore } from '@/store/useAppStore'

const appStore = useAppStore()
const activeTab = ref('全部')
const signStatus = ref({})
const tabs = ['全部', '待开始', '进行中', '已结束']

const activityData = {
  '1': {
    title: '参加听证会',
    status: '已结束',
    time: '09:00 - 11:00',
    date: '2026年04月01日 - 04月01日',
    org: '肃宁义警',
  },
  '2': {
    title: '未成年嫌疑人李同学心理疏导',
    status: '进行中',
    time: '12:10 - 17:00',
    date: '2026年03月30日 - 03月30日',
    org: '肃宁义警',
  },
  '3': {
    title: '防校园欺凌宣传',
    status: '待开始',
    time: '10:00 - 12:00',
    date: '2026年04月15日 - 04月15日',
    org: '肃宁义警',
  },
}

const getActivity = (id) => {
  return activityData[id] || {
    title: `活动 ${id}`,
    status: '进行中',
    time: '未知',
    date: '未知',
    org: '未知',
  }
}

const getSignStatus = (id) => signStatus.value[id] || 'none'

const filteredActivities = computed(() => {
  return appStore.joinedActivities.filter((id) => {
    const activity = getActivity(id)
    if (activeTab.value === '全部') return true
    return activity.status === activeTab.value
  })
})

const getStatusClass = (status) => {
  if (status === '已结束') return 'tag-gray'
  if (status === '待开始') return 'tag-orange'
  return 'tag-blue'
}

const getSignOutBtnClass = (id) => {
  const status = getSignStatus(id)
  if (status === 'signedOut') return 'sign-btn-disabled'
  if (status === 'signedIn') return 'sign-btn-orange'
  return 'sign-btn-disabled'
}

const handleSignIn = (id) => {
  if (getSignStatus(id) !== 'none') return
  signStatus.value[id] = 'signedIn'
  uni.showToast({ title: '签到成功！', icon: 'success' })
}

const handleSignOut = (id) => {
  if (getSignStatus(id) !== 'signedIn') return
  signStatus.value[id] = 'signedOut'
  uni.showToast({ title: '签退成功！', icon: 'success' })
}

const goToActivity = (id) => {
  uni.navigateTo({ url: `/pages/activity-detail/index?id=${id}` })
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

.content {
  flex: 1;
  background-color: #ffffff;
  margin-top: 16rpx;
}

.tab-bar {
  display: flex;
  border-bottom: 1rpx solid #f3f4f6;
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

.activity-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 24rpx;
}

.activity-tags {
  display: flex;
  align-items: center;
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
.tag-green { background-color: #f0fdf4; color: #22c55e; }

.sign-btns {
  display: flex;
}

.sign-btn {
  padding: 8rpx 24rpx;
  border-radius: 32rpx;
  margin-left: 16rpx;
  border: 2rpx solid;
}

.sign-btn-blue {
  background-color: #eff6ff;
  color: #3b82f6;
  border-color: #bfdbfe;
}

.sign-btn-orange {
  background-color: #fff7ed;
  color: #ea580c;
  border-color: #fed7aa;
}

.sign-btn-disabled {
  background-color: #f3f4f6;
  color: #9ca3af;
  border-color: #e5e7eb;
}

.sign-btn-text {
  font-size: 24rpx;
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
</style>
