# mapstructure — task-023 复现环境

## 题目信息
- sample_id: bugfix_mapstructure_023
- bug_id: 0318dc3
- task_type: bugfix
- bug_category: nil（IsNil on non-nilable type panic）

## Bug 描述
将 map 类型解码到 []struct{} 时，decodeSlice 在判断数据类型前调用了 dataVal.IsNil()，map 不支持 IsNil，导致 panic。

## 复现
```bash
docker build --platform linux/amd64 -f mitchellh.Dockerfile -t mapstructure-023 .
docker run -it mapstructure-023:latest
go test . -run TestDecodeBadDataTypeInSlice -count=1
```

## 验证命令
```bash
git clone --single-branch --branch fix-bad-data-slice-023 git@github.com:fengwang001/mapstructure.git && cd mapstructure && go test . -run TestDecodeBadDataTypeInSlice -count=3
```
