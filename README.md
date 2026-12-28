<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/logo.svg" />
    <source media="(prefers-color-scheme: light)" srcset="assets/logo-light.svg" />
    <img src="assets/logo.svg" alt="Xenostium Logo" width="150" />
  </picture>
  <h1>🛸 Xenostium</h1>
  <p><b>A sleek, custom-branded Hyprland & Quickshell desktop environment for Arch Linux.</b></p>

  <p>
    <img src="https://shields.io" alt="Arch Linux" />
    <img src="https://shields.io" alt="Hyprland" />
    <img src="https://shields.io" alt="Quickshell" />
    <img src="https://shields.io" alt="License" />
  </p>

  <br />

  <table>
    <tr>
      <td align="center"><b>🖥️ Desktop Overview</b></td>
      <td align="center"><b>✨ Welcome & Branding</b></td>
    </tr>
    <tr>
      <td><img src="assets/preview.png" alt="Xenostium Desktop Preview" width="430" /></td>
      <td><img src="assets/welcome.png" alt="Xenostium Welcome Screen" width="430" /></td>
    </tr>
  </table>
</div>

---

## ✨ Highlights & Features
- **Modular Hyprland Config:** Clean Lua-based configuration structure for easy customization.
- **Custom Quickshell UI:** Rebranded interface with crisp vector UFO artwork and adaptive theme colors.
- **Smart Screenshots:** Built-in screen capture shortcuts designed for keyboards without a `Print` key.
- **Terminal & Prompt:** Configured for **Kitty** / **Foot** + **Fish** + **Fastfetch** with custom UFO graphics.
- **Vietnamese Input:** Pre-configured **Fcitx5 + UniKey** (VNI ready out of the box).

## ⌨️ Essential Keybinds

| Shortcut | Action |
| :--- | :--- |
| `Super + Enter` | Open Terminal (**Kitty**) |
| `Super + H` | Open **Xenostium** Guide, Welcome & Settings |
| `Super + Shift + S` | Capture selected region to clipboard & `~/Pictures` |
| `Super + Shift + A` | Capture full screen to clipboard & `~/Pictures` |
| `Super + L` | Lock screen |
| `Super + 1..9` | Switch workspaces |

## 🚀 One-Line Installation

Run this single command in your terminal to launch the **Xenostium** TUI installer directly:

```bash
curl -fsSL https://https://githubusercontent.com/Im-hate-coding/xenostium/main/install/get.sh | bash
```

<details>
<summary>Manual Clone (Alternative)</summary>

```bash
git clone https://github.com/Im-hate-coding/xenostium.git ~/xenostium
cd ~/xenostium && ./install.sh
```
</details>

## 🙏 Credits & Attribution
- Forked and customized from **[Serpantinum](https://github.com/ilyamiro/serpantinum)** created by **Illia Miroshnichenko (`@ilyamiro`)**.
- Rebranded, customized, and maintained by **`@Im_hate_coding`** ([Im-hate-coding](https://github.com/Im-hate-coding)).

## 📄 License
This project is licensed under the **GNU Affero General Public License v3.0 (AGPL-3.0)** — see the [LICENSE.md](LICENSE.md) file for details.
