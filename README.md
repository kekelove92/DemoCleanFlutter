# Demo Clean Flutter Project

Dự án Flutter áp dụng kiến trúc **Feature-First Clean Architecture** kết hợp với các tiêu chuẩn công nghiệp (Best Practices) hiện đại.

## 🚀 Công Nghệ Sử Dụng (Tech Stack)

- **Framework**: Flutter (Dart)
- **State Management**: flutter_bloc / cubit
- **Dependency Injection**: get_it & injectable
- **Network / API**: dio & retrofit
- **Routing**: go_router
- **Data Class / JSON**: freezed & json_serializable
- **Local Storage**: shared_preferences / isar (TBD)
- **Localization**: intl / easy_localization

## 📁 Cấu Trúc Thư Mục (Directory Structure)

Dự án được phân chia theo tiêu chuẩn **Feature-First**, tách biệt rõ ràng 3 lớp của Clean Architecture (Domain, Data, Presentation) cho mỗi feature.

```text
lib/
├── core/                           # Các thành phần cốt lõi, dùng chung toàn app
│   ├── constants/                  # Api endpoints, dimensions, strings
│   ├── error/                      # Failures, Exceptions (bắt lỗi chung)
│   ├── localization/               # Quản lý đa ngôn ngữ (i18n)
│   ├── storage/                    # Cấu hình SharedPref / SecureStorage / Database
│   ├── network/                    # Dio client config, Interceptors
│   ├── routing/                    # GoRouter configuration tổng
│   ├── theme/                      # App theme, colors, typography
│   ├── usecases/                   # Base UseCase interface
│   ├── utils/                      # Formatters, extensions, helpers
│   └── presentation/               # Chứa các component UI dùng chung
│       └── widgets/                # Nút, Dialog, TextField, Loarding overlays...
│
├── di/                             # Dependency Injection setup
│   ├── injection.dart              # Cấu hình get_it & injectable
│   └── injection.config.dart       # File auto-generated (Không sửa file này)
│
├── features/                       # Các module nghiệp vụ (Feature-first)
│   ├── auth/                       # Feature: Đăng nhập / Xác thực
│   │   ├── data/                   # Data Layer
│   │   │   ├── datasources/        # Remote/Local Data Sources (API, DB calls)
│   │   │   ├── models/             # DTOs, Freezed models & Mappers (toEntity)
│   │   │   └── repositories/       # Implementation của Interfaces ở Domain
│   │   ├── domain/                 # Domain Layer (Pure Dart, no Flutter OS dependencies)
│   │   │   ├── entities/           # Business Objects thuần (Entity)
│   │   │   ├── repositories/       # Repository Interfaces
│   │   │   └── usecases/           # Các Use Cases (VD: LoginUseCase)
│   │   └── presentation/           # UI Layer
│   │       ├── bloc/               # Bloc/Cubit quản lý state của feature
│   │       ├── pages/              # Các UI Screens (LoginPage)
│   │       ├── widgets/            # Các widgets độc quyền cho feature này
│   │       └── auth_routes.dart    # Định nghĩa routes cục bộ cho feature
│   │
│   └── loyalty/                    # Feature: Tích điểm & Đổi thưởng
│       ├── data/
│       │   ├── datasources/        # Thao tác với API giả lập (giảm điểm)
│       │   └── repositories/       # LoyaltyRepositoryImpl thực hiện logic Data
│       ├── domain/
│       │   ├── entities/           # Reward (Thông tin món quà)
│       │   ├── repositories/       # Interfaces cho kho chứa điểm/quà
│       │   └── usecases/           # GetPoint, GetRewards, RedeemReward
│       └── presentation/
│           ├── bloc/               # LoyaltyBloc quản lý state đổi điểm/loading
│           └── pages/              # LoyaltyDashboardPage (Màn hiển thị điểm và nút đổi)
│
└── main.dart                       # Entry point, khởi tạo môi trường, DI, chạy App
```

## 🏗 Nguyên Tắc Viết Code (Coding Guidelines)

### 1. Phân tầng Rõ Ràng (Separation of Concerns)
- **Domain Layer**: KHÔNG import bất kỳ thư viện nào liên quan đến UI (như `flutter/material.dart`), UI Framework, hay các thư viện parse JSON (`json_annotation`). Chỉ chứa code Dart thuần túy.
- **Data Layer**: Đảm nhận việc lấy dữ liệu từ Backend (API) hoặc LocalDB. Luôn trả về `Entity` hoặc `Either<Failure, Entity>` thông qua Mapper để UI và Domain không bao giờ sử dụng trực tiếp đối tượng Data (`Model`/`DTO`).
- **Presentation Layer**: UI (`pages`, `widgets`) chỉ lắng nghe state từ `Bloc/Cubit`. UI tuyệt đối KHÔNG chứa business logic rườm rà.

### 2. Feature-First Routing
Mỗi tính năng (feature) tự quản lý Routes của nó trong một file riêng biệt (vd: `auth_routes.dart`). Sau đó file này sẽ được import và gắn vào cây Router chính tại `core/routing/app_router.dart`.
Điều này giúp giảm "Merge Conflict" và đơn giản hóa việc bảo trì.

### 3. Dependency Injection (DI)
Sử dụng annotation `@injectable` và `@LazySingleton()` để đăng ký các dependency. Việc resolve dependency được thực hiện hoàn toàn tự động bởi `build_runner`.
*Lưu ý chạy lệnh build_runner sau khi thêm mới Dependency: `dart run build_runner build --delete-conflicting-outputs`*

### 4. Đa Ngôn Ngữ (Localization)
Tất cả chuỗi text hiển thị lên màn hình đều phải được định nghĩa trong file đa ngôn ngữ (`.arb` hoặc JSON), tuyệt đối không hard-code string trong UI. `core/localization/` chịu trách nhiệm cấu hình.

## 🛠 Lệnh Thông Dụng (Common Commands)

### 1. Khởi tạo/Cập nhật code sinh tự động (Code Generation)
Áp dụng khi bạn sử dụng `freezed`, `json_serializable`, `injectable`, `retrofit`:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 2. Lắng nghe thay đổi code (Watch Mode)
Nếu muốn build_runner tự động chạy khi bạn code:
```bash
flutter pub run build_runner watch --delete-conflicting-outputs
```

## 🤝 Workflow Gợi Ý (Dành cho Developer mới)
1. Xác định Feature cần làm (VD: Thêm tính năng "Profile").
2. Tạo cấu trúc thư mục cho feature tại `features/profile/`.
3. Bắt đầu từ **Domain Layer**: Định nghĩa `Entity`, định nghĩa `Repository Interface` và các `UseCases`.
4. Viết **Data Layer**: Tạo `Model` (với `freezed`), tạo `RemoteDataSource` (API endpoint với `retrofit`), và thực thi `RepositoryImpl` có map Model thành Entity.
5. Viết **Presentation Layer**: Khai báo `Bloc` lắng nghe UseCase, vẽ `Page`, cắm State và Action vào UI. Đăng ký `routes` vào GoRouter.

---

## 🎮 Hướng Dẫn Chạy Tính Năng Demo
Dự án này đính kèm sẵn 1 luồng Demo hoàn chỉnh với **Clean Architecture**, **BLoC** và **DI**:

### 1. Tính năng Đăng nhập (Auth Feature)
- **Vị trí**: `lib/features/auth/`
- **Mô tả**: Giao diện Login sử dụng `AuthBloc` gọi qua API giả lập.
- **Tài khoản Test:**
  - **Email:** `admin@demo.com`
  - **Password:** `123456`
- **Điều hướng**: Thành công sẽ dùng GoRouter chuyển hướng sang màn hình Đổi quà.

### 2. Tính năng Điểm thưởng & Quà (Loyalty Feature)
- **Vị trí**: `lib/features/loyalty/`
- **Mô tả**: Demo lấy hiển thị số điểm ($3000$) và 1 danh sách quà tặng ảo bằng danh sách List.
- **Hành động**: Khi ấn "Đổi", ứng dụng sẽ thực thi logic của `RedeemRewardUseCase`, kiểm tra nếu đủ điểm sẽ trừ điểm ở Local state tương ứng và hiện thông báo Success.

### ▶️ Cách Khởi chạy Nhanh
Mở project, chạy trên Emulator / Simulator bằng lệnh sau:
```bash
flutter run
```

---

## ⚠️ Lưu ý Quan Trọng Khi Build Native (Android / iOS)

Khi triển khai nhánh code này ra môi trường thực tế, hãy lưu ý các lỗi đặc thù sau:

### 🤖 Trên Android
1. **Lỗi Gradle / AGP:** Chú ý đồng bộ phiên bản Kotlin plugin (`build.gradle`) và Android Gradle Plugin (`gradle-wrapper.properties`).
2. **MinSdkVersion:** Cấu hình trong `android/app/build.gradle` nên đặt tối thiểu là 21 hoặc 24 nếu thêm các thư viện hiện đại (Firebase, Local Auth...).
3. **Bị cắt mất Code (ProGuard/R8):** Khi chạy bản Release (`flutter build apk/appbundle`), code sinh tự động (DI hoặc JSON model) có thể lỡ bị cắt gây lỗi Crash. Cần phải kiểm tra file `proguard-rules.pro` thật kỹ.
4. **16KB Page Size (Android 15):** Cẩn trọng khi cài các package có chứa file C/C++ (`.so`) Native. Nếu chúng chưa được căn chỉ 16KB, app iOS/Android sẽ crash sạch trên các máy cao cấp chạy hệ điều hành Android 15.

### 🍎 Trên iOS
1. **Lỗi CocoaPods / Xung đột thư viện Native:** Thần chú để dọn rác mỗi khi build hỏng:
   ```bash
   cd ios && rm -rf Pods Podfile.lock && pod install --repo-update
   ```
2. **Kiến trúc Apple Silicon (M1/M2/M3):** Thư viện cũ chưa build sẵn cho `arm64` sẽ lỗi trên Simulator. Hãy setup `Excluded Architectures` trong Xcode nếu gặp tình huống này.
3. **Thiếu Quyền (Privacy Info.plist):** Bắt buộc phải khai báo đầy đủ các key ví dụ `NSCameraUsageDescription`, `NSPhotoLibraryUsageDescription`... NẾU KHÔNG sẽ bị Apple Reject hoặc App crash ngay lập tức trên iPhone thật.
4. **Minimum Deployment Target:** Phiên bản iOS tối thiểu (Ví dụ: 13.0) khai báo trong `Podfile` phải khớp với *iOS Deployment Target* gắn tại giao diện của Xcode.
