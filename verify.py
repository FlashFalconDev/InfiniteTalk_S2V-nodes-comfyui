#!/usr/bin/env python3
"""
InfiniteTalk_S2V 自定義節點驗證腳本

用途：檢查所有必需的 ComfyUI 自定義節點是否已正確安裝
版本：1.0.0
更新日期：2026-02-11
"""

import os
import sys

# 配置
COMFYUI_DIR = os.getenv("COMFYUI_DIR", "/home/ethan/AI/ComfyUI")
CUSTOM_NODES_DIR = os.path.join(COMFYUI_DIR, "custom_nodes")

# 必需節點清單
REQUIRED_NODES = [
    {
        "name": "ComfyUI-WanVideoWrapper",
        "size": "66 MB",
        "description": "WanVideo/InfiniteTalk 核心節點",
    },
    {"name": "ComfyUI-Easy-Use", "size": "23 MB", "description": "GPU 記憶體清理工具"},
    {
        "name": "comfyui_layerstyle",
        "size": "91 MB",
        "description": "圖片縮放和圖層處理",
    },
    {
        "name": "audio-separation-nodes-comfyui",
        "size": "1.5 MB",
        "description": "音頻載入和處理",
    },
    {
        "name": "comfyui-videohelpersuite",
        "size": "792 KB",
        "description": "視頻合成輸出",
    },
    {"name": "comfyui-various", "size": "612 KB", "description": "實用工具節點"},
]


def check_node(node_info):
    """檢查單個節點是否存在"""
    node_path = os.path.join(CUSTOM_NODES_DIR, node_info["name"])
    exists = os.path.isdir(node_path)

    status = "✅" if exists else "❌"
    print(
        f"{status} {node_info['name']:40s} ({node_info['size']:>7s}) - {node_info['description']}"
    )

    return exists


def main():
    print("=" * 80)
    print("🔍 InfiniteTalk_S2V 必需節點驗證")
    print("=" * 80)
    print()
    print(f"📂 ComfyUI 目錄: {COMFYUI_DIR}")
    print(f"📂 自定義節點目錄: {CUSTOM_NODES_DIR}")
    print()

    if not os.path.exists(CUSTOM_NODES_DIR):
        print(f"❌ 錯誤：自定義節點目錄不存在: {CUSTOM_NODES_DIR}")
        print(f"   請先安裝 ComfyUI 或設置 COMFYUI_DIR 環境變數")
        sys.exit(1)

    print("檢查必需節點...")
    print("-" * 80)

    results = []
    for node_info in REQUIRED_NODES:
        result = check_node(node_info)
        results.append(result)

    print("-" * 80)
    print()

    # 統計結果
    total = len(results)
    installed = sum(results)
    missing = total - installed

    print(f"📊 檢查結果：")
    print(f"   - 總數: {total}")
    print(f"   - 已安裝: {installed}")
    print(f"   - 缺失: {missing}")
    print()

    if missing == 0:
        print("🎉 所有必需節點已正確安裝！")
        print()
        print("⏭️  下一步：")
        print("   1. 重啟 ComfyUI")
        print("   2. 確保模型文件已就位（約 39 GB）")
        print("   3. 載入 InfiniteTalk_S2V_api.json 工作流")
        print()
        sys.exit(0)
    else:
        print("⚠️  部分節點缺失，請安裝缺少的節點")
        print()
        print("🔧 安裝方法：")
        print("   方法 1: 執行自動安裝腳本")
        print("   bash install.sh")
        print()
        print("   方法 2: 手動安裝缺失的節點")
        print(f"   cd {CUSTOM_NODES_DIR}")

        for i, node_info in enumerate(REQUIRED_NODES):
            if not results[i]:
                print(f"   # 安裝 {node_info['name']}")
                if node_info["name"] == "ComfyUI-Easy-Use":
                    print(
                        f"   git clone https://github.com/yolain/ComfyUI-Easy-Use.git"
                    )
                else:
                    print(f"   # 從 InfiniteTalk_S2V-nodes-comfyui 倉庫複製")
        print()
        sys.exit(1)


if __name__ == "__main__":
    main()
