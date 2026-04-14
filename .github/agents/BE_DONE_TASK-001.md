# ✅ Backend Done — TASK-001: AI Chatbox (Gemini)

> **Ngày hoàn thành:** 2026-04-13
> **Dev:** @backend-dev (Phạm Văn Hùng)

## Files đã tạo/sửa

### Tạo mới (12 files)
| # | File | Mô tả |
|---|------|--------|
| 1 | `src/.../common/MessageRole.java` | Enum USER, ASSISTANT |
| 2 | `src/.../model/chat/ChatConversation.java` | Entity conversation |
| 3 | `src/.../model/chat/ChatMessage.java` | Entity message |
| 4 | `src/.../repository/chat/ChatConversationRepository.java` | Repository conversation |
| 5 | `src/.../repository/chat/ChatMessageRepository.java` | Repository message |
| 6 | `src/.../dto/chat/ChatSendRequest.java` | Request DTO |
| 7 | `src/.../dto/chat/ChatSendResponse.java` | Response DTO |
| 8 | `src/.../dto/chat/ChatMessageDTO.java` | Message DTO |
| 9 | `src/.../dto/chat/ChatConversationDTO.java` | Conversation DTO |
| 10 | `src/.../service/AiChatService.java` | Service interface |
| 11 | `src/.../service/impl/chat/AiChatServiceImpl.java` | Service implementation |
| 12 | `src/.../service/infrastructure/GeminiApiClient.java` | Gemini HTTP client |
| 13 | `src/.../controller/AiChatController.java` | REST controller |

### Sửa (3 files)
| # | File | Thay đổi |
|---|------|----------|
| 1 | `src/.../exception/ErrorCode.java` | Thêm `AI_SERVICE_UNAVAILABLE` |
| 2 | `src/.../exception/AppException.java` | Thêm 2-arg constructor |
| 3 | `src/main/resources/application.yml` | Thêm `gemini.api-key`, `gemini.model` config |

## Compile
- ✅ `./mvnw compile` — EXIT CODE 0

## Unit Tests
- ✅ `./mvnw test` — **7 tests, 0 failures, 0 errors**
  - `GeminiApiClientTest` (3 tests): success response, timeout exception, history context
  - `AiChatServiceImplTest` (4 tests): send message, auto-create conversation, forbidden, not found

## API Endpoints
| Method | Path | Status |
|--------|------|--------|
| POST | `/api/ai-chat/conversations` | ✅ |
| GET | `/api/ai-chat/conversations` | ✅ |
| GET | `/api/ai-chat/conversations/{id}/messages` | ✅ |
| POST | `/api/ai-chat/send` | ✅ |
| DELETE | `/api/ai-chat/conversations/{id}` | ✅ |
