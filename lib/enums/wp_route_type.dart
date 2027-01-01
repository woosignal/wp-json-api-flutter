// Copyright (c) 2027, Mettic Ltd
// All rights reserved.
//
// Redistribution and use in source and binary forms are permitted
// provided that the above copyright notice and this paragraph are
// duplicated in all such forms and that any documentation,
// advertising materials, and other materials related to such
// distribution and use acknowledge that the software was developed
// by the WooSignal. The name of the
// WooSignal may not be used to endorse or promote products derived
// from this software without specific prior written permission.
// THIS SOFTWARE IS PROVIDED ``AS IS'' AND WITHOUT ANY EXPRESS OR
// IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED
// WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE.

// ignore_for_file: constant_identifier_names

enum WPRouteType {
  /// Route type [WPRouteType.UserUpdatePassword] is used to update a WordPress user's password.
  /// For WordPress
  UserUpdatePassword,

  /// Route type [WPRouteType.UserUpdateInfo] is used to update a WordPress user's account info.
  /// For WordPress
  UserUpdateInfo,

  /// Route type [WPRouteType.UserAddRole] is used to add a role to a WordPress user's account.
  /// For WordPress
  UserAddRole,

  /// Route type [WPRouteType.UserRemoveRole] is used to remove a role to a WordPress user's account.
  /// For WordPress
  UserRemoveRole,

  /// Route type [WPRouteType.UserInfo] is used to return a WordPress user's info.
  /// For WordPress
  UserInfo,

  /// Route type [WPRouteType.UserRegister] is used to Register a user's on WordPress.
  /// For WordPress
  UserRegister,

  /// Route type [WPRouteType.UserLogin] is used to Login a user's on WordPress.
  /// For WordPress
  UserLogin,

  /// Route type [WPRouteType.UserDelete] is used to delete a user from WordPress.
  /// For WordPress
  UserDelete,

  /// Route type [WPRouteType.AuthNonce] is used to get a nonce token to authenticate future API requests.
  /// For WordPress
  AuthNonce,

  /// Route type [WPRouteType.AuthVerify] is used to verify an existing nonce token.
  /// For WordPress
  AuthVerify,

  /// Route type [WPRouteType.WCCustomerInfo] is used to get a Customer's info.
  /// For WooCommerce
  WCCustomerInfo,

  /// Route type [WPRouteType.WCCustomerUpdateInfo] is used to Update WooCommerce details for a customer.
  /// For WooCommerce
  WCCustomerUpdateInfo,

  /// Route type [WPRouteType.WCPointsAndRewardsUser] is used to get a customers points.
  /// For WooCommerce Points and Rewards
  WCPointsAndRewardsUser,

  /// Route type [WPRouteType.WCPointsAndRewardsCalculatePoints] is used to calculate the value of a customer's points.
  /// For WooCommerce Points and Rewards
  WCPointsAndRewardsCalculatePoints,
}
