# AI驱动线上课程系统

一个基于Spring Boot和Vue 3的在线课程管理系统，支持视频播放、课程管理、用户认证等功能。

## 技术栈

### 后端
- Spring Boot 3.2.0 (Java 17)
- Spring Data JPA
- Spring Security (JWT认证)
- MySQL
- Maven

### 前端
- Vue 3
- Vite
- Element Plus
- Pinia
- Axios

## 功能特性
- 用户认证与授权（学生/教师/管理员）
- 课程、章节、视频管理
- 支持原生视频和B站视频播放
- 弹幕功能
- 视频播放控制

## 快速开始

### 环境要求
- Java 17+
- Node.js 16+
- MySQL 8.0+
- Maven 3.6+

### 1. 数据库配置

1. 创建MySQL数据库：
```sql
CREATE DATABASE online_course_system DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

2. 修改后端配置文件 `backend/src/main/resources/application.properties` 中的数据库连接信息：
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/online_course_system?useUnicode=true&characterEncoding=utf8&useSSL=false&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true
spring.datasource.username=your_mysql_username
spring.datasource.password=your_mysql_password
```

### 2. 启动后端服务

```bash
cd backend
./mvnw spring-boot:run
```

后端服务将在 `http://localhost:8085/api` 启动。

### 3. 启动前端服务

```bash
cd frontend
npm install
npm run dev -- --host
```

前端服务将在 `http://localhost:3000` 启动，同时支持网络访问。

### 4. 访问系统

打开浏览器访问：`http://localhost:3000`

默认管理员账号：
- 用户名：admin
- 密码：admin123

## 项目结构

```
.
├── backend/          # 后端代码
│   ├── src/          # 源代码
│   └── pom.xml       # Maven配置
├── frontend/         # 前端代码
│   ├── src/          # 源代码
│   └── package.json  # npm配置
└── README.md         # 项目说明
```

## 核心功能说明

### 课程管理
- 创建、编辑、删除课程
- 管理课程章节和视频
- 支持课程分类和难度设置

### 视频播放
- 支持原生视频播放
- 支持B站视频嵌入播放
- 视频播放控制（播放/暂停/快进/快退）
- 弹幕功能

### 用户权限
- 学生：浏览课程和观看视频
- 教师：创建和管理课程
- 管理员：系统管理和用户管理

## 常见问题

### 1. 视频无法播放
- 检查视频URL是否正确
- 对于B站视频，确保URL格式正确（支持BV号）

### 2. 数据库连接失败
- 检查数据库配置是否正确
- 确保MySQL服务正在运行
- 确保数据库和用户已正确创建

### 3. 前端无法访问后端API
- 检查后端服务是否正常启动
- 检查跨域配置是否正确

## 开发说明

### 后端开发
1. 代码位于 `backend/src/main/java/org/example/backend/`
2. 主要功能模块：
   - 课程管理：`CourseController`
   - 章节管理：`CourseChapterController`
   - 用户认证：`AuthController`

### 前端开发
1. 代码位于 `frontend/src/`
2. 主要组件：
   - 视频播放器：`VideoPlayer.vue`
   - 课程列表：`CourseList.vue`
   - 用户登录：`Login.vue`

## 许可证

MIT License
