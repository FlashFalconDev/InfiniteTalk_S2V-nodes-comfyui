# InfiniteTalk_S2V ComfyUI 自定義節點集合

**版本**: 1.0.0  
**用途**: 為 InfiniteTalk_S2V_api 工作流提供所有必需的 ComfyUI 自定義節點

---

## 📦 包含的節點

此倉庫包含以下 5 個自定義節點（總計約 182 MB）：

| 節點名稱 | 大小 | 用途 |
|---------|------|------|
| ComfyUI-WanVideoWrapper | 66 MB | WanVideo/InfiniteTalk 核心節點 |
| comfyui_layerstyle | 91 MB | 圖片縮放和圖層處理 |
| audio-separation-nodes-comfyui | 1.5 MB | 音頻載入和處理 |
| comfyui-videohelpersuite | 792 KB | 視頻合成輸出 |
| comfyui-various | 612 KB | 實用工具節點 |

**注意**: `ComfyUI-Easy-Use` 使用官方倉庫：https://github.com/yolain/ComfyUI-Easy-Use.git

---

## 🚀 快速安裝

### 前置需求

- ComfyUI 已安裝
- Python 3.10+
- Git

### 安裝步驟

```bash
# 1. 進入 ComfyUI 自定義節點目錄
cd /path/to/ComfyUI/custom_nodes/

# 2. Clone 此倉庫
git clone https://github.com/FlashFalconDev/InfiniteTalk_S2V-nodes-comfyui.git temp_bundle

# 3. 複製所有節點到 custom_nodes 目錄
cp -r temp_bundle/ComfyUI-WanVideoWrapper ./
cp -r temp_bundle/comfyui_layerstyle ./
cp -r temp_bundle/audio-separation-nodes-comfyui ./
cp -r temp_bundle/comfyui-videohelpersuite ./
cp -r temp_bundle/comfyui-various ./

# 4. 清理臨時目錄
rm -rf temp_bundle

# 5. 安裝 ComfyUI-Easy-Use（使用官方倉庫）
git clone https://github.com/yolain/ComfyUI-Easy-Use.git
cd ComfyUI-Easy-Use
pip install -r requirements.txt
cd ..

# 6. 安裝額外依賴
pip install pydub librosa soundfile

# 7. 檢查 ffmpeg（視頻處理必需）
ffmpeg -version || echo "⚠️ 請安裝 ffmpeg: sudo apt-get install ffmpeg"
```

### 或使用自動安裝腳本

```bash
bash install.sh
```

---

## ✅ 驗證安裝

重啟 ComfyUI 後，在節點搜索中查找以下節點：

- ✅ `WanVideoModelLoader` (ComfyUI-WanVideoWrapper)
- ✅ `easy cleanGpuUsed` (ComfyUI-Easy-Use)
- ✅ `LayerUtility: ImageScaleByAspectRatio V2` (comfyui_layerstyle)
- ✅ `LoadAudio` (audio-separation-nodes-comfyui)
- ✅ `VHS_VideoCombine` (comfyui-videohelpersuite)
- ✅ `JWFloat` (comfyui-various)

---

## 📂 倉庫結構

```
InfiniteTalk_S2V-nodes-comfyui/
├── ComfyUI-WanVideoWrapper/        # 66 MB
├── comfyui_layerstyle/             # 91 MB
├── audio-separation-nodes-comfyui/ # 1.5 MB
├── comfyui-videohelpersuite/       # 792 KB
├── comfyui-various/                # 612 KB
├── install.sh                      # 自動安裝腳本
├── verify.py                       # 驗證腳本
└── README.md                       # 本文檔
```

---

## 🔧 手動更新

更新此節點集合：

```bash
cd /path/to/ComfyUI/custom_nodes/
git clone https://github.com/FlashFalconDev/InfiniteTalk_S2V-nodes-comfyui.git temp_update

# 更新特定節點
rm -rf ComfyUI-WanVideoWrapper
cp -r temp_update/ComfyUI-WanVideoWrapper ./

rm -rf temp_update
```

---

## 📚 相關文檔

### Worker 專案文檔
- [COMFYUI_WORKFLOWS.md](https://github.com/FlashFalconDev/worker/blob/master/COMFYUI_WORKFLOWS.md) - InfiniteTalk_S2V 工作流完整說明
- [COMFYUI_DEPLOYMENT_GUIDE.md](https://github.com/FlashFalconDev/worker/blob/master/COMFYUI_DEPLOYMENT_GUIDE.md) - ComfyUI 部署指南
- [InfiniteTalk_S2V_api.json](https://github.com/FlashFalconDev/worker/blob/master/workflows/InfiniteTalk_S2V_api.json) - 工作流文件

### 工作流使用
此節點集合配合 `InfiniteTalk_S2V_api.json` 工作流使用，支持：
- 🎬 圖片轉視頻（Image-to-Video）
- 🎭 多動作控制（Multi-action prompts）
- 📐 自適應解析度（480-1280px，自動對齊 16 倍數）
- 🎵 音頻驅動的人物動畫

---

## ⚠️ 注意事項

1. **磁碟空間**: 節點本身約 182 MB，但工作流所需的模型文件約 **39 GB**
2. **GPU 記憶體**: InfiniteTalk_S2V 工作流需要至少 16 GB VRAM
3. **依賴項**: 
   - ffmpeg（視頻處理）
   - pydub, librosa, soundfile（音頻處理）
4. **ComfyUI-Easy-Use**: 此節點不包含在本倉庫中，請使用官方倉庫安裝

---

## 🐛 問題回報

如果遇到問題，請在以下任一倉庫提交 Issue：
- Worker 專案: https://github.com/FlashFalconDev/worker/issues
- 本倉庫: https://github.com/FlashFalconDev/InfiniteTalk_S2V-nodes-comfyui/issues

---

## 📄 授權

此倉庫包含的自定義節點來自各個原始專案，請參考各節點目錄中的 LICENSE 文件。

本倉庫作為集合打包，方便部署使用。

---

**維護者**: FlashFalconDev Team  
**最後更新**: 2026-02-11
