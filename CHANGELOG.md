[English Version](./CHANGELOG-EN.md) | [**中文版**](./CHANGELOG.md)

# 更新日志

## 1.0.10 (2026-12-21)
- 新增 `WEB_VIEW_META_VIEWPORT_ENABLED` 配置，默认 `true`，让 WebView 显式遵循 H5 的 viewport meta 标签，改善平板横竖屏适配。此默认行为可能改变现有页面布局；需要关闭时，在 `config.json` 中设为 `false`


## 1.0.9 (2026-11-24)
- App 插件新增 `openAppGallery()`，可打开当前应用的 AppGallery 详情页，调用失败时 Promise 会被拒绝，并附带可读的错误消息
- 点击站外 HTTP(S) 链接时，可交给系统浏览器打开并保留原页面。使用可选配置 `APP_ALLOW_NAVIGATION` 让指定域名留在 WebView
- 处理 WebView 注册 JS 代理、读取和执行客户端脚本时的失败。脚本初始化成功后再发送消息端口握手


## 1.0.8 (2026-08-06)
- 修复移除某事件最后一个监听器后，插件仍把该事件当作有监听者，继续向 H5 发送
- 日志增加级别控制，默认跟随 `Config.IS_DEBUG`，release 包中 `debug()` 不再输出，可用 `ILogger.setLevel(LogLevel.X)` 调整
- 修复日志 `fatal()` 实际以 debug 级别输出的问题
- `getLogger` 支持只传 tag


## 1.0.7 (2026-08-03)
- 修复 ArkTS `async` 插件方法返回的 Promise 跨到 JS 后不符合 Promise 规范的问题：`.then()` 回调里抛出的异常会被吞掉，派生对象 resolve 成 `null`，导致依赖链式 `.then(onOk, onErr)` 的代码（例如自定义 axios adapter）丢失全部非 2xx 响应
- `Cloak.plugins[name]` 改为暴露一层 facade，插件方法的返回值统一为原生 Promise；`window._cloak_plugin_*` 仍是桥注入的原始对象，不要直接使用
- `CloakPlugin` 的 `_name` 改为可选，未赋值时回退到类名


## 1.0.6 (2026-03-21)
- 新增内置插件 `App`，提供物理返回键处理和应用退出能力
- 新增内置插件 `Device`，提供设备信息和系统语言获取能力
- 新增 `Cloak.onBackPress()` 静态方法，用于处理物理返回键
- `PluginManager` 新增 `getPlugin<T>()` 泛型方法


## 1.0.5 (2025-04-11)
- 增加静态属性 `Cloak.CONFIG`，用于获取当前配置
- 改变静态属性 `Cloak.APP_CONTEXT`，为 `Cloak.APP_ABILITY` 原 context 可通过 `Cloak.getAbility().context` 获得
- 增加静态方法 `Cloak.isStartupCompleted()`，用于判断应用是否启动完成
- `CloakPlugin` 增加生命周期函数 `beforeRegister`, `afterRegister`, `onAttach`
- 增加日志模块


## 1.0.4 (2025-03-13)
- 支持事件机制、消息机制

## 1.0.3 (2025-02-27)
- 配置文件增加 `APP_USE_REAL_HOST_RESOURCE`，控制是否加载真实 `APP_HOST` 所配置的远程资源，否则用 `APP_FOLDER` 配置的本地资源目录
- 若请求路径不存在静态资源，则自动回退到加载 index.html

## 1.0.2 (2025-02-26)
- 配置文件增加 `WEB_VIEW_USE_APP_PERMISSION`，控制 WebView 是否使用应用权限，不再出现授权提示

## 1.0.1 (2025-02-25)
- 增加默认 index.html 页，快速启动项目

## 1.0.0 (2025-02-25)
- 实现 JavaScript 与 HarmonyOS 原生通信机制
- 建立基础插件开发体系
