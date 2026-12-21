[**English Version**](./README-EN.md) | [中文版](./README.md)

# **Cloak** - Hybrid Development Framework for HarmonyOS

**Cloak** is a lightweight hybrid development framework for **HarmonyOS**, inspired by [Cordova](https://cordova.apache.org/) and [Capacitor](https://capacitorjs.com/), but with **simpler implementation** and **better performance**.

Enables rapid conversion of web applications to native HarmonyOS apps with plugin-based native API access.

---

## Core Features

- **Quick Packaging**
  Compile H5/web apps into HarmonyOS applications within minutes

- **Native API Access**
  Extend functionality through HarmonyOS native plugins

- **Optimized WebView**
  High-performance WebView container with hardware acceleration

- **Plugin Development**
  Easily create HarmonyOS native plugins using TypeScript/ArkTS

---

## Important Notes

- **No Compatibility** with existing Cordova/Capacitor plugins
  All plugins must be **redeveloped** using HarmonyOS native APIs

### Built-in Plugins

- **[App](https://github.com/WisdomGardenInc/Cloak/blob/master/docs/plugins/App/README-EN.md)**

  Provides app lifecycle and hardware event handling. No separate installation required.

- **[Device](https://github.com/WisdomGardenInc/Cloak/blob/master/docs/plugins/Device/README-EN.md)**

  Provides device information and system language. No separate installation required.
  
### Existing Plugins

See **[CloakPlugins](https://github.com/WisdomGardenInc/CloakPlugins/blob/master/README-EN.md#plugin-list)** for the official plugin list and installation instructions.

---

## Getting Started

### Run Demo App
1. **Create EmptyAbility Project**
  
   Follow official guide: [Building the First ArkTS Application in Stage Model](https://developer.huawei.com/consumer/en/doc/harmonyos-guides-V5/start-with-ets-stage-V5)


2. **Install Cloak Framework**
   ```bash
   ohpm install @wisdomgarden/cloak
   ```
   The built-in demo will be automatically available.

---

### Integrate Your Web App
3. **Create Config File**

   Add any fields you want to customize to `entry/src/main/resources/rawfile/config.json`. Use `{}` to keep the defaults.

   ```json
   {
     "APP_FOLDER": "www",
     "APP_HOST": "http://localhost",
     "APP_IDENTITY_USER_AGENT": "YourAppName/HarmonyOS",
     "IS_DEBUG": false,
     "WEB_VIEW_USE_APP_PERMISSION": true,
     "WEB_VIEW_META_VIEWPORT_ENABLED": true,
     "APP_USE_REAL_HOST_RESOURCE": false
   }
   ```

   | Field | Type | Default | Description |
   | --- | --- | --- | --- |
   | `APP_FOLDER` | `string` | `"www"` | Directory under `rawfile` containing the bundled web assets. |
   | `APP_HOST` | `string` | `"http://localhost"` | WebView entry URL. Pages on this origin can open in the WebView. |
   | `APP_ALLOW_NAVIGATION` | `string[]` | None | Optional. Keeps specified external hosts, such as `["help.example.com"]`, in the WebView. Hostnames match exactly. Enter them without a scheme, port, or path. Other intercepted links are handed to the system. |
   | `APP_IDENTITY_USER_AGENT` | `string` | `"Cloak/HarmonyOS"` | App identifier appended to the WebView User-Agent, such as `"YourAppName/HarmonyOS"`. |
   | `IS_DEBUG` | `boolean` | `false` | Set to `true` to enable WebView debugging and debug-level logging. |
   | `WEB_VIEW_USE_APP_PERMISSION` | `boolean` | `true` | When `true`, WebView geolocation and other permission requests proceed directly to authorization. When `false`, Cloak shows a confirmation dialog first. |
   | `WEB_VIEW_META_VIEWPORT_ENABLED` | `boolean` | `true` | Controls whether WebView honors the HTML viewport meta tag. Set to `false` to disable. Explicitly enabled by default, including when the User-Agent lacks `Mobile`; this may change existing tablet layouts. |
   | `APP_USE_REAL_HOST_RESOURCE` | `boolean` | `false` | When `true`, the WebView requests resources from `APP_HOST`. When `false`, Cloak tries to load them from the bundled `APP_FOLDER`. |


4. **Deploy Web Assets**

   Copy your web app (must contain **index.html**) to `entry/src/main/resources/rawfile/www`


5. **Initialize Framework**
   
   Modify `entry/src/main/ets/entryability/EntryAbility.ets`, add following code to `onCreate` method:
   
   ```typescript
   import { Cloak } from '@wisdomgarden/cloak';
   
   onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {
      // ...
      
      const cloak = new Cloak(this)
      // cloak.addPlugins([
      //   new CloakPluginPermission(),
      //   new CloakPluginInAppBrowser(),
      // ])
   }
   ```
   
   Modify `entry/src/main/ets/pages/Index.ets`, show the webview:
   
   ```typescript
   import { CloakWebview } from "@wisdomgarden/cloak"
   
   @Entry
   @Component
   struct CloakIndex {
      build() {
         Column() {
            CloakWebview()
         }
      }
   }
   ```


6. **Debug & Run**

   Use DevEco Studio for real-time debugging


7. **Adapting H5 Capabilities**

   At this point, with the help of **[CloakPluginPermission](https://github.com/WisdomGardenInc/CloakPlugins/blob/master/plugins/CloakPluginPermission/README-EN.md)** to obtain system permissions, Cloak can now adapt to the majority of capabilities required by H5 applications. For example, `navigator.mediaDevices`, `input (capture, file)`, `navigator.geolocation`, `indexedDB`, etc. Please refer to the [Demo](https://github.com/WisdomGardenInc/Cloak/tree/master/entry/src/main/resources/rawfile/www) for more details.


8. **Plugin Development**

   Develop custom plugins or find community plugins via [OHPM registry](https://ohpm.openharmony.cn)

## Building and Testing

For demo checks, HAR and npm build commands, and publishing steps, see the [build, test, and release guide](https://github.com/WisdomGardenInc/Cloak/blob/master/docs/RELEASING.md#building-testing-and-releasing-cloak).

## Example

Complete the [Getting Started](#getting-started) steps, and refer to: https://github.com/WisdomGardenInc/Cloak for more details.
