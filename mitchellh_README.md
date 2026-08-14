# mapstructure — task-022 复现环境

## 题目信息
- sample_id: bugfix_mapstructure_022
- bug_id: 038ad38
- task_type: bugfix
- bug_category: other（ErrorUnused 对不可导出字段处理顺序错误）

## Bug 描述
启用 ErrorUnused 时，不可导出字段对应的 map key 被提前从 unused 集合移除，导致 ErrorUnused 不报错。

## 复现
```bash
docker build --platform linux/amd64 -f mitchellh.Dockerfile -t mapstructure-022 .
docker run -it mapstructure-022:latest
go test . -run TestDecoder_ErrorUnused_NotSetable -count=1
# 预期：FAIL
```

## 验证命令
```bash
git clone --single-branch --branch fix-errorunused-unexported-022 git@github.com:fengwang001/mapstructure.git && cd mapstructure && go test . -run TestDecoder_ErrorUnused_NotSetable -count=3
```
