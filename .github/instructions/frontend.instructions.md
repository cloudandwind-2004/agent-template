---
applyTo: "**/*.{ts,tsx}"
---

# Frontend React/TypeScript Instructions

## ⚠️ ĐỌC NGAY: `.agents/context/ACTIVE_CONTEXT.md` trước khi làm bất cứ điều gì

## Tech Stack
- **Framework**: React 18 + TypeScript
- **Build**: Vite
- **Styling**: CSS Modules / Tailwind
- **State**: React Query (server) + Zustand (client)
- **HTTP**: Axios với custom instance + interceptors
- **Routing**: React Router v6

## Component Pattern
```tsx
// Components: PascalCase, file = ComponentName.tsx
interface Props {
  data: SomeType;
  onAction: (id: string) => void;
}

const MyComponent: React.FC<Props> = ({ data, onAction }) => {
  return <div>{/* JSX */}</div>;
};

export default MyComponent;
```

## Custom Hooks
```tsx
// Prefix: use, file = useSomething.ts
const useSubmission = (contestId: string) => {
  return useQuery({
    queryKey: ['submission', contestId],
    queryFn: () => submissionApi.getByContest(contestId),
  });
};
```

## API Calls
```tsx
// Dùng axios instance, không gọi fetch trực tiếp
const submissionApi = {
  getByContest: (id: string) => 
    axiosInstance.get<ApiResponse<Submission[]>>(`/contests/${id}/submissions`),
};
```

## Error Handling
- Dùng `React Error Boundary` cho component tree
- `try/catch` trong async functions
- Show user-friendly messages qua toast/notification
