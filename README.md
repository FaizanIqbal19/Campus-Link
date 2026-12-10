# CampusLink

CampusLink is a Flutter study-community demo for finding study groups, viewing
study sessions, and browsing shared learning resources.

## Run the app

```powershell
flutter pub get
flutter run
```

Run the widget tests with:

```powershell
flutter test
```

## Included features

- Login and signup screens with form validation
- Local profile editing and logout
- Searchable and filterable study groups
- Create groups, join groups, and save them on the device
- Interactive monthly session calendar
- Searchable sample resources and a book recommendation list

This project currently stores demo accounts and group data locally with
`shared_preferences`. It does not connect to a server, so accounts and groups
are not shared across devices and authentication is not suitable for production.
