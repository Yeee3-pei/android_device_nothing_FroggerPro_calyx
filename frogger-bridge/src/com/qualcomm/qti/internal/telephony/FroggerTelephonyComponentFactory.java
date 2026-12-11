package com.qualcomm.qti.internal.telephony;

import android.content.Context;
import android.os.Looper;

import com.android.internal.telephony.data.PhoneSwitcher;
import com.android.internal.telephony.flags.FeatureFlags;

/**
 * FroggerPro shim: inherit the stock QCOM factory (its ExtTelephony/QtiPhoneUtils
 * init is required by the SIM crash-fix chain) but replace makePhoneSwitcher,
 * which unconditionally returns QtiPhoneSwitcher. QtiPhoneSwitcher.onEvaluate()
 * never passes its mIsSubInfoReady gate on this build (ExtTelephony callbacks
 * from com.qti.phone never register), so no default-network request is ever
 * applied and SETUP_DATA_CALL is never issued. A plain AOSP PhoneSwitcher needs
 * none of that machinery on this device.
 *
 * Compiled against stubs and merged into qti-telephony-common as classes2.dex
 * (see genrule in this directory's Android.bp); injection.xml points at the
 * merged jar /system_ext/framework/qti-telephony-common-frogger.jar.
 */
public class FroggerTelephonyComponentFactory extends QtiTelephonyComponentFactory {
    @Override
    public PhoneSwitcher makePhoneSwitcher(int maxDataAttachModemCount, Context context,
            Looper looper, FeatureFlags featureFlags) {
        return PhoneSwitcher.make(maxDataAttachModemCount, context, looper, featureFlags);
    }
}
