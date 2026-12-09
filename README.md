# BloodLink — Flutter App

BloodLink connects people requesting blood with potential donors. This Flutter application provides onboarding, donor discovery, saved donors, blood requests, and donation offers through a separate REST backend.

The app is under development. The status below describes code present as of 9 December 2026, not verified end-to-end operation.

## Technology

- Flutter and Dart; declared Dart SDK constraint: `^3.13.3`.
- GetX for reactive state, dependency registration, and navigation.
- `http` for REST requests and `flutter_secure_storage` for persisted authentication tokens.
- `shared_preferences` for local preferences, `image_picker` for image selection, and Google Fonts for typography.
- Shared responsive helpers and light/dark themes.

Package: `bloodlink`. Declared version: `2.0.1+3`.

Firebase Core and a generated Firebase options file are present, but `main.dart` does not initialize Firebase. Account authentication currently uses the REST backend.

## Getting started

1. Install Flutter with a Dart SDK compatible with `pubspec.yaml` and configure a device/emulator.
2. Start the companion backend using its README and database configuration.
3. Check `ApiConstants.baseUrl` in `lib/constants/api_constants.dart`. It must point to a reachable backend and end with `/api/v1`. The checked-in value uses a development ngrok tunnel whose availability is not guaranteed.
4. Run these commands from `bloodlink_app`:

```sh
flutter pub get
flutter devices
flutter run
```

Use `flutter run -d <device-id>` to select a device.

| Target | Example local API base URL |
| --- | --- |
| Desktop/browser on the backend computer | `http://127.0.0.1:3000/api/v1` |
| Android emulator | `http://10.0.2.2:3000/api/v1` |
| Physical phone | `http://<computer-LAN-IP>:3000/api/v1` |

A physical phone needs network access to the backend computer. Backend binding, firewall rules, platform HTTP restrictions, and browser CORS must match the setup. Use HTTPS for deployed environments. These examples are configuration guidance, not verified platform support.

## Current feature status

| Feature | Flutter implementation |
| --- | --- |
| Authentication | Signup, login, refresh, session restoration, token persistence, and logout code are present. |
| Profile/onboarding | Profile, blood group, and donor/requester preference updates call the backend. |
| Donors | Donor list and individual details have API calls. |
| Saved donors | List, save, remove, and saved-ID lookup are implemented in the controller. |
| Create request | POST integration includes city, UTC deadline, submit loading, and basic validation. |
| Request feed | Fetches backend requests; All Requests renders the list, and Home reads the latest feed request. |
| My requests | Loads the user's requests with open, fulfilled, and cancelled status selection. |
| Request details | Loads a selected request by ID. |
| Donation offers | Sends an offer and retrieves the donor's own response status, with duplicate/state checks. |
| Response management | Requester accept/reject, donor withdrawal, and actual donation confirmation still need Flutter integration. |
| Tracking/closure | Backend events, cancel, and fulfill actions still need Flutter integration. |
| Chat | Uses local/sample messages; conversation and message APIs are not integrated. |

Request controllers store pagination metadata and accept page numbers, but full pagination UI should not be assumed complete. Some screens still contain placeholder content. Forgot-password delivery, social sign-in, image upload, live donor location, and device push notifications are not established working flows.

## Project structure

```text
lib/
  main.dart       App startup and permanent controller registration
  app/            Theme configuration
  constants/      API endpoints and shared colors
  controllers/    GetX state and API integration
  core/           Responsive helpers and API exceptions
  models/         Data models and JSON parsing
  view/           Application screens
  widgets/        Reusable UI components
assets/           Images organized by feature
 test/            Flutter tests
```

Important controllers include `AuthController`, `ApiController`, `FindDonorsController`, `SavedDonorsController`, `CreateBloodRequestController`, `BloodRequestFeedController`, `MyBloodRequestsController`, and `BloodRequestDetailsController`.

## API integration

`ApiController` sends HTTP requests to `ApiConstants.baseUrl`. Protected endpoints use `Authorization: Bearer <accessToken>`. Successful payloads use `data`; list metadata is alongside it in `pagination`. API failures are represented through `ApiException`.

| Feature | Endpoint examples | Postman folder |
| --- | --- | --- |
| Authentication | `POST /auth/signup`, `/auth/login`, `/auth/refresh`, `/auth/logout` | Authentication |
| Profile | `GET /me`, `PATCH /me` | Profiles |
| Donors | `GET /donors`, `GET /donors/:donorId` | Donors |
| Favorites | `GET /saved-donors`, `POST /saved-donors`, `DELETE /saved-donors/:donorId` | Saved donors |
| Requests | `POST /requests`, `GET /requests`, `GET /requests/:requestId` | Requests |
| Offers | `GET/POST /requests/:requestId/responses` | Responses |
| Decisions | `POST /requests/:requestId/responses/:responseId/accept`, `/reject`, `/withdraw`, `/confirm` | Responses |
| Tracking | `GET /requests/:requestId/events` | Requests |
| Closure | `POST /requests/:requestId/cancel`, `/fulfill` | Requests |
| Chat | `POST /conversations`, `GET /conversations`, `GET/POST /conversations/:conversationId/messages` | Chat |

Decision and closure paths above share their respective full path prefix. Some endpoints are backend-only and pending Flutter integration, as described in the status table.

### Request and donation rules

- `GET /requests` returns other users' open, unexpired requests, excluding the signed-in user's own requests.
- `GET /requests?mine=true` returns the signed-in user's requests. Optional statuses are `open`, `fulfilled`, and `cancelled`.
- Creating a request requires `bloodGroup`, `units` (1–5), `hospital`, `city`, `isEmergency`, `needBefore`, `patientDetails`, and `contact`.
- Send future deadlines as ISO timestamps with a timezone. The create controller converts local selections to UTC.
- Use server IDs for navigation/actions. Request, donor, response, and conversation IDs are different identifiers.
- Public request summaries omit patient/contact details. The owner or an accepted/donated donor can access those fields through request details.
- An offer starts as `pending`. Acceptance creates an arrangement; actual donation confirmation creates a donation record and starts the application cooldown.
- Confirming donation and fulfilling the request are separate actions. Expiry does not automatically mean fulfillment.
- Availability and cooldown are application rules, not medical eligibility clearance.

### Tracking and chat

Tracking events are restricted to the owner or an accepted/donated donor. They describe request activity, not live GPS tracking.

To start chat, POST `requestId` and `donorId` to `/conversations`. A new conversation requires an accepted/donated response. Use the returned conversation ID to fetch messages or POST a body such as `{"text":"Hello"}`. Only conversation participants can access messages.

Messages are returned newest-first with cursor pagination (`before`, `nextCursor`, and `hasMore`). The backend uses REST; WebSockets, typing indicators, read receipts, and attachments are not implemented. Flutter needs refresh or controlled polling to retrieve new messages.

## Backend documentation and Postman

The backend lives in the sibling `blood_link_backend` directory:

- [Backend setup](../blood_link_backend/README.md)
- [API reference](../blood_link_backend/API_DOCUMENTATION.md)
- [Postman collection](../blood_link_backend/collection.json)
- [Postman usage and environments](../blood_link_backend/postman/README.md)
- [Database schema](../blood_link_backend/DATABASE_SCHEMA.md)
- [Flutter integration guide](../blood_link_backend/FLUTTER_INTEGRATION_GUIDE.md)

The integration guide's original descriptions of unintegrated screens may predate current Flutter changes. Check current source for implementation status.

## Development checks

From this directory:

```sh
flutter analyze
flutter test
```

The existing `test/widget_test.dart` is still the starter counter test and does not validate BloodLink's screens or controller setup. It needs replacement before the suite can be treated as meaningful application coverage. These commands were not run for this README update.

For manual verification, use separate requester and donor accounts: create a request with one, discover it with the other, submit an offer, and inspect the returned state. Backend-only decisions and chat can be exercised through Postman until Flutter integration is complete.
