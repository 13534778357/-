# 视频提示词反推 (Video Prompt Reverse Engineering)

把一条参考视频反推成可复用的生成提示词：逐镜分镜、产品槽位、风格与音乐方向，换一个产品就能按同样的结构重新生成。

## 包含什么

- `video_prompt_reverse/SKILL.md` — 完整工作流：先提取事实，再建分镜表，反推产品与风格、音乐方向，写出可复用提示词，最后生成测试版逐帧验证
- `video_prompt_reverse/skill.yaml` — skill 元信息
- `video_prompt_reverse/scripts/analyze-video.sh` — 分析脚本：输出时长/分辨率/帧率、音频音量，并按每秒 1 帧抽帧
- `video_prompt_reverse/references/saka-example.md` — 一个实际案例（SAKA 参考视频的反推记录）

## 分析脚本用法

需要本机装有 `ffmpeg` / `ffprobe`：

```bash
bash video_prompt_reverse/scripts/analyze-video.sh <参考视频.mp4> <输出文件夹>
```

## 工作流要点

1. **先提取事实** — 用 ffprobe 和抽帧确认时长、分辨率、镜头切分，看不清的标为未知，不编造
2. **建分镜表** — 每个镜头标起始/结束时间、景别、运镜、主体动作和光线变化
3. **产品做成槽位** — 把产品材质、颜色、形状抽成可替换项，换产品图即可复用同一套提示词
4. **音乐只反推方向** — 描述情绪、速度、配器和冷暖，不编造曲名和作者
5. **先测后做长版** — 先生成一条短测试版逐帧对比参考，确认无误再分段生成完整版并拼接

注：`SKILL.md` 中的部分步骤（如 `media.generate_video`）是 Muse 环境的工具调用，在其他环境使用时需要替换成对应的视频生成方式；分镜与反推方法本身与工具无关。
