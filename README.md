<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/hero-dark.svg">
  <img src="docs/hero-light.svg" alt="Yalla Gai Rider: The passenger app for Yalla Gai: book a ride on the map and pay from your wallet." width="100%">
</picture>

<p align="center">
  <a href="#-quick-start"><img src="https://img.shields.io/badge/Quick_start-30363d?style=for-the-badge" alt="Quick start"></a>
  <br>
  <img src="https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white" alt="Flutter"> <img src="https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white" alt="Dart"> <img src="https://img.shields.io/badge/BLoC-00B4AB?style=flat-square" alt="BLoC"> <img src="https://img.shields.io/badge/Google_Maps-4285F4?style=flat-square&logo=googlemaps&logoColor=white" alt="Google Maps">
</p>

<table>
  <tr>
    <td width="50%" valign="top">🔐&nbsp; Phone number sign-up with OTP code entry</td>
    <td width="50%" valign="top">🔎&nbsp; Pick a pickup point and destination on Google Maps, with place search and route lines</td>
  </tr>
  <tr>
    <td width="50%" valign="top">📍&nbsp; Live location with geolocator and location permissions</td>
    <td width="50%" valign="top">💳&nbsp; Wallet screen for balance and payments</td>
  </tr>
  <tr>
    <td width="50%" valign="top">👤&nbsp; Profile and settings, including photo upload</td>
    <td width="50%" valign="top">📶&nbsp; Offline detection with a retry state</td>
  </tr>
</table>

<details>
<summary><b>🧭 How it works</b></summary>

```mermaid
flowchart LR
  UI[Presentation<br/>widgets + BLoC] --> DO[Domain<br/>use cases]
  DO --> DA[Data<br/>repositories]
  DA -->|dio| API[(Backend API)]
  UI --> MAP[Google Maps<br/>Places + polylines]
```

</details>

<a id="-quick-start"></a>

<details>
<summary><b>🚀 Quick start</b></summary>

```bash
git clone https://github.com/Zalbo-GJ/yalla-gai-rider.git
cd yalla-gai-rider
```

Create a `.env` file in the project root:

```bash
GOOGLE_MAPS_API_KEY=your_key
```

```bash
flutter pub get
flutter run
```

</details>

<details>
<summary><b>🧠 Key decisions</b></summary>

- Each feature is split into `data`, `domain` and `presentation` layers, so screens never talk to the network directly.
- Use cases return `Either<Failure, T>` (dartz), which makes every error path explicit in the BLoCs instead of relying on try/catch.
- Dependencies are registered once in `get_it` and injected, which keeps repositories swappable for tests.
- Shared widgets (buttons, dialogs, shimmer loaders, retry states) live in `core/`, and the supervisor app uses the same set.

</details>

<details>
<summary><b>🧰 Tech stack</b></summary>

| Layer | Tools |
| --- | --- |
| UI | Flutter, responsive_sizer, shimmer, sliding_up_panel |
| State | flutter_bloc |
| Architecture | Clean architecture (data, domain, presentation), get_it, dartz |
| Navigation | go_router |
| Network | dio, internet_connection_checker |
| Maps | google_maps_flutter, Google Places, flutter_polyline_points, geolocator |

</details>

<details>
<summary><b>📁 Project structure</b></summary>

```text
lib/
  core/          routes, DI, error handling, shared widgets
  features/
    authentication/   data / domain / presentation
    booking/          domain / presentation
    wallet/
    profile/
    setting/
```

</details>

<p align="right"><sub>Made by <a href="https://github.com/Zalbo-GJ">Zalbo</a> · more projects on my profile</sub></p>
