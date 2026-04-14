<template>
  <view class="page-container">
    <view class="header">
      <text class="back-btn" @click="goBack">‹</text>
      <text class="header-title">积分排名</text>
      <view class="header-placeholder"></view>
    </view>

    <!-- Tab 按钮 -->
    <view class="tab-row">
      <view
        v-for="tab in tabs"
        :key="tab"
        class="tab-btn"
        :class="{ 'tab-btn-active': activeTab === tab }"
        @click="activeTab = tab"
      >
        <text class="tab-btn-text" :class="{ 'tab-btn-text-active': activeTab === tab }">{{ tab }}</text>
      </view>
    </view>

    <!-- 排名列表 -->
    <view class="ranking-card">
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

      <text class="ranking-label">总排名</text>

      <scroll-view scroll-y class="ranking-scroll">
        <view
          v-for="item in rankings"
          :key="item.rank"
          class="ranking-item"
        >
          <text
            class="rank-num"
            :class="{
              'rank-gold': item.rank === 1,
              'rank-silver': item.rank === 2,
              'rank-bronze': item.rank === 3,
            }"
          >{{ item.rank }}</text>
          <image :src="item.avatar" mode="aspectFill" class="rank-avatar" />
          <text class="rank-name">{{ item.name }}</text>
          <text class="rank-points">{{ item.points }}</text>
        </view>
      </scroll-view>
    </view>
  </view>
</template>

<script setup>
const activeTab = ref('累计排名')
const tabs = ['累计排名', '年度排名', '本月排名']
const towns = ['所有', '城关镇', '尚村镇', '河北留善寺镇', '窝北镇', '付佐镇', '邵庄乡']

const rankings = [
  { rank: 1, name: '何卫国', points: 1576, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=1' },
  { rank: 2, name: '高毅', points: 1316, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=2' },
  { rank: 3, name: '骆建新', points: 781, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=3' },
  { rank: 4, name: '马红莲', points: 771, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=4' },
  { rank: 5, name: '焦盼营', points: 728, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=5' },
  { rank: 6, name: '宋建普', points: 728, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=6' },
  { rank: 7, name: '崔宗水', points: 690, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=7' },
  { rank: 8, name: '梁岗志', points: 681, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=8' },
  { rank: 9, name: '齐托', points: 679, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=9' },
  { rank: 10, name: '姜金霞', points: 678, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=10' },
  { rank: 11, name: '邸满红', points: 675, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=11' },
]

const goBack = () => {
  uni.navigateBack()
}
</script>

<style scoped lang="scss">
.page-container {
  min-height: 100vh;
  background-color: #dbeafe;
  display: flex;
  flex-direction: column;
}

.header {
  background-color: #ffffff;
  padding: 24rpx 32rpx;
  display: flex;
  align-items: center;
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

.tab-row {
  display: flex;
  justify-content: space-between;
  padding: 24rpx 32rpx;
}

.tab-btn {
  flex: 1;
  padding: 16rpx 0;
  text-align: center;
  border-radius: 16rpx 16rpx 0 0;
  margin: 0 8rpx;
  background-color: #ffffff;
}

.tab-btn-active {
  background-color: #3b82f6;
}

.tab-btn-text {
  font-size: 28rpx;
  font-weight: 500;
  color: #3b82f6;
}

.tab-btn-text-active {
  color: #ffffff;
}

.ranking-card {
  flex: 1;
  background-color: #ffffff;
  border-radius: 24rpx 24rpx 0 0;
  margin: 0 32rpx;
  padding: 32rpx;
  overflow: hidden;
  display: flex;
  flex-direction: column;
}

.town-filter {
  white-space: nowrap;
  border-bottom: 1rpx solid #f3f4f6;
  padding-bottom: 24rpx;
  margin-bottom: 24rpx;
}

.town-list {
  display: flex;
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

.ranking-label {
  font-size: 28rpx;
  color: #6b7280;
  margin-bottom: 32rpx;
}

.ranking-scroll {
  flex: 1;
}

.ranking-item {
  display: flex;
  align-items: center;
  margin-bottom: 32rpx;
}

.rank-num {
  width: 48rpx;
  text-align: center;
  font-weight: bold;
  font-size: 30rpx;
  margin-right: 24rpx;
  color: #1f2937;
}

.rank-gold { color: #eab308; }
.rank-silver { color: #9ca3af; }
.rank-bronze { color: #b45309; }

.rank-avatar {
  width: 80rpx;
  height: 80rpx;
  border-radius: 50%;
  background-color: #f3f4f6;
  margin-right: 24rpx;
}

.rank-name {
  flex: 1;
  font-size: 30rpx;
  color: #1f2937;
  font-weight: 500;
}

.rank-points {
  font-size: 30rpx;
  color: #ef4444;
  font-weight: 500;
}
</style>
