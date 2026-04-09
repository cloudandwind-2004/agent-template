---
applyTo: "**/*.java"
---

# Backend Spring Boot Instructions

## ⚠️ ĐỌC NGAY: `.agents/context/ACTIVE_CONTEXT.md` trước khi làm bất cứ điều gì

## Architecture Pattern
```
Controller → Service (interface) → ServiceImpl → Repository (JPA)
```

## Package Structure
```
com.uneti.studybee.
├── controller/        # REST endpoints, @PreAuthorize
├── service/           # Interfaces only
├── service/impl/      # Business logic
├── repository/        # JPA repositories
├── entity/            # JPA entities
├── dto/
│   ├── request/       # Input DTOs
│   └── response/      # Output DTOs
├── config/            # Spring configs (RabbitMQ, Security, etc.)
├── exception/         # Custom exceptions + GlobalExceptionHandler
└── util/              # Utility classes
```

## API Response Format (LUÔN dùng wrapper này)
```java
// Success
return ResponseEntity.ok(ApiResponse.<T>builder()
    .success(true)
    .data(result)
    .build());

// Error (handled by @ControllerAdvice)
throw new BusinessException("ERROR_CODE", "Message");
```

## RabbitMQ Pattern
```java
// Producer
rabbitTemplate.convertAndSend(EXCHANGE, ROUTING_KEY, message);

// Consumer - LUÔN dùng MANUAL acknowledge
@RabbitListener(queues = "${rabbitmq.queue.name}", ackMode = "MANUAL")
public void consume(Message message, Channel channel) {
    try {
        // process
        channel.basicAck(message.getMessageProperties().getDeliveryTag(), false);
    } catch (Exception e) {
        channel.basicNack(delivery, false, true); // requeue
    }
}
```

## Security
- Mọi endpoint protected bằng `@PreAuthorize("hasRole('ROLE_X')")`
- JWT token validate trong `JwtAuthFilter`
- Không return password/sensitive fields trong response DTOs
