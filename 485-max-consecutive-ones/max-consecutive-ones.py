class Solution:
    def findMaxConsecutiveOnes(self, nums: list[int]) -> int:
        ans, cnt = 0, 0
        for i in range(len(nums)):
            if nums[i] == 1:
                cnt += 1
                ans = max(ans, cnt)
            else:
                cnt = 0
        return ans         