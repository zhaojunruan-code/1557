import { defineStore } from "pinia"

export const useAppStore = defineStore("app", {
  state: () => ({
    joinedOrgs: [],
    joinedActivities: [],
  }),

  actions: {
    joinOrg(orgId) {
      if (!this.joinedOrgs.includes(orgId)) {
        this.joinedOrgs.push(orgId)
      }
    },
    joinActivity(activityId) {
      if (!this.joinedActivities.includes(activityId)) {
        this.joinedActivities.push(activityId)
      }
    },
  },

  persist: {
    enabled: true,
    strategies: [
      {
        storage: {
          getItem: (key) => uni.getStorageSync(key),
          setItem: (key, value) => uni.setStorageSync(key, value),
        },
      },
    ],
  },
})
