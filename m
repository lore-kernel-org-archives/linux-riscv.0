Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F33A606A331
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 14:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s+TLUAXs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=W/YQSDzE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uKpsHDTNl+NJkmFb6mAwFTL6TgFC+lZ29nMkhJDvn/g=; b=s+TLUAXshF/AKvXcva9ok5SP15
	Hvgy55JWCgdUfHytr7whulb0PxbyHi+oHa2tpTDZZcbPw5Tf7KDjdKU4uiLBPXcZOFNrWTIzBqyhq
	CULXl7dWAqIUR0bn8PR5lnVAoRtiNhKe379WSpgr0zWrhh8Ex/YoBSwtfn4CA1RWPZCpsumjxuxwo
	e5GkXSXCqsOkJn9B2nifc9BuDro5nF7OrVPQcXFNMPKQm/REC8gnNDyforVbM4UJrrzd/jjhbbywS
	aTw3sIqcgG7E7e7U4ZZxSHU27atc1WD6nySBelXA/MBXeCYzXtwlQHUtxGTUe8JUGEADyZpvedkz+
	4ldmWRjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYP4A-00000008PLs-2sM1;
	Tue, 01 Dec 2026 14:42:46 +0000
Received: from mail-vs1-xe30.google.com ([2607:f8b0:4864:20::e30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYP47-00000008PKw-3bEq
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 14:42:45 +0000
Received: by mail-vs1-xe30.google.com with SMTP id ada2fe7eead31-7cc0e865dd1so4013240137.1
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 06:42:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796136162; x=1796740962; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BDfBT8/d0sbSCmLaj4hM6JgHJXcau0zwFymqaugkSVo=;
        b=W/YQSDzEiFsjVZMDkBrN1znxHzpL8x46MJVCY/MnEptHxzTAjaYp5n97SUuTxW9Mgg
         Am2jRRXpr4qIdR6CcOUICobWOOQzHmjvFL+iqg7WJHwdAamOD56JPWEgexfn4TVkZ6Or
         jd9ycHg8tnPm7t/ud1VnXeejW9eOuTxDA2l3O28rnx8vuFQ63AH8q8Sp5Nl4ETz7xskz
         cnAiNxOf84NAqD6FYEHnnRxqP9x2FXoSEQCpgwonViCPr0s0jRoI3o+G4mIAQjHeFHeT
         MAZrK5V+11+TSnNTpBgBumF2rq/uSZsPrSFUMziocXYJwbS5s/BRdb/DMYanREPxfDky
         /i2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136162; x=1796740962;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BDfBT8/d0sbSCmLaj4hM6JgHJXcau0zwFymqaugkSVo=;
        b=fpJCBBaBINe/0U5DtWUy7VF4uxal/BvvnBMmFEbhrgNq4LNsuRvdCINEyNZEL6T9Eo
         /314CpHdsQ5M49phvOTHoMFjFvAsBYb/Vl9TFj4gq6JJBg4p9PLL9rm/7tDZ+CtrbVm3
         TCiDJMNwXDcBxTUXrNdEyydR82HmTiqzmk9V4+4shbte0upsxJ0Td3YoiUN/jEwsnAAM
         RUxsRgjGoVNlxzJFEwIsyfslhrtCyp3nF4IxPzYRq4MjA0i8MTO4i8sTsoTBYoayAtZD
         u/U4bfyHh8kE46aeNeDqp1VxqrOZeooPvMDjEqHx14zYmymzqmab5QgrDDXOGxPTnjHa
         yARA==
X-Forwarded-Encrypted: i=1; AL+hErEZwUFsxjlp5GoWTLnLlIfcoDTSrfxbXXFmZYQ3mLeuieTS8dgTnfLioGcz57lNE5BBVu/xZyDcroqTQg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+rkVV7HmEwJ9IsQScsVGb1YfKszxDvOmkZoiAhMBcSH2HBxRDm
	ySxI3Z8tri7VVDsv6uQ1kqSaifx7MLl9PeXA+NhazIvIWmcJfUYrvsg37tUfx683ZuE=
X-Gm-Gg: AZFdTZdjUkDk/ZWli5f6/5PXWRpg7NRIT5Yr7FwuNr5n/uZAWB2UUNqAQoMOVtTFNkj
	34Qynj6vXjIynn6jfAVzHIwIundLhQ4oKe/A0PwkfRynm9iRfF+QIEM2p1xoWXt99NV7f05zDFE
	B1OAgYiL1aBacenjy5qKPmBfRNkLRkv/Uv7K2svBx1JdsZ57sQDggywfJBB3j8QwB7gdlXksAEa
	gceBsg3MFWEuevc8pgbsWJyHeJeSSJ7bR3v59IvoK8h3ueN5Bi87fMdphK6GiXuX6FdaRI8R1HI
	rcZ6t7kmIc3r/Pk35vKuBCkwrk4WfP5Oh5rxFZMrArDewrgCDor56AMzpq9aQUUJnegz/gi08Fw
	SRb3wA/hwiOX0ANSeT/g3sYml2+IdDQdi8mtaTAitCHLEGDk6fGEox3MSjFZ1zN3DbTQrriZxHJ
	wL9xqkjBfTpeWGWBOgvhtL7nYR/UiHLjIexmGdZhjY/2gzbwGZIn1QMmjKTj6l7SU+uT0y4oAEF
	5bcXcFBbjSbrMmCenYH7+7gNEDRsKXJSSFH4T/lNsARweJ1OVvARcdLypc47xvEN0NCgnaI86GC
	d2xaa4h+KcfOk4UQ02Khhp//yy7zuRECavsHyKSWvCvlxgr6Xl1M10VXhC0VYovSIAmDp7ynj1E
	9UDidMkbFkQ==
X-Received: by 2002:a05:6102:5813:b0:7b2:508e:3d57 with SMTP id ada2fe7eead31-7d72b3688c2mr22848097137.4.1796136161898;
        Tue, 01 Dec 2026 06:42:41 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d8dc6cfc97sm18513522137.5.2026.12.01.06.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:42:41 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Tue, 01 Dec 2026 11:41:40 -0300
Subject: [PATCH v2 1/3] dt-bindings: pwm: sophgo: add PWM controller for
 CV1800B
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-milkv-duo-pwm-v2-1-8878b93f0db9@baylibre.com>
References: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
In-Reply-To: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Chen Wang <unicorn_wang@outlook.com>, linux-pwm@vger.kernel.org, 
 devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_064243_911748_B85F5A8B 
X-CRM114-Status: UNSURE (   9.42  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Sophgo CV1800B SoC has four PWM controller instances that are
derived from the controllers found on the SG2042 and SG2044 SoCs.

Add the "sophgo,cv1800b-pwm" compatible string and update the binding
title to cover all supported SoCs.

Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml b/Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml
index e0e91aa237ec5b7e917b86d132a2c1a356d0616b..11544b47c1b373f55d984c0b0452a22c1aa26be5 100644
--- a/Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml
+++ b/Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/pwm/sophgo,sg2042-pwm.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Sophgo SG2042 PWM controller
+title: Sophgo SG2042/SG2044/CV1800B PWM controller
 
 maintainers:
   - Chen Wang <unicorn_wang@outlook.com>
@@ -18,6 +18,7 @@ allOf:
 properties:
   compatible:
     enum:
+      - sophgo,cv1800b-pwm
       - sophgo,sg2042-pwm
       - sophgo,sg2044-pwm
 

-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
