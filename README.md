# terminal-dotfiles

หน้าตาเทอร์มินัล: Ghostty (ธีม สี ฟอนต์ หน้าต่าง cursor shader) และ prompt ของ Starship
ไม่มี keybind และไม่มีค่าการใช้งานอื่น ๆ เช่น copy-on-select หรือ scrollback

| ไฟล์ | ปลายทาง |
|---|---|
| `ghostty/config` | `~/.config/ghostty/config` |
| `ghostty/shaders/` (submodule [sahaj-b/ghostty-cursor-shaders](https://github.com/sahaj-b/ghostty-cursor-shaders)) | `~/.config/ghostty/shaders` |
| `starship/starship.toml` | `~/.config/starship.toml` |

## ติดตั้ง

```sh
brew install --cask ghostty font-jetbrains-mono-nerd-font
brew install starship

# เปิด Starship ใน shell ที่ใช้ (เลือกบรรทัดเดียว)
echo 'eval "$(starship init bash)"' >> ~/.bash_profile   # bash บน macOS
echo 'eval "$(starship init bash)"' >> ~/.bashrc         # bash บน Linux
echo 'eval "$(starship init zsh)"'  >> ~/.zshrc          # zsh

git clone --recursive https://github.com/poomiput/terminal-dotfiles.git
cd terminal-dotfiles && ./install.sh
```

`install.sh` ทำ symlink ไปยัง `~/.config` ถ้ามีไฟล์เดิมอยู่แล้ว จะย้ายไปเก็บเป็น `.bak-<เวลา>` ก่อน
จากนั้นกด ⌘⇧, ใน Ghostty เพื่อโหลดคอนฟิกใหม่

## Prompt

บรรทัดแรกฝั่งซ้ายแสดง path และสถานะ git ส่วนฝั่งขวาแสดงเวอร์ชันของภาษาที่ใช้ในโปรเจกต์นั้น
ตามด้วย exit code, เวลาที่คำสั่งใช้ และเวลาปัจจุบัน บรรทัดที่สองมีแค่ `❯`
ตัวอย่างเช่น `v21.0.0` คือ module `c`, `v8.5.12` คือ `php` และ `18:33` คือ `time`
ใช้ `starship explain` เพื่อดูว่าแต่ละส่วนมาจาก module ไหน
