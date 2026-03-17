# Vernon Store Analysis Dashboard

## Overview
Dashboard aplikasi untuk analisis CCTV store dengan behavior detection yang real-time. Aplikasi menampilkan streaming CCTV, monitoring status devices, dan alert management untuk suspicious activities.

**Status:** 🟢 Development Active

## Stack
- **Framework:** Flutter + Dart
- **Platforms:** Android, iOS, Web (PWA)
- **State Management:** BLoC / Cubit
- **Navigation:** go_router
- **DI:** Manual setup (GetIt)
- **Network:** Dio (API ready untuk future)
- **Local Storage:** SharedPreferences + FlutterSecureStorage
- **Video Streaming:** video_player (Web compatible, no flutter_vlc_player)
- **Charts:** fl_chart

## Project Structure
```
lib/
├── core/
│   ├── constants/        → app_colors, app_dimensions, app_strings, app_constants
│   ├── errors/           → failures (ServerFailure, NetworkFailure, dll)
│   ├── network/          → api_client, network_info
│   ├── router/           → app_router (go_router config)
│   ├── theme/            → app_theme (light & dark)
│   ├── utils/            → either_extension, logger
│   └── di/               → dependency injection setup
├── features/
│   ├── auth/             → Login & authentication
│   │   ├── data/         → datasources, models, repositories impl
│   │   ├── domain/       → entities, repositories abstract, usecases
│   │   └── presentation/ → cubit, pages, widgets
│   ├── cctv/             → CCTV management & streaming (WIP)
│   │   ├── domain/       → entities, repositories, usecases
│   │   └── presentation/ → cubit, pages, widgets (untuk stream detail)
│   └── dashboard/        → Home page & overview
│       └── presentation/ → pages, widgets (stats, grid, alerts)
└── main.dart
```

## Active Features

### ✅ Auth (Complete)
- Login page dengan dummy credentials (admin@vernon.local / vernon123)
- Auto-fill untuk development
- Local storage untuk user data & token
- Logout functionality

### 🟢 Dashboard (Complete)
- [x] Home page dengan stats cards
- [x] CCTV grid view (2 columns)
- [x] Recent alerts list
- [x] Navigation ke CCTV stream page
- [x] CCTVListCubit untuk loading & manage list

### 🟢 CCTV Video Streaming (Complete)
- [x] Full-screen video player dengan controls
- [x] Play/pause, fullscreen toggle, volume control
- [x] Behaviour detection simulation (random alerts)
- [x] Alert overlay dengan auto-dismiss (5 detik)
- [x] Controls auto-hide (3 detik idle)
- [x] CCTV info panel (name, status, specs)
- [x] Behaviour alerts list dengan dismiss capability
- [x] Dark theme UI dengan proper styling
- [x] 6 dummy CCTV devices (4 online, 1 offline, 1 alert)
- [x] Google sample MP4 URLs untuk streaming

### 🔴 CCTV Management (Future)
- [ ] Add new CCTV device
- [ ] Edit CCTV device
- [ ] Delete CCTV device
- [ ] Real RTSP/HLS streaming integration
- [ ] AI-powered behaviour detection backend

### 🔴 Analytics & Reports (Future)
- [ ] Daily activity chart
- [ ] Alert trends
- [ ] Device uptime report

## Development Notes

### Dummy Credentials
```
Username: admin@vernon.local
Password: vernon123
```
Auto-filled di login page untuk development convenience.

### Key Commands
```bash
make get          # Install dependencies
make run          # Run in development
make run-web      # Run on web (PWA)
make test         # Run tests
make analyze      # Code analysis
make gen          # Code generation
```

### Important Rules
1. **No Manual Coding**: SEMUA code ditulis oleh AI menggunakan flutter-coding-standard
2. **Clean Architecture**: Data → Domain → Presentation (BLoC/Cubit pattern)
3. **State Handling**: Loading, Success, Error, Empty states WAJIB dihandle
4. **No Hardcoding**: Gunakan AppColors, AppDimensions, AppStrings
5. **DI Setup**: Daftarkan semua dependencies di `lib/core/di/injection.dart`

### Development Flow
1. Feature requirement ditulis di docs/requirements/
2. Create feature folder: `lib/features/[feature]/`
3. Start dengan domain layer (entities, repositories abstract, usecases)
4. Implement data layer (datasources, models, repositories impl)
5. Create presentation layer (cubit, pages, widgets)
6. Write widget tests sebelum merge

## Configuration

### Environment Variables (Future)
```bash
# Dev mode (API disabled)
make run-dev

# Staging (when available)
--dart-define=BASE_URL=https://staging-api.vernon.com/api/v1

# Production (when available)
--dart-define=BASE_URL=https://api.vernon.com/api/v1
```

## Implementation Details

### CCTV Feature Architecture
```
Domain Layer (Entities & Repositories):
├── cctv_entity.dart (CCTVStatus: online, offline, alert)
├── behaviour_alert_entity.dart (BehaviourType: loitering, fighting, running, crowding, other)
├── cctv_repository.dart (abstract)
└── 3 usecases: getCCTVList, getCCTVById, getCCTVAlerts

Data Layer (Models & Datasources):
├── cctv_model.dart + behaviour_alert_model.dart
├── cctv_local_datasource.dart (6 dummy CCTV + dummy alerts)
└── cctv_repository_impl.dart

Presentation Layer (State & UI):
├── cctv_list_cubit.dart + cctv_list_state.dart (4 states)
├── streaming_cubit.dart + streaming_state.dart (video controls, behaviour sim)
├── cctv_stream_page.dart (main page, dark theme, fullscreen)
├── stream_player_widget.dart (video player + controls + alerts overlay)
├── cctv_info_panel.dart (device specs)
└── behaviour_alerts_list.dart (alerts with dismiss)
```

### Behaviour Detection Simulation
- Random alerts generated every 10-15 seconds
- Alert overlay displays for 5 seconds then auto-dismisses
- Confidence color-coded: high (red) ≥80%, medium (orange) ≥60%, low (yellow) <60%

## Known Limitations (Dev Mode)
- No real API integration (dummy auth + dummy CCTV data)
- No real video streaming (Google sample MP4 URLs)
- No real behaviour detection (simulated random alerts)
- Hardcoded CCTV devices (no database)

## Next Sprint (Phase 2)
- [ ] Real RTSP/HLS streaming integration
- [ ] AI-powered behaviour detection backend
- [ ] Alert notification system (push/email/SMS)
- [ ] Device management CRUD (add/edit/delete)
- [ ] Real database integration
- [ ] API endpoint documentation

## Open Questions
1. API endpoint untuk CCTV devices?
2. Behaviour detection service (cloud/edge)?
3. Streaming protocol (RTSP, HLS, WebRTC)?
4. Alert notification channel (push, email, SMS)?

---

**Last Updated:** 2026-03-17
**Status:** CCTV Video Streaming Feature Complete ✅
**Next Milestone:** API Integration & Real Backend Services
