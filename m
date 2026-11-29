Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5742C606A323
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 14:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hCgDUsjC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKrqCZMa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UJvfz70sjlN1Hj4I+UaIkZfzOjO5g3ulfMB3MQ4Bp0Y=; b=hCgDUsjCCngV6JXLiVOYMUO26C
	7h6pbiZI+j4bw0ec2uy6WO2Urerwc5CbUygmA5OMkE82yuVeXJJAJDbm3FSHqmYy0I2hh4/lByH3s
	c9TIEEE5PCF+OqxzkqPaqi947l5EadLq50RtjCSLe4u5K/WTNeUWRuahRd/Ue8AGYYNlCV4QDGwwy
	towsRvGfrIbnSL+K3eTiaDmtpihm403W7A+7rTtGhmu/X8UthGp+f+QqmjzRAXkD9SUO6KVHjcqRA
	bArgVV44YPOLIvDuCy1QREytdWZGyQx2wBtcdr5fKTkpjXWn39kXTwV3sdcx5xDdpSU5YWUAxhmKv
	Kf4Auivg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXg80-000000029Tn-21pm;
	Sun, 29 Nov 2026 14:43:44 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXg7v-000000029Sl-0raH
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 14:43:40 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-38190551625so18224841eec.1
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 06:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795963418; x=1796568218; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YtPpwqT0RY3R6ujRgb/ym5DFrcjRWn/+cm9aN5vCi9Q=;
        b=fKrqCZMaOaZcPuwd4hWhGaBL2uPb2C4dHeV0xoagU1fvH/D9C0OojWXIrQE1c/iHAf
         ZgUP0mUzLMHXNQqWyjYU5BWysUhJezN9vAlTgAHdetT07uiAwB/Ezz0PfESMSh85cm64
         wFc0gUvvTyqxg5MlSzUHDEm976cBjBpu319tP29qQZKh5VDBhzpeVym7Nuc3VPqSkTAf
         DG9Ugw3BjIJpR9Y8nka8opI/C3toi0rM3wLhDkGvokHl2SJ+/hFcLn8exSQ3fyVwRSj1
         gfxT1GDoyPE2YoWf86HIyS0T4txMuda7GYt2RcJLJ7ltnuaxLlM/cRuDFOJlZBOyEzy+
         NTBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963418; x=1796568218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YtPpwqT0RY3R6ujRgb/ym5DFrcjRWn/+cm9aN5vCi9Q=;
        b=XSyFogaEFo1NDJ1DUqTPmoCPuGsRqbWKEfLSxf2SUqmPEKCGwqVjcLf6Ok+LHESsX1
         d0CNnZMiIcqaW2VuiSJtrEiw0aJpIWIW1zndqUAprfFQOmgaRURAPEHOoShQ3e/Fvgfg
         y3qDs8HHCGmoTxNRM0hLSIVD8WqV8fOq4YA/QJcvcFgoaU9ku6jaTmQNtT2H/iGlAqtW
         9Lfn0Mv/jKi2a8THN07xkBU/whJkYeonbgmjocAjElyhNT2FCe2N2bx/CCCLrN+i9BtS
         Xg0mQsmgVJtUkn2Y17NmQ6fBeWYXBPMw7ckQl4Ow1dAfmVxLoKWHN/Sm8A7kyJ1GCt8y
         R2OA==
X-Forwarded-Encrypted: i=1; AL+hErHx4DhMu+wbc2jz74hml8rtEs4S6jsyyLR2nO+pEA6ZvcuL/iYOweFRU2HSDKSrpD3gLkD2izS0y1J0wg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+yoWgckwVddoCRoGKVM5o83IhSUtNbBHlN1TTdxoNYgrFjbSTe
	rhP3BMyDyxWYEKxtdFOOuO169dus9pdPRC4cqrpOy2xE3qdMK6vzof3j
X-Gm-Gg: AZFdTZfpnv49y2IoI6fbeUthEsnzq57g1n5ypiLa6m27jfqPRyVd/J9XK8c/nKmea2K
	fpNSgjHjovi+S5Ac0Olz7uPmYCBqrpYXALLvPlMDFA1WItm7UqWb7F5ud1BUjhnBPxb3k9y3x5o
	TEMR/nMU6iQpGL7UFX9yFPRNS0HBM1KlgZyW3GgSpYyK/m2Ri6UmoINGsZhLir1d70kQbICRzqd
	k7BdAEXNU/yfiI0hPGIs3GAI+wyEW33KWKkYOieR9tOg0ugXg3WQgA5qXGdy2/ECZWrm+d2ho05
	iVCl5PhovSwuSWsnmw63opNejlDyHLFADYmrusmD0riB7d3YdIWa6RXxfQ2d3tcF4AIPCt+zU76
	ImT51QRHIdIr2GKQGx+IzYQkdOykp0vv0b+6fpDTORxKGHi7hB7K6934Ual0YKfp2L0AeRmzB/Z
	C/u+XHGIvRrKNAPfTe7ysJQbbWncYF375+tXqjIuAY7ZfJtoSHRny57ir075xqrkHSjFTG1DyGP
	Uvl1dk/gEW02YAOn1m7H4VwEtT2bjX+JdcI82szPw0L0Ja5uQclvyAsPgyXNDB1ba5HzZm636K3
	GjRu2gppUacNENcRbyW9eoemH+hsKkMgURe1TDs5Wr1Y/X/YBOP9
X-Received: by 2002:a05:693c:8859:b0:386:b494:864e with SMTP id 5a478bee46e88-386b4948821mr16591052eec.15.1795963418311;
        Sun, 29 Nov 2026 06:43:38 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm17465018eec.27.2026.11.29.06.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:37 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: srini@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	me@ziyao.cc,
	aurelien@aurel32.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH v4 1/3] dt-bindings: nvmem: Add SpacemiT K3 eFuse controller
Date: Sun, 29 Nov 2026 22:42:48 +0800
Message-ID: <20261129144250.3212056-2-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129144250.3212056-1-duge1256@gmail.com>
References: <20261129144250.3212056-1-duge1256@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_064339_249203_05CFBC40 
X-CRM114-Status: GOOD (  13.31  )
X-Spam-Score: 1.5 (+)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the SpacemiT K3 eFuse controller, its clock and reset, and the
bank-based NVMEM layout. Banks 0 and 7 provide configuration and
temperature calibration data.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
---
Conor's Acked-by from v1 is not carried over because this version changes
the NVMEM address layout described by the binding.

 .../bindings/nvmem/spacemit,k3-efuse.yaml     | 63 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 68 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml

diff --git a/Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml b/Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
new file mode 100644
index 000000000000..a7c27ed1e3d3
--- /dev/null
+++ b/Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
@@ -0,0 +1,63 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/nvmem/spacemit,k3-efuse.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SpacemiT K3 eFuse controller
+
+maintainers:
+  - Jiayu Du <duge1256@gmail.com>
+
+description:
+  The K3 eFuse contains 16 banks of 32 bytes. NVMEM uses little-endian data
+  and places bank N at offset N * 32 bytes. Read access is limited to
+  banks 0 and 7.
+
+allOf:
+  - $ref: nvmem.yaml#
+
+properties:
+  compatible:
+    const: spacemit,k3-efuse
+
+  reg:
+    maxItems: 1
+    description: The 0x400-byte eFuse controller register block.
+
+  clocks:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - resets
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/spacemit,k3-clocks.h>
+    #include <dt-bindings/reset/spacemit,k3-resets.h>
+
+    efuse@f0702800 {
+        compatible = "spacemit,k3-efuse";
+        reg = <0xf0702800 0x400>;
+        clocks = <&syscon_apmu CLK_APMU_AES_WTM>;
+        resets = <&syscon_apmu RESET_APMU_AES_WTM>;
+
+        nvmem-layout {
+            compatible = "fixed-layout";
+            #address-cells = <1>;
+            #size-cells = <1>;
+
+            temperature-trim@ea {
+                reg = <0xea 0x2>;
+                bits = <4 8>;
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 46c416cadacd..0a9eb764ffee 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26525,6 +26525,11 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/sound/spacemit,k1-i2s.yaml
 F:	sound/soc/spacemit/k1_i2s.c
 
+SPACEMIT K3 EFUSE DRIVER
+M:	Jiayu Du <duge1256@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
+
 SPACEMIT RESET CONTROLLER DRIVER
 M:	Guodong Xu <docular.xu@gmail.com>
 L:	linux-riscv@lists.infradead.org
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
