package com.clenix.livephotounlock;
import de.robv.android.xposed.*;
import de.robv.android.xposed.callbacks.XC_LoadPackage;

public class HookEntry implements IXposedHookLoadPackage {
    static final String TAG = "LivePhotoUnlock";
    static final String[] M = {"hasLivePhoto","hasLivePhotoInFullSizeMode","hasLivePhotoPrettyMutex"};
    static class ForceTrue extends XC_MethodHook {
        private final String n;
        ForceTrue(String x){ this.n = x; }
        @Override protected void beforeHookedMethod(MethodHookParam p){
            p.setResult(Boolean.TRUE);
        }
    }
    @Override public void handleLoadPackage(XC_LoadPackage.LoadPackageParam lp){
        if(!"com.android.camera".equals(lp.packageName)) return;
        XposedBridge.log(TAG + " loaded");
        for(String m : M){
            try {
                XposedHelpers.findAndHookMethod("cn.nubia.camera.nubiacameraconfig.Config", lp.classLoader, m, new ForceTrue(m));
                XposedBridge.log(TAG + " hooked " + m);
            } catch(Throwable t){ XposedBridge.log(TAG + " FAIL " + m + " : " + t); }
        }
    }
}
