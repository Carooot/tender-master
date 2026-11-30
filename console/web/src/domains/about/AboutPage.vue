<template>
  <div class="about-page">
    <!-- 顶部作者与开源名片横幅 -->
    <el-card shadow="never" class="hero-card gap">
      <div class="hero-inner">
        <div class="hero-main">
          <div class="author-badge">L</div>
          <div class="hero-copy">
            <div class="hero-tags">
              <span class="hero-pill">Open Source · 开源共享</span>
              <span class="hero-pill hero-pill-sub">@Lappercn</span>
            </div>
            <h2>招投标大师 (Tender Master) · 开源理念与作者介绍</h2>
            <p>
              你好，我是 <strong>Lappercn</strong>！这套「六张网」招投标采集与数据底座，最早源于我在探索深网（Deep Web）动态 DOM 解析、非结构化公文正则提取与 DDD 架构时一点一滴打磨出的工程沉淀。与其让代码在硬盘里落灰，不如脱敏开源出来，帮更多中小企业和开发者省去底层重复造轮子的苦力。
            </p>
            <p class="hero-highlight">
              目前我个人时间充裕，如果你对<strong>招投标专项采集、AI 标讯分析、CRM / 飞书 / 钉钉商机推送改造或 AI 项目定制开发</strong>有任何想法，非常欢迎随时找我交流沟通，有项目也欢迎随时砸过来！
            </p>
          </div>
        </div>
        <div class="hero-actions">
          <el-popover placement="left" :width="220" trigger="hover">
            <template #reference>
              <el-button size="default" class="wechat-btn">
                💬 微信扫码联系作者 (lapper)
              </el-button>
            </template>
            <div class="qr-pop">
              <img :src="wechatQr" alt="作者微信二维码" class="qr-pop-img" />
              <p>微信扫一扫添加 <strong>lapper</strong><br />欢迎备注“招投标 / GitHub”</p>
            </div>
          </el-popover>
          <el-button
            type="primary"
            size="default"
            tag="a"
            href="https://github.com/Lappercn"
            target="_blank"
            rel="noopener noreferrer"
          >
            访问作者 GitHub 主页 ↗
          </el-button>
          <el-button
            size="default"
            class="repo-btn"
            tag="a"
            href="https://github.com/Lappercn/tender-master"
            target="_blank"
            rel="noopener noreferrer"
          >
            项目仓库 (欢迎点 Star ⭐) ↗
          </el-button>
          <el-button size="default" class="mail-btn" @click="copyText(EMAIL, '作者邮箱')">
            复制邮箱：{{ EMAIL }}
          </el-button>
        </div>
      </div>
    </el-card>

    <!-- 四大核心开源理念 -->
    <el-row :gutter="16" class="kpi-row">
      <el-col v-for="item in PHILOSOPHIES" :key="item.title" :xs="24" :sm="12" :md="6">
        <el-card shadow="hover" class="kpi-card idea-card" :class="item.accent">
          <div>
            <div class="idea-tag">{{ item.tag }}</div>
            <h3 class="idea-title">{{ item.title }}</h3>
            <p class="idea-desc">{{ item.desc }}</p>
          </div>
          <p class="kpi-sub idea-foot">{{ item.foot }}</p>
        </el-card>
      </el-col>
    </el-row>

    <!-- 交流合作方向 & 联系方式名片 -->
    <el-row :gutter="16" class="detail-row">
      <el-col :xs="24" :lg="14" class="detail-col">
        <el-card shadow="never" class="full-card">
          <template #header>
            <div class="bar">
              <span>欢迎技术探讨、开源共建与业务合作</span>
              <el-tag size="small" type="success" effect="light">随时在线交流</el-tag>
            </div>
          </template>
          <div class="coop-list">
            <div v-for="topic in TOPICS" :key="topic.title" class="coop-item">
              <div class="coop-dot"></div>
              <div>
                <strong>{{ topic.title }}</strong>
                <p>{{ topic.detail }}</p>
              </div>
            </div>
          </div>
          <el-alert
            class="ai-tip"
            type="info"
            show-icon
            :closable="false"
            title="二次开发小贴士：直接把根目录的 AI_GUIDE.md 喂给你的 AI 编程助手"
            description="仓库已内置《给用户与 AI 助手的一封信》（AI_GUIDE.md），按四步法写明了架构边界与定制方向，让 Cursor / Claude Code / Antigravity 顺着指南即可快速改造成贴合你自身业务的商机系统。"
          />
        </el-card>
      </el-col>

      <el-col :xs="24" :lg="10" class="detail-col">
        <el-card shadow="never" class="full-card">
          <template #header>
            <div class="bar">
              <span>作者联系方式与直达入口</span>
              <el-tag size="small" effect="plain">欢迎 Star & Follow</el-tag>
            </div>
          </template>
          <div class="wechat-card">
            <el-image
              :src="wechatQr"
              :preview-src-list="[wechatQr]"
              preview-teleported
              fit="contain"
              class="wechat-qr-img"
            />
            <div class="wechat-info">
              <div class="wechat-badge">💬 微信扫码加好友</div>
              <h4>微信昵称：lapper</h4>
              <p>对招投标采集、CRM/飞书/钉钉推送改造或 AI 开发有任何想法，欢迎直接扫码添加微信交流，有项目随时甩过来！</p>
              <span class="wechat-hint">提示：点击左侧二维码可放大查看，添加时可备注“招投标 / GitHub”</span>
            </div>
          </div>

          <el-descriptions :column="1" border>
            <el-descriptions-item label="作者 ID">
              <strong>Lappercn（微信：lapper）</strong>
            </el-descriptions-item>
            <el-descriptions-item label="GitHub 主页">
              <div class="contact-cell">
                <a :href="GITHUB_PROFILE" target="_blank" rel="noopener noreferrer" class="ext-link">
                  {{ GITHUB_PROFILE }} ↗
                </a>
                <el-button size="small" text type="primary" @click="copyText(GITHUB_PROFILE, 'GitHub 主页链接')">
                  复制
                </el-button>
              </div>
            </el-descriptions-item>
            <el-descriptions-item label="项目仓库">
              <div class="contact-cell">
                <a :href="GITHUB_REPO" target="_blank" rel="noopener noreferrer" class="ext-link">
                  {{ GITHUB_REPO }} ↗
                </a>
                <el-button size="small" text type="primary" @click="copyText(GITHUB_REPO, '项目仓库链接')">
                  复制
                </el-button>
              </div>
            </el-descriptions-item>
            <el-descriptions-item label="问题反馈">
              <div class="contact-cell">
                <a :href="GITHUB_ISSUES" target="_blank" rel="noopener noreferrer" class="ext-link">
                  GitHub Issues 交流区 ↗
                </a>
              </div>
            </el-descriptions-item>
            <el-descriptions-item label="联系邮箱">
              <div class="contact-cell">
                <a :href="`mailto:${EMAIL}`" class="ext-link">{{ EMAIL }}</a>
                <el-button size="small" type="primary" plain @click="copyText(EMAIL, '联系邮箱')">
                  一键复制
                </el-button>
              </div>
            </el-descriptions-item>
          </el-descriptions>

          <div class="quote-box">
            <p class="quote-text">
              “唯有真正置身事内、学会换位思考，才是能够长期做好一件事情的本质。如果这里的某一行代码或某一段思考曾给你带来一点启发，欢迎在 GitHub 点亮一颗 Star ⭐，我们下一程作品见！”
            </p>
            <div class="quote-compliance">
              ⚖️ 合规提示：本项目仅针对依法公开的招投标公告作技术研究与底座分享，请务必遵守目标站点协议、保持低频友好访问。
            </div>
          </div>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script setup>
import wechatQr from "../../assets/wechat_qr.jpg"
import { tell } from "../../shared/feedback.js"

const GITHUB_PROFILE = "https://github.com/Lappercn"
const GITHUB_REPO = "https://github.com/Lappercn/tender-master"
const GITHUB_ISSUES = "https://github.com/Lappercn/tender-master/issues"
const EMAIL = "shibaizhelianmeng@gmail.com"

const PHILOSOPHIES = [
  {
    tag: "01 · 破壁赋能",
    title: "打破「伪数据壁垒」，帮中小企业找商机",
    desc: "过去靠堆人力维护解析脚本、靠信息差收取高昂会员费的传统壁垒终将被 AI 冲破。把大海捞针变成精准商机交付，才能真正帮中小企业守住订单生命线。",
    foot: "从“谁爬的数据多”走向“谁更懂业务痛点”",
    accent: "",
  },
  {
    tag: "02 · 业务先行",
    title: "从「六张网」上下游反推采集颗粒度",
    desc: "水网、新型电网、算力网、通信网、地下管网、物流网背后都是庞大产业链。先定位自己在产业链的位置，才能决定该提炼电压等级、资质门槛还是预算规模。",
    foot: "先想清楚“什么噪音不该采”，拒绝数据垃圾",
    accent: "kpi-green",
  },
  {
    tag: "03 · 架构留白",
    title: "底座打好 80 分，处理域留白给 AI 二开",
    desc: "采集、去重、6 级预算漏斗、邻近窗口联系人配对与开放接口已全部就绪；而千人千面的 processing 处理域刻意留白，方便企业结合 AI 定制专属筛选规则。",
    foot: "DDD 四边界解耦 · 拒绝写死单一公司规则",
    accent: "kpi-amber",
  },
  {
    tag: "04 · 无界谦卑",
    title: "「无界 (wj_)」命名与技术平权下的谦卑",
    desc: "15 个独立脚本均以 wj_（无界）命名。技术终将走向平权，不应有高高在上的壁垒与炫技堆砌；面对飞速演进的 AI，保持对用户真实需求的敬畏与谦卑。",
    foot: "换位思考用户真正想看什么有效信息",
    accent: "kpi-purple",
  },
]

const TOPICS = [
  {
    title: "招投标数据采集与专项站点适配",
    detail: "政企采购、央国企电商平台、公共资源交易平台的 DOM 解析维护、拟人化调度与复杂场景经验交流。",
  },
  {
    title: "AI 标讯深度提炼与商机匹配打分",
    detail: "基于 processing/ 处理管道接入大模型（LLM），从复杂招标正文与附件表格中提取预算、资质要求、标段划分并自动打分。",
  },
  {
    title: "CRM / 飞书 / 钉钉 / 企微最后一公里推送",
    detail: "搭建每日招投标商机早报机器人 Webhook，或通过标准化 Open API 将高匹配度线索直推企业内部 CRM 自动派单。",
  },
  {
    title: "开源共建与问题反馈",
    detail: "使用中遇到外部网站前端改版、部署疑问或新功能建议，欢迎直接在 GitHub 提交 Issue / PR，或发邮件探讨。",
  },
]

async function copyText(value, label) {
  try {
    if (navigator.clipboard && window.isSecureContext) {
      await navigator.clipboard.writeText(value)
    } else {
      const input = document.createElement("textarea")
      input.value = value
      input.style.position = "fixed"
      input.style.opacity = "0"
      document.body.appendChild(input)
      input.focus()
      input.select()
      document.execCommand("copy")
      document.body.removeChild(input)
    }
    tell(`已复制${label}：${value}`)
  } catch {
    tell(`复制失败，请手动复制：${value}`, "warning")
  }
}
</script>

<style scoped>
.hero-card {
  border: 0 !important;
  background: linear-gradient(135deg, #0b1120 0%, #0f172a 52%, #1e3a8a 100%) !important;
  color: #f8fafc;
  box-shadow: 0 12px 28px -8px rgba(15, 23, 42, 0.35) !important;
}

.hero-inner {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 24px;
  padding: 6px 4px;
  flex-wrap: wrap;
}

.hero-main {
  display: flex;
  align-items: flex-start;
  gap: 18px;
  flex: 1;
  min-width: 280px;
}

.author-badge {
  width: 54px;
  height: 54px;
  border-radius: 14px;
  background: linear-gradient(135deg, #3b82f6 0%, #2563eb 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 24px;
  font-weight: 800;
  color: #ffffff;
  box-shadow: 0 8px 20px rgba(37, 99, 235, 0.45);
  flex-shrink: 0;
  margin-top: 2px;
}

.hero-copy h2 {
  margin: 8px 0 10px;
  font-size: 20px;
  font-weight: 700;
  color: #ffffff;
  letter-spacing: 0.3px;
}

.hero-copy p {
  margin: 0 0 8px;
  font-size: 13.5px;
  line-height: 1.75;
  color: rgba(226, 232, 240, 0.9);
}

.hero-copy p strong {
  color: #ffffff;
}

.hero-highlight {
  margin-top: 10px !important;
  padding: 8px 12px;
  border-radius: 8px;
  background: rgba(59, 130, 246, 0.16);
  border: 1px solid rgba(96, 165, 250, 0.3);
  color: #e0f2fe !important;
}

.hero-tags {
  display: flex;
  align-items: center;
  gap: 8px;
  flex-wrap: wrap;
}

.hero-pill {
  display: inline-block;
  padding: 2px 10px;
  border-radius: 999px;
  font-size: 11.5px;
  font-weight: 600;
  background: rgba(59, 130, 246, 0.25);
  color: #93c5fd;
  border: 1px solid rgba(96, 165, 250, 0.35);
}

.hero-pill-sub {
  background: rgba(255, 255, 255, 0.1);
  color: #e2e8f0;
  border-color: rgba(255, 255, 255, 0.16);
}

.hero-actions {
  display: flex;
  flex-direction: column;
  gap: 10px;
  min-width: 230px;
}

.hero-actions .el-button {
  margin-left: 0 !important;
  justify-content: center;
  font-weight: 600;
}

.repo-btn {
  background: rgba(255, 255, 255, 0.12) !important;
  border-color: rgba(255, 255, 255, 0.24) !important;
  color: #ffffff !important;
}

.repo-btn:hover {
  background: rgba(255, 255, 255, 0.2) !important;
}

.mail-btn {
  background: rgba(16, 185, 129, 0.16) !important;
  border-color: rgba(52, 211, 153, 0.38) !important;
  color: #a7f3d0 !important;
}

.mail-btn:hover {
  background: rgba(16, 185, 129, 0.28) !important;
  color: #ecfdf5 !important;
}

.wechat-btn {
  background: linear-gradient(90deg, #059669 0%, #10b981 100%) !important;
  border-color: #10b981 !important;
  color: #ffffff !important;
  box-shadow: 0 6px 16px rgba(16, 185, 129, 0.35);
}

.wechat-btn:hover {
  filter: brightness(1.06);
}

.qr-pop {
  text-align: center;
  padding: 4px 2px;
}

.qr-pop-img {
  width: 184px;
  height: auto;
  border-radius: 8px;
  display: block;
  margin: 0 auto 8px;
  border: 1px solid #e2e8f0;
}

.qr-pop p {
  margin: 0;
  font-size: 12px;
  line-height: 1.55;
  color: #334155;
}

.wechat-card {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 14px;
  margin-bottom: 16px;
  border-radius: 12px;
  background: linear-gradient(135deg, #ecfdf5 0%, #f8fafc 100%);
  border: 1px solid #a7f3d0;
}

.wechat-qr-img {
  width: 128px;
  height: 128px;
  border-radius: 10px;
  background: #ffffff;
  padding: 4px;
  border: 1px solid #d1fae5;
  box-shadow: 0 4px 12px rgba(15, 23, 42, 0.06);
  flex-shrink: 0;
  cursor: zoom-in;
}

.wechat-info h4 {
  margin: 6px 0 6px;
  font-size: 15px;
  font-weight: 700;
  color: #064e3b;
}

.wechat-info p {
  margin: 0 0 6px;
  font-size: 12.5px;
  line-height: 1.62;
  color: #334155;
}

.wechat-badge {
  display: inline-block;
  padding: 2px 8px;
  border-radius: 999px;
  font-size: 11.5px;
  font-weight: 600;
  background: #10b981;
  color: #ffffff;
}

.wechat-hint {
  display: block;
  font-size: 11.5px;
  color: #059669;
  font-weight: 500;
}

.idea-card .idea-tag {
  font-size: 11.5px;
  font-weight: 700;
  color: var(--primary-color);
  letter-spacing: 0.4px;
  margin-bottom: 6px;
}

.idea-card.kpi-green .idea-tag {
  color: #059669;
}

.idea-card.kpi-amber .idea-tag {
  color: #d97706;
}

.idea-card.kpi-purple .idea-tag {
  color: #7c3aed;
}

.idea-title {
  margin: 0 0 8px;
  font-size: 15px;
  font-weight: 700;
  color: var(--text-main);
  line-height: 1.4;
}

.idea-desc {
  margin: 0;
  font-size: 13px;
  line-height: 1.68;
  color: var(--text-regular);
}

.idea-foot {
  padding-top: 10px;
  margin-top: 12px !important;
  border-top: 1px dashed var(--border-subtle);
  font-weight: 500;
}

.detail-row {
  display: flex;
  flex-wrap: wrap;
}

.detail-col {
  display: flex;
  margin-bottom: 16px;
}

.full-card {
  width: 100%;
}

.coop-list {
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.coop-item {
  display: flex;
  align-items: flex-start;
  gap: 12px;
  padding: 12px 14px;
  border-radius: 10px;
  background: #f8fafc;
  border: 1px solid var(--border-subtle);
}

.coop-dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background: var(--primary-color);
  margin-top: 7px;
  flex-shrink: 0;
}

.coop-item strong {
  display: block;
  font-size: 14px;
  color: var(--text-main);
  margin-bottom: 4px;
}

.coop-item p {
  margin: 0;
  font-size: 13px;
  line-height: 1.65;
  color: var(--text-regular);
}

.ai-tip {
  margin-top: 16px;
}

.contact-cell {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 8px;
  flex-wrap: wrap;
}

.ext-link {
  color: var(--primary-color);
  text-decoration: none;
  font-weight: 500;
  word-break: break-all;
}

.ext-link:hover {
  text-decoration: underline;
}

.quote-box {
  margin-top: 16px;
  padding: 14px 16px;
  border-radius: 10px;
  background: linear-gradient(180deg, #eff6ff 0%, #f8fafc 100%);
  border: 1px solid #bfdbfe;
}

.quote-text {
  margin: 0 0 10px;
  font-size: 13px;
  line-height: 1.75;
  color: #1e3a8a;
  font-weight: 500;
}

.quote-compliance {
  font-size: 12px;
  line-height: 1.6;
  color: var(--text-muted);
  padding-top: 8px;
  border-top: 1px dashed #cbd5e1;
}
</style>
