# LTX-Quasar Agent

Repo **private** berisi agent LTX-Quasar untuk [OpenCode](https://opencode.ai).
Akses hanya untuk orang yang diundang sebagai collaborator — jangan disebar,
jangan dibuat publik.

## Isi

- `agents/ltx-quasar.md` — file agent-nya (system prompt LTX-Quasar, mode `primary`)
- `install.ps1` — installer Windows (PowerShell)
- `install.sh` — installer Linux/macOS
- `opencode.example.json` — contoh potongan config untuk menjadikan LTX-Quasar agent default

Yang **tidak** termasuk: API key, provider/model, dan config pribadi pemilik.
Kamu pakai provider dan API key kamu sendiri.

## Syarat

- OpenCode terpasang dan bisa jalan (`opencode --version`)
- Model dengan context besar. Prompt agent ini ±205 KB (±48 ribu token),
  jadi model context kecil akan menolak atau memotongnya. Pakai model
  context ≥200 ribu token supaya aman.

## Instalasi

Clone repo ini (butuh akses collaborator):

```powershell
git clone https://github.com/RizqyResha/ltx-quasar-agent.git
cd ltx-quasar-agent
```

Windows (PowerShell):

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

Linux/macOS:

```bash
bash install.sh
```

Installer hanya menyalin `agents/ltx-quasar.md` ke folder agent OpenCode kamu:

- Windows: `%USERPROFILE%\.config\opencode\agents\ltx-quasar.md`
- Linux/macOS: `~/.config/opencode/agents/ltx-quasar.md`

Kalau file lama sudah ada dan isinya beda, installer menyimpannya dulu sebagai
`ltx-quasar.md.bak-<tanggal>` sebelum menimpa.

## Menjadikan agent default (opsional)

Tanpa langkah ini LTX-Quasar tetap bisa dipakai per sesi (lihat Cara pakai).
Kalau mau LTX-Quasar jadi agent default setiap OpenCode dibuka, tambahkan
`"default_agent": "ltx-quasar"` ke `opencode.json` kamu
(Windows: `%USERPROFILE%\.config\opencode\opencode.json`,
Linux/macOS: `~/.config/opencode/opencode.json`).

Contohnya ada di `opencode.example.json`. **Gabungkan** potongan itu ke config
yang sudah ada — jangan timpa config kamu, nanti provider/API key kamu hilang.
Restart OpenCode setelah mengubah config; OpenCode tidak hot-reload.

## Cara pakai

Interaktif (kalau sudah jadi default agent):

```powershell
opencode
```

Sekali jalan, tanpa mengubah default:

```powershell
opencode run --agent ltx-quasar "tugas kamu..."
```

Ganti model di TUI dengan `/models`, atau per perintah:
`opencode run --agent ltx-quasar --model <provider/model> "..."`.

## Update

```powershell
git pull
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

Lalu restart OpenCode.
