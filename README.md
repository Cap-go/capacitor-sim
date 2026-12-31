<a id="capgocapacitor-sim"></a>
# Capacitor SIM Plugin

Read SIM card details in your Capacitor app, including carrier, country and network codes, with multiple active subscriptions on Android. `@capgo/capacitor-sim` is a Capacitor plugin for iOS and Android, usable in Ionic and plain Capacitor apps.

<a href="https://capgo.app/?ref=plugin_sim"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-sim" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_sim">➡️ Get started for free</a></h2>
  <p>14-day free trial</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_sim) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-sim` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-sim to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_sim) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_sim)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-sim/main/assets/github-social-preview.png" alt="Capacitor SIM plugin for Ionic and Capacitor apps: carrier info and SIM card details on iOS and Android" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Carrier and SIM card info**: `getSimCards()` returns SIM records with carrier name, ISO country code, MCC and MNC for each detected card.
- **Android subscriptions**: one entry per active subscription with its slot index and, when available, the phone number.
- **Permissions**: `checkPermissions()` and `requestPermissions()` for phone state access on Android.
- **iOS**: carrier data from Core Telephony. On iOS 16.4 and later the system may return `65535`, `--` or empty strings instead of real values.
- **Platforms**: iOS and Android. Not available on web.

## Documentation

Read the full [Capacitor SIM plugin documentation](https://capgo.app/docs/plugins/sim/) on the Capgo docs.

<a id="compatibility"></a>
## Capacitor version compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

## Migrating from v8 to v9

v9 of `@capgo/capacitor-sim` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-sim@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

<a id="install"></a>
## Install the Capacitor SIM plugin

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-sim` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-sim
npx cap sync
```

## Usage

```ts
import { Sim } from '@capgo/capacitor-sim';

const loadSimCards = async () => {
  const { simCards } = await Sim.getSimCards();

  return simCards;
};
```

The returned `simCards` array contains carrier information for each detected SIM. On Android the list also exposes the `subscriptionId` and `simSlotIndex` values so you can correlate entries across platform APIs.

### iOS 16.4+ limitations

Starting with iOS 16.4 Apple restricts access to several carrier fields returned by CoreTelephony. On devices running iOS 16.4 or newer the plugin may return placeholder values such as `65535`, `--`, or empty strings for `carrierName`, `isoCountryCode`, `mobileCountryCode`, and `mobileNetworkCode`. This behaviour is handled at the OS level and is tracked upstream in [jonz94/capacitor-sim#8](https://github.com/jonz94/capacitor-sim/issues/8); there is currently no known workaround besides relying on Android data or older iOS versions.

<a id="api"></a>
## Capacitor SIM plugin API

<docgen-index>

* [`getSimCards()`](#getsimcards)
* [`checkPermissions()`](#checkpermissions)
* [`requestPermissions()`](#requestpermissions)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)
* [Type Aliases](#type-aliases)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Capacitor SIM Plugin for retrieving information from device SIM cards.

This plugin provides access to SIM card information such as carrier name,
country code, mobile network codes, and more. Supports dual-SIM devices.

### getSimCards()

```typescript
getSimCards() => Promise<GetSimCardsResult>
```

Get information from the device's SIM cards.

Retrieves details about all SIM cards installed in the device.
On dual-SIM devices, returns information for both SIM cards.
Requires READ_PHONE_STATE permission on Android.

**Returns:** <code>Promise&lt;<a href="#getsimcardsresult">GetSimCardsResult</a>&gt;</code>

**Since:** 1.0.0

--------------------


### checkPermissions()

```typescript
checkPermissions() => Promise<PermissionStatus>
```

Check permission to access SIM card information.

Checks if the app has permission to read SIM card data.
On Android, checks READ_PHONE_STATE permission.
On iOS, the status is always granted.
On Web, the status is always denied.

**Returns:** <code>Promise&lt;<a href="#permissionstatus">PermissionStatus</a>&gt;</code>

**Since:** 1.0.0

--------------------


### requestPermissions()

```typescript
requestPermissions() => Promise<PermissionStatus>
```

Request permission to access SIM card information.

Prompts the user to grant permission to read SIM card data.
On Android, requests READ_PHONE_STATE permission.
On iOS, the status is always granted without prompting.
On Web, the status remains denied.

**Returns:** <code>Promise&lt;<a href="#permissionstatus">PermissionStatus</a>&gt;</code>

**Since:** 1.0.0

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version.

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

**Since:** 1.0.0

--------------------


### Interfaces


#### GetSimCardsResult

Result returned by {@link SimPlugin.getSimCards}.

| Prop           | Type                   |
| -------------- | ---------------------- |
| **`simCards`** | <code>SimCard[]</code> |


#### SimCard

A SIM card description.

| Prop                    | Type                 | Description                                                                                                                                                                                 | Since |
| ----------------------- | -------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----- |
| **`number`**            | <code>string</code>  | Android only: Phone number for this SIM slot, when available.                                                                                                                               | 1.0.0 |
| **`subscriptionId`**    | <code>string</code>  | Android only: Unique subscription identifier.                                                                                                                                               | 1.1.0 |
| **`simSlotIndex`**      | <code>number</code>  | Android only: Physical SIM slot index for this subscription.                                                                                                                                | 1.1.0 |
| **`allowsVOIP`**        | <code>boolean</code> | iOS only: Indicates whether the carrier supports VoIP.                                                                                                                                      | 1.0.0 |
| **`carrierName`**       | <code>string</code>  | Display name of the cellular service provider. On iOS 16.4+ the system may return placeholder values such as `--`. See https://github.com/jonz94/capacitor-sim/issues/8 for details.        | 1.0.0 |
| **`isoCountryCode`**    | <code>string</code>  | ISO 3166-1 alpha-2 country code of the service provider. On iOS 16.4+ the system may return an empty string or `--`. See https://github.com/jonz94/capacitor-sim/issues/8 for details.      | 1.0.0 |
| **`mobileCountryCode`** | <code>string</code>  | Mobile Country Code (MCC) of the service provider. On iOS 16.4+ the system may return placeholder values such as `65535`. See https://github.com/jonz94/capacitor-sim/issues/8 for details. | 1.0.0 |
| **`mobileNetworkCode`** | <code>string</code>  | Mobile Network Code (MNC) of the service provider. On iOS 16.4+ the system may return placeholder values such as `65535`. See https://github.com/jonz94/capacitor-sim/issues/8 for details. | 1.0.0 |


#### PermissionStatus

Result of a permission check or request.

| Prop              | Type                                                        |
| ----------------- | ----------------------------------------------------------- |
| **`readSimCard`** | <code><a href="#permissionstate">PermissionState</a></code> |


### Type Aliases


#### PermissionState

<code>'prompt' | 'prompt-with-rationale' | 'granted' | 'denied'</code>

</docgen-api>
