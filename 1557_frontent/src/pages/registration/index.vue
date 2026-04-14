<template>
  <view class="page-container">
    <view class="header">
      <text class="back-btn" @click="goBack">‹</text>
      <text class="header-title">申请加入</text>
      <view class="header-placeholder"></view>
    </view>

    <view class="form-wrapper">
      <!-- 真实姓名 -->
      <view class="form-item">
        <text class="form-label">真实姓名</text>
        <input
          type="text"
          placeholder="请输入真实姓名"
          class="form-input"
          v-model="formData.name"
        />
      </view>

      <!-- 性别 -->
      <view class="form-item">
        <text class="form-label">性 别</text>
        <view class="radio-group">
          <view class="radio-item" @click="formData.gender = '男'">
            <view class="radio-circle" :class="{ 'radio-checked': formData.gender === '男' }"></view>
            <text>男</text>
          </view>
          <view class="radio-item" @click="formData.gender = '女'">
            <view class="radio-circle" :class="{ 'radio-checked': formData.gender === '女' }"></view>
            <text>女</text>
          </view>
        </view>
      </view>

      <!-- 类别 -->
      <view class="form-item">
        <text class="form-label">类 别</text>
        <view class="radio-group">
          <view class="radio-item" @click="formData.category = '民警'">
            <view class="radio-circle" :class="{ 'radio-checked': formData.category === '民警' }"></view>
            <text>民警</text>
          </view>
          <view class="radio-item" @click="formData.category = '义警'">
            <view class="radio-circle" :class="{ 'radio-checked': formData.category === '义警' }"></view>
            <text>义警</text>
          </view>
        </view>
      </view>

      <!-- 联系方式 -->
      <view class="form-item">
        <text class="form-label">联系方式</text>
        <input
          type="number"
          placeholder="请输入联系方式"
          class="form-input"
          v-model="formData.phone"
        />
      </view>

      <!-- 身份证号 -->
      <view class="form-item">
        <text class="form-label">身份证号</text>
        <input
          type="idcard"
          placeholder="请输入身份证号"
          class="form-input"
          v-model="formData.idCard"
        />
      </view>

      <!-- 管辖单位 -->
      <view class="form-item">
        <text class="form-label">管辖单位</text>
        <view class="select-group">
          <picker :range="townOptions" @change="onTownChange">
            <text class="select-text">{{ formData.town || '所属乡镇' }}</text>
          </picker>
          <picker :range="streetOptions" @change="onStreetChange">
            <text class="select-text">{{ formData.street || '所属街道' }}</text>
          </picker>
        </view>
      </view>

      <!-- 职业 -->
      <view class="form-item">
        <text class="form-label">职 业</text>
        <input
          type="text"
          placeholder="请输入职业"
          class="form-input"
          v-model="formData.occupation"
        />
      </view>

      <!-- 是否党员 -->
      <view class="form-item">
        <text class="form-label">是否党员</text>
        <view class="radio-group">
          <view class="radio-item" @click="formData.isPartyMember = '是'">
            <view class="radio-circle" :class="{ 'radio-checked': formData.isPartyMember === '是' }"></view>
            <text>是</text>
          </view>
          <view class="radio-item" @click="formData.isPartyMember = '否'">
            <view class="radio-circle" :class="{ 'radio-checked': formData.isPartyMember === '否' }"></view>
            <text>否</text>
          </view>
        </view>
      </view>

      <!-- 提交按钮 -->
      <view class="submit-btn" @click="handleSubmit">
        <text class="submit-btn-text">提交申请</text>
      </view>

      <text class="form-hint">在审核完成之前，您可以修改表单的内容再次提交。</text>
    </view>
  </view>
</template>

<script setup>
const formData = reactive({
  name: '',
  gender: '',
  category: '义警',
  phone: '',
  idCard: '',
  town: '',
  street: '',
  occupation: '',
  isPartyMember: '否',
})

const townOptions = ['城关镇', '尚村镇', '河北留善寺镇', '窝北镇', '付佐镇', '邵庄乡']
const streetOptions = ['街道一', '街道二', '街道三']

const onTownChange = (e) => {
  formData.town = townOptions[e.detail.value]
}

const onStreetChange = (e) => {
  formData.street = streetOptions[e.detail.value]
}

const handleSubmit = () => {
  if (!formData.name) {
    return uni.showToast({ title: '请输入真实姓名', icon: 'none' })
  }
  if (!formData.phone) {
    return uni.showToast({ title: '请输入联系方式', icon: 'none' })
  }
  uni.showToast({ title: '提交成功', icon: 'success' })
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

.form-wrapper {
  padding: 32rpx;
}

.form-item {
  background-color: #ffffff;
  border-radius: 16rpx;
  padding: 24rpx 32rpx;
  display: flex;
  align-items: center;
  margin-bottom: 16rpx;
}

.form-label {
  width: 192rpx;
  color: #374151;
  font-size: 30rpx;
  flex-shrink: 0;
}

.form-input {
  flex: 1;
  font-size: 30rpx;
  color: #1f2937;
}

.radio-group {
  display: flex;
  flex: 1;
}

.radio-item {
  display: flex;
  align-items: center;
  margin-right: 48rpx;
  font-size: 30rpx;
}

.radio-circle {
  width: 36rpx;
  height: 36rpx;
  border-radius: 50%;
  border: 3rpx solid #d1d5db;
  margin-right: 12rpx;
}

.radio-checked {
  border-color: #3b82f6;
  background-color: #3b82f6;
  position: relative;
}

.radio-checked::after {
  content: '';
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  width: 16rpx;
  height: 16rpx;
  background-color: #ffffff;
  border-radius: 50%;
}

.select-group {
  display: flex;
  flex: 1;
}

.select-group picker {
  flex: 1;
  margin-right: 16rpx;
}

.select-text {
  font-size: 28rpx;
  color: #6b7280;
}

.submit-btn {
  background-color: #3b82f6;
  padding: 24rpx 0;
  border-radius: 16rpx;
  text-align: center;
  margin-top: 48rpx;
}

.submit-btn-text {
  color: #ffffff;
  font-weight: 500;
  font-size: 32rpx;
}

.form-hint {
  display: block;
  text-align: center;
  font-size: 24rpx;
  color: #6b7280;
  margin-top: 24rpx;
}
</style>
