#!/bin/bash
# ================================================================
# 一般ユーザー手動セットアップスクリプト
# home-manager では管理できない設定を個別に実行する
# 実行タイミング: home-manager switch 後に1回だけ実行
# ================================================================

set -e

echo "========================================"
echo "  一般ユーザー手動セットアップ開始"
echo "			chmod +x ./setup-user-manual.sh"
echo "			./setup-user-manual.sh"
echo "========================================"

# ----------------------------------------------------------------
# 1. CapsLock → Control キーリマップ
#    理由: system.keyboard.remapCapsLockToControl は nix-darwin 専用
# ----------------------------------------------------------------
#			echo "[1/5] CapsLock → Control リマップ..."
#			# 現在のユーザーのキーボード設定を変更
#			hidutil property --set '{"UserKeyMapping":[
#			    {"HIDKeyboardModifierMappingSrc":0x700000039,"HIDKeyboardModifierMappingDst":0x7000000E0}
#			]}'
#			echo "  ✓ CapsLock → Control (即時反映)"

# ----------------------------------------------------------------
# 2. カーソルサイズ変更
#    理由: universalaccess.mouseDriverCursorSize は root から変更不可
# ----------------------------------------------------------------
echo "[2/5] カーソルサイズ変更..."
defaults write com.apple.universalaccess mouseDriverCursorSize -float 2.8
echo "  ✓ カーソルサイズ = 2.8 (要:再ログイン)"

# ----------------------------------------------------------------
# 3. 電源管理設定
#    理由: pmset は sudo が必要だが、ユーザーレベルの設定は可能
# ----------------------------------------------------------------
echo "[3/5] 電源管理設定..."
# ユーザーレベルで設定可能な項目
pmset -u displaysleep 20    # バッテリー時: 20分
echo "  ✓ displaysleep = 20分 (バッテリー時)"

# ----------------------------------------------------------------
# 4. トラックパッドのタップ設定
#    理由: trackpad.Clicking は一部の環境で home.activation から反映されない
# ----------------------------------------------------------------
echo "[4/5] トラックパッド設定..."
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool false
defaults write -g com.apple.mouse.tapBehavior -int 0
echo "  ✓ タップしてクリック = 無効"

# ----------------------------------------------------------------
# 5. アクセシビリティ設定（手動操作が必要なもの）
#    理由: SIP保護によりスクリプトから自動設定不可
# ----------------------------------------------------------------
echo "[5/5] 手動設定が必要な項目"
echo ""
echo "  以下はシステム設定アプリから手動で変更してください:"
echo ""
echo "  [システム設定] → [プライバシーとセキュリティ] → [アクセシビリティ]"
echo "    → Terminal.app にフルアクセス権限を付与"
echo ""
echo "  [システム設定] → [キーボード] → [キーボードショートカット] → [修飾キー]"
echo "    → Caps Lockキー → Controlキー に変更"
echo "    ※上記 hidutil は一時的な対応。永続化にはシステム設定からの変更が必要"
echo ""
echo "  [システム設定] → [デスクトップとDock] → [ホットコーナー]"
echo "    → home.activation で設定済みだが、反映されない場合は手動で確認"
echo ""

# ----------------------------------------------------------------
# 反映確認
# ----------------------------------------------------------------
echo "========================================"
echo "  セットアップ完了"
echo "========================================"
echo ""
echo "以下のコマンドで設定を確認してください:"
echo "  defaults read com.apple.universalaccess mouseDriverCursorSize"
echo "  defaults read com.apple.dock tilesize"
echo "  defaults read com.apple.screencapture location"
echo ""
echo "※再ログインまたは再起動を推奨します"
