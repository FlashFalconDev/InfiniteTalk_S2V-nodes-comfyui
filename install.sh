#!/bin/bash
#===============================================================================
# InfiniteTalk_S2V 自定義節點自動安裝腳本
# 
# 用途：從 InfiniteTalk_S2V-nodes-comfyui 倉庫安裝所有必需節點
# 版本：1.0.0
# 更新日期：2026-02-11
#===============================================================================

set -e

# 顏色輸出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
log_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }
log_step() { echo -e "${BLUE}[STEP]${NC} $1"; }

#===============================================================================
# 配置
#===============================================================================

COMFYUI_DIR="${COMFYUI_DIR:-/home/ethan/AI/ComfyUI}"
CUSTOM_NODES_DIR="$COMFYUI_DIR/custom_nodes"
BUNDLE_REPO="https://github.com/FlashFalconDev/InfiniteTalk_S2V-nodes-comfyui.git"
EASY_USE_REPO="https://github.com/yolain/ComfyUI-Easy-Use.git"

echo ""
echo "🎯 InfiniteTalk_S2V 自定義節點安裝腳本"
echo "========================================================================"

#===============================================================================
# 檢查前置條件
#===============================================================================

# 檢查 ComfyUI 目錄
if [ ! -d "$COMFYUI_DIR" ]; then
    log_error "ComfyUI 目錄不存在: $COMFYUI_DIR"
    log_error "請先安裝 ComfyUI 或設置 COMFYUI_DIR 環境變數"
    log_error "例如: export COMFYUI_DIR=/path/to/your/ComfyUI"
    exit 1
fi

log_info "ComfyUI 目錄: $COMFYUI_DIR"
log_info "自定義節點目錄: $CUSTOM_NODES_DIR"
echo ""

# 創建自定義節點目錄（如果不存在）
mkdir -p "$CUSTOM_NODES_DIR"
cd "$CUSTOM_NODES_DIR" || exit 1

#===============================================================================
# 安裝節點集合
#===============================================================================

log_step "步驟 1/4: 下載節點集合倉庫..."
echo ""

if [ -d "temp_infinitetalk_bundle" ]; then
    log_warn "臨時目錄已存在，刪除舊版本..."
    rm -rf temp_infinitetalk_bundle
fi

if git clone "$BUNDLE_REPO" temp_infinitetalk_bundle; then
    log_info "✅ 節點集合下載完成"
else
    log_error "❌ 下載失敗，請檢查網路連接或倉庫地址"
    exit 1
fi

echo ""

#===============================================================================
# 複製節點
#===============================================================================

log_step "步驟 2/4: 安裝自定義節點..."
echo ""

NODES=(
    "ComfyUI-WanVideoWrapper:66MB"
    "comfyui_layerstyle:91MB"
    "audio-separation-nodes-comfyui:1.5MB"
    "comfyui-videohelpersuite:792KB"
    "comfyui-various:612KB"
)

for node_info in "${NODES[@]}"; do
    IFS=':' read -r node_name node_size <<< "$node_info"
    
    if [ -d "$node_name" ]; then
        log_warn "$node_name 已存在，跳過"
    else
        log_info "安裝 $node_name ($node_size)..."
        if cp -r "temp_infinitetalk_bundle/$node_name" ./; then
            log_info "✅ $node_name 安裝完成"
        else
            log_error "❌ $node_name 安裝失敗"
        fi
    fi
    echo ""
done

#===============================================================================
# 清理
#===============================================================================

log_info "清理臨時文件..."
rm -rf temp_infinitetalk_bundle
echo ""

#===============================================================================
# 安裝 ComfyUI-Easy-Use
#===============================================================================

log_step "步驟 3/4: 安裝 ComfyUI-Easy-Use（官方倉庫）..."
echo ""

if [ -d "ComfyUI-Easy-Use" ]; then
    log_warn "ComfyUI-Easy-Use 已安裝，跳過"
else
    log_info "下載 ComfyUI-Easy-Use..."
    if git clone "$EASY_USE_REPO" ComfyUI-Easy-Use; then
        log_info "✅ 下載完成"
        
        if [ -f "ComfyUI-Easy-Use/requirements.txt" ]; then
            log_info "安裝 Python 依賴..."
            cd ComfyUI-Easy-Use
            pip install -r requirements.txt -q || log_warn "依賴安裝可能有問題，請手動檢查"
            cd ..
        fi
        
        log_info "✅ ComfyUI-Easy-Use 安裝完成"
    else
        log_error "❌ ComfyUI-Easy-Use 下載失敗"
    fi
fi

echo ""

#===============================================================================
# 安裝額外依賴
#===============================================================================

log_step "步驟 4/4: 安裝額外依賴..."
echo ""

log_info "安裝音頻處理庫..."
if pip install pydub librosa soundfile -q; then
    log_info "✅ 音頻處理庫安裝完成"
else
    log_warn "⚠️  音頻處理庫安裝可能有問題"
fi

echo ""

#===============================================================================
# 檢查 ffmpeg
#===============================================================================

log_info "檢查 ffmpeg 安裝狀態..."

if command -v ffmpeg >/dev/null 2>&1; then
    log_info "✅ ffmpeg 已安裝: $(ffmpeg -version | head -1)"
else
    log_warn "⚠️  未檢測到 ffmpeg"
    log_warn "   視頻處理功能需要 ffmpeg"
    log_warn "   Ubuntu/Debian 安裝命令: sudo apt-get install ffmpeg"
fi

#===============================================================================
# 完成
#===============================================================================

echo ""
echo "========================================================================"
log_info "🎉 所有必需節點安裝完成！"
echo ""
log_info "📊 安裝摘要："
log_info "   - 節點數量: 6 個"
log_info "   - 總大小: 約 182 MB"
log_info "   - 安裝位置: $CUSTOM_NODES_DIR"
echo ""
log_warn "⚠️  重要提示："
log_warn "   1. 請重啟 ComfyUI 以載入新節點"
log_warn "   2. 確保模型文件已就位（約 39 GB）"
log_warn "   3. 運行驗證腳本確認節點載入成功"
echo ""
echo "📚 相關文檔："
echo "   - README.md - 本倉庫說明"
echo "   - verify.py - 節點驗證腳本"
echo ""
echo "🔧 驗證安裝："
echo "   python verify.py"
echo ""
echo "========================================================================"
