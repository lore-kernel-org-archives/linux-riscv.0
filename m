Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53297606A32E
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 10:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qPlqTwVy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=etbPGGSn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p8jNuep4sjfZo7NWW0pvTIe3sCPVHAgnS3hx+hbT5bA=; b=qPlqTwVyDsvi0dh9pMPxOnjrLh
	xgfxw1d28OKqJFEljQCNPrxBxEqTLhsxUiW2DaCdzdSSZ2ypJ4L4jJO/+kAnXeWjRUt7K1ROOLja3
	toGML4wEkB2VPj+fgx4CxnlLPXAct1oJwQ0D8WH/4zXs3iZi3FU7GC74tc9KjvIeKlTxKBbwvqfu+
	P/qf6F8z9SBXRTtzoquiZS1hf0aoIWCLE0JL4wAGNGuGoULQ4kAnK6x+elhIoD2kIEIV/JdgYL9QT
	K5oFfBlrhMq6F/KenDoZ/3mlETMVtWPq01uY7brjHsPFpklmMbsCZgBfb3FPJFXmAIZFih6BUKZNB
	+1d5ko2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8J3-0000000GLRt-0feq;
	Thu, 17 Dec 2026 10:01:49 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8It-0000000GLMt-1H5h
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 10:01:41 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so4602105e9.2
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 02:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501698; x=1798106498; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fo4Z5tM/VeDG0+Y32Z0KZDwyZ4M1Gl9aTxQ4CHk886Q=;
        b=etbPGGSnRW6tLtyvMWt8VwnFMzvts0EyJq076VeMJsmqc7RRxf4QRejD/YhJIvMwaw
         zptW9o9qSZeRoeJv83EUcVSmJ3FX/hO3s2vckk0G44EUaYW/Bv7nIsuHnOPrujH3vik8
         BRrGGmXgTMw3xmTel8rJh8hC5pkbAforqUVoxmyPPJhu3K5+gWYwu14hjhOgPnF5xrco
         lITAoOCtiDeWWYYwSV0G5wBsi6FIPwFCkx4fB7fpg9tpNxjjrsEnwHObl8JmzSzBb9Iy
         AQgkgUcmc45BYPcU5Yrk3Nud72FTRmJY+fqHF+UXVP74ad4xUnCKY8v1UHF/UF6p8RjV
         DKAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501698; x=1798106498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fo4Z5tM/VeDG0+Y32Z0KZDwyZ4M1Gl9aTxQ4CHk886Q=;
        b=avcz4LCl3wqcidItLY5oHFWz1C3ZfnjmdxjPyFjUVsKzGIJlDUqgsuSyvTjDPNk+DY
         4/G46cCSPyCyBpq2ELtXiVTYXUR+JnPdQ28HGz/lMNMeALUoFxj+kGGmV9C8JJ2s9G38
         DywKOEkFyekQJuPMAbho2ply0E5KLOu/wlt0KOW+Wi/qX0FmcOg2ncYKc336AyTBtM+W
         4eceTZ6FIR73AVaj2Iy/Cs+o/UMzJ/ampZ8Q7hBADk622zwTLXTqKgraGV0cftthRk9k
         6zfZYGtZJqt03pv3yCxd9XKVt5TKoxGmrr2z6bkwgA5BQV5/AMx95W/6q4o9S55sgIDP
         03fQ==
X-Forwarded-Encrypted: i=1; AL+hErGT2w1JOLmwW5xSbDx9gz6sLJyaRq0ew+trHmnRB+9y40gkFf9FJxPA63E+hfLSM6uSB7W/r5mgKarJKA==@lists.infradead.org
X-Gm-Message-State: AB4q+uH6j5P7G3YtNRlE0/PchL2QzPD0/xcT04+U0g4017bufOLPSQwW
	ZlbhVPTHIkApJ1Rh9Jkuogu8u09DiX54KQGY93Lxa7LzyA48uw6ok6SN
X-Gm-Gg: AZFdTZcDD219BElGJS/4cQoV8Dgfq39PqCdH2tSPW3m8uPzI79CqVbtIYTf13gq22PU
	YMQsfG9kjC9tCO7X7JF2BY01FLSHrsssshdVJOS2wFszrjtJGRGYOmB67VOiBCFatvVXsMLdqCM
	axWRq1K0EhR3CvvMy/SYxU+u7zZqODTZMzDbZajr77StoVwHF3HTpnBxGqVIkY3VSovvHx8nYeB
	Lf+UEGwAIIoA1XgDl6w2VWS0gKLcwmn9+5qRljbSpuU0JAM1kXhJc1SpbamZS01+kDLHeIWZrnQ
	yo8h++QZw4azP+Oj95fCwakd+pLfdEAgnrqD6PADnFU8ntc09mJZUUFIhqhEL1MOte8Xd/rOULz
	DLpFyYowpjvKPhy+kLpnjlb5gCA5nEwDDWJt3hj1VLhIYm3bP9UxUu2xyNtLbKW8VvkL9YXjty6
	uo9Q0dhcsNnlMuhBJctNeW1QCcglsMCHICim1avX+IU6qKQllIEp9bMSu83ZbWRGI62g6CnxTUi
	1oaa8F9TyNWGpQS8YcMp0OBK8SK6Hea1wTHFbSZqoD4CQyVgeJu/GApuAogLakG1OvXfhRDnHMk
	l0dYNygySTd4/z6MqQY4F4vzWEdUmftoIGgEL3KkhlbFL9nRAzb7tKyw8jbfUu6GWc9TMz3j
X-Received: by 2002:a05:600c:4e13:b0:4bd:a1a5:d500 with SMTP id 5b1f17b1804b1-4bda1a5d669mr6088465e9.21.1797501697625;
        Thu, 17 Dec 2026 02:01:37 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:37 -0800 (PST)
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
Subject: [PATCH v2 2/3] serial: 8250_dw: add the Allwinner D1 UART
Date: Thu, 17 Dec 2026 11:01:29 +0100
Message-ID: <20261217100130.2445917-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_020139_873049_33CA4EE1 
X-CRM114-Status: GOOD (  12.22  )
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

Like on the A523, each UART reports its FIFO depth in bits 31:8 of the
FIFO Clock Control register at 0xf0. On a T113-S3 it reads 64 on UART0
and 256 on UART1 to UART5. This matches the T113-S3 manual, and the
TX FIFO level reached when filling the FIFO in loopback mode.

Use the A523 setup for the D1 compatible. The ports get their real
FIFO depth and the RX trigger thresholds that go with it. Like on the
H616 and A523, they stay in PIO: v1 turned on DMA, which hits open
issues in the sun6i DMA driver.

Tested on a T113-S3 board only.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 1c953b7520aa0..61661dc3f4e86 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -1102,6 +1102,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun20i-d1-uart", .data = &dw8250_a523_data },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
