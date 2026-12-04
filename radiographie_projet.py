#!/usr/bin/env python3
import os, glob, re, subprocess, html
home = os.path.expanduser("~")
cibles = [os.path.join(home, d) for d in sorted(os.listdir(home)) if os.path.isdir(os.path.join(home, d, ".git"))]
proj = subprocess.getoutput('zenity --list --title="📐 Radiographie Réelle + Logs" --text="Choisis le projet à photographier et auditer :" --column="Dossier" ' + " ".join(f'"{c}"' for c in cibles) + ' --width=480 --height=280 2>/dev/null').strip()
if not proj or not os.path.isdir(proj): exit(0)
nom = os.path.basename(proj)
out_dir = os.path.expanduser(f"~/Bureau/Captures_{nom}")
os.makedirs(out_dir, exist_ok=True)
for old in glob.glob(f"{out_dir}/*.png"): os.remove(old)
logs_txt, imgs_html = "", ""

if os.path.exists(os.path.join(proj, "project.godot")):
    sc = "res://MainLink.tscn" if os.path.exists(os.path.join(proj, "MainLink.tscn")) else "res://scenes/Main.tscn"
    bot = os.path.join(proj, "_AutoSnap.gd")
    gd = f'extends SceneTree\nfunc _init():\n\tvar m = load("{sc}").instance()\n\tget_root().add_child(m)\n\tfor _i in range(4): yield(self, "idle_frame")\n\t_s("01_Ecran_Principal")\n\tif m.get("menu_accueil") != null:\n\t\tm.menu_accueil.visible = false; self.paused = false\n\t\tyield(self, "idle_frame"); yield(self, "idle_frame"); _s("02_En_Jeu")\n\t\tm.hud.carte_panel.visible = true; yield(self, "idle_frame"); _s("03_Carte_M"); m.hud.carte_panel.visible = false\n\t\tif m.get("trophees_ui") != null: m.trophees_ui.basculer(); yield(self, "idle_frame"); _s("04_Trophees_H"); m.trophees_ui.basculer()\n\t\tif m.get("geo") != null: m.geo.basculer_panneau(); yield(self, "idle_frame"); _s("05_Communes_N"); m.geo.basculer_panneau()\n\tquit()\nfunc _s(n : String):\n\tvar im = get_root().get_texture().get_data(); im.flip_y(); im.save_png("{out_dir}/" + n + ".png")\n'
    open(bot, "w", encoding="utf-8").write(gd)
    r = subprocess.run(["godot3", "--path", proj, "-s", "res://_AutoSnap.gd"], capture_output=True, text=True)
    if os.path.exists(bot): os.remove(bot)
    logs_txt = (r.stdout + "\n" + r.stderr).strip()
else:
    auds = glob.glob(f"{proj}/*audit*.py") + glob.glob(f"{proj}/radar_360.py")
    if auds:
        r = subprocess.run(["python3", auds[0]], capture_output=True, text=True)
        logs_txt = re.sub(r"\x1b\[[0-9;]*m", "", r.stdout + "\n" + r.stderr).strip()

for im in sorted(os.listdir(out_dir)):
    if im.endswith(".png"):
        imgs_html += f"<div class='p'><h2>📸 {im[:-4].replace('_', ' ')}</h2><img src='Captures_{nom}/{im}'></div>"
out_html = os.path.expanduser(f"~/Bureau/RADIOGRAPHIE_{nom}.html")
open(out_html, "w", encoding="utf-8").write(f"<html><head><meta charset='utf-8'><style>body{{background:#0a121c;color:#eceff1;font-family:sans-serif;margin:20px}}h1,h2{{color:#ffd54f}}.p{{page-break-after:always;margin-bottom:24px}}img{{max-width:100%;border:2px solid #4fc3f7;border-radius:8px}}pre{{background:#111d2b;border-left:4px solid #ff5252;padding:12px;white-space:pre-wrap;font-size:12px}}</style></head><body><h1>📐 Radiographie Visuelle & Logs Réels : {nom}</h1><p>Ctrl+P pour imprimer/enregistrer en PDF</p>{imgs_html}<div class='p'><h2>🩺 Logs & Erreurs Détectés en Exécution Réelle</h2><pre>{html.escape(logs_txt or '0 erreur détectée.')}</pre></div></body></html>")
subprocess.Popen(["xdg-open", out_html], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
