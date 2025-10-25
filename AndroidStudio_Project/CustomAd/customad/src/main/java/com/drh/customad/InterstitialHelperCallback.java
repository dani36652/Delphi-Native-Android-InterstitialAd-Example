package com.drh.customad;

public interface InterstitialHelperCallback {
    void onAdLoaded();
    void onAdFailed(String errorMessage);
    void onAdClosed();
}
