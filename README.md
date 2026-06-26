# plist_surgeon plugin
_The all-in-one tool to edit iOS configuration files from one plugin._

[![Gem Version](https://badge.fury.io/rb/fastlane-plugin-plist_surgeon.svg)](https://badge.fury.io/rb/fastlane-plugin-plist_surgeon)

## Getting Started

This project is a [_fastlane_](https://github.com/fastlane/fastlane) plugin. To get started with `fastlane-plugin-plist_surgeon`, add it to your project by running:

```bash
fastlane add_plugin plist_surgeon
```

## About plist_surgeon

Edit .plist, .entitlements or .xcprivacy files for any reason as part of your pipeline.

## Actions

### plist_surgeon

Edit a `.plist` file.

```rb
plist_surgeon(
  path: "./Info.plist",
  key: "CFBundleShortVersionString",
  value: "1.2.3"
)
```

| Parameter | Description                                               | Required | Default |
|-----------|-----------------------------------------------------------|----------|---------|
| `path`    | The path to the plist file                                | Yes      |         |
| `key`     | The key to update (supports dot notation for nested keys) | Yes      |         |
| `value`   | The value to set                                          | Yes      |         |

### entitlements_surgeon

Edit an `.entitlements` file.

```rb
entitlements_surgeon(
  path: "./App.entitlements",
  key: "aps-environment",
  value: "production"
)
```

| Parameter | Description                                               | Required | Default |
|-----------|-----------------------------------------------------------|----------|---------|
| `path`    | The path to the entitlements file                         | Yes      |         |
| `key`     | The key to update (supports dot notation for nested keys) | Yes      |         |
| `value`   | The value to set                                          | Yes      |         |

### privacy_surgeon

Edit an `.xcprivacy` file.

```rb
privacy_surgeon(
  path: "./PrivacyInfo.xcprivacy",
  key: "NSPrivacyTracking",
  value: false
)
```

| Parameter | Description                                               | Required | Default |
|-----------|-----------------------------------------------------------|----------|---------|
| `path`    | The path to the xcprivacy file                            | Yes      |         |
| `key`     | The key to update (supports dot notation for nested keys) | Yes      |         |
| `value`   | The value to set                                          | Yes      |         |

### plist_surgeon_delete

Delete a key from a `.plist` file.

```rb
plist_surgeon_delete(
  path: "./Info.plist",
  key: "CFBundleAlternateIcons"
)
```

| Parameter | Description                                               | Required | Default |
|-----------|-----------------------------------------------------------|----------|---------|
| `path`    | The path to the plist file                                | Yes      |         |
| `key`     | The key to delete (supports dot notation for nested keys) | Yes      |         |

### Complex Values

You can set complex values (Arrays or Hashes) by passing a JSON string. This is especially useful when running from the command line.

```bash
fastlane run plist_surgeon \
  path:"Info.plist" \
  key:"CFBundleIcons" \
  value:'{"CFBundlePrimaryIcon":{"CFBundleIconFiles":["AppIcon"]}}'
```

### Array Search Syntax

When dealing with arrays of dictionaries, you can use the `(key=value)` syntax to find the correct element instead of relying on a fixed index.

For example, given an `Info.plist` with:

```xml
<key>service_api_key</key>
<array>
  <dict>
    <key>test</key>
    <string>other_app</string>
    <key>live</key>
    <string>old_key_1</string>
  </dict>
  <dict>
    <key>test</key>
    <string>my_app</string>
    <key>live</key>
    <string>old_key_2</string>
  </dict>
</array>
```

You can update the `live` key for the dictionary where `test` is `my_app`:

```rb
plist_surgeon(
  path: "Info.plist",
  key: "service_api_key.(test=my_app).live",
  value: "new_live_key"
)
```

### Run tests for this plugin

To run both the tests, and code style validation, run

```
rake
```

To automatically fix many of the styling issues, use
```
rubocop -a
```

### Issues and Feedback

For any other issues and feedback about this plugin, please submit it to this repository.

### Troubleshooting

If you have trouble using plugins, check out the [Plugins Troubleshooting](https://docs.fastlane.tools/plugins/plugins-troubleshooting/) guide.

### Using _fastlane_ Plugins

For more information about how the `fastlane` plugin system works, check out the [Plugins documentation](https://docs.fastlane.tools/plugins/create-plugin/).

### About _fastlane_

_fastlane_ is the easiest way to automate beta deployments and releases for your iOS and Android apps. To learn more, check out [fastlane.tools](https://fastlane.tools).
