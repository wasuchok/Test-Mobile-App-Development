# Firebase Google Sign-In for iOS

1. Create a Firebase project and add an iOS app with the same Bundle ID as your Runner target.
2. Enable `Google` in Firebase Console at `Authentication > Sign-in method`.
3. Download `GoogleService-Info.plist` and place it at `ios/Runner/GoogleService-Info.plist`.
4. Open `GoogleService-Info.plist` and copy `REVERSED_CLIENT_ID`.
5. In Xcode, open the `Runner` target and add `REVERSED_CLIENT_ID` to `Info > URL Types > URL Schemes`.
6. Run `flutterfire configure` if you want generated FlutterFire options for every platform. For iOS-only usage in this project, `Firebase.initializeApp()` will work with `GoogleService-Info.plist`.
7. Run `flutter clean && flutter pub get`.
8. Open `ios/Runner.xcworkspace` in Xcode and test on a real iPhone or simulator signed into Apple services as needed.

If iOS build reports missing CocoaPods files such as `ios/Podfile`, run `flutter create .` once in the project root to restore the standard platform files, then run `flutter pub get` again.
