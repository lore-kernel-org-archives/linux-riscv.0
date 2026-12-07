Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE6A606A32F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 16:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ONim5Q9A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZaHOAN4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6huq/y+Sy4VdJnjltC/TiPbQtJTwJLnkkotC5ljph94=; b=ONim5Q9AbPow0JWtmeqCpdbNRI
	bfQh6BPWmpiS2BKzNhlY5URmsuvJqQfzaNB5gAnHGaDQEPCaEnLgXYGnuJpcxJ3yprQCQfzS5wUa9
	aVFEjXS27O06uTqU8y2NHhA7/ZSgOFLm4gYyWmPK+2Ritv6trE/v6DANRPi81DZXduPqPSasiz/Wh
	z9Pw3kFsyCM9zp9HQhUVn/GqTeODd4v+g5pTrVi8PmaeuTu5Zn2NtzB/y92BoY/Kbx6nEJPueav4D
	k7ArKz6z8MfUHB/RK3iuD5Zy0KPwLacnC/yxvZC0CDaGqww7KERsl5pEGpHvI2VLOfBSlkiUHeh+X
	PekFf94g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabIq-00000006MbQ-05AF;
	Mon, 07 Dec 2026 16:11:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabIc-00000006MHr-22U8;
	Mon, 07 Dec 2026 16:10:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3ECA645538;
	Mon,  7 Dec 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659846;
	b=rL2VXMCM3I8H8BiNzGCRDtW3RyUL6+nqqdIh18RmMkFWau0WC8Zn8QE+OsVGOq0FtAY1
	 e0lbvu/N0IQDjZoQhwmLTrJc7apc3Zz0AW3VDzeYaVhE3QEu6izPRC6GUiQAxv5FtJHi+
	 fkVTLRuj42V+Vi5AGXBMMHj14yVBPOHgQUDYSlIi8TKpNa24M0UK6ALjda0e1ji7gLV9q
	 YZ8ZGHJw+gKki/qRM3TpFV3iEur4ND2tEVtP5UhG0DHSU7iaZYir1m5i9ZuSE24Z6Fa9T
	 tW7e8W1zc6N4qDQ0Tyq0dOMGXEPD57QgU8ngoZ3H9Sbg6PmHIunWqIl+46U67YIFWhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659846;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rYuCpocPVZR+plIy+D3CycgraGv/uhK9QDBtOcSoB8U=;
	b=AlNgUpsKkKzQlHmrlJHDwsDrVI2WojRXnRiWlXCMCx4eEfYaPVoye+whLFdb9JQ6HERW
	 At8ZrT2+BdWIvKzWdfmZ/BjATwOu4X318yqqZKQx8asz2MRL/Rthseu0XhUsak21A0vx3
	 jkSeLbnTo+/W3ktj2CiMqDl6qUFjKYORT6P84fg++ylu4ncUTziKEum+0C+ZVkjTE0Qja
	 l4QdFIdQHGHZSKv2h/QLI3l1yHSylUjbeqNBvanLZ//71sVecqJrpj2QXCd8xNX+0h9Ym
	 IUkU28+E1CuCbvRXnRNyjA5Z6PMqStXZQNTpFDDV37GJrdXCxcztuoXDs+/wW7RdzTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 704661F01815;
	Mon,  7 Dec 2026 16:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659846;
	bh=rYuCpocPVZR+plIy+D3CycgraGv/uhK9QDBtOcSoB8U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DZaHOAN4ZTHG365pn3tBm76l11/CLoK3sTd66PUygCouZNbKgM31Y5PV8AzlE3Afa
	 X6LHvcrEHHgrp45ICdyjPGsUrnE/ZVBtHfIyocNbS+NypbBXhOOsSsRiBPajrPCRDx
	 PTIA6jpoBusGrjHDfwb1X+tGk0O55Wq4P3z+Rh62P/H9aP4IqqlFOlfrUS00PzQ55I
	 7XXZ7Qxi56hg4YcBD2qz5SbFzE9JDxBiWvV+Cmu8G1xvEu0ibqAG3DDr2dF3b6AudR
	 PHNF3jpNIj7rmlkjtkH9Z1ZIh4T8RS7AUurBldyBZyp4/NqBr9nqC71vddexrbuH0E
	 4dsNIkISUTxKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 15D1450E1D;
	Mon,  7 Dec 2026 16:10:36 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 08 Dec 2026 00:09:51 +0800
Subject: [PATCH v2 12/17] clk: sunxi-ng: sun6i-rtc: allow another 24 MHz to
 32k divider ratio
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-v861-v2-12-5f227d05c20a@iscas.ac.cn>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
In-Reply-To: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Inochi Amaoto <inochiama@outlook.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Han Gao <gaohan@iscas.ac.cn>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Maxime Ripard <mripard@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659831; l=1409;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=09P8GBbLR7KA8Vl8ZDRXcefAoK3q6EA6JdRpqEfVioA=;
 b=9QkoFDLfO7lJY1JhPB7jL0MtUcsdcXk8z4tDcoGqZuKOfJPRVZuti4z32OhMmcRj9cLvHkY8y
 DCNfvbCfqj7DQvrNn7YOt973GeQS1ghwCHi9+rwDY4d06ljkym+o/Uz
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
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, Palmer Dabbelt <palmer@sifive.com>, linux-kernel@vger.kernel.org, Conor Dooley <conor@kernel.org>, linux-sunxi@lists.linux.dev, linux-csky@vger.kernel.org, Paul Walmsley <paul.walmsley@sifive.com>, linux-riscv@lists.infradead.org, Han Gao <rabenda.cn@gmail.com>, linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

The V861 24 MHz to 32k divider does not divide by 750. It divides by 732
or 733 and averages 32768 Hz. The V861 only supports a 24 MHz
oscillator. Unlike the A733, it has no oscillator frequency field.

Allow the match data to set a fixed multiplier and divider.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/clk/sunxi-ng/ccu-sun6i-rtc.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/sunxi-ng/ccu-sun6i-rtc.c b/drivers/clk/sunxi-ng/ccu-sun6i-rtc.c
index 98ae10307f43..7a46536a19cd 100644
--- a/drivers/clk/sunxi-ng/ccu-sun6i-rtc.c
+++ b/drivers/clk/sunxi-ng/ccu-sun6i-rtc.c
@@ -54,6 +54,8 @@ struct sun6i_rtc_match_data {
 	bool				have_dcxo_status	: 1;
 	bool				have_phy_ref_gates	: 1;
 	bool				rtc_32k_single_parent	: 1;
+	unsigned int			osc24M_32k_mult;
+	unsigned int			osc24M_32k_div;
 	const struct clk_parent_data	*osc32k_fanout_parents;
 	u8				osc32k_fanout_nparents;
 };
@@ -436,6 +438,11 @@ int sun6i_rtc_ccu_probe(struct device *dev, void __iomem *reg)
 	if (data->rtc_32k_single_parent)
 		rtc_32k_init_data.num_parents = 1;
 
+	if (data->osc24M_32k_div) {
+		osc24M_32k_div_clk.mult = data->osc24M_32k_mult;
+		osc24M_32k_div_clk.div = data->osc24M_32k_div;
+	}
+
 	osc32k_fanout_init_data.parent_data = data->osc32k_fanout_parents;
 	osc32k_fanout_init_data.num_parents = data->osc32k_fanout_nparents;
 

-- 
2.55.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
