Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB1E606A6A8
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 08:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=apv5/8R5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gFEXH1ye
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=66F8EpedncxcAk8rcCBmxwXpSsD9mGE26HEL+PG8dHc=; b=apv5/8R5hB+Zm8GvA8J/oBSQ7j
	cG+CY7VeuNkgpAlu3UAr/h8pW6fKVf7BEsVu5rgkENcMUeJGe7N9hhWBr1Sul1P4YC9SVq4Ix76JK
	Vs2uAmQHbdCfLIC0COV9XYN40A5VocHrI8XYb6Zov7qKyf9lD56uUwGJBA5/jRzyvIqAmjAHsf8kQ
	Io137L4Lnl5AWVuCv5LtfXvW88JItz2OiUWQevUOr+2Xc9H3ytATZv0K6kV5YKe0txxCdsm9zH52e
	tBCEM6rBaZESqW0TgroSiglrrAs8pQgcqA2H+UaAjAj/DBfHmI5Lf4Qg8RaYXQc+jH01eGKy5HlJ/
	ZO8YWCmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe72Z-0000000G64l-3v7K;
	Thu, 17 Dec 2026 08:40:43 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe72O-0000000G5xm-1aMb
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 08:40:34 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so2969345e9.0
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 00:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496830; x=1798101630; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lx1v1hl0kDdo6i8Zgxh58x1t/OGa9GH7avaueM6anjM=;
        b=gFEXH1yeIwBPgXET+jhqc6JKRPzHvQkE5PO91INUyVT4Do/L9GClHENeGsiXILweRt
         +XxYWPL3p4KAr6jxf+R7fsoB8qCuShTK5G4Sey2I3Rug076WHibBTxdEEYjBfIBeDonn
         WAkRfo/6XuIwoeyBbgSog5o1rqVs4UZZPUduMLC4zKqkby1Uz69LYLO+c/xAMzZVf+jz
         czaVQ1MhdYg6gJRAoQLjAEkruMZbuPqGUZpjcjPMueBfDXMQN3bBpsDZtT7ChLHXUnl2
         i85PjaUogy1FlYa8hTjO1sGFQ0AhzqdViKLUDi3HT3+MsD4JLUKGN+fyWRCBXx9mQEqp
         eYYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496830; x=1798101630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lx1v1hl0kDdo6i8Zgxh58x1t/OGa9GH7avaueM6anjM=;
        b=NeOY9gxdqP8Uj9SjM+HRnOiylxvySMLaEidw17UWPMf2c9vDz0RjhvmpbjtKS0cHEl
         a246dsdZ79jBVmIOReIUFmRtBZuGV8L8ZHs2fLaTsUxaZeT8UD4rs3HCaOm/slV6QcJK
         txF7wtn5sAUq94VHklPMPX0gvYnPAlnix1XOfUFic5RKiTUUHRT2RFWCvNPmlNJC78l1
         SHnEOnbWbIxlys/4kj/AcYCio9vVpEWwqMxBLU4mwmyFl0FX2zqukSAFpOB/Bax30xl5
         IO3QMHNexGwoRvo1wqIL9RlftxwkpuCnoxUBJbiz2tnm//S9TAltq8d4ei5gQdFhVWGt
         ldPg==
X-Forwarded-Encrypted: i=1; AL+hErEgdNkaBibC8rFgc0FH8pINN5n9c9QfN8f9TyZGX3cwkvWIbDA16o7pGyoLj6jm3+jkvgbOxPF6eVhSmQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uF8rJZvHvAb8DDoBguqAD48TVxYBSca8paiLMKQR3P3NjIb+I2d
	xYZl/4uBZfqMLOkvfh2HsErZyDTLVroo5a+xggOggROrj1KtlGBcPD1z
X-Gm-Gg: AZFdTZfYYpbuimAFwizIz9UJKUYvXh+tvd324MZMzQO9B24qi8geXbbmx5c2q83K1SV
	FMRZfZWuIAhUF/tfzYOoS7MdebFwRm6Hg3ImsE2yI9hUrRW72OGKMM7Z/Qc3/wzFWJv7QPt8Xze
	GrXBci4+DtY5wcIajxK+rj4XYoe5SIsiX8jfOheVV0atDG7dAhOFNhb6lmcWEFE8C0RJ8dg91Ub
	qVVcyMQVhPjG8Z6CN6/mCdZFq5Jq17Xlppdi6yekkPE89p+ZaNeC1Mbbm7WCcmZ/raUzodeZKSG
	1hOfmC7CunZfbXRsvKNskz7kJzBKSboNmMl7+2w/6H17s6HjrDyJj5DzBG88zMigE4dr1EZYzRh
	d69/fcaGzM7n/3qkEdxWJYH39T0MRqjml0kAqAq+tpvDGFirDwPN/hAJAxLjyT7bAbJeQuiYX/y
	4fAiXx5fAHbitymu7DqcJybsOMaEKawJdp3Ga4EfqM6uCon284IlMieNIJ3UEz+Z/sOv11PBu4j
	aVIVO1KSCH1KZgGAVgBO0pVWADdd9dmTtV8iUNuVcgtPofAGd8xt+N3SQbWpdXPq/pFt5KQQwEA
	IF+dfEDHHUE1Dk0xKVhTAdqsR6yV0vSAvTnCT0fGLmn6KVDUn6ZYDJ4ID4JWEp8PjhCYEyvzGA=
	=
X-Received: by 2002:a05:600c:4f0f:b0:4bd:92fa:2589 with SMTP id 5b1f17b1804b1-4bd9df4daa8mr20584175e9.3.1797496830221;
        Thu, 17 Dec 2026 00:40:30 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:29 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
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
Subject: [PATCH 2/3] serial: 8250_dw: add Allwinner D1 CPR value
Date: Thu, 17 Dec 2026 09:40:22 +0100
Message-ID: <20261217084023.1714215-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_004033_070416_CD5AEB01 
X-CRM114-Status: GOOD (  18.18  )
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

The UARTs of the Allwinner D1, D1s, T113 and R528 do not implement the
CPR register: it reads 0. The port type is then not fixed, so
autoconfig() runs and detects a 16550A with a 16 byte FIFO.

Give a fixed CPR value for these UARTs. From the T113-S3 manual and
from register reads on a T113-S3:

- UART0 has a 64 byte FIFO, UART1 to UART5 have 256 bytes. One value
  covers all of them, so use 64.
- The AFCE and SIRE bits of MCR and the PTIME bit of IER are writable.
- USR, TFL and RFL are there.
- There are no shadow registers.

The FIFO sizes were read from TFL, with the TX FIFO filled in loopback
mode at a low baud rate, on all UARTs but UART3.

Only UART1, UART2 and UART3 have RTS/CTS pins and auto flow control.
The other UARTs have no flow control pins, so the AFCE bit is unused
there.

The port is now a 16550A with a 64 byte FIFO, auto flow control and
IrDA SIR, and autoconfig() no longer runs for it at boot. So the port
also keeps UART_CAP_NOTEMT, which autoconfig() used to clear: RS485
with a GPIO DE line now drops DE at the end of a frame. The generic
fix for that is in [1].

With the FIFO size known at probe, the driver also sets up DMA for
these UARTs, as their nodes have the dmas property. The burst is 16.
The console still doesn't use DMA.

Measured and tested on a T113-S3 board only.

Link: https://lore.kernel.org/r/20261216200927.3603489-1-angelo.compagnucci@gmail.com [1]
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 38130521534fb..5795ff0cfaf9b 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -894,6 +894,22 @@ static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.quirks = DW_UART_QUIRK_OCTEON,
 };
 
+/*
+ * CPR is not implemented. UART0 has a 64 byte FIFO, the other UARTs
+ * 256 bytes: use 64 for all of them.
+ */
+static const struct dw8250_platform_data dw8250_allwinner_d1_data = {
+	.usr_reg = DW_UART_USR,
+	.cpr_value = FIELD_PREP_CONST(DW_UART_CPR_ABP_DATA_WIDTH, 2) |
+		     DW_UART_CPR_AFCE_MODE |
+		     DW_UART_CPR_THRE_MODE |
+		     DW_UART_CPR_SIR_MODE |
+		     DW_UART_CPR_ADDITIONAL_FEATURES |
+		     DW_UART_CPR_FIFO_STAT |
+		     DW_UART_CPR_FIFO_MODE_FROM_SIZE(64),
+	.quirks = DW_UART_QUIRK_CPR_VALUE,
+};
+
 static const struct dw8250_platform_data dw8250_armada_38x_data = {
 	.usr_reg = DW_UART_USR,
 	.quirks = DW_UART_QUIRK_ARMADA_38X,
@@ -951,6 +967,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun20i-d1-uart", .data = &dw8250_allwinner_d1_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
