Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51981606A32D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 10:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zY2tJKk8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZqDp55E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yvvA4ZiVscQHLhQTz1Kk1B5kKc/tvlalaZO70mF5/RA=; b=zY2tJKk8GzhqXURkGUuoU9YxLQ
	0tft+qXdlYDKrkTSqC6T2fBoqS9stCxm3rCKVkgzgttAw+tr/HoCPgJuCAFvS5a8fDkzVjx8+4vC7
	oJEovtoRRHuJpmHKeXedz2pd/BeDin7ekMj7wO+gnNI1SQm81Y3FgQ3Bpc3puKms+mSfVIEOksiTx
	niLJRCvgil8+RTC2Vm+q23r106o11bURF/zWn17/q3HByBcTuJB2NpDie4mhDpKp9Ks9O2tHMeqJS
	iT/SwM9HgRMNQK4BnxBn3XgRgPCoEGhIUxKXCVtMS4LoL+b4DdvqPwMjh/w/Ckgk0i0rNroKCfpw2
	npV2moyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8J3-0000000GLSK-1gOx;
	Thu, 17 Dec 2026 10:01:49 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Ir-0000000GLMP-2ywH
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 10:01:41 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so5654555e9.0
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 02:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501696; x=1798106496; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yU5Lcu7g2WyUtMMauegcB8vgMl18Lu0LqUu/DiBaAnw=;
        b=KZqDp55EE3UOULEpxianFAtwoWS0kW1tNDtK/ptoEMVNOP8xlrrD5EWt04LQYeeHi0
         y9wYqAus2uEfn+pXo+VYVjNpV9+wGf19Dl0V6FA2uUZ6U0XSWde8GlxWXAxMB9efs8+6
         qNtzc7iLeImTNsGIFlly9FwwcDrsTbHsz2GPWw5lRZxuHw7uaUJxl3J6dLfNDCGEHMwn
         N1xkaaA6fPGPjjqAnRTPr8xfnVYSYjqTqN+ky/kSDw65N4jWAbu5QT7C7W229pxdjc78
         m3gXK+P78VvMWSIrRQ3K0YRAxMoxh1EoMY2vPF97q4lwHq5SrfZByZnQTwUwF+XUmuKT
         kaPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501696; x=1798106496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yU5Lcu7g2WyUtMMauegcB8vgMl18Lu0LqUu/DiBaAnw=;
        b=AO70MIGFNZk2R+3YyYUF/hcYvy4T2D5g1fa/uGtSuAgQh85pAX95ko1t+2Tv6gvMm0
         75nmdtQSpttTmr4z9rGgx41mTcem6e4k6Uxt7dNE3FIdhsTI0zQNXAWMNvwfBBCScPfy
         Vc4XznxeBqFSQeJxJZJ5xNurIHNiVFFB7oVL7NcGSFXSwA/uGOaaUDNi1RosoptdmTqC
         MUomzDuBgxvosQBbqpby0nMMCZO0wfiLQaDFf4+8puDdoXsTapjopcBQ6YMhc7vN4Gas
         wvkvHprdzDvsszkynKyNJ/msxA133+aQsLuwJ8UJxwhuokrsHZNiv0YUbhflyJVb8sN+
         ZNAA==
X-Forwarded-Encrypted: i=1; AL+hErFZgQL2lobl51veGlR1EbjXhcNFX0w3WAh/MNb1pVGuFVafQbm8xQU8ARlKeB/aB6nKfiGbVRF+nEeOug==@lists.infradead.org
X-Gm-Message-State: AB4q+uENp4dYq+u0uxtngUIg8geNyNh5kLFGNm8BUSWQxuDZSP5xKQYq
	2V8T6g20o3AeTzCHJLqVf21iLsQVzvfCrpFEH1GnXN++ffZVV1G5gPkc
X-Gm-Gg: AZFdTZfPTXFUr+7MhE9DiM1lmy8YWV/ySGFCSxv56uBvbcW8VxqZomnCeAoHwnbpW8m
	L4fUYin7kiqPGor7QAektIHW6s++3t4AYW+6EttoNtrRwzwFksq3EXY5k6xEdtlgC33QWtLwwXT
	qNBGjv7l9fM7xgpAFUJ4IhyDeic7uT/ZwDv+SzSj5br/13eHSHPQizx6EqJ5lYsb8wPG36OmLFj
	W3gyMEo9kkAEEbGU/F25N3qbykcyQ5O5OLvheKu3qRqt5q4wma+cwthOdHYVkBCsSBf7vBkDOzq
	AXp+Z5seWVfzzRcB2TrN/mIPcYCE3XaMGkYRnBC6i2SntQSUe5/K2WXAWhVdvaMPBAUO4lIGJ/z
	Mq9qX4SgKDoJ2rWUNYsu6GlpHQUyjuj+Y2vmKqOvNGQBWgNcK0MyfqroOIAlnYmSlqawyJJ7m3E
	j4lCcdFKcoMco6qeInT/GBKIW4vCzfVLnM/jxypDjWJPkVTCWv3WyKZv3UiGVo1gk9ccB8rPW2s
	aA+1XdVCAky2T0UsRL+Pg6Tj6+qlDXsEA1AdyDr5+kGrIqrijBlQXf0wuuaqYLwDrVS8VoAnFHE
	+16jMsQEOa6I/yCDFsGuzO92CRojJIeGO+aA42M4qT0YuNHr1gD97i2oXHr8uwppOjnHEVwtiA=
	=
X-Received: by 2002:a05:600c:3515:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bd9e0bb2f6mr24164195e9.18.1797501695627;
        Thu, 17 Dec 2026 02:01:35 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:35 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
Date: Thu, 17 Dec 2026 11:01:28 +0100
Message-ID: <20261217100130.2445917-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_020139_861224_FDE829FE 
X-CRM114-Status: UNSURE (   8.07  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The UARTs of the Allwinner D1, D1s, T113 and R528 are DesignWare APB
UARTs that do not implement the CPR register. Their FIFO depth differs
between controllers: 64 bytes on UART0, 256 bytes on the others. Each
controller reports its depth in the FIFO Clock Control register, like
on the A523.

Add a compatible for them, with snps,dw-apb-uart as the fallback.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index 7ba89b02fcf51..1e41fb8d359ef 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun20i-d1-uart
               - allwinner,sun50i-h616-uart
               - allwinner,sun55i-a523-uart
               - ambarella,cv75-uart
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
