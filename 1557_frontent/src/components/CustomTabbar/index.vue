<!--
  description: 自定义tabbar - 肃宁义警
-->
<template>
  <view
    class="tabbar-container"
    :style="{ paddingBottom: safeAreaBottom + 'px' }"
  >
    <view
      class="tabbar-item"
      v-for="(item, index) in tabbarList"
      :key="index"
      :style="{ width: `calc(100%/${tabbarList.length})` }"
      @click="useTabbar.handleChangeTabbar(item)"
    >
      <view class="item-top">
        <text class="tab-icon" :class="[current == item.id ? 'tab-icon-active' : '']">{{ item.icon }}</text>
      </view>
      <view
        class="item-bottom"
        :class="[current == item.id ? 'item-active' : '']"
      >
        <text>{{ item.text }}</text>
      </view>
    </view>
  </view>
</template>
<script setup>
import { useTabbarStore } from "@/store/useTabbarStore"

defineOptions({ name: "CustomTabbar" })

const useTabbar = useTabbarStore()

const tabbarList = [
  {
    id: 0,
    path: "/pages/home/index",
    icon: "🏠",
    text: "首页",
    centerItem: false,
  },
  {
    id: 1,
    path: "/pages/activities/index",
    icon: "🚩",
    text: "活动",
    centerItem: false,
  },
  {
    id: 2,
    path: "/pages/community/index",
    icon: "👥",
    text: "社区警务",
    centerItem: false,
  },
  {
    id: 3,
    path: "/pages/profile/index",
    icon: "👤",
    text: "我的",
    centerItem: false,
  },
]

const safeAreaBottom = ref(0)

const updateCurrentTab = () => {
  const pages = getCurrentPages()
  if (!pages.length) return
  const currentPage = pages[pages.length - 1]
  const route = currentPage.route
  const normalizedRoute = route.startsWith("/") ? route : `/${route}`
  const tabbarItem = tabbarList.find((i) => i.path === normalizedRoute)
  if (tabbarItem) {
    useTabbar.tabbarIndex = tabbarItem.id
  }
}

onMounted(() => {
  uni.hideTabBar()
  const systemInfo = uni.getSystemInfoSync()
  if (systemInfo.safeAreaInsets) {
    safeAreaBottom.value = systemInfo.safeAreaInsets.bottom || 0
  }
  updateCurrentTab()
})

onShow(() => {
  updateCurrentTab()
})

const current = computed(() => useTabbar.tabbarIndex)
</script>
<style scoped lang="scss">
.tabbar-container {
  position: fixed;
  bottom: 0;
  left: 0;
  width: 100%;
  min-height: 110rpx;
  box-shadow: 0 -1px 6px 0 rgba(0, 0, 0, 0.08);
  display: flex;
  align-items: center;
  padding: 5rpx 0;
  color: #999999;
  z-index: 1000;
  background-color: #ffffff;
  box-sizing: border-box;
}

.tabbar-item {
  height: 100rpx;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  text-align: center;
}

.item-active {
  color: #3b82f6;
}

.item-top {
  width: 60rpx;
  height: 60rpx;
  display: flex;
  align-items: center;
  justify-content: center;
}

.tab-icon {
  font-size: 44rpx;
}

.tab-icon-active {
  transform: scale(1.1);
}

.item-bottom {
  font-size: 22rpx;
  width: 100%;
  margin-top: 2rpx;
}
</style>
