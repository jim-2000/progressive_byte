# FieldTrack — Flutter Assessment

A field employee tracking app built with Flutter as part of a Progressive Byte technical assessment.

---

## Description

FieldTrack helps field teams manage daily tasks and geofenced locations. Employees can view assigned tasks, mark them complete, and managers can define geofence zones. The app works offline — task updates are queued locally and synced automatically when connectivity is restored.

---

## It Focuses On

- **Clean Architecture** — strict separation of `data`, `domain`, and `presentation` per feature
- **BLoC pattern** — all state managed via `Bloc` / `Cubit`
- **Offline-first tasks** — updates stored in Hive, auto-synced on reconnect via `connectivity_plus`
- **JWT auth with token refresh** — silent refresh on `UNAUTHORIZED`, not on every 401
- **Geofence location management** — full CRUD with GPS autofill via `geolocator`
- **Light / Dark theme** — persisted across sessions

---

## Screenshots

<table>
  <tr>
    <td><img src="screenshots/screen_0.png" width="200"/></td>
    <td><img src="screenshots/screen_1.png" width="200"/></td>
    <td><img src="screenshots/screen_2.png" width="200"/></td>
    <td><img src="screenshots/screen_3.png" width="200"/></td>
  </tr>
  <tr>
    <td align="center">Splash</td>
    <td align="center">Sign In</td>
    <td align="center">Register</td>
    <td align="center">Tasks</td>
  </tr>
  <tr>
    <td><img src="screenshots/screen_5.png" width="200"/></td>
    <td><img src="screenshots/screen_4.png" width="200"/></td>
    <td><img src="screenshots/screen_6.png" width="200"/></td>
    <td><img src="screenshots/screen_7.png" width="200"/></td>
  </tr>
  <tr>
    <td align="center">Locations</td>
    <td align="center">New Location</td>
    <td align="center">Edit Location</td>
    <td align="center">Profile</td>
  </tr>
</table>

---

## Download APK

>  [![Download APK](https://img.shields.io/badge/Download-APK-blue?style=for-the-badge&logo=android)](https://drive.google.com/drive/folders/1Dzxy8Jg3b-KmgqtYGqgIFkzdiE6zRlK5?usp=sharing)
---

## Project Architecture

Each feature follows Clean Architecture with three layers:

- `data/` — models, data sources (remote + local), repository implementations
- `domain/` — entities, repository interfaces, use cases
- `presentation/` — screens, BLoC (events / states), widgets

```
lib/
├── app.dart
├── core/
│   ├── constants/          # API URLs
│   ├── di/                 # GetIt service locator
│   ├── network/            # Dio client, interceptors, response models
│   ├── services/           # ConnectivityService, GeoLocationService
│   └── utils/              # Validators, logger
├── components/             # Reusable UI — AppButton, AppTextField, AppOutlinedButton, AppBar
├── features/
│   ├── auth/               # Sign in, register, token refresh
│   ├── home/               # Tasks — fetch, toggle, offline queue, sync
│   ├── location/           # Geofence locations — CRUD, GPS autofill
│   ├── profile/            # User info, dark mode toggle, sign out
│   ├── sync/               # Sync status screen
│   ├── dashboard/          # Bottom nav shell (IndexedStack)
│   └── theme/              # ThemeCubit + persistence
├── router/                 # go_router routes
├── service/                # LocalStorageService (Hive wrapper)
└── shared/
    └── theme/              # AppTheme, AppColors, AppDimens
```

---

## Local Storage / Offline Approach

[Hive](https://pub.dev/packages/hive) is used as a lightweight key-value store.

| Key | Purpose |
|-----|---------|
| `cached_tasks` | Last-fetched task list (JSON) |
| `pending_task_updates` | Queue of offline task toggles |
| `auth_*` | Access token, refresh token, user profile |
| `theme_mode` | Persisted light / dark preference |

---

## Offline Behavior

1. User toggles a task while offline → UI updates optimistically, task marked with a sync badge
2. Change is written to `pending_task_updates` queue: `{ todo_id, is_completed, updated_at }`
3. `ConnectivityService` emits a stream event when the device goes back online
4. `TaskBloc` listens to that stream → fires `TaskSyncRequested`
5. `POST /api/v1/todos/sync` is called with the full queue → queue is cleared → tasks reload

---

## Main Screens

| Screen | Description |
|--------|-------------|
| **Tasks** | Daily task list with progress bar, All / Pending / Completed filter, offline sync banner |
| **Locations** | Geofence list with search, swipe-to-delete; add / edit via form |
| **New / Edit Location** | Map preview, GPS autofill, name + coordinate fields, radius slider, active toggle |
| **Profile** | User info, task & location stats, dark mode toggle, sign out |

---

## Author

**Jim** · [@jim-2000](https://github.com/jim-2000)
