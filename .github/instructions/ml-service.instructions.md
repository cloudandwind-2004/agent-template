---
applyTo: "**/*.py"
---

# Python ML Service Instructions

## ⚠️ ĐỌC NGAY: `.agents/context/ACTIVE_CONTEXT.md` trước khi làm bất cứ điều gì

## Tech Stack
- **Framework**: FastAPI
- **ML**: scikit-learn (KMeans, StandardScaler)
- **Data**: pandas, numpy
- **Server**: uvicorn

## API Pattern
```python
from fastapi import APIRouter, HTTPException
from pydantic import BaseModel

router = APIRouter(prefix="/api/v1/ml", tags=["ML Analysis"])

class AnalysisRequest(BaseModel):
    class_id: int
    student_data: list[dict]

@router.post("/cluster")
async def cluster_students(request: AnalysisRequest):
    try:
        result = ml_service.analyze(request.student_data)
        return {"success": True, "data": result}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
```

## ML Service Pattern
```python
class StudentClusterService:
    def __init__(self):
        self.scaler = StandardScaler()
        self.model = KMeans(n_clusters=3, random_state=42)
    
    def analyze(self, data: list[dict]) -> dict:
        df = pd.DataFrame(data)
        # preprocessing → fit → predict → return results
```

## Response Format
```json
{
  "success": true,
  "data": {
    "clusters": [...],
    "risk_scores": {...},
    "insights": [...]
  }
}
```
