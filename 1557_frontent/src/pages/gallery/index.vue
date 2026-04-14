<template>
  <view class="page-container">
    <view class="header">
      <text class="back-btn" @click="goBack">‹</text>
      <text class="header-title">义警风采</text>
      <view class="header-placeholder"></view>
    </view>

    <view class="grid-wrapper">
      <view
        v-for="(src, idx) in images"
        :key="idx"
        class="grid-item"
        @click="previewImage(idx)"
      >
        <image :src="src" mode="aspectFill" class="grid-img" />
      </view>
    </view>
  </view>
</template>

<script setup>
const title = '义警风采'

const images = Array.from({ length: 12 }).map(
  (_, i) => `https://picsum.photos/seed/${title}${i}/600/600`
)

const previewImage = (index) => {
  uni.previewImage({
    current: index,
    urls: images,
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

.grid-wrapper {
  padding: 24rpx;
  display: flex;
  flex-wrap: wrap;
  justify-content: space-between;
}

.grid-item {
  width: calc(50% - 12rpx);
  margin-bottom: 24rpx;
  border-radius: 16rpx;
  overflow: hidden;
  background-color: #e5e7eb;
  box-shadow: 0 2rpx 8rpx rgba(0, 0, 0, 0.04);
}

.grid-img {
  width: 100%;
  height: 340rpx;
}
</style>
