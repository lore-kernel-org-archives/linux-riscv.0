Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369F9606A32F
	for <linux-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 13:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0UI5XuyB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bdp3mEjU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xwH8tVf8njKso9NYWk/VEz+0kCuoSaK9RGutX+RrzcI=; b=0UI5XuyBRkP/KLI67awqNzE42B
	KLuv+OHDVnPIQG+MfeM+UQM9+mimUMNPmuiuCoZve/DZ6U8qXYR6+wT5vWCr1HE0VzRhxUEy7UBKV
	boaZU58jf9TvORXo5XV9yzcMZtr0Uo7ElQVzcwX2WFBtvCKb4uGomxA/aLFSv4DI4/O3mMBeF50sG
	77vdTlqb/+gUPCko8n+QolwFY4HumOYgKr8uf+XMg7YQ80Beug5ybHJINbLb23HO9GUKxYkNYfjg8
	ycqVk1EOVl40fkuGDU77jgVDpNBy6qF3DGZ4CgGW5VrMZAtsjyWc6liqULebELOtYa5z+8W3kd2Wt
	Hy4ZvGeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeuM9-00000004rQu-3r41;
	Sat, 19 Dec 2026 13:20:13 +0000
Received: from mail-pi2-x0b.google.com ([2607:f8b0:4864:3a::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeuM5-00000004rQP-0t8F
	for linux-riscv@lists.infradead.org;
	Sat, 19 Dec 2026 13:20:11 +0000
Received: by mail-pi2-x0b.google.com with SMTP id 41be03b00d2f7-ce17beaecd3so849383a12.1
        for <linux-riscv@lists.infradead.org>; Sat, 19 Dec 2026 05:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797686408; x=1798291208; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JywGApGL7FdpRD1h8BfbKp9kh/WBwKApS+63IKcbSm4=;
        b=Bdp3mEjUlLgbxRw4o81QEw58bYma+9e7k5pnZ0YHIBG44pgvQnLp7GbtE25152B3zn
         +b9EZkMYFsESVK8WhKIcXYrA2sWUJ7G6RRKRVQhRIQSn6EWBJ0e8N9XPNmzYqMgyGB3g
         S0egNkXxoAyjH7reSfS5ibJaEgFZX2/fQfeFKAykDgYtoTiDL5QvGATdxCvAuLrNlSOQ
         YmiXa3GbSfY/4Ja1zH3kEu6XZ8GEa4wNvMa8rdI4n5WmH64yk9gIV2sm0aiHh37osnKt
         /bNn1tNkOuGecYt9mcPvwmrB0N65qzhO7RIIt5F1IF5Bm/ZxGBG5JgNEOukKi/kcCzE/
         VMhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797686408; x=1798291208;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JywGApGL7FdpRD1h8BfbKp9kh/WBwKApS+63IKcbSm4=;
        b=tGGBT+qekP49M9TymEczAGIaD7aD6ZXDCCDMCkn3Hkl2PraKTGd8KxSLb7DYaww4vb
         zGEQasuWNixRFohRj0ivuywwr/1Tnx0m0sd36nBNAJzbkaP7VT7UsPvVqG8+MPYqmSIe
         432HO/sZ6Zzh3OdbIc9Kd8p0ev4amvMgAPv5iY5hYW5DgiEmV5W42k4bCpW9AMRfLmgc
         85eDvOPO9/OpRUBlx001h/YZrS9OkmN4u00XTyq+79VYIY55Pp01aEwuxMUnMsdRpxzZ
         riD44p0kBwOEMfSyOuNb8rQtfjbY5kt9NMiOh5PHys2e68oVsJNQ5cD2A50IGmoEURSO
         8/Hw==
X-Forwarded-Encrypted: i=1; AL+hErG6g4VJD9AS6BSkUusy8aTJKaSgh5mVSnPG0nhqK7Xia7iDxjSK+cj71kyBh7+TFQlJZG6ewg2RT9m/6g==@lists.infradead.org
X-Gm-Message-State: AB4q+uGnrw8lNj7EMcWMFFU18Y2HWBW1S3MTPhmkSFwsfhWVxPWotUTO
	KLRYCWMYf+U8/XkvUFsh1Hg9VHTn9Le4vErrFb1GeSVe4Dq1gJ25iEuq
X-Gm-Gg: AZFdTZehJSlCuCwocxjTqBJdXGv7m681h6rAFUyfNnBzofo+Ts3nPtuAnlp8k64t+lY
	DL8zEm8otMWUeOCnv7tK6LjYPaSyVkDH6oohVkC6oJY0FG3W3zzkl/FGowQG2LrgD6RrYHpQ1wu
	uJITEr7F8ji4mszgZUjIzfzx/A68J/HfZh/j1TUxK5YtUsKaxV70HGZ0f3QzvSu4BX0YbtVU9eF
	fhO6uOwB5ZHFHgEUbIgGvX6CPvf4v0x7qhClTl0D4+0u9g7Y8LKERc5pOm2uXRXGFhFhbopPZcp
	oEGD3rXBCk1UEPmN7R0W6FSLBonpBp7GLRuVBPyZnM7BMX0CiSh5IW9kCvM4tEVT2Hb0pUs68JG
	jGWavvZko6Pu5SLAow8Ax/rmCtc3TSnZAH6ch4pz690CUdtFw6NLn4jr8mNcxPalB8GbC/ufPR4
	Y1pCToPAmtGsxIrjPJH6yRC7v5J8xeOQBbjRwRUAU8DcX3CHevScCx+02ETiC/M8S6/2jPYRqwq
	9ZDAX4gfSqFHBoFDsYUfuTexgI14669DC3x/YPNRqSHf6xcpK0aHh3c0ne5v1zJU0AQxkZcm5Vx
	nCVbtVq38ogulMdb5z/I/LJd7fdHIC45ayNTh5HfeMYBe3IAHl501tr6OGc=
X-Received: by 2002:a05:6a21:ed01:b0:3fa:5900:6e46 with SMTP id adf61e73a8af0-42cd04d597emr1632569637.42.1797686408029;
        Sat, 19 Dec 2026 05:20:08 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1456f6sm1552022a12.15.2026.12.19.05.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:20:07 -0800 (PST)
From: l1za0.sec@gmail.com
To: conor.dooley@microchip.com
Cc: daire.mcnamara@microchip.com,
	broonie@kernel.org,
	linux-riscv@lists.infradead.org,
	linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] spi: microchip-core-qspi: honor chip select level
Date: Sat, 19 Dec 2026 21:19:59 +0800
Message-Id: <20261219131959.2165831-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_052009_431925_EBE78D26 
X-CRM114-Status: UNSURE (   8.46  )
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The SPI core passes a line level to set_cs(). Inverting it leaves the
built-in chip select inactive during transfers and asserted at idle.
Use the requested level and adjust the spi-mem callers accordingly.

This issue was identified by a tool developed by our research group,
which combines static analysis with LLM-based analysis to identify
potential bugs in the Linux kernel.

The issue was identified through analysis only and has not been
triggered or reproduced at runtime. The described failure scenario
and impact are theoretical; we have no observed runtime symptoms or
corresponding kernel logs to report.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 7672749e1496 ("spi: microchip-core-qspi: control built-in cs manually")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---

diff --git a/drivers/spi/spi-microchip-core-qspi.c b/drivers/spi/spi-microchip-core-qspi.c
--- a/drivers/spi/spi-microchip-core-qspi.c
+++ b/drivers/spi/spi-microchip-core-qspi.c
@@ -164,7 +164,7 @@
 	return 0;
 }
 
-static void mchp_coreqspi_set_cs(struct spi_device *spi, bool enable)
+static void mchp_coreqspi_set_cs(struct spi_device *spi, bool level)
 {
 	struct mchp_coreqspi *qspi = spi_controller_get_devdata(spi->controller);
 	u32 val;
@@ -172,7 +172,7 @@
 	val = readl(qspi->regs + REG_DIRECT_ACCESS);
 
 	val &= ~DIRECT_ACCESS_OP_SSEL;
-	val |= !enable << DIRECT_ACCESS_OP_SSEL_SHIFT;
+	val |= level << DIRECT_ACCESS_OP_SSEL_SHIFT;
 
 	writel(val, qspi->regs + REG_DIRECT_ACCESS);
 }
@@ -508,7 +508,7 @@
 
 	reinit_completion(&qspi->data_completion);
 	mchp_coreqspi_config_op(qspi, op);
-	mchp_coreqspi_set_cs(mem->spi, true);
+	mchp_coreqspi_set_cs(mem->spi, false);
 	if (op->cmd.opcode) {
 		qspi->txbuf = &opcode;
 		qspi->rxbuf = NULL;
@@ -549,7 +549,7 @@
 		err = -ETIMEDOUT;
 
 error:
-	mchp_coreqspi_set_cs(mem->spi, false);
+	mchp_coreqspi_set_cs(mem->spi, true);
 	mutex_unlock(&qspi->op_lock);
 	mchp_coreqspi_disable_ints(qspi);
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
