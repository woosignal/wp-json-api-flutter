## [5.0.4] - 2027-01-01

* Updated the copyright holder from WooSignal Ltd to Mettic Ltd

## [5.0.3] - 2027-01-01

* Updated the license year to 2027

## [5.0.2] - 2026-10-12

* Update links to the WP JSON API plugin page and documentation on woosignal.com

## [5.0.1] - 2026-10-12

* Allow `flutter_secure_storage` 11, so the package installs alongside current Nylo 7 (`nylo_support` 7.30+) and `woosignal` 4.5+

## [5.0.0] - 2026-10-12

Requires the WP JSON API WordPress plugin **5.0 or later**. All requests now use the plugin's `wpapp/v4` API. See "Migrating from 4.x" in the README.

### Breaking changes
* All requests go to `/wp-json/wpapp/v4/...`. The v3 routes are no longer used
* The token is sent in the `Authorization: Bearer` and `X-WPApp-Token` headers, never in the request body
* Removed nonce support: `wpNonce()`, `wpNonceVerify()`, `WPNonceResponse`, `WPNonceVerifiedResponse`, `WPRouteType.AuthNonce` and `WPRouteType.AuthVerify`
* Removed `wpUserAddRole()`, `wpUserRemoveRole()`, `WPUserAddRoleResponse`, `WPUserRemoveRoleResponse`, `WPRouteType.UserAddRole` and `WPRouteType.UserRemoveRole`. Roles must be managed on the server
* `wpLogin()` sends a single `login` field. Pass `login:` (username or email), or `email:` / `username:` as before. Removed the `authType` parameter and the `WPAuthType` enum
* `wpLogin()`, `wpRegister()` and `wcRegister()`: replaced `tokenExpiryAt` / `expiry` with `expiresIn` (seconds) and added `deviceName`
* `wpRegister()` and `wcRegister()`: replaced `args` with `firstName`, `lastName` and `metaData` (allow-listed keys only). The username is no longer generated on the device; the server generates one when it is empty
* `wpResetPassword()` requires `currentPassword`
* `wpUserDelete()` requires `password`. Removed `reassign`
* `wpLogout()` now calls `POST /auth/logout` to revoke the token, then clears the stored user even if the request fails. Returns `Future<bool>` (true if the server revoked the token)
* `WPUserLoginResponse.data` and `WPUserRegisterResponse.data` are the v4 Auth object: `token`, `expiresAt` and `user`. Replaces `userId`, `userToken`, `expiry`, `email`, `username`, `firstName`, `lastName`, `avatar` and `createdAt`
* `WPUserInfoResponse.data`: removed `userNicename` and `userStatus`; `metaData` only contains allow-listed keys
* `WPUserInfoUpdatedResponse.data` is the updated user and `WCCustomerUpdatedResponse.data` is the updated customer
* `wcUpdateCustomerInfo()`: removed `shippingEmail` (not a WooCommerce shipping field)
* `WpMetaData.unique` is now a `bool?`
* `wpGetUserInfo()`, `wcCustomerInfo()` and `wcPointsAndRewardsUser()` use `GET`
* A request is successful only on an HTTP 2xx response. Errors throw typed exceptions mapped from the WordPress REST error `code` (see the README)
* `WPJsonAPI.wpUserLoggedIn()` returns false when the stored token has expired, or has no expiry (a session saved by 4.x), so users log in again once after upgrading
* Removed `InvalidNonceException`, `EmptyUsernameException`, `ExistingUserLoginException` (use `UsernameTakenException`), `ExistingUserEmailException` (use `UserAlreadyExistException`) and `InvalidUsernameException` (use `InvalidCredentialsException`)

### Added
* Exceptions: `InvalidCredentialsException`, `LoginBlockedException`, `PrivilegedUserException`, `TooManyAttemptsException` (with `retryAfter`), `RegistrationDisabledException`, `WeakPasswordException`, `MetaKeyNotAllowedException` (with `key`), `PointsAndRewardsNotFoundException`, `WPServerException` (with `code`, `status` and `data`) and `WPNetworkException` (no response from the server)
* Existing exceptions accept the server's message, and all exceptions implement `toString()`
* `WpUser.expiresAt`, `WpUser.expiresAtDateTime`, `WpUser.isTokenExpired` and `WPJsonAPI.wpUserTokenExpiresAt()`
* `WPRouteType.UserLogout`
* `WCCustomerInfoResponse.data`: `id`, `createdAt` and `shipping.phone`

### Fixed
* `meta_data` sent as an empty JSON list (`[]`) no longer throws, and `toJson()` writes `meta_data` back as a map
* Passwords and tokens are hidden in debug logs
* Logging out without Nylo now clears flutter_secure_storage instead of only `NyStorage`

## [4.3.8] - 2026-09-12

### Changed
* Added `analysis_options.yaml` using the `vibe_check` Nylo lint preset
* Resolved analyzer lints across the package and tests: explicit type annotations, null-aware assignments, braces in flow control, initializing formals and an unnamed `library` directive
* `WPAppNetworkManager.wpLogout()` now declares a `Future<void>` return type
* Dependency updates: `dio` ^5.9.2, `nylo_support` ^7.17.0
* Dev dependency updates: `mockito` ^5.6.4, `build_runner` ^2.13.1

### Fixed
* Fixed `getMetaDataArrayWhere` doc comments rendering `List<dynamic>` as HTML

## [4.3.7] - 2026-02-10

### Fixed
* Fixed `WCCustomerUpdatedResponse.fromJson()` incorrectly resetting data field
* Fixed potential null pointer exceptions in metadata helper methods
* Corrected return type documentation for `wpUserAddRole`, `wpUserRemoveRole`, and `wpResetPassword` methods

### Changed
* Modernized Dart syntax throughout codebase (removed deprecated `new` keyword)
* Added explicit return types to methods for better type safety
* Refactored `toJson()` methods to avoid variable shadowing
* Replaced string concatenation with interpolation
* Used `for-in` loops instead of `forEach` for better readability
* Improved null safety in metadata retrieval methods

### Removed
* Removed unused `UserExistsException` class (duplicate of `UserAlreadyExistException`)

### Added
* Comprehensive unit test suite (177 tests)
* Added `mockito` and `build_runner` dev dependencies for testing

## [4.3.6] - 2025-12-13

* Dependency updates

## [4.3.5] - 2025-09-06

* Dependency updates

## [4.3.4] - 2025-07-17

* Dependency updates

## [4.3.3] - 2025-05-23

* Dependency updates

## [4.3.2] - 2025-05-13

* Fix #7
* Dependency updates

## [4.3.1] - 2025-04-09

* Dependency updates

## [4.3.0] - 2025-03-27

* Dependency updates

## [4.2.2] - 2025-02-27

* Dependency updates

## [4.2.2] - 2025-02-07

* Dependency updates

## [4.2.1] - 2025-01-05

* Dependency updates

## [4.2.0] - 2024-12-31

* Update copyright year
* Dependency updates

## [4.1.0] - 2024-12-16

* Update `init` for package
* Support Nylo v6
* Dependency updates

## [4.0.5] - 2024-11-27

* Fix `wpAuth` method

## [4.0.4] - 2024-11-27

* Fix auth issue
* Dependency updates

## [4.0.3] - 2024-11-25

* Dependency updates

## [4.0.2] - 2024-11-23

* Dependency updates

## [4.0.1] - 2024-11-08

* Dependency updates

## [4.0.0] - 2024-11-06

* Update package to use nylo_support v6
* Dependency updates

## [3.5.13] - 2024-07-14

* Dependency updates

## [3.5.12] - 2024-07-06

* Dependency updates

## [3.5.11] - 2024-06-21

* Readme update
* Dependency updates

## [3.5.10] - 2024-06-15

* Dependency updates

## [3.5.9] - 2024-05-14

* Dependency updates

## [3.5.8] - 2024-05-06

* Dependency updates

## [3.5.7] - 2024-05-02

* Dependency updates

## [3.5.6] - 2024-04-26

* Dependency updates

## [3.5.5] - 2024-04-23

* Dependency updates

## [3.5.4] - 2024-04-02

* Dependency updates

## [3.5.3] - 2024-03-28

* Dependency updates

## [3.5.2] - 2024-03-27

* Dependency updates

## [3.5.1] - 2024-03-21

* Dependency updates

## [3.5.0] - 2024-03-18

* Breaking change `WPJsonAPI.initWith` is now `WPJsonAPI.init`
* Refactor project
* Ability to save user token for future requests
* New WpUser model for user data
* New wcRegister method for networking class
* Add more data to `WpUserLoginResponse` and `WpUserInfoResponse`
* Added `version` to `WpJsonAPI` class
* New `WPJsonAPI.wpLogin` method to login a user
* New `WPJsonAPI.wpLogout` method to logout a user
* New `WPJsonAPI.wpUserLoggedIn` method to check if a user is logged in
* New `WPJsonAPI.wpUser` method to get the current user
* New `WPJsonAPI.wpUserId` method to get the current user's ID
* New `WPJsonAPI.wpUserToken` method to get the current user's token
* New `WPJsonAPI.wpAuth` method to authenticate the previously logged in user 
* Added Storage key to `WPJsonAPI` class
* New docs added to Readme
* Dependency updates

## [3.4.0] - 2024-03-15

* Added new networking methods for WooCommerce Points and Rewards
* Dependency updates

## [3.3.4] - 2024-01-01

* Update license date
* Dependency updates
* Add GitHub actions

## [3.3.3] - 2023-10-05

* Use Dio instead of the **http** library
* Dependency updates

## [3.3.2] - 2022-02-20

* Add logo to package.

## [3.3.1] - 2022-12-28

* Fix updating meta for users
* Dependency updates

## [3.3.0] - 2022-09-01

* Dependency updates

## [3.2.0] - 2022-07-08

* New API to delete an account
* Update code docs

## [3.1.3] - 2021-09-03

* Add roles to wp_user_info_response

## [3.1.2] - 2021-09-02

* Ran flutter format

## [3.1.1] - 2021-09-02

* Update readme

## [3.1.0] - 2021-09-02

* Ability to add and remove roles from a user
* Dependency updates

## [3.0.0] - 2021-04-10

* Added null safety support
* Dependency updates

## [2.0.0] - 2020-11-18

* Support for v2.0.0 wp-json-api WordPress plugin

## [0.1.4] - 2020-06-16

* Meta data now is returned for users
* Ability to store, update and delete meta data on WP_User
* Throw exceptions for requests
* Handle async await in callback
* Updated models
* Refactor model file names
* More documentation added in code

## [0.1.3] - 2020-06-03

* pubspec.yaml update

## [0.1.2] - 2020-05-01

* Readme update

## [0.1.1] - 2020-04-30

* Readme update

## [0.1.0] - 2020-04-30

* pubspec.yaml desc change, updates to networking class and readme

## [0.0.1] - 2020-04-06

* Initial Release