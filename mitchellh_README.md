# mapstructure — task-021 复现环境

## 题目信息
- sample_id: bugfix_mapstructure_021
- bug_id: d16e948
- task_type: bugfix
- bug_category: other（reflect 可寻址性错误）

## Bug 描述
使用带 DecodeHook 的 Decoder 将 struct 解码为另一个 struct 时，若 DecodeHook 将中间字段转换为 `*map[string]interface{}`，decoder 内部通过 `reflect.MakeMap` 创建的中间 map 不可寻址（CanSet() == false），导致 `decodeMapFromMap` 执行 `val.Set(valMap)` 时 panic。

## 复现
```bash
docker build --platform linux/amd64 -f mitchellh.Dockerfile -t mapstructure-021 .
docker run -it mapstructure-021:latest
# 容器内：
go test . -run TestDecodeIntermeidateMapsSettable -count=1
# 预期：panic: reflect: reflect.Value.Set using unaddressable value
```

## 验证命令
```bash
git clone --single-branch --branch fix-decode-struct-settable-map-021 git@github.com:fengwang001/mapstructure.git && cd mapstructure && go test . -run TestDecodeIntermeidateMapsSettable -count=3
```
