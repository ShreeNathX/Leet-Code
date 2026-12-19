class Solution:
    def moveZeroes(self, nums: list[int]) -> None:
        """
        Do not return anything, modify nums in-place instead.
        """
        n = len(nums)
        idx = 0
        for i in range(n):
            if nums[i] != 0:
                nums[idx] = nums[i]
                idx += 1
        
        while idx < n:
            nums[idx] = 0
            idx += 1