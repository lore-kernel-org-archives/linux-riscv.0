Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B70C606A6AE
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 12:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PUkDP+Mk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1c48rcU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ytzetqvkLANr8HhAVdrXFcC4WBp9plLY1YU9eTTViP8=; b=PUkDP+MklDEBdQRVpOnyVPoeu0
	F1RCYoQg4GxOrU8oFVEpQwroF4LXuM+jwgarTw06Cj9v+aFc3Wfu9EciZcmxGJp9smG4FhmnjAT1E
	7/h53Loz/YTnWDbjKEx0XIw+cnOvvljJVzzWmcZVFIwSrAzTxJSc7lsAs6917i6UJD/V3rC7Czkdu
	CouoAnUUZMnK7wZCKgbldo+DEi5J81hhW4chQvGVF3IS/MBlo46Ejgi8zdJEF+CFRo/8H1SoRmuXB
	N2308wSepMJdacbFuQJIH4VqzJ1UgmcBGdmjXLAYMKviH53ynRNMP7LMpO5GY/auueS3/3OQ+1gZs
	hMJ/0LFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoRf-0000000DlB2-1lKG;
	Wed, 16 Dec 2026 12:49:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoRZ-0000000Dl71-30h6
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 12:49:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 562DD43707;
	Wed, 16 Dec 2026 12:49:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797425357;
	b=kejvfd/lsTTMUjogqA35ZZERabTY/spoI1VuC4hmtsbVbMXQ5+CS6E4Sk5JRDHAMij6l
	 RLkySi2sHjr/lZjNIGuX2gFrI6lMuUWcZd/TmyP5OwRBE4JT2sc6+sxf+VfyhuAkIM2FU
	 1L88V928K0tLRyxGLGyKW0a+xP7EhOQZ9NYZtXftreyePp4PisDIiBydjnLp0x8E1zF40
	 6uUa1+oEt+cVMfgDkiFLIQg1YA/TaywH5uyyj1gSaz31wbLC5LIfltoBKrFlpzFSIXvHr
	 mEd39jLxRzwT3Me5PRqMNMu3PUjkr6p19wV7myU/dJyIMq5tmC/nTFjp/cfl7CSXg3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425357;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4GYaZ7XhJctrijfXuRJ/0JYJn3bBlQi6AeQiR9niZt0=;
	b=JTalXvozM1bUqHqAERzGe55pehHL9HCLlXtGqfUJTrNfeWI7T5076m9YK7xkoFWHDMtH
	 +jfXfxyZjoB4XzXqh/LGHDkhEqCjQaOY1/KSp0FUbFxnPtI5o6juJpxYrBSZosexD1zl+
	 UHgGvegSlADkmzHlYHNyOJv9iWApsRT4XNvTmNdQ4jOQZfY6LVCYz2al6CvgBN80FIROC
	 5KDmsHpsNeiT2+OHcUoHbNFHppygVyhdayexPqePmttEDuhCAY9oSlKBJp+iQ3LiIFhoI
	 IyfBUe0NoqUAOx8uUT81shadXkFcWpMMDHf0t84jPvSHFXzhN6o3hDAXYxH2iWSNZ+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3FA951F0156B;
	Wed, 16 Dec 2026 12:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425357;
	bh=4GYaZ7XhJctrijfXuRJ/0JYJn3bBlQi6AeQiR9niZt0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=k1c48rcUPznElpGGj7iklfzV9kUJgiCkwhMVmWpX2XOq2Omabftu02Qhkwrc8LugT
	 Ij8X9539r0RdzhDnyCAGm9mnY7+CU15/mt4bK9QF48kVTC7BSP6+jm2y+vKLROdAqw
	 gxUKLgnl/FSNyzG0MOc6G6aH7MgztyJjJu+lSI+QOndVAOUp5J+lUdAeqwbQLh9TFw
	 xhEXGfSfhNF8kOCQhopEkmRpPfXwbyZnlrcXdbl960yewNLCQBJaf4w5Li6LT4DZnb
	 bImFnbsh9t5MW82h0YCndX9LP/GAhhTNHDYzjaU2cG6Hg3otepp5fpAFWhZCX7uDj6
	 2jzGuaD5zI0kQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BAA38546C2;
	Wed, 16 Dec 2026 12:49:14 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Wed, 16 Dec 2026 20:45:41 +0800
Subject: [PATCH 08/12] clk: sophgo: sg2042: Keep the APB timer clocks
 enabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-sg2042-pisces-v1-8-f0466c2bda53@iscas.ac.cn>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
In-Reply-To: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Chao Wei <chao.wei@sophgo.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Richard Cochran <richardcochran@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797425350; l=2028;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=/O/ieu0lH9yDaMck98huy9MvmdII+5w9HHFwquEPjEQ=;
 b=Ip9GfdCboQaSHhwHvRZ5eLjFujvzZTMYVFjOF683IgjjLsWzr1HCrtDLhLFcdScRGdKmMI9w3
 NsiPdJFOxR8DEWqq7QMuCENbJPvpZvbNiXNPdkcG0v7g2aFtaE9THcH
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: gaohan@iscas.ac.cn
Cc: devicetree@vger.kernel.org, linux-pci@vger.kernel.org, Chen Wang <unicorn_wang@outlook.com>, Han Gao <rabenda.cn@gmail.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, sophgo@lists.linux.dev, Yao Zi <me@ziyao.cc>, Han Gao <gaohan@iscas.ac.cn>, linux-riscv@lists.infradead.org, linux-clk@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

Firmware can use TIMER3 of the DesignWare APB timer as its time source.
On a dual-socket SG2042 system, it provides the TIME CSR for the harts
of both sockets. Linux has no user of TIMER3, so it turns off the timer
clock and possibly the APB clock of the timer block as unused.

Mark both clocks critical.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/clk/sophgo/clk-sg2042-clkgen.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/sophgo/clk-sg2042-clkgen.c b/drivers/clk/sophgo/clk-sg2042-clkgen.c
index b63afd6236f41ccb742082fb544e9c977c7b3535..67583f321d75ca352bd5178ff9163df06d48c8d5 100644
--- a/drivers/clk/sophgo/clk-sg2042-clkgen.c
+++ b/drivers/clk/sophgo/clk-sg2042-clkgen.c
@@ -710,8 +710,9 @@ static const struct sg2042_gate_clock sg2042_gate_clks_level_2[] = {
 		       CLK_SET_RATE_PARENT, R_CLKENREG0, 12),
 	SG2042_GATE_HW(GATE_CLK_TIMER2, "clk_gate_timer2", clk_div_timer2,
 		       CLK_SET_RATE_PARENT, R_CLKENREG0, 13),
+	/* Firmware can use TIMER3 as its time source. */
 	SG2042_GATE_HW(GATE_CLK_TIMER3, "clk_gate_timer3", clk_div_timer3,
-		       CLK_SET_RATE_PARENT, R_CLKENREG0, 14),
+		       CLK_SET_RATE_PARENT | CLK_IS_CRITICAL, R_CLKENREG0, 14),
 	SG2042_GATE_HW(GATE_CLK_TIMER4, "clk_gate_timer4", clk_div_timer4,
 		       CLK_SET_RATE_PARENT, R_CLKENREG0, 15),
 	SG2042_GATE_HW(GATE_CLK_TIMER5, "clk_gate_timer5", clk_div_timer5,
@@ -750,7 +751,7 @@ static const struct sg2042_gate_clock sg2042_gate_clks_level_2[] = {
 	SG2042_GATE_HW(GATE_CLK_AXI_SRAM, "clk_gate_axi_sram", clk_div_top_axi0,
 		       CLK_IGNORE_UNUSED, R_CLKENREG0, 10),
 	SG2042_GATE_HW(GATE_CLK_APB_TIMER, "clk_gate_apb_timer", clk_div_top_axi0,
-		       CLK_IGNORE_UNUSED, R_CLKENREG0, 11),
+		       CLK_IS_CRITICAL, R_CLKENREG0, 11),
 	SG2042_GATE_HW(GATE_CLK_APB_EFUSE, "clk_gate_apb_efuse", clk_div_top_axi0,
 		       0, R_CLKENREG0, 21),
 	SG2042_GATE_HW(GATE_CLK_APB_GPIO, "clk_gate_apb_gpio", clk_div_top_axi0,

-- 
2.47.3



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
