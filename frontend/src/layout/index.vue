<template>
  <el-container class="layout-container">
    <el-aside :width="isCollapse ? '64px' : '200px'" class="sidebar">
<!--      <div class="logo">-->
<!--        <img src="/logo.png" alt="Logo" v-if="!isCollapse">-->
<!--        <span v-if="!isCollapse">日志分析平台</span>-->
<!--      </div>-->
      <el-menu
        :default-active="$route.path"
        class="sidebar-menu"
        :collapse="isCollapse"
        :router="true"
        background-color="transparent"
      >
        <el-menu-item 
          v-for="item in menuItems" 
          :key="item.path"
          :index="item.path"
        >
          <el-icon><component :is="item.icon" /></el-icon>
          <template #title>{{ item.title }}</template>
        </el-menu-item>
      </el-menu>
    </el-aside>
    
    <el-container>
      <el-header class="header">
        <div class="header-left">
          <el-icon class="collapse-icon" @click="toggleCollapse">
            <Fold v-if="!isCollapse" />
            <Expand v-else />
          </el-icon>
        </div>
        
        <div class="header-right">
          <!-- 主题切换 -->
          <el-switch
            v-model="themeStore.isDark"
            @change="themeStore.toggleTheme"
            inline-prompt
            :active-icon="Moon"
            :inactive-icon="Sunny"
            style="margin-right: 20px"
          />
          
          <!-- 用户信息 -->
          <el-dropdown @command="handleCommand">
            <span class="user-info">
              <el-avatar :size="32" :src="avatarUrl" />
              <span class="username">{{ userStore.username }}</span>
            </span>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item command="profile">
                  <el-icon><User /></el-icon>个人信息
                </el-dropdown-item>
                <el-dropdown-item command="password">
                  <el-icon><Lock /></el-icon>修改密码
                </el-dropdown-item>
                <el-dropdown-item divided command="logout">
                  <el-icon><SwitchButton /></el-icon>退出登录
                </el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
        </div>
      </el-header>
      
      <el-main class="main-content">
        <router-view v-slot="{ Component }">
          <transition name="fade" mode="out-in">
            <component :is="Component" />
          </transition>
        </router-view>
      </el-main>
    </el-container>

    <!-- 个人信息对话框 -->
    <el-dialog
      v-model="profileVisible"
      title="个人信息"
      width="500px"
      destroy-on-close
    >
      <el-descriptions :column="1" border>
        <el-descriptions-item label="用户名">
          {{ userStore.username }}
        </el-descriptions-item>
        <el-descriptions-item label="角色">
          <el-tag :type="userStore.role === 1 ? 'danger' : 'primary'">
            {{ userStore.role === 1 ? '管理员' : '普通用户' }}
          </el-tag>
        </el-descriptions-item>
        <el-descriptions-item label="创建时间">
          {{ userStore.createTime || '暂无数据' }}
        </el-descriptions-item>
      </el-descriptions>
    </el-dialog>

    <!-- 修改密码对话框 -->
    <el-dialog
      v-model="passwordVisible"
      title="修改密码"
      width="450px"
      destroy-on-close
    >
      <el-form
        ref="passwordFormRef"
        :model="passwordForm"
        :rules="passwordRules"
        label-width="100px"
      >
        <el-form-item label="原密码" prop="oldPassword">
          <el-input
            v-model="passwordForm.oldPassword"
            type="password"
            placeholder="请输入原密码"
            show-password
            clearable
          />
        </el-form-item>
        <el-form-item label="新密码" prop="newPassword">
          <el-input
            v-model="passwordForm.newPassword"
            type="password"
            placeholder="请输入新密码（6-20位）"
            show-password
            clearable
          />
        </el-form-item>
        <el-form-item label="确认密码" prop="confirmPassword">
          <el-input
            v-model="passwordForm.confirmPassword"
            type="password"
            placeholder="请再次输入新密码"
            show-password
            clearable
          />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="passwordVisible = false">取消</el-button>
        <el-button type="primary" :loading="passwordLoading" @click="handlePasswordSubmit">
          确定
        </el-button>
      </template>
    </el-dialog>
  </el-container>
</template>

<script setup>
import { ref, computed, reactive } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { useUserStore } from '@/stores/user'
import { useThemeStore } from '@/stores/theme'
import { Moon, Sunny } from '@element-plus/icons-vue'
import { ElMessageBox, ElMessage } from 'element-plus'
import { changePassword } from '@/api/user'

const router = useRouter()
const route = useRoute()
const userStore = useUserStore()
const themeStore = useThemeStore()

const isCollapse = ref(false)
const avatarUrl = computed(() => `https://api.dicebear.com/7.x/avataaars/svg?seed=${userStore.username}`)

// 个人信息对话框
const profileVisible = ref(false)

// 修改密码对话框
const passwordVisible = ref(false)
const passwordLoading = ref(false)
const passwordFormRef = ref(null)
const passwordForm = reactive({
  oldPassword: '',
  newPassword: '',
  confirmPassword: ''
})

// 密码验证规则
const validateConfirmPassword = (rule, value, callback) => {
  if (value === '') {
    callback(new Error('请再次输入密码'))
  } else if (value !== passwordForm.newPassword) {
    callback(new Error('两次输入密码不一致'))
  } else {
    callback()
  }
}

const passwordRules = {
  oldPassword: [
    { required: true, message: '请输入原密码', trigger: 'blur' }
  ],
  newPassword: [
    { required: true, message: '请输入新密码', trigger: 'blur' },
    { min: 6, max: 20, message: '长度在 6 到 20 个字符', trigger: 'blur' }
  ],
  confirmPassword: [
    { required: true, validator: validateConfirmPassword, trigger: 'blur' }
  ]
}

const toggleCollapse = () => {
  isCollapse.value = !isCollapse.value
}

const menuItems = computed(() => {
  const items = [
    { path: '/dashboard', title: '仪表盘', icon: 'DataAnalysis' },
    { path: '/log-search', title: '日志检索', icon: 'Search' },
    { path: '/log-source', title: '日志采集配置', icon: 'Files' },
    { path: '/network-log', title: '网络日志接收', icon: 'Connection' },
    { path: '/alarm', title: '告警管理', icon: 'Bell' },
    { path: '/statistics', title: '统计分析', icon: 'TrendCharts' },
    { path: '/log-test', title: '日志测试工具', icon: 'Operation' }
  ]
  
  // 仅管理员显示系统管理
  if (userStore.role === 1) {
    items.push({ path: '/system', title: '系统管理', icon: 'Setting' })
  }
  
  return items
})

const handleCommand = (command) => {
  if (command === 'logout') {
    ElMessageBox.confirm('确定要退出登录吗？', '提示', {
      confirmButtonText: '确定',
      cancelButtonText: '取消',
      type: 'warning'
    }).then(() => {
      userStore.logout()
      router.push('/login')
    })
  } else if (command === 'profile') {
    // 打开个人信息对话框
    profileVisible.value = true
  } else if (command === 'password') {
    // 打开修改密码对话框
    passwordForm.oldPassword = ''
    passwordForm.newPassword = ''
    passwordForm.confirmPassword = ''
    passwordVisible.value = true
  }
}

// 提交修改密码
const handlePasswordSubmit = async () => {
  if (!passwordFormRef.value) return
  
  await passwordFormRef.value.validate(async (valid) => {
    if (!valid) return
    
    passwordLoading.value = true
    try {
      const res = await changePassword({
        oldPassword: passwordForm.oldPassword,
        newPassword: passwordForm.newPassword
      })
      
      if (res.code === 200) {
        ElMessage.success('密码修改成功，请重新登录')
        passwordVisible.value = false
        // 延迟后退出登录
        setTimeout(() => {
          userStore.logout()
          router.push('/login')
        }, 1500)
      } else {
        ElMessage.error(res.message || '密码修改失败')
      }
    } catch (error) {
      ElMessage.error('密码修改失败')
    } finally {
      passwordLoading.value = false
    }
  })
}
</script>

<style scoped lang="scss">
.layout-container {
  height: 100vh;
  overflow: hidden;
}

.sidebar {
  background: linear-gradient(180deg, #1e1e2d 0%, #27293d 100%);
  box-shadow: 2px 0 6px rgba(0, 0, 0, 0.1);
  transition: width 0.3s ease;
  overflow-x: hidden;
  
  .logo {
    height: 60px;
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: 18px;
    font-weight: bold;
    border-bottom: 1px solid rgba(255, 255, 255, 0.1);
    
    img {
      width: 32px;
      height: 32px;
      margin-right: 10px;
    }
  }
  
  .sidebar-menu {
    border-right: none;
    padding: 10px 0;
    
    :deep(.el-menu-item) {
      color: rgba(255, 255, 255, 0.8);
      margin: 4px 10px;
      border-radius: 8px;
      transition: all 0.3s ease;
      
      &:hover {
        background-color: rgba(64, 158, 255, 0.2) !important;
        color: white;
      }
      
      &.is-active {
        background: linear-gradient(135deg, #409eff, #66b1ff) !important;
        color: white;
        box-shadow: 0 4px 12px rgba(64, 158, 255, 0.3);
      }
    }
  }
}

.header {
  background-color: var(--card-bg);
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 20px;
  
  .header-left {
    .collapse-icon {
      font-size: 20px;
      cursor: pointer;
      transition: all 0.3s ease;
      color: var(--text-primary);
      
      &:hover {
        color: var(--primary-color);
        transform: scale(1.1);
      }
    }
  }
  
  .header-right {
    display: flex;
    align-items: center;
    
    .user-info {
      display: flex;
      align-items: center;
      cursor: pointer;
      padding: 4px 12px;
      border-radius: 20px;
      transition: all 0.3s ease;
      
      &:hover {
        background-color: var(--el-fill-color-light);
      }
      
      .username {
        margin-left: 8px;
        color: var(--text-primary);
        font-size: 14px;
      }
    }
  }
}

.main-content {
  background-color: var(--bg-color);
  padding: 20px;
  overflow-y: auto;
}
</style>

