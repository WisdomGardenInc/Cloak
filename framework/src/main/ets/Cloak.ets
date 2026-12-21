import { CloakPlugin } from './plugin/CloakPlugin';
import PluginManager from './plugin/PluginManager';
import { UIAbility } from '@kit.AbilityKit';
import { util } from '@kit.ArkTS';
import Config, { APPConfig } from './Config';
import AppPlugin from './plugin/App';

export default class Cloak {
  private static APP_ABILITY: UIAbility;
  public static SAFE_TOP = 32;
  public static SAFE_BOTTOM = 28;
  private static CONFIG: APPConfig;
  private static IS_STARTUP_COMPLETED = false;

  constructor(uiAbility: UIAbility, plugins?: CloakPlugin[]) {
    Cloak.APP_ABILITY = uiAbility;
    this.parseConfig();
    if (plugins) {
      this.addPlugins(plugins);
    }
  }

  public static getAbility() {
    return Cloak.APP_ABILITY;
  }

  public static getConfig() {
    return Cloak.CONFIG;
  }

  public static setStartupCompleted() {
    Cloak.IS_STARTUP_COMPLETED = true;
  }

  public static isStartupCompleted() {
    return Cloak.IS_STARTUP_COMPLETED;
  }

  public static onBackPress(): boolean {
    const plugin = PluginManager.getPlugin<AppPlugin>('App');
    if (plugin) {
      plugin.fireBackButton();
      return true;
    }
    return false;
  }

  public addPlugins(plugins: CloakPlugin[]) {
    plugins.forEach(plugin => {
      PluginManager.addPlugin(plugin)
    })
  }

  private parseConfig() {
    const content = Cloak.APP_ABILITY.context.getApplicationContext()
      .resourceManager
      .getRawFileContentSync('config.json');

    const textDecoder = util.TextDecoder.create('utf-8', {
      ignoreBOM: true
    });
    const config = JSON.parse(textDecoder.decodeToString(content)) as Partial<APPConfig>

    Config.APP_FOLDER = config.APP_FOLDER ?? Config.APP_FOLDER;
    Config.APP_HOST = config.APP_HOST ?? Config.APP_HOST;
    const allowedHosts = config.APP_ALLOW_NAVIGATION;
    Config.APP_ALLOW_NAVIGATION = Array.isArray(allowedHosts)
      ? allowedHosts.filter(host => typeof host === 'string').map(host => host.trim().toLowerCase())
      : undefined;
    Config.APP_IDENTITY_USER_AGENT = config.APP_IDENTITY_USER_AGENT ?? Config.APP_IDENTITY_USER_AGENT;
    Config.IS_DEBUG = config.IS_DEBUG ?? Config.IS_DEBUG;
    Config.WEB_VIEW_USE_APP_PERMISSION = config.WEB_VIEW_USE_APP_PERMISSION ?? Config.WEB_VIEW_USE_APP_PERMISSION;
    Config.WEB_VIEW_META_VIEWPORT_ENABLED = config.WEB_VIEW_META_VIEWPORT_ENABLED ?? Config.WEB_VIEW_META_VIEWPORT_ENABLED;
    Config.APP_USE_REAL_HOST_RESOURCE = config.APP_USE_REAL_HOST_RESOURCE ?? Config.APP_USE_REAL_HOST_RESOURCE;

    Cloak.CONFIG = Config;
  }
}
