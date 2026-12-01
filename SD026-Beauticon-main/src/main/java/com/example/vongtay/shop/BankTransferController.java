package com.example.vongtay.shop;

import java.math.BigDecimal;
import java.util.Map;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/thanh-toan/ngan-hang")
public class BankTransferController {
    private final BankTransferService bankTransferService;

    public BankTransferController(BankTransferService bankTransferService) {
        this.bankTransferService = bankTransferService;
    }

    @GetMapping("/qr")
    public ResponseEntity<Map<String, Object>> getQr(
            @RequestParam(defaultValue = "0") long orderId,
            @RequestParam(defaultValue = "250000") BigDecimal amount) {
        return ResponseEntity.ok(bankTransferService.buildTransferInfo(orderId, amount));
    }

    @PostMapping("/kiem-tra")
    public ResponseEntity<Map<String, Object>> verify(@RequestBody Map<String, Object> payload) {
        String ref = payload.get("maGiaoDich") == null ? "" : String.valueOf(payload.get("maGiaoDich")).trim();
        long amount = payload.get("soTien") == null ? 250000L : Long.parseLong(String.valueOf(payload.get("soTien")));
        boolean verified = bankTransferService.verifyTransactionWithBankApi(ref, amount);
        return ResponseEntity.ok(Map.of(
                "verified", verified,
                "maGiaoDich", ref,
                "soTien", amount
        ));
    }
}
