package com.drh.customad;
import android.app.Activity;

import androidx.annotation.NonNull;

import com.google.android.gms.ads.AdError;
import com.google.android.gms.ads.AdRequest;
import com.google.android.gms.ads.FullScreenContentCallback;
import com.google.android.gms.ads.LoadAdError;
import com.google.android.gms.ads.interstitial.InterstitialAd;
import com.google.android.gms.ads.interstitial.InterstitialAdLoadCallback;


public class InterstitialHelper {
    private InterstitialAd interstitialAd;
    private InterstitialHelperCallback callback; // tu callback propio

    // constructor con callback
    public InterstitialHelper(InterstitialHelperCallback callback) {
        this.callback = callback;
    }
    // carga el anuncio
    public void loadAd(final Activity activity, String adUnitId) {
        AdRequest adRequest = new AdRequest.Builder().build();

        InterstitialAd.load(activity, adUnitId, adRequest, new InterstitialAdLoadCallback() {
            @Override
            public void onAdLoaded(@NonNull InterstitialAd ad) {
                interstitialAd = ad;
                setFullScreenCallback(activity);

                if (callback != null) {
                    callback.onAdLoaded();
                }
            }

            @Override
            public void onAdFailedToLoad(@NonNull LoadAdError loadAdError) {
                interstitialAd = null;
                if (callback != null) {
                    callback.onAdFailed(loadAdError.getMessage());
                }
            }
        });
    }

    // callback cuando se muestra/cierra el anuncio
    private void setFullScreenCallback(final Activity activity) {
        if (interstitialAd != null) {
            interstitialAd.setFullScreenContentCallback(new FullScreenContentCallback() {
                @Override
                public void onAdDismissedFullScreenContent() {
                    interstitialAd = null;
                    if (callback != null) {
                        callback.onAdClosed();
                    }
                }

                @Override
                public void onAdFailedToShowFullScreenContent(AdError adError) {
                    interstitialAd = null;
                    if (callback != null) {
                        callback.onAdFailed(adError.getMessage());
                    }
                }

                @Override
                public void onAdShowedFullScreenContent() {
                    // nada por ahora
                }
            });
        }
    }
    
    public void showAd(Activity activity) {
        if (interstitialAd != null) {
            interstitialAd.show(activity);
        }
    }
}
