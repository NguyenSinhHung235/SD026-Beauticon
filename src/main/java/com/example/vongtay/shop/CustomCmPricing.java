package com.example.vongtay.shop;

import java.math.BigDecimal;
import java.math.RoundingMode;

public final class CustomCmPricing {
    public static final BigDecimal DEFAULT_PRICE = new BigDecimal("250000.00");

    private CustomCmPricing() {}

    public static BigDecimal resolvePrice(String mode, BigDecimal wristCm, String fit,
                                          String sizeName,
                                          BigDecimal gramMoiCm, BigDecimal baseWeightGram,
                                          BigDecimal materialRate, BigDecimal craftCost,
                                          BigDecimal surcharge, BigDecimal variantPrice) {
        BigDecimal base = variantPrice != null ? variantPrice : DEFAULT_PRICE;
        BigDecimal addon = surcharge != null ? surcharge : BigDecimal.ZERO;
        return base.add(addon).setScale(0, RoundingMode.HALF_UP);
    }

    public static BigDecimal resolvePrice(String mode, BigDecimal wristCm,
                                          BigDecimal gramMoiCm, BigDecimal baseWeightGram,
                                          BigDecimal materialRate, BigDecimal craftCost,
                                          BigDecimal surcharge, BigDecimal variantPrice) {
        return resolvePrice(mode, wristCm, null, null, gramMoiCm, baseWeightGram,
                materialRate, craftCost, surcharge, variantPrice);
    }
}
