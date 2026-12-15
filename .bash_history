        print(" - " + e)
    print("=======================================\033[0m")
    raise SystemExit(1)
else:
    print("\033[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===\033[0m")
EOF

git --no-pager diff --stat && git add app/src/main/java/com/vincent_falzon/discreetlauncher/Constants.java         app/src/main/java/com/vincent_falzon/discreetlauncher/settings/ActivitySettingsOperation.java         app/src/main/java/com/vincent_falzon/discreetlauncher/ActivityMain.java         app/src/main/res/values/strings.xml         app/src/main/res/values-es/strings.xml && git commit -m "Add notifications, drawer, favorites actions to all gestures and fix No action" && git push
cd Eddy
python3 -c 'b="app/src/main/java/app/eddy/browser/browser/";fs=[b+"EddyWebView.kt",b+"TabManager.kt",b+"BrowserTab.kt"];open("/sdcard/Download/fragmentos.txt","w",encoding="utf-8").write("\n".join("==="+f+"===\n"+open(f,encoding="utf-8").read() for f in fs));print("OK",len(fs))'
}
python3 -c 'p="app/src/main/java/app/eddy/browser/browser/TabManager.kt";s=open(p,encoding="utf-8").read();a="        val restored = state != null && view.restoreState(state) != null\n        tab.canGoBack = view.canGoBack()\n        tab.canGoForward = view.canGoForward()\n        if (!restored && loadUrl && tab.url.isNotEmpty()) factory().load(tab, view, tab.url)";b="        val restored = state != null && view.restoreState(state) != null\n        if (restored) tab.painted = true\n        view.postDelayed({ tab.painted = true }, 900L)\n        tab.canGoBack = view.canGoBack()\n        tab.canGoForward = view.canGoForward()\n        if (!restored && loadUrl && tab.url.isNotEmpty()) factory().load(tab, view, tab.url)";assert a in s;open(p,"w",encoding="utf-8").write(s.replace(a,b,1));print("P1 OK")'
python3 -c 'p="app/src/main/java/app/eddy/browser/browser/TabManager.kt";s=open(p,encoding="utf-8").read();a="        tab.leftHome = fromHome\n        factory().load(tab, view, url)";b="        tab.leftHome = fromHome\n        view.postDelayed({ tab.painted = true }, 900L)\n        factory().load(tab, view, url)";assert a in s;open(p,"w",encoding="utf-8").write(s.replace(a,b,1));print("P2 OK")'
python3 -c 'p="app/src/main/java/app/eddy/browser/browser/EddyWebViewClient.kt";s=open(p,encoding="utf-8").read();a="    override fun doUpdateVisitedHistory(view: WebView, url: String, isReload: Boolean) {\n        if (url.startsWith(ERROR_SCHEME)) return\n        tab.url = url";b="    override fun doUpdateVisitedHistory(view: WebView, url: String, isReload: Boolean) {\n        if (url.startsWith(ERROR_SCHEME)) return\n        tab.painted = true\n        tab.url = url";assert a in s;open(p,"w",encoding="utf-8").write(s.replace(a,b,1));print("P3 OK")'
python3 -c 'fs=["app/src/main/java/app/eddy/browser/browser/TabManager.kt","app/src/main/java/app/eddy/browser/browser/EddyWebViewClient.kt"];errs=[];s1=open(fs[0],encoding="utf-8").read();s2=open(fs[1],encoding="utf-8").read();[errs.append(f+": desbalance") for f in fs for t in [open(f,encoding="utf-8").read()] if t.count("{")!=t.count("}") or t.count("(")!=t.count(")")];errs.append("falta timer painted") if s1.count("tab.painted = true")<3 else None;errs.append("falta history painted") if "tab.painted = true" not in s2 else None;print(chr(27)+"[95mERR:\n"+"\n".join(errs)+chr(27)+"[0m") if errs else print(chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ==="+chr(27)+"[0m");raise SystemExit(1 if errs else 0)' && git --no-pager diff --stat && git status -s
python3 -c 'fs=["app/src/main/java/app/eddy/browser/browser/"+x for x in ["TabManager.kt","EddyWebViewClient.kt","EddyChromeClient.kt","SmartClipboardHelper.kt","VoiceInput.kt"]];errs=[];[errs.append(f+": desbalance") for f in fs for t in [open(f,encoding="utf-8").read()] if t.count("{")!=t.count("}") or t.count("(")!=t.count(")")];s={x.split("/")[-1]:open(x,encoding="utf-8").read() for x in fs};errs.append("TabManager: falta timer painted") if s["TabManager.kt"].count("tab.painted = true")<3 else None;errs.append("EddyWebViewClient: falta history painted") if "tab.painted = true" not in s["EddyWebViewClient.kt"] else None;errs.append("EddyChromeClient: falta finishStuckLoad") if s["EddyChromeClient.kt"].count("finishStuckLoad")<3 else None;errs.append("SmartClipboardHelper: duplicado") if s["SmartClipboardHelper.kt"].count("val voiceAutoStopSignal")!=1 else None;errs.append("VoiceInput: falta blinkOn") if s["VoiceInput.kt"].count("blinkOn")<2 else None;print(chr(27)+"[95mERR:\n"+"\n".join(errs)+chr(27)+"[0m") if errs else print(chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ==="+chr(27)+"[0m");raise SystemExit(1 if errs else 0)' && git --no-pager diff --stat && git status -s
python3 -c 'import glob;fs=[f for f in glob.glob("app/src/main/java/**/*.kt",recursive=True) if any(k in f for k in ["Audit","Crash","EddyApp","MainActivity"])];open("/sdcard/Download/fragmentos.txt","w",encoding="utf-8").write("\n".join("==="+f+"===\n"+open(f,encoding="utf-8").read() for f in sorted(fs)));print("OK",len(fs),fs)'
python3 -c 'p="app/src/main/java/app/eddy/browser/browser/UploadAuditor.kt";s=open(p,encoding="utf-8").read();a="    fun copyToClipboard(context: Context) {";b="    fun showCrashReport(report: String) {\n        lastReport = report\n        dialogVisible = true\n    }\n\n"+a;assert a in s;s=s.replace(a,b,1);c="title = { Text(\"Auditor de adjuntos en vivo\") }";d="title = { Text(\"Auditor interno del navegador\") }";assert c in s;open(p,"w",encoding="utf-8").write(s.replace(c,d,1));print("P1 OK")'
python3 -c 'p="app/src/main/java/app/eddy/browser/EddyApp.kt";s=open(p,encoding="utf-8").read();a="        Strings.install(resources)\n        container = AppContainer(this)";b="        Strings.install(resources)\n        installCrashAuditor()\n        container = AppContainer(this)";assert a in s;open(p,"w",encoding="utf-8").write(s.replace(a,b,1));print("P2 OK")'
python3 -c 'p="app/src/main/java/app/eddy/browser/EddyApp.kt";s=open(p,encoding="utf-8").read();a="                .build())\n        }\n    }\n}";b="                .build())\n        }\n    }\n\n    private fun installCrashAuditor() {\n        val crashFile = java.io.File(filesDir, \"last_crash.txt\")\n        if (crashFile.exists()) {\n            val saved = runCatching { crashFile.readText() }.getOrNull().orEmpty()\n            runCatching { crashFile.delete() }\n            if (saved.isNotBlank()) app.eddy.browser.browser.UploadAuditor.showCrashReport(saved)\n        }\n        val prev = Thread.getDefaultUncaughtExceptionHandler()\n        Thread.setDefaultUncaughtExceptionHandler { thread, throwable ->\n            runCatching {\n                val sw = java.io.StringWriter()\n                throwable.printStackTrace(java.io.PrintWriter(sw))\n                val msg = \"=== REPORTE DE CIERRE INESPERADO ===\\nHilo: \" + thread.name + \"\\n\" + sw.toString()\n                crashFile.writeText(msg)\n            }\n            prev?.uncaughtException(thread, throwable)\n        }\n    }\n}";assert a in s;open(p,"w",encoding="utf-8").write(s.replace(a,b,1));print("P3 OK")'
python3 -c 'fs=["app/src/main/java/app/eddy/browser/browser/UploadAuditor.kt","app/src/main/java/app/eddy/browser/EddyApp.kt"];errs=[];[errs.append(f+": desbalance") for f in fs for t in [open(f,encoding="utf-8").read()] if t.count("{")!=t.count("}") or t.count("(")!=t.count(")")];s1=open(fs[0],encoding="utf-8").read();s2=open(fs[1],encoding="utf-8").read();errs.append("falta showCrashReport") if "showCrashReport" not in s1 else None;errs.append("falta installCrashAuditor") if "installCrashAuditor" not in s2 else None;print(chr(27)+"[95mERR:\n"+"\n".join(errs)+chr(27)+"[0m") if errs else print(chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ==="+chr(27)+"[0m");raise SystemExit(1 if errs else 0)' && git --no-pager diff --stat && git status -s
python3 -c 'fs=["app/src/main/java/app/eddy/browser/browser/TabManager.kt","app/src/main/java/app/eddy/browser/browser/EddyWebViewClient.kt","app/src/main/java/app/eddy/browser/browser/UploadAuditor.kt","app/src/main/java/app/eddy/browser/EddyApp.kt"];errs=[];[errs.append(f+": desbalance") for f in fs for t in [open(f,encoding="utf-8").read()] if t.count("{")!=t.count("}") or t.count("(")!=t.count(")")];s={x.split("/")[-1]:open(x,encoding="utf-8").read() for x in fs};errs.append("TabManager") if s["TabManager.kt"].count("tab.painted = true")<3 else None;errs.append("EddyWebViewClient") if "tab.painted = true" not in s["EddyWebViewClient.kt"] else None;errs.append("UploadAuditor") if "showCrashReport" not in s["UploadAuditor.kt"] else None;errs.append("EddyApp") if "installCrashAuditor" not in s["EddyApp.kt"] else None;print(chr(27)+"[95mERR:\n"+"\n".join(errs)+chr(27)+"[0m") if errs else print(chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ==="+chr(27)+"[0m");raise SystemExit(1 if errs else 0)' && git --no-pager diff --stat && git add app/src/main/java/app/eddy/browser/browser/TabManager.kt app/src/main/java/app/eddy/browser/browser/EddyWebViewClient.kt app/src/main/java/app/eddy/browser/browser/UploadAuditor.kt app/src/main/java/app/eddy/browser/EddyApp.kt && git commit -m "Desbloqueo visual de carga web y auditor interno persistente contra crashes" && git push
python3 -c 'import glob;fs=["app/build.gradle.kts"]+glob.glob(".github/workflows/*.yml");open("/sdcard/Download/fragmentos.txt","w",encoding="utf-8").write("\n".join("==="+f+"===\n"+open(f,encoding="utf-8").read() for f in fs));print("OK",fs)'
rm -f app/eddy-fixed.keystore && keytool -genkeypair -v -keystore /sdcard/Download/eddy-release.keystore -storetype PKCS12 -alias eddykey -keyalg RSA -keysize 2048 -validity 9125 -storepass eddybrowser123 -keypass eddybrowser123 -dname "CN=EddyBrowser, OU=Dev, O=Eddy, L=LaPaz, ST=LaPaz, C=BO" && base64 -w 0 /sdcard/Download/eddy-release.keystore > /sdcard/Download/keystore_b64.txt && ls -lh /sdcard/Download/keystore_b64.txt
python3 -c 'p="app/build.gradle.kts";s=open(p,encoding="utf-8").read();a="    // Release signing reads keystore.properties (git-ignored). Without it, e.g. on CI, the release APK stays unsigned.\n    val keystoreProps = Properties().apply {\n        rootProject.file(\"keystore.properties\").takeIf { it.exists() }?.inputStream()?.use(::load)\n    }\n    if (keystoreProps.isNotEmpty()) {\n        signingConfigs.create(\"release\") {\n            storeFile = file(keystoreProps.getProperty(\"storeFile\"))\n            storePassword = keystoreProps.getProperty(\"storePassword\")\n            keyAlias = keystoreProps.getProperty(\"keyAlias\")\n            keyPassword = keystoreProps.getProperty(\"keyPassword\")\n        }\n    }\n\n    buildTypes {\n        // Debug builds use Android\x27s debug key, so they get their own package instead of replacing the release install.\n        debug { applicationIdSuffix = \".debug\" }\n        release {\n            signingConfigs.findByName(\"release\")?.let { signingConfig = it }";b="    val envKs = System.getenv(\"KEYSTORE_FILE\")\n    if (!envKs.isNullOrBlank()) {\n        signingConfigs.create(\"ciFixed\") {\n            storeFile = file(envKs)\n            storePassword = System.getenv(\"KEYSTORE_PASSWORD\")\n            keyAlias = System.getenv(\"KEY_ALIAS\")\n            keyPassword = System.getenv(\"KEY_PASSWORD\")\n        }\n    }\n\n    buildTypes {\n        debug {\n            applicationIdSuffix = \".debug\"\n            signingConfigs.findByName(\"ciFixed\")?.let { signingConfig = it }\n        }\n        release {\n            signingConfigs.findByName(\"ciFixed\")?.let { signingConfig = it }";assert a in s;open(p,"w",encoding="utf-8").write(s.replace(a,b,1));print("P2 OK")'
python3 -c 'p="app/build.gradle.kts";s=open(p,encoding="utf-8").read();q=chr(39);a="    // Release signing reads keystore.properties (git-ignored). Without it, e.g. on CI, the release APK stays unsigned.\n    val keystoreProps = Properties().apply {\n        rootProject.file(\"keystore.properties\").takeIf { it.exists() }?.inputStream()?.use(::load)\n    }\n    if (keystoreProps.isNotEmpty()) {\n        signingConfigs.create(\"release\") {\n            storeFile = file(keystoreProps.getProperty(\"storeFile\"))\n            storePassword = keystoreProps.getProperty(\"storePassword\")\n            keyAlias = keystoreProps.getProperty(\"keyAlias\")\n            keyPassword = keystoreProps.getProperty(\"keyPassword\")\n        }\n    }\n\n    buildTypes {\n        // Debug builds use Android"+q+"s debug key, so they get their own package instead of replacing the release install.\n        debug { applicationIdSuffix = \".debug\" }\n        release {\n            signingConfigs.findByName(\"release\")?.let { signingConfig = it }";b="    val envKs = System.getenv(\"KEYSTORE_FILE\")\n    if (!envKs.isNullOrBlank()) {\n        signingConfigs.create(\"ciFixed\") {\n            storeFile = file(envKs)\n            storePassword = System.getenv(\"KEYSTORE_PASSWORD\")\n            keyAlias = System.getenv(\"KEY_ALIAS\")\n            keyPassword = System.getenv(\"KEY_PASSWORD\")\n        }\n    }\n\n    buildTypes {\n        debug {\n            applicationIdSuffix = \".debug\"\n            signingConfigs.findByName(\"ciFixed\")?.let { signingConfig = it }\n        }\n        release {\n            signingConfigs.findByName(\"ciFixed\")?.let { signingConfig = it }";assert a in s;open(p,"w",encoding="utf-8").write(s.replace(a,b,1));print("P2 OK")'
python3 -c 'p=".github/workflows/build.yml";s=open(p,encoding="utf-8").read();q=chr(39);a="      - name: Compilar APK\n        run: |";b="      - name: Preparar firma fija\n        if: ${{ secrets.EDDY_KEYSTORE_B64 != "+q+q+" }}\n        run: echo \"${{ secrets.EDDY_KEYSTORE_B64 }}\" | base64 -d > $RUNNER_TEMP/eddy.keystore\n\n      - name: Compilar APK\n        env:\n          KEYSTORE_FILE: ${{ secrets.EDDY_KEYSTORE_B64 != "+q+q+" && format("+q+"{0}/eddy.keystore"+q+", runner.temp) || "+q+q+" }}\n          KEYSTORE_PASSWORD: ${{ secrets.EDDY_KEYSTORE_PASSWORD }}\n          KEY_ALIAS: ${{ secrets.EDDY_KEY_ALIAS }}\n          KEY_PASSWORD: ${{ secrets.EDDY_KEY_PASSWORD }}\n        run: |";assert a in s;open(p,"w",encoding="utf-8").write(s.replace(a,b,1));print("P3 OK")'
python3 -c 'import os;p1="app/build.gradle.kts";p2=".github/workflows/build.yml";t1=open(p1,encoding="utf-8").read();t2=open(p2,encoding="utf-8").read();errs=[];errs.append("keystore dentro del repo") if os.path.exists("app/eddy-fixed.keystore") else None;errs.append("desbalance gradle") if t1.count("{")!=t1.count("}") or t1.count("(")!=t1.count(")") else None;errs.append("falta ciFixed") if t1.count("ciFixed")<3 else None;errs.append("falta EDDY_KEYSTORE_B64") if "EDDY_KEYSTORE_B64" not in t2 else None;print(chr(27)+"[95mERR:\n"+"\n".join(errs)+chr(27)+"[0m") if errs else print(chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ==="+chr(27)+"[0m");raise SystemExit(1 if errs else 0)' && git --no-pager diff --stat && git status -s
python3 -c 'import os;p1="app/build.gradle.kts";p2=".github/workflows/build.yml";t1=open(p1,encoding="utf-8").read();t2=open(p2,encoding="utf-8").read();errs=[];errs.append("keystore en repo") if os.path.exists("app/eddy-fixed.keystore") else None;errs.append("desbalance gradle") if t1.count("{")!=t1.count("}") or t1.count("(")!=t1.count(")") else None;errs.append("falta ciFixed") if t1.count("ciFixed")<3 else None;errs.append("falta EDDY_KEYSTORE_B64") if "EDDY_KEYSTORE_B64" not in t2 else None;print(chr(27)+"[95mERR:\n"+"\n".join(errs)+chr(27)+"[0m") if errs else print(chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ==="+chr(27)+"[0m");raise SystemExit(1 if errs else 0)' && git --no-pager diff --stat && git add app/build.gradle.kts .github/workflows/build.yml && git commit -m "Firma permanente via GitHub Secrets para actualizaciones limpias en repo publico" && git push
python3 -c 'p=".github/workflows/build.yml";s=open(p,encoding="utf-8").read();q=chr(39);a="      - name: Preparar firma fija\n        if: ${{ secrets.EDDY_KEYSTORE_B64 != "+q+q+" }}\n        run: echo \"${{ secrets.EDDY_KEYSTORE_B64 }}\" | base64 -d > $RUNNER_TEMP/eddy.keystore\n\n      - name: Compilar APK\n        env:\n          KEYSTORE_FILE: ${{ secrets.EDDY_KEYSTORE_B64 != "+q+q+" && format("+q+"{0}/eddy.keystore"+q+", runner.temp) || "+q+q+" }}\n          KEYSTORE_PASSWORD: ${{ secrets.EDDY_KEYSTORE_PASSWORD }}\n          KEY_ALIAS: ${{ secrets.EDDY_KEY_ALIAS }}\n          KEY_PASSWORD: ${{ secrets.EDDY_KEY_PASSWORD }}";b="      - name: Preparar firma fija\n        env:\n          B64: ${{ secrets.EDDY_KEYSTORE_B64 }}\n        run: if [ -n \"$B64\" ]; then echo \"$B64\" | base64 -d > \"$RUNNER_TEMP/eddy.keystore\"; fi\n\n      - name: Compilar APK\n        env:\n          KEYSTORE_FILE: ${{ runner.temp }}/eddy.keystore\n          KEYSTORE_PASSWORD: ${{ secrets.EDDY_KEYSTORE_PASSWORD }}\n          KEY_ALIAS: ${{ secrets.EDDY_KEY_ALIAS }}\n          KEY_PASSWORD: ${{ secrets.EDDY_KEY_PASSWORD }}";assert a in s;open(p,"w",encoding="utf-8").write(s.replace(a,b,1));print("YML OK")'
python3 -c 'p="app/build.gradle.kts";s=open(p,encoding="utf-8").read();a="if (!envKs.isNullOrBlank()) {";b="if (!envKs.isNullOrBlank() && file(envKs).exists()) {";assert a in s;open(p,"w",encoding="utf-8").write(s.replace(a,b,1));print("GRADLE OK")'
python3 -c 'p1="app/build.gradle.kts";p2=".github/workflows/build.yml";t1=open(p1,encoding="utf-8").read();t2=open(p2,encoding="utf-8").read();errs=[];errs.append("desbalance gradle") if t1.count("{")!=t1.count("}") or t1.count("(")!=t1.count(")") else None;errs.append("residuo if secrets") if "if: ${{ secrets." in t2 else None;print(chr(27)+"[95mERR:\n"+"\n".join(errs)+chr(27)+"[0m") if errs else print(chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ==="+chr(27)+"[0m");raise SystemExit(1 if errs else 0)' && git --no-pager diff --stat && git add app/build.gradle.kts .github/workflows/build.yml && git commit -m "Corregir expresion de secrets en build.yml usando env" && git push
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/core/Application.java";s=open(p,encoding="utf-8").read();o="GLOBAL_ACTION_TOGGLE_SPLIT_SCREEN";n="GLOBAL_ACTION_HOME";assert o in s;open(p,"w",encoding="utf-8").write(s.replace(o,n,1).replace("240L","220L",1))'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/SplitScreenHelper.java";s=open(p,encoding="utf-8").read();o="it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_REORDER_TO_FRONT) ;";n="it.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_REORDER_TO_FRONT) ;";assert o in s;open(p,"w",encoding="utf-8").write(s.replace(o,n,1))'
python3 -c 'fs=["app/src/main/java/com/vincent_falzon/discreetlauncher/core/Application.java","app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/SplitScreenHelper.java"];e=[];[e.append(f+": llaves") for f in fs if open(f).read().count("{")!=open(f).read().count("}")];[e.append(f+": paren") for f in fs if open(f).read().count("(")!=open(f).read().count(")")];assert "GLOBAL_ACTION_HOME" in open(fs[0]).read();print(chr(27)+"[95mERRORES:"+str(e) if e else chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===");raise SystemExit(1 if e else 0)' && git --no-pager diff --stat && git status -s
cd Launcher
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/core/Application.java";s=open(p,encoding="utf-8").read();o="GLOBAL_ACTION_TOGGLE_SPLIT_SCREEN";n="GLOBAL_ACTION_HOME";assert o in s;open(p,"w",encoding="utf-8").write(s.replace(o,n,1).replace("240L","220L",1))'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/SplitScreenHelper.java";s=open(p,encoding="utf-8").read();o="it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_REORDER_TO_FRONT) ;";n="it.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_REORDER_TO_FRONT) ;";assert o in s;open(p,"w",encoding="utf-8").write(s.replace(o,n,1))'
python3 -c 'fs=["app/src/main/java/com/vincent_falzon/discreetlauncher/core/Application.java","app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/SplitScreenHelper.java"];e=[];[e.append(f+": llaves") for f in fs if open(f).read().count("{")!=open(f).read().count("}")];[e.append(f+": paren") for f in fs if open(f).read().count("(")!=open(f).read().count(")")];assert "GLOBAL_ACTION_HOME" in open(fs[0]).read();print(chr(27)+"[95mERRORES:"+str(e) if e else chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===");raise SystemExit(1 if e else 0)' && git --no-pager diff --stat && git status -s
python3 -c 'import os;fs=["app/src/main/java/com/vincent_falzon/discreetlauncher/core/Application.java","app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/SplitScreenHelper.java"];e=[];[e.append(f+": llaves") for f in fs if open(f).read().count("{")!=open(f).read().count("}")];[e.append(f+": paren") for f in fs if open(f).read().count("(")!=open(f).read().count(")")];assert "GLOBAL_ACTION_HOME" in open(fs[0]).read();[e.append("Keystore:"+r) for r,_,fl in os.walk(".") if ".git" not in r for f in fl if f.endswith((".keystore",".jks"))];print(chr(27)+"[95mERRORES:"+str(e) if e else chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===");raise SystemExit(1 if e else 0)' && git --no-pager diff --stat && git add app/src/main/java/com/vincent_falzon/discreetlauncher/core/Application.java app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/SplitScreenHelper.java && git commit -m "Minimizar ventanas divididas con HOME antes de abrir app en pantalla completa" && git push
for f in app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/ScreenDrawOverlay.java app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/CleanUninstallAccessibilityService.java; do echo "=== FILE: $f ==="; cat "$f"; done > /sdcard/Download/fragmentos.txt && echo "Listo en /sdcard/Download/fragmentos.txt"
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/CleanUninstallAccessibilityService.java";s=open(p,encoding="utf-8").read();a=s.index("public static void captureScreenBitmap");b=s.index("public static boolean triggerGlobalSystemAction");n="public static int lastScreenshotError = 0 ;\npublic static void captureScreenBitmap(final java.util.function.Consumer<android.graphics.Bitmap> cb) {\nlastScreenshotError = 0 ;\nif(instance == null) { lastScreenshotError = -1 ; cb.accept(null) ; return ; }\nif(android.os.Build.VERSION.SDK_INT < android.os.Build.VERSION_CODES.R) { lastScreenshotError = -2 ; cb.accept(null) ; return ; }\ntry {\ninstance.takeScreenshot(android.view.Display.DEFAULT_DISPLAY, instance.getMainExecutor(), new AccessibilityService.TakeScreenshotCallback() {\n@Override public void onSuccess(AccessibilityService.ScreenshotResult r) {\ntry {\nandroid.graphics.Bitmap hw = android.graphics.Bitmap.wrapHardwareBuffer(r.getHardwareBuffer(), r.getColorSpace()) ;\nandroid.graphics.Bitmap sw = (hw != null) ? hw.copy(android.graphics.Bitmap.Config.ARGB_8888, false) : null ;\nif(hw != null) hw.recycle() ;\nr.getHardwareBuffer().close() ;\ncb.accept(sw) ;\n} catch(Throwable t) { lastScreenshotError = -3 ; cb.accept(null) ; }\n}\n@Override public void onFailure(int errorCode) { lastScreenshotError = errorCode ; cb.accept(null) ; }\n}) ;\n} catch(Throwable t) { lastScreenshotError = -4 ; cb.accept(null) ; }\n}\n";open(p,"w",encoding="utf-8").write(s[:a]+n+s[b:])'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/ScreenDrawOverlay.java";code="""package com.vincent_falzon.discreetlauncher.quickaccess ;

import android.content.Context ;
import android.content.Intent ;
import android.content.SharedPreferences ;
import android.graphics.Bitmap ;
import android.graphics.Canvas ;
import android.graphics.Color ;
import android.graphics.Paint ;
import android.graphics.Path ;
import android.graphics.PixelFormat ;
import android.graphics.PorterDuff ;
import android.graphics.PorterDuffXfermode ;
import android.graphics.Rect ;
import android.graphics.drawable.GradientDrawable ;
import android.media.MediaScannerConnection ;
import android.os.Build ;
import android.os.Environment ;
import android.os.Handler ;
import android.os.Looper ;
import android.provider.Settings ;
import android.util.TypedValue ;
import android.view.Gravity ;
import android.view.MotionEvent ;
import android.view.View ;
import android.view.WindowManager ;
import android.widget.EditText ;
import android.widget.FrameLayout ;
import android.widget.LinearLayout ;
import android.widget.TextView ;
import android.widget.Toast ;
import androidx.preference.PreferenceManager ;
import java.io.File ;
import java.io.FileOutputStream ;
import java.text.SimpleDateFormat ;
import java.util.ArrayList ;
import java.util.Date ;
import java.util.Locale ;

public class ScreenDrawOverlay
{
private static final String PREF_SAVE_FOLDER = "screen_draw_save_folder" ;
private static ScreenDrawOverlay activeInstance ;

private static class Stroke
{
final Path path ;
final int color ;
final float width ;
final boolean eraser ;
Stroke(Path p, int c, float w, boolean e) { path = p ; color = c ; width = w ; eraser = e ; }
}

private final Context context ;
private final WindowManager windowManager ;
private FrameLayout rootOverlay ;
private DrawCanvasView canvasView ;
private LinearLayout toolbar ;
private Bitmap capturedBg ;
private int currentColor = Color.rgb(244, 67, 54) ;
private float currentStrokeDp = 5f ;
private boolean isEraser = false ;

public static boolean isActive() { return activeInstance != null ; }
public static void toggle(Context ctx) { if(activeInstance != null) activeInstance.dismiss() ; else new ScreenDrawOverlay(ctx.getApplicationContext()).show() ; }
public static void setEnabled(Context ctx, boolean enable) { if(enable && activeInstance == null) new ScreenDrawOverlay(ctx.getApplicationContext()).show() ; else if(!enable && activeInstance != null) activeInstance.dismiss() ; }

private ScreenDrawOverlay(Context ctx) { this.context = ctx ; this.windowManager = (WindowManager)ctx.getSystemService(Context.WINDOW_SERVICE) ; }

public void show()
{
if(windowManager == null || activeInstance != null) return ;
if(!CleanUninstallAccessibilityService.isServiceEnabled(context))
{
Toast.makeText(context, "Activa Accesibilidad de Discreet Launcher para capturar pantalla", Toast.LENGTH_LONG).show() ;
Intent i = new Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS) ;
i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK) ;
context.startActivity(i) ;
return ;
}
activeInstance = this ;
CleanUninstallAccessibilityService.captureScreenBitmap(bg -> {
if(bg != null) openWithBg(bg) ;
else new Handler(Looper.getMainLooper()).postDelayed(() -> CleanUninstallAccessibilityService.captureScreenBitmap(this::openWithBg), 1050L) ;
}) ;
}

private void openWithBg(Bitmap bg)
{
if(activeInstance != this || windowManager == null) { if(bg != null) bg.recycle() ; return ; }
capturedBg = bg ;
if(capturedBg == null) Toast.makeText(context, "Captura no disponible (err " + CleanUninstallAccessibilityService.lastScreenshotError + ")", Toast.LENGTH_SHORT).show() ;
rootOverlay = new FrameLayout(context) ;
canvasView = new DrawCanvasView(context) ;
rootOverlay.addView(canvasView, new FrameLayout.LayoutParams(-1, -1)) ;
toolbar = buildToolbar() ;
FrameLayout.LayoutParams tlp = new FrameLayout.LayoutParams(-2, -2) ;
tlp.setMargins(dp(12), dp(64), 0, 0) ;
rootOverlay.addView(toolbar, tlp) ;
int type = (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) ? WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY : WindowManager.LayoutParams.TYPE_PHONE ;
int flags = WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN | WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL ;
windowManager.addView(rootOverlay, new WindowManager.LayoutParams(-1, -1, type, flags, PixelFormat.TRANSLUCENT)) ;
}

public void dismiss()
{
if(windowManager != null && rootOverlay != null) { try { windowManager.removeView(rootOverlay) ; } catch(Throwable ignored) { } }
if(capturedBg != null && !capturedBg.isRecycled()) capturedBg.recycle() ;
capturedBg = null ;
rootOverlay = null ;
canvasView = null ;
activeInstance = null ;
}
""";open(p,"w",encoding="utf-8").write(code)'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/ScreenDrawOverlay.java";code="""
private LinearLayout buildToolbar()
{
LinearLayout container = new LinearLayout(context) ;
container.setOrientation(LinearLayout.VERTICAL) ;
container.setPadding(dp(6), dp(6), dp(6), dp(6)) ;
GradientDrawable bg = new GradientDrawable() ;
bg.setColor(Color.argb(238, 25, 28, 34)) ;
bg.setCornerRadius(dp(16)) ;
bg.setStroke(dp(1), Color.argb(100, 255, 255, 255)) ;
container.setBackground(bg) ;
final LinearLayout extraPanel = new LinearLayout(context) ;
extraPanel.setOrientation(LinearLayout.VERTICAL) ;
extraPanel.setVisibility(View.GONE) ;
final TextView btnGear = makeVChip("\\u2699", Color.rgb(60, 66, 78)) ;
btnGear.setTextSize(15f) ;
btnGear.setOnClickListener(v -> extraPanel.setVisibility(extraPanel.getVisibility() == View.VISIBLE ? View.GONE : View.VISIBLE)) ;
TextView btnUndo = makeVChip("\\u21a9 Deshacer", Color.rgb(70, 75, 85)) ;
btnUndo.setOnClickListener(v -> canvasView.undo()) ;
TextView btnSave = makeVChip("\\ud83d\\udcbe Guardar", Color.rgb(46, 160, 67)) ;
btnSave.setOnClickListener(v -> saveDrawing()) ;
TextView btnExit = makeVChip("\\u2715 Salir", Color.rgb(211, 47, 47)) ;
btnExit.setOnClickListener(v -> dismiss()) ;
container.addView(btnGear) ;
container.addView(btnUndo) ;
container.addView(btnSave) ;
container.addView(btnExit) ;
final TextView btnPen = makeVChip("\\u270f L\\u00e1piz", Color.rgb(45, 125, 210)) ;
final TextView btnEraser = makeVChip("\\u232b Borrador", Color.rgb(70, 75, 85)) ;
btnPen.setOnClickListener(v -> { isEraser = false ; tintChip(btnPen, Color.rgb(45, 125, 210)) ; tintChip(btnEraser, Color.rgb(70, 75, 85)) ; }) ;
btnEraser.setOnClickListener(v -> { isEraser = true ; tintChip(btnEraser, Color.rgb(45, 125, 210)) ; tintChip(btnPen, Color.rgb(70, 75, 85)) ; }) ;
TextView btnClear = makeVChip("\\ud83d\\uddd1 Borrar", Color.rgb(70, 75, 85)) ;
btnClear.setOnClickListener(v -> canvasView.clearAll()) ;
TextView btnFolder = makeVChip("\\ud83d\\udcc1 Carpeta", Color.rgb(70, 75, 85)) ;
btnFolder.setOnClickListener(v -> showFolderSelector()) ;
extraPanel.addView(btnPen) ;
extraPanel.addView(btnEraser) ;
extraPanel.addView(btnClear) ;
extraPanel.addView(btnFolder) ;
int[] colors = { Color.rgb(244, 67, 54), Color.rgb(255, 235, 59), Color.rgb(76, 175, 80), Color.rgb(33, 150, 243), Color.WHITE, Color.BLACK, Color.rgb(255, 152, 0), Color.rgb(156, 39, 176) } ;
for(int r = 0 ; r < 2 ; r++) {
LinearLayout crow = new LinearLayout(context) ;
crow.setOrientation(LinearLayout.HORIZONTAL) ;
crow.setGravity(Gravity.CENTER) ;
crow.setPadding(0, dp(3), 0, dp(3)) ;
for(int k = 0 ; k < 4 ; k++) {
final int c = colors[r * 4 + k] ;
View dot = new View(context) ;
LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(dp(18), dp(18)) ;
dlp.setMargins(dp(2), 0, dp(2), 0) ;
dot.setLayoutParams(dlp) ;
GradientDrawable gd = new GradientDrawable() ;
gd.setShape(GradientDrawable.OVAL) ;
gd.setColor(c) ;
gd.setStroke(dp(1), Color.LTGRAY) ;
dot.setBackground(gd) ;
dot.setOnClickListener(v -> { currentColor = c ; isEraser = false ; tintChip(btnPen, Color.rgb(45, 125, 210)) ; tintChip(btnEraser, Color.rgb(70, 75, 85)) ; }) ;
crow.addView(dot) ;
}
extraPanel.addView(crow) ;
}
float[] widths = {3f, 7f, 13f, 22f} ;
String[] wLabels = {"Fino", "Medio", "Grueso", "Marcador"} ;
for(int i = 0 ; i < widths.length ; i++) {
final float wVal = widths[i] ;
TextView wBtn = makeVChip(wLabels[i], Color.rgb(55, 60, 70)) ;
wBtn.setTextSize(10f) ;
wBtn.setOnClickListener(v -> currentStrokeDp = wVal) ;
extraPanel.addView(wBtn) ;
}
container.addView(extraPanel) ;
enableDrag(container, btnGear, btnUndo, btnSave, btnExit, btnPen, btnEraser, btnClear, btnFolder) ;
return container ;
}

private void enableDrag(final View box, View... handles) {
final float[] d = new float[4] ;
final boolean[] mv = new boolean[1] ;
View.OnTouchListener l = (v, e) -> {
if(e.getAction() == MotionEvent.ACTION_DOWN) { d[0] = e.getRawX() ; d[1] = e.getRawY() ; d[2] = box.getX() ; d[3] = box.getY() ; mv[0] = false ; return v == box ; }
if(e.getAction() == MotionEvent.ACTION_MOVE) {
float dx = e.getRawX() - d[0], dy = e.getRawY() - d[1] ;
if(Math.abs(dx) > 8 || Math.abs(dy) > 8) mv[0] = true ;
if(mv[0] && rootOverlay != null) {
box.setX(Math.max(0, Math.min(rootOverlay.getWidth() - box.getWidth(), d[2] + dx))) ;
box.setY(Math.max(0, Math.min(rootOverlay.getHeight() - box.getHeight(), d[3] + dy))) ;
}
return mv[0] ;
}
if(e.getAction() == MotionEvent.ACTION_UP && mv[0]) { mv[0] = false ; return true ; }
return false ;
} ;
box.setOnTouchListener(l) ;
for(View h : handles) h.setOnTouchListener(l) ;
}
""";open(p,"a",encoding="utf-8").write(code)'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/ScreenDrawOverlay.java";code="""
private TextView makeVChip(String text, int color) { TextView tv = makeChip(text, color) ; tv.setGravity(Gravity.CENTER) ; LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2) ; lp.setMargins(0, dp(2), 0, dp(2)) ; tv.setLayoutParams(lp) ; return tv ; }
private String getSavedRelativeFolder() { return PreferenceManager.getDefaultSharedPreferences(context).getString(PREF_SAVE_FOLDER, "Pictures/DiscreetDraw") ; }

private void showFolderSelector()
{
final LinearLayout modal = new LinearLayout(context) ;
modal.setOrientation(LinearLayout.VERTICAL) ;
modal.setPadding(dp(16), dp(14), dp(16), dp(14)) ;
GradientDrawable bg = new GradientDrawable() ;
bg.setColor(Color.rgb(30, 34, 42)) ;
bg.setCornerRadius(dp(14)) ;
bg.setStroke(dp(1), Color.WHITE) ;
modal.setBackground(bg) ;
TextView title = new TextView(context) ;
title.setText("Carpeta de guardado (/sdcard/...)") ;
title.setTextColor(Color.WHITE) ;
title.setTextSize(14f) ;
title.setPadding(0, 0, 0, dp(8)) ;
modal.addView(title) ;
final EditText input = new EditText(context) ;
input.setText(getSavedRelativeFolder()) ;
input.setTextColor(Color.WHITE) ;
input.setHintTextColor(Color.GRAY) ;
input.setSingleLine(true) ;
modal.addView(input) ;
LinearLayout presets = new LinearLayout(context) ;
presets.setOrientation(LinearLayout.HORIZONTAL) ;
presets.setPadding(0, dp(6), 0, dp(8)) ;
for(String f : new String[]{"Pictures/DiscreetDraw", "Download", "DCIM/Screenshots"}) {
TextView pBtn = makeChip(f, Color.rgb(60, 66, 78)) ;
pBtn.setTextSize(10f) ;
pBtn.setOnClickListener(v -> input.setText(f)) ;
presets.addView(pBtn) ;
}
modal.addView(presets) ;
LinearLayout actions = new LinearLayout(context) ;
actions.setOrientation(LinearLayout.HORIZONTAL) ;
actions.setGravity(Gravity.END) ;
TextView cancel = makeChip("Cancelar", Color.rgb(90, 95, 105)) ;
cancel.setOnClickListener(v -> rootOverlay.removeView(modal)) ;
TextView ok = makeChip("Aplicar carpeta", Color.rgb(45, 125, 210)) ;
ok.setOnClickListener(v -> {
String chosen = input.getText().toString().trim().replaceAll("^/+|/+$", "") ;
if(chosen.isEmpty()) chosen = "Pictures/DiscreetDraw" ;
PreferenceManager.getDefaultSharedPreferences(context).edit().putString(PREF_SAVE_FOLDER, chosen).apply() ;
Toast.makeText(context, "Carpeta: /sdcard/" + chosen, Toast.LENGTH_SHORT).show() ;
rootOverlay.removeView(modal) ;
}) ;
actions.addView(cancel) ;
actions.addView(ok) ;
modal.addView(actions) ;
FrameLayout.LayoutParams mlp = new FrameLayout.LayoutParams(-1, -2) ;
mlp.gravity = Gravity.CENTER ;
mlp.setMargins(dp(20), 0, dp(20), 0) ;
rootOverlay.addView(modal, mlp) ;
}

private void saveDrawing()
{
if(canvasView == null) return ;
final Bitmap strokesLayer = canvasView.exportPureStrokes() ;
if(capturedBg != null && !capturedBg.isRecycled()) {
writeMergedFile(capturedBg, strokesLayer) ;
} else {
if(toolbar != null) toolbar.setVisibility(View.INVISIBLE) ;
new Handler(Looper.getMainLooper()).postDelayed(() -> CleanUninstallAccessibilityService.captureScreenBitmap(freshBg -> {
if(toolbar != null) toolbar.setVisibility(View.VISIBLE) ;
writeMergedFile(freshBg, strokesLayer) ;
if(freshBg != null && !freshBg.isRecycled()) freshBg.recycle() ;
}), 120L) ;
}
}

private void writeMergedFile(Bitmap bgBmp, Bitmap strokesBmp)
{
try {
int w = Math.max(1, strokesBmp.getWidth()), h = Math.max(1, strokesBmp.getHeight()) ;
Bitmap merged = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888) ;
Canvas c = new Canvas(merged) ;
if(bgBmp != null && !bgBmp.isRecycled()) c.drawBitmap(bgBmp, null, new Rect(0, 0, w, h), null) ;
else c.drawColor(Color.BLACK) ;
c.drawBitmap(strokesBmp, 0, 0, null) ;
strokesBmp.recycle() ;
File dir = new File(Environment.getExternalStorageDirectory(), getSavedRelativeFolder()) ;
if(!dir.exists()) dir.mkdirs() ;
String stamp = new SimpleDateFormat("yyyyMMdd_HHmmss", Locale.US).format(new Date()) ;
File out = new File(dir, "nota_" + stamp + ".png") ;
try(FileOutputStream fos = new FileOutputStream(out)) { merged.compress(Bitmap.CompressFormat.PNG, 100, fos) ; }
merged.recycle() ;
MediaScannerConnection.scanFile(context, new String[]{out.getAbsolutePath()}, new String[]{"image/png"}, null) ;
Toast.makeText(context, "Guardado: " + out.getAbsolutePath(), Toast.LENGTH_LONG).show() ;
} catch(Throwable t) {
Toast.makeText(context, "Error al guardar: " + t.getMessage(), Toast.LENGTH_LONG).show() ;
}
}

private TextView makeChip(String text, int color) { TextView tv = new TextView(context) ; tv.setText(text) ; tv.setTextColor(Color.WHITE) ; tv.setTextSize(11.5f) ; tv.setPadding(dp(9), dp(5), dp(9), dp(5)) ; LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-2, -2) ; lp.setMarginEnd(dp(5)) ; tv.setLayoutParams(lp) ; tintChip(tv, color) ; return tv ; }
private void tintChip(TextView tv, int color) { GradientDrawable gd = new GradientDrawable() ; gd.setColor(color) ; gd.setCornerRadius(dp(12)) ; tv.setBackground(gd) ; }
private int dp(float v) { return Math.round(TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v, context.getResources().getDisplayMetrics())) ; }

private class DrawCanvasView extends View
{
private final ArrayList<Stroke> strokes = new ArrayList<>() ;
private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG) ;
private Path activePath ;

DrawCanvasView(Context c) { super(c) ; setLayerType(LAYER_TYPE_SOFTWARE, null) ; paint.setStyle(Paint.Style.STROKE) ; paint.setStrokeCap(Paint.Cap.ROUND) ; paint.setStrokeJoin(Paint.Join.ROUND) ; }
void undo() { if(!strokes.isEmpty()) { strokes.remove(strokes.size() - 1) ; invalidate() ; } }
void clearAll() { strokes.clear() ; invalidate() ; }

private void drawStrokesOnly(Canvas canvas)
{
for(Stroke s : strokes) {
paint.setStrokeWidth(s.width) ;
if(s.eraser) { paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR)) ; paint.setColor(Color.TRANSPARENT) ; }
else { paint.setXfermode(null) ; paint.setColor(s.color) ; }
canvas.drawPath(s.path, paint) ;
}
}

Bitmap exportPureStrokes()
{
Bitmap out = Bitmap.createBitmap(Math.max(1, getWidth()), Math.max(1, getHeight()), Bitmap.Config.ARGB_8888) ;
drawStrokesOnly(new Canvas(out)) ;
return out ;
}

@Override
public boolean onTouchEvent(MotionEvent e)
{
float x = e.getX(), y = e.getY() ;
switch(e.getAction()) {
case MotionEvent.ACTION_DOWN : activePath = new Path() ; activePath.moveTo(x, y) ; strokes.add(new Stroke(activePath, currentColor, dp(currentStrokeDp), isEraser)) ; invalidate() ; return true ;
case MotionEvent.ACTION_MOVE : if(activePath != null) { activePath.lineTo(x, y) ; invalidate() ; } return true ;
case MotionEvent.ACTION_UP : activePath = null ; return true ;
}
return super.onTouchEvent(e) ;
}

@Override
protected void onDraw(Canvas canvas)
{
super.onDraw(canvas) ;
if(capturedBg != null && !capturedBg.isRecycled()) canvas.drawBitmap(capturedBg, null, new Rect(0, 0, getWidth(), getHeight()), null) ;
int layer = canvas.saveLayer(0, 0, getWidth(), getHeight(), null) ;
drawStrokesOnly(canvas) ;
canvas.restoreToCount(layer) ;
}
}
}
""";open(p,"a",encoding="utf-8").write(code)'
python3 -c 'fs=["app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/ScreenDrawOverlay.java","app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/CleanUninstallAccessibilityService.java"];e=[];[e.append(f+": llaves") for f in fs if open(f).read().count("{")!=open(f).read().count("}")];[e.append(f+": paren") for f in fs if open(f).read().count("(")!=open(f).read().count(")")];assert "writeMergedFile" in open(fs[0]).read();assert "exportPureStrokes" in open(fs[0]).read();assert "lastScreenshotError" in open(fs[1]).read();print(chr(27)+"[95mERRORES:"+str(e) if e else chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===");raise SystemExit(1 if e else 0)' && git --no-pager diff --stat && git status -s
python3 -c 'import os;fs=["app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/ScreenDrawOverlay.java","app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/CleanUninstallAccessibilityService.java"];e=[];[e.append(f+": llaves") for f in fs if open(f).read().count("{")!=open(f).read().count("}")];[e.append(f+": paren") for f in fs if open(f).read().count("(")!=open(f).read().count(")")];assert "writeMergedFile" in open(fs[0]).read();assert "lastScreenshotError" in open(fs[1]).read();[e.append("Keystore:"+r) for r,_,fl in os.walk(".") if ".git" not in r for f in fl if f.endswith((".keystore",".jks"))];print(chr(27)+"[95mERRORES:"+str(e) if e else chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===");raise SystemExit(1 if e else 0)' && git --no-pager diff --stat && git add app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/ScreenDrawOverlay.java app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/CleanUninstallAccessibilityService.java && git commit -m "Reescritura completa de captura previa, capa de trazos y guardado sin menu flotante" && git push
cd HeliBoard
python3 -c 'import os;fs=[os.path.join(r,n) for r,d,xs in os.walk("app/src/main/res") for n in xs if n.endswith(".xml") and "float_handle_container" in open(os.path.join(r,n),encoding="utf-8",errors="ignore").read()];o=open("/sdcard/Download/fragmentos.txt","w",encoding="utf-8");[o.write("\n=== "+f+" ===\n"+open(f,encoding="utf-8").read()) for f in fs];o.close()'
git checkout -- app/src/main/java/helium314/keyboard/keyboard/internal/keyboard_parser/KeyboardParser.kt
python3 -c 'p="app/src/main/res/layout/main_keyboard_frame.xml";s=open(p,encoding="utf-8").read();q=chr(34);t=f"        <ImageView\n            android:id={q}@+id/pin_floating_handle{q}";assert t in s;b=f"        <ImageView\n            android:id={q}@+id/enter_floating_handle{q}\n            android:layout_weight={q}1{q}\n            android:layout_width={q}wrap_content{q}\n            android:layout_height={q}@dimen/config_floating_handle_height{q}\n            android:src={q}@drawable/sym_keyboard_return_rounded{q}\n            android:contentDescription={q}Enter{q}/>\n";open(p,"w",encoding="utf-8").write(s.replace(t,b+t,1))'
python3 -c 'p="app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt";s=open(p,encoding="utf-8").read();t="        view.findViewById<ImageView>(R.id.pin_floating_handle)?.apply {";assert t in s;b="        view.findViewById<ImageView>(R.id.enter_floating_handle)?.apply {\n            Settings.getValues().mColors.setColor(this, ColorType.TOOL_BAR_KEY)\n            setOnClickListener {\n                AudioAndHapticFeedbackManager.getInstance().performHapticAndAudioFeedback(KeyCode.ENTER, this, HapticEvent.KEY_PRESS)\n                view.findViewById<helium314.keyboard.latin.KeyboardWrapperView>(R.id.keyboard_view_wrapper)?.keyboardActionListener?.onCodeInput(KeyCode.ENTER, 0, 0, false)\n            }\n        }\n";open(p,"w",encoding="utf-8").write(s.replace(t,b+t,1))'
python3 -c 'import os,re;px="app/src/main/res/layout/main_keyboard_frame.xml";pk="app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt";sx=open(px,encoding="utf-8").read();sk=open(pk,encoding="utf-8").read();ck=re.sub(r"//[^\n]*|/\*[\s\S]*?\*/|\"(?:\\.|[^\"\\])*\"","",sk);e=[];e+=(["bal"] if ck.count("{")!=ck.count("}") or ck.count("(")!=ck.count(")") else [])+(["xml"] if "enter_floating_handle" not in sx or sx.count("<LinearLayout")!=sx.count("</LinearLayout>") else [])+(["kt"] if "enter_floating_handle" not in sk else [])+(["ks"] if any(n.endswith(".keystore") for r,d,xs in os.walk(".") for n in xs) else []);print(chr(27)+("[95mERR:"+str(e) if e else "[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===")+chr(27)+"[0m");raise SystemExit(1 if e else 0)' && git --no-pager diff --stat && git status -s
python3 -c 'p="app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt";s=open(p,encoding="utf-8").read();i=s.index("    private fun View.setResizeListener");j=s.index("    @SuppressLint(",i);s=s[:i]+"    private fun View.setResizeListener(lp: ViewGroup.MarginLayoutParams) {\n"+s[j:];open(p,"w",encoding="utf-8").write(s)'
python3 -c 'p="app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt";s=open(p,encoding="utf-8").read();a="    private fun View.setResizeListener(lp: ViewGroup.MarginLayoutParams) {\n";b=a+"        var downX = 0f; var downY = 0f; var baseW = 0; var baseH = 0; var newW = 0; var newH = 0\n        val target = parent?.parent as? View ?: rootView\n        val scale = 3 / context.resources.displayMetrics.density\n";assert a in s;open(p,"w",encoding="utf-8").write(s.replace(a,b,1))'
python3 -c 'p="app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt";s=open(p,encoding="utf-8").read();a="        val scale = 3 / context.resources.displayMetrics.density\n";b=a+"        setOnTouchListener { _, ev ->\n            val availW = windowFrame.width(); val availH = windowFrame.height()\n            val minW = (minOf(resources.displayMetrics.widthPixels, resources.displayMetrics.heightPixels) * 0.2).toInt().coerceAtLeast(200)\n            val minH = (minW * 0.75).toInt()\n";assert a in s;open(p,"w",encoding="utf-8").write(s.replace(a,b,1))'
python3 -c 'p="app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt";s=open(p,encoding="utf-8").read();a="            val minH = (minW * 0.75).toInt()\n";b=a+"            when (ev.action) {\n                MotionEvent.ACTION_DOWN -> { parent?.requestDisallowInterceptTouchEvent(true); downX = ev.rawX; downY = ev.rawY; baseW = Settings.getValues().mFloatingWidth; baseH = actualFloatingHeight; newW = baseW; newH = baseH; target.pivotX = 0f; target.pivotY = 0f; true }\n";assert a in s;open(p,"w",encoding="utf-8").write(s.replace(a,b,1))'
python3 -c 'p="app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt";s=open(p,encoding="utf-8").read();a="target.pivotX = 0f; target.pivotY = 0f; true }\n";b=a+"                MotionEvent.ACTION_MOVE -> { newW = (baseW + (ev.rawX - downX) / scale).toInt().coerceIn(minW, (availW * 0.9f).toInt()).coerceAtMost(availW - lp.leftMargin); newH = (baseH + (ev.rawY - downY) / scale).toInt().coerceIn(minH, (availH * 0.9f).toInt()).coerceAtMost(availH - extraHeight.toInt() - lp.topMargin); target.scaleX = newW.toFloat() / baseW.coerceAtLeast(1); target.scaleY = newH.toFloat() / baseH.coerceAtLeast(1); true }\n                MotionEvent.ACTION_UP, MotionEvent.ACTION_CANCEL -> { target.scaleX = 1f; target.scaleY = 1f; if (newW != baseW || newH != baseH) { setFloatingSize(context, newW, newH); KeyboardSwitcher.getInstance().reloadKeyboard() }; true }\n                else -> false\n            }\n        }\n    }\n\n";assert a in s;open(p,"w",encoding="utf-8").write(s.replace(a,b,1))'
python3 -c 'import os,re;p="app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt";s=open(p,encoding="utf-8").read();c=re.sub(r"//[^\n]*|/\*[\s\S]*?\*/|\"(?:\\.|[^\"\\])*\"","",s);e=[];e+=(["bal"] if c.count("{")!=c.count("}") or c.count("(")!=c.count(")") else [])+(["sc"] if "target.scaleX" not in s else [])+(["ks"] if any(n.endswith(".keystore") for r,d,xs in os.walk(".") for n in xs) else []);print(chr(27)+("[95mERR:"+str(e) if e else "[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===")+chr(27)+"[0m");raise SystemExit(1 if e else 0)' && git --no-pager diff --stat && git status -s
python3 -c 'p="app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt";s=open(p,encoding="utf-8").read();a="val scale = 3 / context.resources.displayMetrics.density";assert a in s;open(p,"w",encoding="utf-8").write(s.replace(a,"val scale = 0.75f",1))'
python3 -c 'import os,re;p="app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt";s=open(p,encoding="utf-8").read();c=re.sub(r"//[^\n]*|/\*[\s\S]*?\*/|\"(?:\\.|[^\"\\])*\"","",s);e=[];e+=(["bal"] if c.count("{")!=c.count("}") or c.count("(")!=c.count(")") else [])+(["fast"] if "val scale = 0.75f" not in s else [])+(["ks"] if any(n.endswith(".keystore") for r,d,xs in os.walk(".") for n in xs) else []);print(chr(27)+("[95mERR:"+str(e) if e else "[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===")+chr(27)+"[0m");raise SystemExit(1 if e else 0)' && git --no-pager diff --stat && git status -s
python3 -c 'import os,re;pf="app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt";px="app/src/main/res/layout/main_keyboard_frame.xml";sf=open(pf,encoding="utf-8").read();sx=open(px,encoding="utf-8").read();cf=re.sub(r"//[^\n]*|/\*[\s\S]*?\*/|\"(?:\\.|[^\"\\])*\"","",sf);e=[];e+=(["kt_bal"] if cf.count("{")!=cf.count("}") or cf.count("(")!=cf.count(")") else [])+(["xml_bal"] if sx.count("<LinearLayout")!=sx.count("</LinearLayout>") or sx.count("<ImageView")!=sx.count("/>")-sx.count("<include")-sx.count("<ViewStub")-sx.count("<helium314") else [])+(["dup_enter"] if sx.count("enter_floating_handle")!=1 else [])+(["fast"] if "val scale = 0.75f" not in sf else [])+(["ks"] if any(n.endswith(".keystore") for r,d,xs in os.walk(".") for n in xs) else []);print(chr(27)+("[95mERR:"+str(e) if e else "[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===")+chr(27)+"[0m");raise SystemExit(1 if e else 0)' && git --no-pager diff --stat && git status -s
python3 -c 'import xml.etree.ElementTree as ET;p="app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt";s=open(p,encoding="utf-8").read();a="    @SuppressLint(\"ClickableViewAccessibility\")\n    @SuppressLint(\"ClickableViewAccessibility\")";a=a.replace("\\\"",chr(34));s=s.replace(a,a.splitlines()[0]);open(p,"w",encoding="utf-8").write(s);ET.parse("app/src/main/res/layout/main_keyboard_frame.xml")'
python3 -c 'import os,re,xml.etree.ElementTree as ET;pf="app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt";px="app/src/main/res/layout/main_keyboard_frame.xml";ET.parse(px);sf=open(pf,encoding="utf-8").read();cf=re.sub(r"//[^\n]*|/\*[\s\S]*?\*/|\"(?:\\.|[^\"\\])*\"","",sf);d1=cf.count("{")-cf.count("}");d2=cf.count("(")-cf.count(")");e=[];e+=(["brace:"+str(d1)] if d1 else [])+(["paren:"+str(d2)] if d2 else [])+(["ks"] if any(n.endswith(".keystore") for r,d,xs in os.walk(".") for n in xs) else []);print(chr(27)+("[95mERR:"+str(e) if e else "[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===")+chr(27)+"[0m");raise SystemExit(1 if e else 0)' && git --no-pager diff --stat && git status -s
python3 -c 'p="app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt";open("/sdcard/Download/fragmentos.txt","w",encoding="utf-8").write(open(p,encoding="utf-8").read())'
python3 -c 'p="app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt";s=open(p,encoding="utf-8").read();a="    }\n\n            when (ev.action) {";b="    @SuppressLint(";assert a in s and b in s;i=s.index(a)+6;j=s.index(b,i);open(p,"w",encoding="utf-8").write(s[:i]+"\n"+s[j:])'
python3 -c 'import os,re,xml.etree.ElementTree as ET;pf="app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt";px="app/src/main/res/layout/main_keyboard_frame.xml";ET.parse(px);sf=open(pf,encoding="utf-8").read();cf=re.sub(r"//[^\n]*|/\*[\s\S]*?\*/|\"(?:\\.|[^\"\\])*\"","",sf);d1=cf.count("{")-cf.count("}");d2=cf.count("(")-cf.count(")");e=[];e+=(["brace:"+str(d1)] if d1 else [])+(["paren:"+str(d2)] if d2 else [])+(["fast"] if "val scale = 0.75f" not in sf else [])+(["ent"] if "enter_floating_handle" not in sf else [])+(["ks"] if any(n.endswith(".keystore") for r,d,xs in os.walk(".") for n in xs) else []);print(chr(27)+("[95mERR:"+str(e) if e else "[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===")+chr(27)+"[0m");raise SystemExit(1 if e else 0)' && git --no-pager diff --stat && git status -s
python3 -c 'p="app/src/main/java/helium314/keyboard/latin/LatinIME.java";s=open(p,encoding="utf-8").read();a="        setGestureDataGatheringMode(editorInfo, restarting);";assert a in s;s=s.replace(a,"        mHandler.post(() -> setGestureDataGatheringMode(editorInfo, restarting));",1);b="            resetDictionaryFacilitatorIfNecessary();";assert b in s;s=s.replace(b,"            mHandler.post(this::resetDictionaryFacilitatorIfNecessary);",1);open(p,"w",encoding="utf-8").write(s)'
python3 -c 'import os,re;p="app/src/main/java/helium314/keyboard/latin/LatinIME.java";s=open(p,encoding="utf-8").read();c=re.sub(r"//[^\n]*|/\*[\s\S]*?\*/|\"(?:\\.|[^\"\\])*\"","",s);d1=c.count("{")-c.count("}");d2=c.count("(")-c.count(")");e=[];e+=(["brace:"+str(d1)] if d1 else [])+(["paren:"+str(d2)] if d2 else [])+(["post"] if "this::resetDictionaryFacilitatorIfNecessary" not in s else [])+(["ks"] if any(n.endswith(".keystore") for r,d,xs in os.walk(".") for n in xs) else []);print(chr(27)+("[95mERR:"+str(e) if e else "[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===")+chr(27)+"[0m");raise SystemExit(1 if e else 0)' && git --no-pager diff --stat && git status -s
python3 -c 'import os,re,xml.etree.ElementTree as ET;pf="app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt";px="app/src/main/res/layout/main_keyboard_frame.xml";pl="app/src/main/java/helium314/keyboard/latin/LatinIME.java";ET.parse(px);rx=r"//[^\n]*|/\*[\s\S]*?\*/|\"(?:\\.|[^\"\\])*\"";e=[f for f in (pf,pl) for c in [re.sub(rx,"",open(f,encoding="utf-8").read())] if c.count("{")!=c.count("}") or c.count("(")!=c.count(")")];e+=(["fast"] if "val scale = 0.75f" not in open(pf,encoding="utf-8").read() else [])+(["ent"] if "enter_floating_handle" not in open(px,encoding="utf-8").read() else [])+(["post"] if "this::resetDictionaryFacilitatorIfNecessary" not in open(pl,encoding="utf-8").read() else [])+(["ks"] if any(n.endswith(".keystore") for r,d,xs in os.walk(".") for n in xs) else []);print(chr(27)+("[95mERR:"+str(e) if e else "[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===")+chr(27)+"[0m");raise SystemExit(1 if e else 0)' && git --no-pager diff --stat && git add app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt app/src/main/res/layout/main_keyboard_frame.xml app/src/main/java/helium314/keyboard/latin/LatinIME.java && git commit -m "Add floating Enter shortcut, smooth resize, and defer startup work" && git push
python3 -c 'p="app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt";s=open(p,encoding="utf-8").read();assert s.count("KeyCode.ENTER")==2;open(p,"w",encoding="utf-8").write(s.replace("KeyCode.ENTER","helium314.keyboard.latin.common.Constants.CODE_ENTER"))'
python3 -c 'import os,re;p="app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt";s=open(p,encoding="utf-8").read();c=re.sub(r"//[^\n]*|/\*[\s\S]*?\*/|\"(?:\\.|[^\"\\])*\"","",s);e=[];e+=(["bal"] if c.count("{")!=c.count("}") or c.count("(")!=c.count(")") else [])+(["old"] if "KeyCode.ENTER" in s else [])+(["new"] if s.count("Constants.CODE_ENTER")!=2 else [])+(["ks"] if any(n.endswith(".keystore") for r,d,xs in os.walk(".") for n in xs) else []);print(chr(27)+("[95mERR:"+str(e) if e else "[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===")+chr(27)+"[0m");raise SystemExit(1 if e else 0)' && git add app/src/main/java/helium314/keyboard/latin/utils/FloatingKeyboardUtils.kt && git commit -m "Use Constants.CODE_ENTER for floating Enter shortcut" && git push
cd Launcher
git status -s && git pull --rebase
find . -maxdepth 5 -not -path '*/.*' -o -path './.github*' | sort > /sdcard/Download/mapa.txt && head -n 50 /sdcard/Download/mapa.txt
python3 -c 'import os;f=open("/sdcard/Download/fragmentos.txt","w",encoding="utf-8");[f.write(f"=== {p} ===\n"+open(p,encoding="utf-8").read()+"\n") for p in ["app/build.gradle",".github/workflows/build_project.yml"]];f.write("=== SRC ===\n"+"\n".join(os.path.join(r,x) for r,_,fs in os.walk("app/src/main") for x in fs));f.close();print("OK")'
python3 -c 'ps=["app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/"+x for x in ["ScreenDrawOverlay.java","FloatingHandleService.java","GestureActionExecutor.java"]];open("/sdcard/Download/fragmentos.txt","w",encoding="utf-8").write("".join(f"=== {p} ===\n"+open(p,encoding="utf-8").read()+"\n" for p in ps));print("OK")'
cd
jadx -d /sdcard/Download/ref_dec /sdcard/Download/launcher2.apk
pkg install jadx
pkg install jadxjadx -d /sdcard/Download/ref_dec /sdcard/Download/launcher2.apk
jadx -d /sdcard/Download/ref_dec /sdcard/Download/launcher2.apk
cd Launcher
for f in app/src/main/java/com/vincent_falzon/discreetlauncher/menu/ActivityAppSelector.java app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/QuickLaunchHelper.java app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/SidebarAllAppsHelper.java; do echo "=== $f ==="; cat "$f"; done > /sdcard/Download/fragmentos.txt && echo "OK: fragmentos.txt listo"
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/menu/ActivityAppSelector.java";s=open(p,encoding="utf-8").read();a="private AppSelectorAdapter adapter ;";b=a+"\nprivate int numCols = 3 ;";assert a in s;s=s.replace(a,b,1);c="root.addView(searchBox) ;";d="LinearLayout topBar=new LinearLayout(this);topBar.setGravity(Gravity.CENTER_VERTICAL);searchBox.setLayoutParams(new LinearLayout.LayoutParams(0,-2,1f));topBar.addView(searchBox);TextView ct=new TextView(this);ct.setText(\"Cols:\");topBar.addView(ct);android.widget.Spinner sp=new android.widget.Spinner(this);sp.setAdapter(new android.widget.ArrayAdapter<>(this,android.R.layout.simple_spinner_dropdown_item,new String[]{\"1\",\"2\",\"3\",\"4\",\"5\"}));sp.setSelection(2);topBar.addView(sp);root.addView(topBar);";assert c in s;open(p,"w",encoding="utf-8").write(s.replace(c,d,1))'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/menu/ActivityAppSelector.java";s=open(p,encoding="utf-8").read();a="listView.setAdapter(adapter) ;";b=a+"\nsp.setOnItemSelectedListener(new android.widget.AdapterView.OnItemSelectedListener(){public void onItemSelected(android.widget.AdapterView<?> a2,View v,int pos,long id){numCols=pos+1;listView.setNumColumns(numCols);adapter.notifyDataSetChanged();}public void onNothingSelected(android.widget.AdapterView<?> a2){}});";assert a in s;s=s.replace(a,b,1);st=s.index("LinearLayout row = new LinearLayout");en=s.index("row.setOnClickListener");nw="LinearLayout row=new LinearLayout(this);row.setGravity(Gravity.CENTER_VERTICAL);row.setPadding(dp(4),dp(6),dp(2),dp(6));LinearLayout left=new LinearLayout(this);left.setOrientation(1);left.setGravity(1);left.setLayoutParams(new LinearLayout.LayoutParams(0,-2,1f));int ic=dp(numCols>=4?32:40);ImageView icon=new ImageView(this);if(app.getIcon()!=null)icon.setImageDrawable(app.getIcon());left.addView(icon,new LinearLayout.LayoutParams(ic,ic));TextView label=new TextView(this);label.setText(app.getDisplayName());label.setTextSize(numCols>=4?10.5f:12f);label.setGravity(1);label.setMaxLines(1);label.setEllipsize(android.text.TextUtils.TruncateAt.END);left.addView(label);row.addView(left);CheckBox checkBox=new CheckBox(this);checkBox.setChecked(selectedComponents.contains(app.getComponentInfo()));checkBox.setFocusable(false);checkBox.setClickable(false);row.addView(checkBox);\n";open(p,"w",encoding="utf-8").write(s[:st]+nw+s[en:])'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/QuickLaunchHelper.java";s=open(p,encoding="utf-8").read();a="topTools.addView(btnClearAll) ;";b=a+"\nfinal int[] qlCols={3};TextView ct=new TextView(activity);ct.setText(\"Cols:\");topTools.addView(ct);android.widget.Spinner sp=new android.widget.Spinner(activity);sp.setAdapter(new android.widget.ArrayAdapter<>(activity,android.R.layout.simple_spinner_dropdown_item,new String[]{\"1\",\"2\",\"3\",\"4\",\"5\"}));sp.setSelection(2);topTools.addView(sp);";assert a in s;open(p,"w",encoding="utf-8").write(s.replace(a,b,1))'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/QuickLaunchHelper.java";s=open(p,encoding="utf-8").read();a="listLayout.setColumnCount(3) ;";b="listLayout.setColumnCount(qlCols[0]) ;";assert a in s;s=s.replace(a,b,1);st=s.index("final String comp = app.getComponentInfo() ;");en=s.index("listLayout.addView(row) ;");nw="final String comp=app.getComponentInfo();listLayout.setColumnCount(qlCols[0]);LinearLayout row=new LinearLayout(activity);row.setGravity(Gravity.CENTER_VERTICAL);row.setPadding(dp(activity,3),dp(activity,5),dp(activity,1),dp(activity,5));GridLayout.LayoutParams rlp=new GridLayout.LayoutParams();rlp.width=0;rlp.columnSpec=GridLayout.spec(GridLayout.UNDEFINED,1f);row.setLayoutParams(rlp);LinearLayout left=new LinearLayout(activity);left.setOrientation(1);left.setGravity(1);left.setLayoutParams(new LinearLayout.LayoutParams(0,-2,1f));int iconPx=dp(activity,qlCols[0]>=4?30:38);ImageView iv=new ImageView(activity);iv.setLayoutParams(new LinearLayout.LayoutParams(iconPx,iconPx));if(app.getIcon()!=null)iv.setImageDrawable(app.getIcon());left.addView(iv);TextView tv=new TextView(activity);tv.setText(name);tv.setTextSize(qlCols[0]>=4?10f:11.5f);tv.setGravity(1);tv.setMaxLines(1);tv.setEllipsize(TextUtils.TruncateAt.END);left.addView(tv);row.addView(left);final CheckBox cb=new CheckBox(activity);cb.setChecked(checkedSet.contains(comp));cb.setOnCheckedChangeListener((bw,chk)->{if(chk)checkedSet.add(comp);else checkedSet.remove(comp);btnClearAll.setText(\"Limpiar (\"+checkedSet.size()+\")\");});row.setOnClickListener(v->cb.setChecked(!cb.isChecked()));row.addView(cb);\n";s=s[:st]+nw+s[en:];c="rebuildRows.run() ;";d="sp.setOnItemSelectedListener(new android.widget.AdapterView.OnItemSelectedListener(){public void onItemSelected(android.widget.AdapterView<?> a2,View v,int pos,long id){qlCols[0]=pos+1;rebuildRows.run();}public void onNothingSelected(android.widget.AdapterView<?> a2){}});rebuildRows.run() ;";assert c in s;open(p,"w",encoding="utf-8").write(s.replace(c,d,1))'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/SidebarAllAppsHelper.java";s=open(p,encoding="utf-8").read();a="LinearLayout top=new LinearLayout(ctx);top.setGravity(16);";b="LinearLayout top=new LinearLayout(ctx);top.setGravity(16);top.setPadding(0,dp(ctx,26),0,dp(ctx,4));";assert a in s;s=s.replace(a,b,1);c="int pw=dp(ctx,Math.max(200,pr.getInt(Constants.FLOATING_PANEL_WIDTH_DP,250))),cw=Math.max(dp(ctx,40),(pw-dp(ctx,14))/cols),ic=Math.max(dp(ctx,24),Math.min(dp(ctx,46),cw-dp(ctx,10)));";d="int ic=dp(ctx,Math.max(28,Math.min(52,pr.getInt(Constants.FLOATING_ICON_SIZE_DP,40)))),cw=ic+dp(ctx,16),pw=Math.min(ctx.getResources().getDisplayMetrics().widthPixels-dp(ctx,12),Math.max(dp(ctx,150),(cw*cols)+dp(ctx,16)));if(host.getLayoutParams() instanceof WindowManager.LayoutParams){WindowManager.LayoutParams wp=(WindowManager.LayoutParams)host.getLayoutParams();if(wp.width!=pw){wp.width=pw;((WindowManager)ctx.getSystemService(Context.WINDOW_SERVICE)).updateViewLayout(host,wp);}}";assert c in s;open(p,"w",encoding="utf-8").write(s.replace(c,d,1))'
python3 -c 'import os;fs=["app/src/main/java/com/vincent_falzon/discreetlauncher/menu/ActivityAppSelector.java","app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/QuickLaunchHelper.java","app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/SidebarAllAppsHelper.java"];errs=[f for f in fs if open(f,encoding="utf-8").read().count("{")!=open(f,encoding="utf-8").read().count("}") or open(f,encoding="utf-8").read().count("(")!=open(f,encoding="utf-8").read().count(")")];ks=[r for r,_,ns in os.walk(".") if any(n.endswith((".keystore",".jks")) for n in ns)];errs+=ks;print(chr(27)+"[95mERRORES:"+str(errs)+chr(27)+"[0m") if errs else print(chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ==="+chr(27)+"[0m");raise SystemExit(1 if errs else 0)' && git --no-pager diff --stat && git status -s
python3 -c 'import os;fs=["app/src/main/java/com/vincent_falzon/discreetlauncher/menu/ActivityAppSelector.java","app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/QuickLaunchHelper.java","app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/SidebarAllAppsHelper.java"];errs=[f for f in fs if open(f,encoding="utf-8").read().count("{")!=open(f,encoding="utf-8").read().count("}") or open(f,encoding="utf-8").read().count("(")!=open(f,encoding="utf-8").read().count(")")];ks=[r for r,_,ns in os.walk(".") if any(n.endswith((".keystore",".jks")) for n in ns)];errs+=ks;print(chr(27)+"[95mERRORES:"+str(errs)+chr(27)+"[0m") if errs else print(chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ==="+chr(27)+"[0m");raise SystemExit(1 if errs else 0)'
git add app/src/main/java/com/vincent_falzon/discreetlauncher/menu/ActivityAppSelector.java app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/QuickLaunchHelper.java app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/SidebarAllAppsHelper.java && git commit -m "Selector 1-5 cols, celda icono+etiqueta+palomilla y autoajuste ancho panel flotante" && git push
cd Launcher
python3 -c 'import os;fs=["app/src/main/java/com/vincent_falzon/discreetlauncher/menu/ActivityAppSelector.java","app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/QuickLaunchHelper.java","app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/SidebarAllAppsHelper.java"];errs=[f for f in fs if open(f,encoding="utf-8").read().count("{")!=open(f,encoding="utf-8").read().count("}") or open(f,encoding="utf-8").read().count("(")!=open(f,encoding="utf-8").read().count(")")];ks=[r for r,_,ns in os.walk(".") if any(n.endswith((".keystore",".jks")) for n in ns)];errs+=ks;print(chr(27)+"[95mERRORES:"+str(errs)+chr(27)+"[0m") if errs else print(chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ==="+chr(27)+"[0m");raise SystemExit(1 if errs else 0)'
git add app/src/main/java/com/vincent_falzon/discreetlauncher/menu/ActivityAppSelector.java app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/QuickLaunchHelper.java app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/SidebarAllAppsHelper.java && git commit -m "Selector 1-5 cols, celda icono+etiqueta+palomilla y autoajuste ancho panel flotante" && git push
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/menu/ActivityAppSelector.java";s=open(p,encoding="utf-8").read();i=s.index("private class AppSelectorAdapter");assert i>0;open(p,"w",encoding="utf-8").write(s[:i]+s[i:].replace("(this)","(ActivityAppSelector.this)"))'
python3 -c 'f="app/src/main/java/com/vincent_falzon/discreetlauncher/menu/ActivityAppSelector.java";s=open(f,encoding="utf-8").read();i=s.index("AppSelectorAdapter");ok=s.count("{")==s.count("}") and s.count("(")==s.count(")") and "(this)" not in s[i:];print(chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA ==="+chr(27)+"[0m") if ok else print(chr(27)+"[95mERROR"+chr(27)+"[0m");raise SystemExit(0 if ok else 1)' && git add app/src/main/java/com/vincent_falzon/discreetlauncher/menu/ActivityAppSelector.java && git commit -m "Fix contexto ActivityAppSelector.this en AppSelectorAdapter" && git push
python3 -c 'f="app/src/main/java/com/vincent_falzon/discreetlauncher/menu/ActivityAppSelector.java";s=open(f,encoding="utf-8").read();i=s.index("private class AppSelectorAdapter");ok=s.count("{")==s.count("}") and s.count("(")==s.count(")") and "(this)" not in s[i:];print(chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA ==="+chr(27)+"[0m") if ok else print(chr(27)+"[95mERROR"+chr(27)+"[0m");raise SystemExit(0 if ok else 1)' && git add app/src/main/java/com/vincent_falzon/discreetlauncher/menu/ActivityAppSelector.java && git commit -m "Fix contexto ActivityAppSelector.this en AppSelectorAdapter" && git push
cd Launcher
git status -s && git pull --
find . -maxdepth 5 -not -path '*/.*' -not -path './build*' -not -path './app/build*' -o -path './.github/workflows/*' | sort > /sdcard/Download/mapa_archivos.txt && echo "OK: $(wc -l < /sdcard/Download/mapa_archivos.txt) lineas en /sdcard/Download/mapa_archivos.txt"
python3 -c 'import os,glob;out=open("/sdcard/Download/fragmentos.txt","w",encoding="utf-8");files=glob.glob("app/build.gradle*")+glob.glob(".github/workflows/*.yml");[out.write(f"=== {f} ===\n"+open(f,encoding="utf-8",errors="ignore").read()+"\n") for f in files];out.write("=== LISTA FUENTES ===\n");[out.write(os.path.join(r,f)+"\n") for r,_,fs in sorted(os.walk("app/src/main")) for f in sorted(fs) if f.endswith((".java",".kt",".xml"))];out.close();print("OK:",os.path.getsize("/sdcard/Download/fragmentos.txt"),"bytes")'
python3 -c 'import os;out=open("/sdcard/Download/fragmentos.txt","w",encoding="utf-8");fs=["app/src/main/AndroidManifest.xml","app/src/main/res/values/arrays.xml","app/src/main/res/values/strings.xml","app/src/main/res/values-es/strings.xml","app/src/main/res/xml/settings_operation.xml"]+[os.path.join("app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess",f) for f in sorted(os.listdir("app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess"))];[out.write(f"=== {p} ===\n"+open(p,encoding="utf-8",errors="ignore").read()+"\n") for p in fs if os.path.exists(p)];out.close();print("OK:",os.path.getsize("/sdcard/Download/fragmentos.txt"),"bytes")'
python3 -c 'import os;out=open("/sdcard/Download/fragmentos.txt","w",encoding="utf-8");[out.write(f"=== {p} ===\n"+open(p,encoding="utf-8",errors="ignore").read()+"\n") for p in ["app/src/main/java/com/vincent_falzon/discreetlauncher/Constants.java","app/src/main/java/com/vincent_falzon/discreetlauncher/settings/ActivityPersonalSettings.java"] if os.path.exists(p)];out.close();print("OK:",os.path.getsize("/sdcard/Download/fragmentos.txt"),"bytes")'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/FloatingHandleService.java";s=open(p,encoding="utf-8").read();a="private static FloatingHandleService activeInst;";assert "private WindowManager windowManager ;" in s;s=s.replace("private WindowManager windowManager ;","private WindowManager windowManager ;"+a,1);open(p,"w",encoding="utf-8").write(s)'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/FloatingHandleService.java";s=open(p,encoding="utf-8").read();t="super.onCreate() ;";assert t in s;s=s.replace(t,t+"activeInst=this;",1);t2="super.onDestroy() ;";assert t2 in s;s=s.replace(t2,"activeInst=null;"+t2+"public static void setHandleVisible(boolean v){if(activeInst!=null&&activeInst.handleContainer!=null)activeInst.handleContainer.setVisibility(v?0:4);}",1);open(p,"w",encoding="utf-8").write(s)'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/PencilCaptureActivity.java";s=open(p,encoding="utf-8").read();t="if(b==null)";assert t in s;s=s.replace(t,"if(getIntent().getBooleanExtra(\"webp_only\",false)){if(b==null)askProj();return;}"+t,1);open(p,"w",encoding="utf-8").write(s)'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/PencilCaptureActivity.java";s=open(p,encoding="utf-8").read();t="cb=path->runOnUiThread(()->{";assert t in s;r=t+"if(getIntent().getBooleanExtra(\"webp_only\",false)){WebpScreenshotHelper.saveFromTempFile(this,path);finish();return;}";s=s.replace(t,r,1);open(p,"w",encoding="utf-8").write(s)'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/WebpScreenshotHelper.java";c="""package com.vincent_falzon.discreetlauncher.quickaccess;
import android.content.*;import android.graphics.*;import android.net.Uri;import android.os.*;import android.provider.MediaStore;import android.widget.Toast;import androidx.preference.PreferenceManager;import java.io.*;import java.text.SimpleDateFormat;import java.util.*;
""";open(p,"w",encoding="utf-8").write(c)'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/WebpScreenshotHelper.java";c="""public class WebpScreenshotHelper{
public static final String PREF_Q="webp_screenshot_quality";
public static String getQualityLabel(int q){if(q>=100)return "100% (Sin perdida)";if(q>=90)return "90% (Alta)";if(q>=80)return "85% (Equilibrada)";return "70% (Ahorro)";}
public static void capture(Context ctx){FloatingHandleService.setHandleVisible(false);new Handler(Looper.getMainLooper()).postDelayed(()->{CleanUninstallAccessibilityService.captureScreenBitmap(bmp->{FloatingHandleService.setHandleVisible(true);if(bmp!=null)saveBitmap(ctx,bmp);else ctx.startActivity(new Intent(ctx,PencilCaptureActivity.class).putExtra("webp_only",true).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));});},90L);}
""";open(p,"a",encoding="utf-8").write(c)'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/WebpScreenshotHelper.java";c="""public static void saveFromTempFile(Context ctx,String path){if(path==null)return;Bitmap b=BitmapFactory.decodeFile(path);try{new File(path).delete();}catch(Throwable t){}if(b!=null)saveBitmap(ctx,b);}
public static void saveBitmap(Context ctx,Bitmap bmp){try{int q=PreferenceManager.getDefaultSharedPreferences(ctx).getInt(PREF_Q,85);String nm="Screenshot_"+new SimpleDateFormat("yyyyMMdd_HHmmss",Locale.US).format(new Date())+".webp";ContentValues cv=new ContentValues();cv.put(MediaStore.MediaColumns.DISPLAY_NAME,nm);cv.put(MediaStore.MediaColumns.MIME_TYPE,"image/webp");if(Build.VERSION.SDK_INT>=29)cv.put(MediaStore.MediaColumns.RELATIVE_PATH,"Pictures/Screenshots");Uri u=ctx.getContentResolver().insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI,cv);long kb=0;if(u!=null){ByteArrayOutputStream baos=new ByteArrayOutputStream();Bitmap.CompressFormat fmt=(Build.VERSION.SDK_INT>=30)?(q>=100?Bitmap.CompressFormat.WEBP_LOSSLESS:Bitmap.CompressFormat.WEBP_LOSSY):Bitmap.CompressFormat.WEBP;bmp.compress(fmt,q>=100?100:q,baos);byte[] data=baos.toByteArray();kb=Math.max(1,data.length/1024);try(OutputStream os=ctx.getContentResolver().openOutputStream(u)){os.write(data);}}bmp.recycle();Toast.makeText(ctx,"Captura WebP ("+q+"%) guardada: "+kb+" KB",Toast.LENGTH_SHORT).show();}catch(Throwable t){try{bmp.recycle();}catch(Throwable e){}Toast.makeText(ctx,"Error captura WebP",Toast.LENGTH_SHORT).show();}}}
""";open(p,"a",encoding="utf-8").write(c)'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/GestureActionExecutor.java";s=open(p,encoding="utf-8").read();assert "\"screenshot\"," in s and "\"Captura de pantalla\"," in s and "case \"screenshot\" :" in s;s=s.replace("\"screenshot\",","\"screenshot\",\"screenshot_webp\",",1).replace("\"Captura de pantalla\",","\"Captura de pantalla\",\"Captura de pantalla interna (WebP)\",",1).replace("case \"screenshot\" :","case \"screenshot_webp\" : WebpScreenshotHelper.capture(ctx) ; break ;\ncase \"screenshot\" :",1);open(p,"w",encoding="utf-8").write(s)'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/settings/ActivityPersonalSettings.java";s=open(p,encoding="utf-8").read();t="gestureCardsContainer = new LinearLayout(this) ;";assert t in s;add="TextView wq=addBoldLabel(root);wq.setText(\"Calidad captura interna (WebP)\");TextView wqb=buildPillButton(com.vincent_falzon.discreetlauncher.quickaccess.WebpScreenshotHelper.getQualityLabel(prefs.getInt(\"webp_screenshot_quality\",85)));wqb.setTextColor(Color.rgb(66,165,245));wqb.setOnClickListener(v->askWebpQuality(wqb));root.addView(wqb);";s=s.replace(t,add+t,1);open(p,"w",encoding="utf-8").write(s)'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/settings/ActivityPersonalSettings.java";s=open(p,encoding="utf-8").read();t="private void rebuildGestureCards()";assert t in s;fn="private void askWebpQuality(TextView b){int[] qs={100,90,85,70};String[] ls={\"100% - Sin perdida\",\"90% - Alta calidad\",\"85% - Equilibrada (Recomendado)\",\"70% - Ahorro maximo\"};new AlertDialog.Builder(this).setTitle(\"Calidad captura WebP\").setItems(ls,(d,w)->{prefs.edit().putInt(\"webp_screenshot_quality\",qs[w]).apply();b.setText(com.vincent_falzon.discreetlauncher.quickaccess.WebpScreenshotHelper.getQualityLabel(qs[w]));}).show();}\n";s=s.replace(t,fn+t,1);open(p,"w",encoding="utf-8").write(s)'
python3 -c 'import glob;fs=["app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/"+x for x in ["FloatingHandleService.java","PencilCaptureActivity.java","WebpScreenshotHelper.java","GestureActionExecutor.java"]]+["app/src/main/java/com/vincent_falzon/discreetlauncher/settings/ActivityPersonalSettings.java"];err=[];[err.append(f+": llaves/par") for f in fs if (t:=open(f,encoding="utf-8").read()).count("{")!=t.count("}") or t.count("(")!=t.count(")")];assert not glob.glob("**/*.keystore",recursive=True);assert "screenshot_webp" in open(fs[3]).read() and "askWebpQuality" in open(fs[4]).read();print(chr(27)+"[95mERRORES:"+str(err) if err else chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===");raise SystemExit(1 if err else 0)' && git --no-pager diff --stat && git status -s
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/FloatingHandleService.java";s=open(p,encoding="utf-8").read();t="sidebarParams.y = 0 ;";assert t in s;r=t+"if(Build.VERSION.SDK_INT>=28)sidebarParams.layoutInDisplayCutoutMode=WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES;";s=s.replace(t,r,1);open(p,"w",encoding="utf-8").write(s)'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/FloatingHandleService.java";s=open(p,encoding="utf-8").read();t="int flags = WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE";assert t in s;r="int flags = WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE | WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS";s=s.replace(t,r,1);open(p,"w",encoding="utf-8").write(s)'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/FloatingHandleService.java";s=open(p,encoding="utf-8").read();t="sidebarPanel.setPadding(dpToPx(6), dpToPx(8), dpToPx(6), dpToPx(10)) ;";assert t in s;r="int sbH=dpToPx(28);int rid=getResources().getIdentifier(\"status_bar_height\",\"dimen\",\"android\");if(rid>0)sbH=Math.max(sbH,getResources().getDimensionPixelSize(rid));sidebarPanel.setPadding(dpToPx(6),sbH+dpToPx(6),dpToPx(6),dpToPx(10));";s=s.replace(t,r,1);open(p,"w",encoding="utf-8").write(s)'
python3 -c 'f="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/FloatingHandleService.java";t=open(f,encoding="utf-8").read();err=[] if (t.count("{")==t.count("}") and t.count("(")==t.count(")") and "LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES" in t) else [f];print(chr(27)+"[95mERRORES:"+str(err) if err else chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===");raise SystemExit(1 if err else 0)' && git --no-pager diff --stat && git status -s
python3 -c 'import glob;fs=["app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/"+x for x in ["FloatingHandleService.java","PencilCaptureActivity.java","WebpScreenshotHelper.java","GestureActionExecutor.java"]]+["app/src/main/java/com/vincent_falzon/discreetlauncher/settings/ActivityPersonalSettings.java"];err=[];[err.append(f) for f in fs if (t:=open(f,encoding="utf-8").read()).count("{")!=t.count("}") or t.count("(")!=t.count(")")];assert not glob.glob("**/*.keystore",recursive=True);assert "LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES" in open(fs[0]).read() and "screenshot_webp" in open(fs[3]).read() and "askWebpQuality" in open(fs[4]).read();print(chr(27)+"[95mERRORES:"+str(err) if err else chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===");raise SystemExit(1 if err else 0)' && git --no-pager diff --stat && git add app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/FloatingHandleService.java app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/PencilCaptureActivity.java app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/WebpScreenshotHelper.java app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/GestureActionExecutor.java app/src/main/java/com/vincent_falzon/discreetlauncher/settings/ActivityPersonalSettings.java && git commit -m "Add internal WebP screenshot gesture with quality selector and full-bleed status bar sidebar" && git push
python3 -c 'import os,base64;ks=[p for p in ["/sdcard/Download/master-release.keystore","/sdcard/Download/eddy-release.keystore"] if os.path.exists(p)];print("ENCONTRADO:",ks[0]) if ks else print("NO_EXISTE");open("/sdcard/Download/master_keystore_b64.txt","w").write(base64.b64encode(open(ks[0],"rb").read()).decode()) if ks else None'
ls -la /sdcard/Download/*.keystore /sdcard/Download/*.jks 2>/dev/null || echo "SIN_KEYSTORE_EN_DESCARGAS"; grep -n -C 5 "signingConfigs\|SIGNING_KEY\|APP_KEYSTORE" app/build.gradle .github/workflows/build_project.yml
keytool -genkeypair -v -keystore /sdcard/Download/master-release.keystore -storetype PKCS12 -alias masterkey -keyalg RSA -keysize 2048 -validity 9125 -storepass masterpass123 -keypass masterpass123 -dname "CN=AndroidDev, OU=Dev, O=Personal, L=LaPaz, ST=LaPaz, C=BO" && base64 -w 0 /sdcard/Download/master-release.keystore > /sdcard/Download/master_keystore_b64.txt && echo "OK B64 BYTES: $(wc -c < /sdcard/Download/master_keystore_b64.txt)"
python3 -c 'p="app/build.gradle";s=open(p,encoding="utf-8").read();i=s.index("signingConfigs");j=s.index("buildFeatures");nb="""signingConfigs { fixedSign { def ep=System.getenv("APP_KEYSTORE_PATH"); def sp=System.getenv("APP_KEYSTORE_PASSWORD"); def ka=System.getenv("APP_KEY_ALIAS"); def kp=System.getenv("APP_KEY_PASSWORD"); if(ep!=null&&!ep.trim().isEmpty()&&file(ep.trim()).exists()&&file(ep.trim()).length()>0&&sp!=null&&ka!=null&&kp!=null){ storeFile file(ep.trim()); storePassword sp.trim(); keyAlias ka.trim(); keyPassword kp.trim() } } }\n    buildTypes { debug { if(signingConfigs.fixedSign.storeFile!=null) signingConfig signingConfigs.fixedSign; resValue "string","app_version","${defaultConfig.versionName}.dbg" } release { if(signingConfigs.fixedSign.storeFile!=null) signingConfig signingConfigs.fixedSign; minifyEnabled true; proguardFiles getDefaultProguardFile("proguard-android-optimize.txt"),"proguard-rules.pro"; resValue "string","app_version","${defaultConfig.versionName}" } }\n    """;open(p,"w",encoding="utf-8").write(s[:i]+nb+s[j:])'
python3 -c 'p=".github/workflows/build_project.yml";c="""name: Build Project\non:\n  push:\n    branches: [ main ]\n  workflow_dispatch:\njobs:\n  build:\n    runs-on: ubuntu-latest\n    steps:\n      - uses: actions/checkout@v4\n      - uses: actions/setup-java@v4\n        with:\n          java-version: "17"\n          distribution: "temurin"\n          cache: "gradle"\n      - name: Decode Keystore\n        env:\n          B64: ${{ secrets.APP_KEYSTORE_B64 }}\n        run: |\n          if [ -n "$B64" ]; then printf "%s" "$B64" | tr -d "\\n\\r " | base64 -d > "$RUNNER_TEMP/release.keystore" && test -s "$RUNNER_TEMP/release.keystore"; fi\n      - name: Build APK\n        env:\n          APP_KEYSTORE_PATH: ${{ runner.temp }}/release.keystore\n          APP_KEYSTORE_PASSWORD: ${{ secrets.APP_KEYSTORE_PASSWORD }}\n          APP_KEY_ALIAS: ${{ secrets.APP_KEY_ALIAS }}\n          APP_KEY_PASSWORD: ${{ secrets.APP_KEY_PASSWORD }}\n        run: |\n          chmod +x gradlew\n          ./gradlew assembleDebug\n      - uses: actions/upload-artifact@v4\n        with:\n          name: DiscreetLauncher-arm64-v8a-debug\n          path: app/build/outputs/apk/debug/*.apk\n""";open(p,"w",encoding="utf-8").write(c)'
python3 -c 'import glob;g=open("app/build.gradle").read();w=open(".github/workflows/build_project.yml").read();ok=g.count("{")==g.count("}") and "APP_KEYSTORE_PATH" in g and "APP_KEYSTORE_B64" in w and not glob.glob("**/*.keystore",recursive=True) and not glob.glob("**/*.jks",recursive=True);print(chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===" if ok else chr(27)+"[95mERROR EN FIRMA/GRADLE");raise SystemExit(0 if ok else 1)' && git --no-pager diff --stat && git status -s
git add app/build.gradle .github/workflows/build_project.yml && git commit -m "Standardize permanent signing with 4 master secrets" && git push
python3 -c 'p="app/build.gradle";s=open(p,encoding="utf-8").read();i=s.index("signingConfigs");j=s.index("buildFeatures");nb="signingConfigs {\n    fixedSign {\n      def ep=System.getenv(\"APP_KEYSTORE_PATH\")\n      def sp=System.getenv(\"APP_KEYSTORE_PASSWORD\")\n      def ka=System.getenv(\"APP_KEY_ALIAS\")\n      def kp=System.getenv(\"APP_KEY_PASSWORD\")\n      if(ep!=null&&!ep.trim().isEmpty()&&file(ep.trim()).exists()&&file(ep.trim()).length()>0&&sp!=null&&ka!=null&&kp!=null){\n        storeFile file(ep.trim())\n        storePassword sp.trim()\n        keyAlias ka.trim()\n        keyPassword kp.trim()\n      }\n    }\n  }\n  buildTypes {\n    debug {\n      if(signingConfigs.fixedSign.storeFile!=null) signingConfig signingConfigs.fixedSign\n      resValue \"string\",\"app_version\",\"${defaultConfig.versionName}.dbg\"\n    }\n    release {\n      if(signingConfigs.fixedSign.storeFile!=null) signingConfig signingConfigs.fixedSign\n      minifyEnabled true\n      proguardFiles getDefaultProguardFile(\"proguard-android-optimize.txt\"),\"proguard-rules.pro\"\n      resValue \"string\",\"app_version\",\"${defaultConfig.versionName}\"\n    }\n  }\n  ";open(p,"w",encoding="utf-8").write(s[:i]+nb+s[j:])'
python3 -c 'g=open("app/build.gradle").read();ok=g.count("{")==g.count("}") and "}\n    release {" in g and "APP_KEYSTORE_PATH" in g;print(chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===" if ok else chr(27)+"[95mERROR EN BUILD.GRADLE");raise SystemExit(0 if ok else 1)' && git add app/build.gradle && git commit -m "Fix Groovy syntax in buildTypes signing config" && git push
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/FloatingHandleService.java";s=open(p,encoding="utf-8").read();m="public static void setHandleVisible(boolean v){if(activeInst!=null&&activeInst.handleContainer!=null)activeInst.handleContainer.setVisibility(v?0:4);}";assert m in s;s=s.replace(m,"",1);t="super.onDestroy() ;\n}";assert t in s;s=s.replace(t,t+"\n"+m,1);open(p,"w",encoding="utf-8").write(s)'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/FloatingHandleService.java";s=open(p,encoding="utf-8").read();ok=s.count("{")==s.count("}") and s.count("(")==s.count(")") and "super.onDestroy() ;\n}\npublic static void setHandleVisible" in s;print(chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===" if ok else chr(27)+"[95mERROR EN FLOATINGHANDLESERVICE");raise SystemExit(0 if ok else 1)' && git add app/src/main/java/com/vincent_falzon/discreetlauncher/quickaccess/FloatingHandleService.java && git commit -m "Fix setHandleVisible method placement outside onDestroy" && git push
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/settings/ActivityPersonalSettings.java";s=open(p,encoding="utf-8").read();b="TextView wq=addBoldLabel(root);wq.setText(\"Calidad captura interna (WebP)\");TextView wqb=buildPillButton(com.vincent_falzon.discreetlauncher.quickaccess.WebpScreenshotHelper.getQualityLabel(prefs.getInt(\"webp_screenshot_quality\",85)));wqb.setTextColor(Color.rgb(66,165,245));wqb.setOnClickListener(v->askWebpQuality(wqb));root.addView(wqb);";assert s.count(b)==2;s=s.replace(b+b,b,1);open(p,"w",encoding="utf-8").write(s)'
python3 -c 'p="app/src/main/java/com/vincent_falzon/discreetlauncher/settings/ActivityPersonalSettings.java";s=open(p,encoding="utf-8").read();ok=s.count("{")==s.count("}") and s.count("(")==s.count(")") and s.count("TextView wq=")==1;print(chr(27)+"[92m=== AUDITORIA GLOBAL PERFECTA: SIN RESIDUOS Y TODO BALANCEADO ===" if ok else chr(27)+"[95mERROR EN ACTIVITYPERSONALSETTINGS");raise SystemExit(0 if ok else 1)' && git add app/src/main/java/com/vincent_falzon/discreetlauncher/settings/ActivityPersonalSettings.java && git commit -m "Remove duplicate wq variable in ActivityPersonalSettings" && git push
