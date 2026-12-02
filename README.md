# Student Management App

Flutter student-management app for the IUB CSE464 class. Student records are
stored in Cloud Firestore and the student list updates from a live snapshot
stream. The app supports adding, editing, and deleting student records.

## Connect your Firebase project

1. In Firebase Console, create/select your project and enable **Cloud Firestore**.
2. Register the Android app using the application ID in
   `android/app/build.gradle.kts`. For iOS, register the iOS app as well.
3. Run `flutterfire configure --project=<your-project-id>` to generate the
   platform configuration files for the registered apps.
4. Select your project in the Firebase CLI, then deploy the Firestore rules:
   `firebase deploy --only firestore:rules --project <your-project-id>`.
5. Run `flutter pub get`, then `flutter run` on a configured platform.

The current rules intentionally allow unauthenticated read/write access to meet
the class exercise requirement. This is suitable only for a disposable
development project: anyone with the app can read, add, change, or delete
records. Restrict the rules and add authentication before using real student
data or publishing the app.

Student documents are stored in the `students` collection with `id`, `name`,
`department`, and `cgpa` fields.
