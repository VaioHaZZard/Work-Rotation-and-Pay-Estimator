Click link down below for web browser version.  bookmark for quick access

The Android APP can be found in "dist" "Work-Rotation.apk"
to install the Android app you will need to enable "install apps from unknown sources" on your phone.  navigate to the .apk and click it.  click the "view raw" button that is in blue.  click download. click download anyway after it tells you it may be harmful.  click open.  click install.  it will ask you to scan the file.  scan it and click install again.  when it's done click run.  there is a how to button in the app but it is pretty self explanatory.  for apple users... too bad.  apple is dumb and doesn't allow apps.  you will need to slum it in the browser version. 

# Work Rotation & Pay Estimator

An interactive calendar for a 28/28 or 21/21 work rotation, with a pay estimate from your hourly rate.

**Use it in a web browser:** https://vaiohazzard.github.io/Work-Rotation-and-Pay-Estimator/

**Android app:** [dist/Work-Rotation.apk](dist/Work-Rotation.apk). Download it on your phone, tap it, and allow "Install unknown apps" for your browser or Files app if Android asks.

## What it does

- **Rotation calendar:** pick 28 on / 28 off or 21 on / 21 off and the Sunday you next travel out. Each hitch is a travel day out, the work days, and a travel day home. Go up or down a year at a time, with no end year.
- **Tap a day to change it:** at work → home → travel day → holiday at home → holiday worked. A dot marks days you changed, and "Undo my changes" puts them back.
- **Paid holidays:** a typical US company pattern (New Year's Day, Memorial Day, July 4, Labor Day, Thanksgiving and the day after, and Christmas week), paid whether you work them or not. Tap to add or remove one.
- **Projected income** for the year shown, before taxes:
  - work day 12 hrs, travel day 8 hrs, holiday 8 hrs
  - holiday at work 20 hrs, holiday on a travel day 16 hrs
- **Sick time and PTO:**
  - "Use all sick time" adds 40 hrs a year.
  - "Use all paid time off" adds 160 hrs a year (3.07 hrs earned per week).
  - Or switch the calendar to "Add sick / PTO" and enter hours on the days you claim them.
  - Notices at the top show what's left.
- **Overtime (optional):** time and a half for hours worked past 40 in a Sunday–Saturday week.
  - Work, travel and extra hours count toward the 40. Holiday, sick and PTO pay don't.
  - With it on, you can add extra hours to any day.

Everything you enter is saved in your browser or on your phone. Nothing is sent anywhere.

## Building the APK

`index.html` is the whole app. The Android app wraps it in a WebView. With the Android SDK (build-tools 34.0.0, platform 34) and a JDK:

```
VERSION_CODE=1 VERSION_NAME=1.0 bash android/build.sh
```
