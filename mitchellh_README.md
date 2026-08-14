# mapstructure — task-024 复现环境

## 题目信息
- sample_id: bugfix_mapstructure_024
- bug_id: 713b9f9
- task_type: bugfix
- bug_category: nil

## Bug 描述
nil map 解码到结构体的 map 字段时，没有保留 nil 语义；decodeMapFromMap 未区分 nil map 和 empty map。

## 复现
```bash
docker build --platform linux/amd64 -f mitchellh.Dockerfile -t mapstructure-024 .
docker run -it mapstructure-024:latest
go test . -run TestDecodeTable -count=1
```

## 验证命令
```bash
git clone --single-branch --branch fix-decode-map-nil-preserve-024 git@github.com:fengwang001/mapstructure.git && cd mapstructure && go test . -run TestDecodeTable -count=3
```
