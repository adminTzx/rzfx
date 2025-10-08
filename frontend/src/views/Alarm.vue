<template>
  <div class="alarm-page">
    <h1 class="page-title">告警管理</h1>
    
    <el-tabs v-model="activeTab" type="border-card">
      <!-- 告警记录 -->
      <el-tab-pane label="告警记录" name="records">
        <div class="tab-header">
          <el-radio-group v-model="statusFilter" @change="loadAlarms">
            <el-radio-button :label="null">全部</el-radio-button>
            <el-radio-button :label="0">未处理</el-radio-button>
            <el-radio-button :label="1">已处理</el-radio-button>
          </el-radio-group>
        </div>
        
        <el-table :data="alarmList" stripe>
          <el-table-column prop="id" label="ID" width="80" />
          <el-table-column prop="ruleName" label="规则名称" width="200" />
          <el-table-column prop="logCount" label="触发数量" width="120" />
          <el-table-column prop="alarmTime" label="告警时间" width="180" />
          <el-table-column prop="status" label="状态" width="100">
            <template #default="scope">
              <el-tag :type="scope.row.status === 0 ? 'danger' : 'success'">
                {{ scope.row.status === 0 ? '未处理' : '已处理' }}
              </el-tag>
            </template>
          </el-table-column>
          <el-table-column prop="handlerName" label="处理人" width="120" />
          <el-table-column prop="remark" label="处理备注" show-overflow-tooltip />
          <el-table-column label="操作" width="150" fixed="right">
            <template #default="scope">
              <el-button
                v-if="scope.row.status === 0"
                type="primary"
                size="small"
                @click="openHandleDialog(scope.row)"
              >
                处理
              </el-button>
              <el-button
                type="info"
                size="small"
                @click="viewAlarmDetail(scope.row)"
              >
                详情
              </el-button>
            </template>
          </el-table-column>
        </el-table>
      </el-tab-pane>
      
      <!-- 告警规则 -->
      <el-tab-pane label="告警规则" name="rules">
        <div class="tab-header">
          <el-button type="primary" @click="openRuleDialog(null)">
            <el-icon><Plus /></el-icon> 新建规则
          </el-button>
        </div>
        
        <el-table :data="ruleList" stripe>
          <el-table-column prop="id" label="ID" width="80" />
          <el-table-column prop="ruleName" label="规则名称" width="200" />
          <el-table-column prop="description" label="描述" show-overflow-tooltip />
          <el-table-column prop="enabled" label="状态" width="100">
            <template #default="scope">
              <el-switch
                v-model="scope.row.enabled"
                :active-value="1"
                :inactive-value="0"
                @change="toggleRuleStatus(scope.row)"
              />
            </template>
          </el-table-column>
          <el-table-column prop="createTime" label="创建时间" width="180" />
          <el-table-column label="操作" width="150" fixed="right">
            <template #default="scope">
              <el-button type="primary" size="small" @click="openRuleDialog(scope.row)">
                编辑
              </el-button>
              <el-button type="danger" size="small" @click="deleteRule(scope.row)">
                删除
              </el-button>
            </template>
          </el-table-column>
        </el-table>
      </el-tab-pane>
    </el-tabs>
    
    <!-- 处理告警对话框 -->
    <el-dialog
      v-model="handleDialogVisible"
      title="处理告警"
      width="500px"
    >
      <el-form :model="handleForm" label-width="80px">
        <el-form-item label="处理备注">
          <el-input
            v-model="handleForm.remark"
            type="textarea"
            :rows="4"
            placeholder="请输入处理说明"
          />
        </el-form-item>
      </el-form>
      
      <template #footer>
        <el-button @click="handleDialogVisible = false">取消</el-button>
        <el-button type="primary" @click="submitHandle">确定</el-button>
      </template>
    </el-dialog>
    
    <!-- 规则对话框 -->
    <el-dialog
      v-model="ruleDialogVisible"
      :title="ruleForm.id ? '编辑规则' : '新建规则'"
      width="600px"
    >
      <el-form :model="ruleForm" label-width="100px">
        <el-form-item label="规则名称">
          <el-input v-model="ruleForm.ruleName" placeholder="请输入规则名称" />
        </el-form-item>
        <el-form-item label="描述">
          <el-input v-model="ruleForm.description" type="textarea" :rows="3" />
        </el-form-item>
        <el-form-item label="触发条件">
          <el-input v-model="ruleForm.condition" type="textarea" :rows="5" placeholder="JSON格式" />
        </el-form-item>
        <el-form-item label="是否启用">
          <el-switch v-model="ruleForm.enabled" :active-value="1" :inactive-value="0" />
        </el-form-item>
      </el-form>
      
      <template #footer>
        <el-button @click="ruleDialogVisible = false">取消</el-button>
        <el-button type="primary" @click="submitRule">确定</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { getAlarmList, handleAlarm, getAlarmRules, createAlarmRule, updateAlarmRule, deleteAlarmRule } from '@/api/alarm'
import { ElMessage, ElMessageBox } from 'element-plus'
import { useUserStore } from '@/stores/user'

const userStore = useUserStore()
const activeTab = ref('records')
const statusFilter = ref(null)
const alarmList = ref([])
const ruleList = ref([])

const handleDialogVisible = ref(false)
const ruleDialogVisible = ref(false)

const handleForm = reactive({
  alarmId: null,
  remark: ''
})

const ruleForm = reactive({
  id: null,
  ruleName: '',
  description: '',
  condition: '',
  enabled: 1
})

// 加载告警列表
const loadAlarms = async () => {
  try {
    const res = await getAlarmList({ status: statusFilter.value })
    if (res.code === 200) {
      alarmList.value = res.data || []
    } else {
      alarmList.value = []
    }
  } catch (error) {
    alarmList.value = []
    console.error('加载告警失败', error)
  }
}

// 加载规则列表
const loadRules = async () => {
  try {
    const res = await getAlarmRules()
    if (res.code === 200) {
      ruleList.value = res.data || []
    } else {
      ruleList.value = []
    }
  } catch (error) {
    ruleList.value = []
    console.error('加载规则失败', error)
  }
}

// 打开处理对话框
const openHandleDialog = (alarm) => {
  handleForm.alarmId = alarm.id
  handleForm.remark = ''
  handleDialogVisible.value = true
}

// 提交处理
const submitHandle = async () => {
  try {
    const res = await handleAlarm({
      alarmId: handleForm.alarmId,
      handlerId: userStore.userId,
      remark: handleForm.remark
    })
    if (res.code === 200) {
      ElMessage.success('处理成功')
      handleDialogVisible.value = false
      loadAlarms()
    }
  } catch (error) {
    ElMessage.error('处理失败')
  }
}

// 打开规则对话框
const openRuleDialog = (rule) => {
  if (rule) {
    Object.assign(ruleForm, rule)
    ruleForm.condition = JSON.stringify(rule.condition, null, 2)
  } else {
    ruleForm.id = null
    ruleForm.ruleName = ''
    ruleForm.description = ''
    ruleForm.condition = ''
    ruleForm.enabled = 1
  }
  ruleDialogVisible.value = true
}

// 提交规则
const submitRule = async () => {
  try {
    const data = {
      ...ruleForm,
      condition: JSON.parse(ruleForm.condition)
    }
    
    const res = ruleForm.id 
      ? await updateAlarmRule(data)
      : await createAlarmRule(data)
      
    if (res.code === 200) {
      ElMessage.success('保存成功')
      ruleDialogVisible.value = false
      loadRules()
    }
  } catch (error) {
    ElMessage.error('保存失败')
  }
}

// 删除规则
const deleteRule = (rule) => {
  ElMessageBox.confirm('确定删除该规则吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(async () => {
    try {
      const res = await deleteAlarmRule(rule.id)
      if (res.code === 200) {
        ElMessage.success('删除成功')
        loadRules()
      }
    } catch (error) {
      ElMessage.error('删除失败')
    }
  })
}

// 查看详情
const viewAlarmDetail = (alarm) => {
  ElMessage.info('查看详情功能开发中...')
}

// 切换规则状态
const toggleRuleStatus = (rule) => {
  updateAlarmRule(rule).then(() => {
    ElMessage.success('状态更新成功')
  })
}

onMounted(() => {
  loadAlarms()
  loadRules()
})
</script>

<style scoped lang="scss">
.alarm-page {
  .tab-header {
    margin-bottom: 20px;
  }
}
</style>

