Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD0D606A684
	for <linux-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 15:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i5gIapS1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9zgZCX9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=s35f0KeXthdEdWKYMjATLvWZEBUL0fi4qxZHFWBijoQ=; b=i5gIapS1Lb7GL+P7MNVzCq/DKm
	Qx1u0cXVJ6TLL1j9ftK1PIw3v2ZLkmkZ/S5vwW6LaHN7Wl36lyCJSs4rh66Q+Uqs8gyNkRMfyq6Aa
	I5pfQagjLjBdxebaN0yr5HFKYpP70v2hJ5cnW9BKZyDH1z0BukxWX+nYn9lBazuG1Ydhvez5jQVpT
	8qzacdrZ8193/09ls3v11UaiZRHbHUtXfmLo2aoTd2nxAC0pCf2RNP3uk4YVUB0h8bnzoAQ5xQ7iR
	DA6Y+Osz0cqncIeFxBqHzMyXJGj4poOm3KTGdLasyW+wLs8ODZs1iU/OV+MCg2y/grOkICM6I+vbk
	giMOonmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewnz-00000005568-0dBh;
	Sat, 19 Dec 2026 15:57:07 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewns-0000000553x-3bKz
	for linux-riscv@lists.infradead.org;
	Sat, 19 Dec 2026 15:57:03 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so22460675e9.0
        for <linux-riscv@lists.infradead.org>; Sat, 19 Dec 2026 07:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695819; x=1798300619; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7bK6XBFz3prwmSthn2pvCUMb7FvbCqsuibA1u7f1xy4=;
        b=I9zgZCX9sZZdT9n6TKiT3tsUf3bu1fPNUF7utcIMLgshEmFxScY1P1ugVirCP1Wywd
         W/Y9VVgA8PJZg0Epl1OTTWVJat3ozPfdpeBtt2QVqMwHG4uEhEnS+GgOehTmuZ7KYxq/
         HMnOMfk6qZvvDnRneMmk9NFijbbBu9EkjmNSAT13klD+cuLzStbcTFQYKNjUdgydFDio
         DRwfueGFhU64ue+xpPaXHqjoKTOOrrqadUDCarx4Pc6OX3WKM6GNNCl60ovr5CLvChRd
         uNFV3g60vBBh+Oo0hq5mk9HCTPbeks5ONtnXlN0ERcfpbP4nQXjjqQL+WbpbHHgEQBwL
         EZhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695819; x=1798300619;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7bK6XBFz3prwmSthn2pvCUMb7FvbCqsuibA1u7f1xy4=;
        b=PqUwJKrNSkcyw5Rqw7mFJt5xeNU7LkwOpl4XW9bgeQrW31Pm3bNQ868uaZaF3Piu2K
         5zbXE7RTvUkgpG3rs6FVVC/jdPcSYrCYj7NBJ7WOxyVVeSBJQ8hEsO8hMk65Kooq1oci
         8k9sFP7AdZtrzZz2/Z5Zd3QCwvxnejaA/6QDaIiSNTNvS/ZEHEVEJSIdmMNuzyTNxRwV
         5yMTYfg4cnBNtWFvXHeOSafERRyLravK2/PkaocBiQvLR0N6OSamzsZKftbJNEie8Smf
         A/ojlptCBH1v9eynQgR8KFiVIphdmcDilyIVadVlZmYhJ4ux9rdhAnO1gmjk1RXSkpt9
         OzNw==
X-Forwarded-Encrypted: i=1; AL+hErFeDLH7QI+Tw1JFBGtcHIIg9ShYqjS2hzK+WAvxIhiJ1DEdYG73Xz7xl1WGw6ACcvxXwg/KOAiT/OFXgA==@lists.infradead.org
X-Gm-Message-State: AB4q+uF/+W6thyt+oAoNA4sN6cHiW8ZZRI99I/bRmcyk8/pxwr5Xiv55
	Y5k7Qu4HS6SnU0vvPgGZlST4x2PmMElnPX4xrZKPE5S3iBMEOK6LuSrU
X-Gm-Gg: AZFdTZfsZmTRwyUEckQYPlC0lHOee2PlTv+udYU77zgL+1uqOWJMKQ32TNCeNDHNc9c
	UMlvDFK3ea50Tmgk8i7Uuabdc6gRakPsBCP+z9kMPFRJZQL3//FphO5/IPUBr9EvMzJo6ZDXxTz
	j1rqzhM+O6bx8ViyakeQiTE/uQYg76JDUv/5MXLI7AsIBshBB3nG6XasO9yr1fVRtlgolsFpLIb
	+aY5CpuL9XNbLZbxHm5TqzOU0Wx7Hbu8LWZ6/fgtA9hh5l+SxF5dABUNIwUoCQ6152iq5IVqKg3
	wwT4tfvK5vXiIpCm4E626LUb7llro7eqvXjYdOC9H7kY3FIAfE5rOji4wclSOLf9KFaSpXeYPgs
	2q7ELkzIRYoiYl2I9FKZf9Pon6vVmZS9mH3o1CujgQSVaJDUm7TodCMMbP5O22siR8fkhhUyVC3
	WDdWd9XIJyAM95PtiRY/S77oRmYL9OYhhv7O8Z9cJyMSUeMmPrUtjagcpBPq55VwS556p/nLqFv
	DcdZBpTTsDISC8G9tLUW0Kp97M+yV0drHKhb8cfx/pgnWRLhvfKzobmHULDpvAYpgdgdGlUwD5l
	jn9MzyO23AW2PJ5uSffO9YhY6L6AMwvFrBXkWfifYmDT7vBYrobjPmgEyuGHN0MtKOM=
X-Received: by 2002:a05:600c:8a18:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdb27346aamr25116195e9.1.1797695818893;
        Sat, 19 Dec 2026 07:56:58 -0800 (PST)
Received: from hp-z640.tail1303c4.ts.net ([109.77.137.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm51763755e9.13.2026.12.19.07.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:56:57 -0800 (PST)
From: Owen O'Hehir <oo.hehir@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Hal Feng <hal.feng@starfivetech.com>,
	"ziv.xu" <ziv.xu@starfivetech.com>,
	Conor Dooley <conor@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>,
	Kevin Hilman <khilman@baylibre.com>
Subject: [PATCH v4 1/4] dt-bindings: rtc: Add StarFive JH7110 RTC
Date: Sat, 19 Dec 2026 15:56:51 +0000
Message-ID: <20261219155654.97927-2-oo.hehir@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219155654.97927-1-oo.hehir@gmail.com>
References: <20261219155654.97927-1-oo.hehir@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_075702_257413_1140283B 
X-CRM114-Status: GOOD (  11.40  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the RTC in the always-on domain of the StarFive JH7110 SoC.

Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: Hal Feng <hal.feng@starfivetech.com>
---
 .../bindings/rtc/starfive,jh7110-rtc.yaml     | 86 +++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml

diff --git a/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml b/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
new file mode 100644
index 0000000000..ec69203f46
--- /dev/null
+++ b/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
@@ -0,0 +1,86 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/rtc/starfive,jh7110-rtc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: StarFive JH7110 Real Time Clock
+
+maintainers:
+  - Hal Feng <hal.feng@starfivetech.com>
+  - Owen O'Hehir <oo.hehir@gmail.com>
+
+description:
+  The RTC in the always-on domain of the StarFive JH7110 SoC. It counts BCD
+  time and date from a 32.768 kHz clock and has an alarm, a frequency offset
+  adjustment and millisecond and one-second pulse outputs.
+
+allOf:
+  - $ref: rtc.yaml#
+
+properties:
+  compatible:
+    const: starfive,jh7110-rtc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    items:
+      - description: Millisecond pulse
+      - description: One-second pulse
+      - description: Alarm and calibration events
+
+  interrupt-names:
+    items:
+      - const: ms-pulse
+      - const: sec-pulse
+      - const: rtc
+
+  clocks:
+    items:
+      - description: APB bus clock
+      - description: Calibration reference clock
+      - description: 32.768 kHz counter clock
+
+  clock-names:
+    items:
+      - const: apb
+      - const: cal
+      - const: 32k
+
+  resets:
+    items:
+      - description: 32.768 kHz counter domain reset
+      - description: APB bus reset
+      - description: Calibration reset
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - clocks
+  - clock-names
+  - resets
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/starfive,jh7110-crg.h>
+    #include <dt-bindings/reset/starfive,jh7110-crg.h>
+
+    rtc@17040000 {
+        compatible = "starfive,jh7110-rtc";
+        reg = <0x17040000 0x10000>;
+        interrupts = <10>, <11>, <12>;
+        interrupt-names = "ms-pulse", "sec-pulse", "rtc";
+        clocks = <&aoncrg JH7110_AONCLK_RTC_APB>,
+                 <&aoncrg JH7110_AONCLK_RTC_CAL>,
+                 <&aoncrg JH7110_AONCLK_RTC_32K>;
+        clock-names = "apb", "cal", "32k";
+        resets = <&aoncrg JH7110_AONRST_RTC_32K>,
+                 <&aoncrg JH7110_AONRST_RTC_APB>,
+                 <&aoncrg JH7110_AONRST_RTC_CAL>;
+    };
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
