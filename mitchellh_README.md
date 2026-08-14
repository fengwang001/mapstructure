# mapstructure — task-025 复现环境

## 题目信息
- sample_id: bugfix_mapstructure_025
- bug_id: 74cdd45a
- task_type: bugfix
- bug_category: nil（IsNil on array value）

## Bug 描述
将 array 类型解码到 slice 时，decodeSlice 调用 dataVal.IsNil() 对 array 触发 panic。

## 复现
```bash
docker build --platform linux/amd64 -f mitchellh.Dockerfile -t mapstructure-025 .
docker run -it mapstructure-025:latest
go test . -run TestDecode_decodeSliceWithArray -count=1
```
