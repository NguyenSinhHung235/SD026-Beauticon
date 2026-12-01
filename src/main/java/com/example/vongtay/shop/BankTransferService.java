package com.example.vongtay.shop;

import java.math.BigDecimal;
import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import java.util.LinkedHashMap;
import java.util.Map;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

@Service
public class BankTransferService {
    private final String bankId;
    private final String accountNo;
    private final String accountName;
    private final String template;
    private final String apiUrl;
    private final String apiKey;
    private final HttpClient httpClient;

    public BankTransferService(
            @Value("${app.bank.bank-id:MB}") String bankId,
            @Value("${app.bank.account-no:0123456789}") String accountNo,
            @Value("${app.bank.account-name:BEAUTICON HANDMADE}") String accountName,
            @Value("${app.bank.template:compact2}") String template,
            @Value("${app.bank.api-url:}") String apiUrl,
            @Value("${app.bank.api-key:}") String apiKey) {
        this.bankId = bankId;
        this.accountNo = accountNo;
        this.accountName = accountName;
        this.template = template;
        this.apiUrl = apiUrl;
        this.apiKey = apiKey;
        this.httpClient = HttpClient.newBuilder()
                .connectTimeout(Duration.ofSeconds(8))
                .build();
    }

    public Map<String, Object> buildTransferInfo(long orderId, BigDecimal amount) {
        long roundedAmount = amount == null ? 250000L : amount.longValue();
        String transferContent = "BEAUTICON DH" + orderId;
        String qrUrl = "https://img.vietqr.io/image/"
                + enc(bankId) + "-" + enc(accountNo) + "-" + enc(template) + ".png"
                + "?amount=" + roundedAmount
                + "&addInfo=" + enc(transferContent)
                + "&accountName=" + enc(accountName);

        Map<String, Object> info = new LinkedHashMap<>();
        info.put("orderId", orderId);
        info.put("bankId", bankId);
        info.put("accountNo", accountNo);
        info.put("accountName", accountName);
        info.put("amount", roundedAmount);
        info.put("transferContent", transferContent);
        info.put("qrUrl", qrUrl);
        return info;
    }

    public boolean verifyTransactionWithBankApi(String referenceCode, long expectedAmount) {
        if (apiUrl == null || apiUrl.isBlank()) {
            return referenceCode != null && !referenceCode.isBlank();
        }
        try {
            String target = apiUrl.contains("?")
                    ? apiUrl + "&ref=" + enc(referenceCode) + "&amount=" + expectedAmount
                    : apiUrl + "?ref=" + enc(referenceCode) + "&amount=" + expectedAmount;
            HttpRequest.Builder builder = HttpRequest.newBuilder()
                    .uri(URI.create(target))
                    .timeout(Duration.ofSeconds(10))
                    .GET();
            if (apiKey != null && !apiKey.isBlank()) {
                builder.header("Authorization", "Bearer " + apiKey);
            }
            HttpResponse<String> res = httpClient.send(builder.build(), HttpResponse.BodyHandlers.ofString());
            return res.statusCode() >= 200 && res.statusCode() < 300;
        } catch (Exception ex) {
            return false;
        }
    }

    private static String enc(String val) {
        return URLEncoder.encode(val == null ? "" : val, StandardCharsets.UTF_8);
    }
}
