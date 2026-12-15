# FowlGen - Digital Farm Records

**Your Farm Records, Digitized.**

FowlGen is a simple, offline-first Flutter app for replacing handwritten gamefowl farm notebooks. Bird and farm records are stored locally in SQLite; bird photos are copied to the device.

## Features

- Add, edit, search, and archive bird records, including local photos and parent IDs.
- View a bird's parents, grandparents, and recorded offspring.
- Keep breeding, hatch, health, and Philippine peso expense records.
- Edit or delete farm records.
- Export and restore a JSON backup, including bird photos.
- Switch the interface between English and Filipino.
- Android and Windows desktop targets.

## Run

```shell
flutter pub get
flutter run
```

For Windows desktop development, install Visual Studio with the **Desktop development with C++** workload.

## Data and backups

The database and copied bird photos are stored in the app's local documents directory. The app does not need an internet connection for normal record keeping. A restore replaces records on the current device; keep backup files in a safe location.

## Check

```shell
flutter analyze
flutter test
```