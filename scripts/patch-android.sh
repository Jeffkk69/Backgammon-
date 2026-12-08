#!/usr/bin/env bash
# Locks landscape and enables immersive full screen on the generated Android project.
set -e
M=android/app/src/main/AndroidManifest.xml
sed -i 's/<activity/<activity android:screenOrientation="sensorLandscape"/' "$M"
J=$(find android/app/src/main/java -name MainActivity.java)
PKG=$(grep -m1 '^package' "$J")
cat > "$J" <<JAVA
$PKG
import android.view.View;
import com.getcapacitor.BridgeActivity;
public class MainActivity extends BridgeActivity {
  @Override public void onWindowFocusChanged(boolean hasFocus) {
    super.onWindowFocusChanged(hasFocus);
    if (hasFocus) getWindow().getDecorView().setSystemUiVisibility(
      View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY | View.SYSTEM_UI_FLAG_FULLSCREEN
      | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION | View.SYSTEM_UI_FLAG_LAYOUT_STABLE
      | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN);
  }
}
JAVA
echo "Patched $M and $J"
