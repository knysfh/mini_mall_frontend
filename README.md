# 积分商城前端 (Flutter + BLoC)

这是一个基于 Flutter 和 BLoC 状态管理模式构建的多端（Linux, iOS, Android, Web, Windows, MacOS）应用，项目包含了一套完整的用户认证流程和基础的应用设置功能，旨在为新的 Flutter 项目提供一个清晰、可扩展、高质量的模板。

## ✨ 功能特性

- **用户认证**:
  - 登录 (Login)
  - 注册 (Register)
  - 状态持久化 (`flutter_secure_storage`)
- **国际化 (i18n)**:
  - 支持中/英文语言切换。
  - 使用 Flutter 官方的 `intl` 包，易于扩展更多语言。
- **主题切换**:
  - 支持明亮（Light）与暗黑（Dark）模式一键切换。
  - 主题配置持久化，下次打开应用时保持用户选择。
- **清晰的架构**:
  - 采用 **BLoC** (Business Logic Component) 作为状态管理方案，实现业务逻辑与 UI 的分离。
  - **Feature-First** (按功能组织) 的目录结构，使项目结构清晰，易于维护和团队协作。
  - **依赖注入 (DI)**: 使用 `get_it` 或类似工具管理依赖关系。
- **多端适配**:
  - 响应式布局，确保在手机、平板、网页和桌面上都有良好的用户体验。
- **导航管理**:
  - 使用 `GoRouter` 进行声明式路由管理，使导航逻辑更清晰。
- **设备信息**:
  - 使用 `device_info_plus` 获取设备信息，便于控制设备登录数量。

## 📸 应用截图

- 登录页

![login_screen](screenshots/login_screen.png)

- 注册页

![register_screen](screenshots/register_screen.png)

- 主页

![home_screen](screenshots/home_screen.png)

- 设置主题

![theme_dark](screenshots/theme_dark.png)

![theme_light](screenshots/theme_light.png)

- 设置语言

![language_zh](screenshots/language_zh.png)

![language_en](screenshots/language_en.png)


## 🚀 技术栈

_项目配套的后端服务[mini_mall_backend](https://github.com/knysfh/mini_mall_backend)_

- **框架**: [Flutter](https://flutter.dev/)
- **状态管理**: [flutter_bloc](https://pub.dev/packages/flutter_bloc)
- **依赖注入**: [get_it](https://pub.dev/packages/get_it)
- **路由管理**: [go_router](https://pub.dev/packages/go_router)
- **HTTP 请求**: [dio](https://pub.dev/packages/dio)
- **数据持久化**: [flutter_secure_storage](https://pub.dev/packages/flutter_secure_storage)
- **国际化**: [intl](https://pub.dev/packages/intl)

## ⚙️ 快速开始

### 1. 环境准备

确保你已经安装了 [Flutter SDK](https://flutter.dev/docs/get-started/install) (建议使用 3.32.8 )。

### 2. 克隆项目

```bash
git clone https://github.com/knysfh/mini_mall_frontend.git
cd mini_mall_frontend
```

### 3. 安装依赖

```bash
flutter pub get
```

### 4. 运行应用

选择你的目标设备（或 Chrome 浏览器）并运行：

```bash
flutter run
```

## 📖 项目参考 (Acknowledgements)

- [Flutter-Actix-App](https://github.com/thomassimmer/Flutter-Actix-App)
