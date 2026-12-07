Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 551BE606A33E
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 16:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZvutOiu1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nm7DociZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KWqTrteQrYJvbKp1uiRZUAhe0003G890siF0Q4ozfeg=; b=ZvutOiu18H/OQwCqJENmGcSOwd
	TSn6uASIihEJ7KDloCCsfh+PgTVJHDsv+YNTNzu2V/Aeu4SAGxheONhdTwr4szdFZ9rZsjvCiwtR2
	1gsBtctWsiC2Ti1np5uvU1EuFTOnQDJk/h4d57FtiIx5szKEOBcinmZUn8Wp03cWhPfusIonuATBd
	ESelAQXZufCndeJragYRYYbHTH09lZDJl4ovNjzZQQFQIT0ll9Bbuk0tQFem+wenaFKFrFnbJL3c8
	SHzuoQodclYYTL063lERJw5u3NaSJ1GYVsxHxa4iLiZiuBxY0IMSAzNEv5QYIBIr/WddzSXvg83bv
	v+yCunfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabIU-00000006MBg-3M9A;
	Mon, 07 Dec 2026 16:10:38 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabIT-00000006MAu-188M;
	Mon, 07 Dec 2026 16:10:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BEF78443D1;
	Mon,  7 Dec 2026 16:10:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659836;
	b=rFXozm32leMsD76j6f5YhTdNigl3nQHvKv6BLIv4xB2veFA+juKFyhWRfg2BHwJhYl5+
	 q5tpEFNzu0yjKhUtZdNY8w7HrekVZTJyn9smsa16egM34+Cz0660g1yoARKOWnGwJqnTD
	 zT/9Tgy/yjtCrIB74rT/FhwThKOxbqAKOvfRskqjwgU9ZEYepuRTstxBo0hmmyW2iLXGT
	 CRhEQ6mpxXg5aJMLuyRe8nkVLtZldZAjpNVqDBb2rXoZYvlt0+4fSmzle0vN6kXli/PpV
	 PEyiR5idL8t58FO+bSSVgMmpPCDGRdTDInB9uSfp9i74rSShQIBSDkqNvr/qW+2mZtQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659836;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TbR/GIqMeO8AyfBQ3mFs38PUiqYbfF/msnBTjbIXOjc=;
	b=fbE1Y+4d1DEt/znhPK4/MefFsgbTUke2DROd7LbCpcElcz+7xKsicsrdPyWNqPrxuhEa
	 +Qb/WhBQZ8DV0nww4rT9qBPG0NCRMDSRDgSlIdY11AnsSz8+8O+/4uPdib1jJo/mnq/Fu
	 4g9HBqYJ1fI5n0nN/+xvHp7lKVyTJJ5zwMElGYeOR5bij/GSu6GtpLAD9foN6wAtXV4nF
	 sH1uIUwbjQLS+ae/Ib+ykP0iU4NFp5A3cOWmEhjZZCOo3nDiSbDhv9nfuKy7u9bPr1sjY
	 WruPXIg8L5dwbZtpYIaLjuiEhXtMabxXVA3SiNEGC8jFJ+mgrSHUyicQWYRAY/L2jww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8CA201F00A12;
	Mon,  7 Dec 2026 16:10:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659836;
	bh=TbR/GIqMeO8AyfBQ3mFs38PUiqYbfF/msnBTjbIXOjc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Nm7DociZr3iNessYK9BMQ3LAGFq6ublCET79wozlu1EMp21a8r+7ljchs7cugJMs+
	 /Z3xjbv9Hj5HP+dR1pTQe8qRuSZ1nB/yBZeHq/p2v5gRQ0Wdigemk2cwO1gKjsXm0c
	 qfscNMPOOY71wpl8c+gT4LmXAPZDcZm3qHyCCgqqLDLJdzWXqmWFcslme6cJ8gEIn2
	 B0wnFIZPzaLx6aoK99NQt44neaZxYugW7wKzjBWJEG+JPlXws0/QehQRGkJ+ixEbgU
	 M/BJPXRXYzMjpVULRw0n9zeo3lgT9fZgyfPbK/i9z+rRfoB5XwtOU7DqKKZsvDP4yE
	 MShQWHdtG/5yQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1B7D250DEF;
	Mon,  7 Dec 2026 16:10:34 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 08 Dec 2026 00:09:40 +0800
Subject: [PATCH v2 01/17] riscv: sunxi: describe the wider Allwinner SoC
 family
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-v861-v2-1-5f227d05c20a@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659831; l=1042;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=n4Ne2Y8/6vgsTIFTkn6M8bIW7CsHM9VOTCpWwiwkr1Y=;
 b=yfXhzhIzP3gTADgmZQfJZM/KIR2+lN34fnM8KASemcSOS8aG90S53BHXzVvBKYRYzv04kCn/Y
 l5b4SM9H9z3DDT7UgOzhiJgiLKClz6b0tIH3rLGt8/fBauBjMvlbwcY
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
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, Palmer Dabbelt <palmer@sifive.com>, linux-kernel@vger.kernel.org, Conor Dooley <conor@kernel.org>, linux-sunxi@lists.linux.dev, Conor Dooley <conor.dooley@microchip.com>, linux-csky@vger.kernel.org, Paul Walmsley <paul.walmsley@sifive.com>, linux-riscv@lists.infradead.org, Han Gao <rabenda.cn@gmail.com>, linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org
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

ARCH_SUNXI is about to cover the V861 as well. Make its prompt and help
text generic instead of adding another option.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Acked-by: Paul Walmsley <pjw@kernel.org> # arch/riscv
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 arch/riscv/Kconfig.socs | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/Kconfig.socs b/arch/riscv/Kconfig.socs
index cecbce0c4983..fa2fbe4a1aec 100644
--- a/arch/riscv/Kconfig.socs
+++ b/arch/riscv/Kconfig.socs
@@ -61,13 +61,12 @@ config SOC_STARFIVE
 	  This enables support for StarFive SoC platform hardware.
 
 config ARCH_SUNXI
-	bool "Allwinner sun20i SoCs"
+	bool "Allwinner SoCs"
 	depends on MMU
 	select ERRATA_THEAD
 	select SUN4I_TIMER
 	help
-	  This enables support for Allwinner sun20i platform hardware,
-	  including boards based on the D1 and D1s SoCs.
+	  This enables support for Allwinner SoC platform hardware.
 
 config ARCH_TENSTORRENT
 	bool "Tenstorrent SoCs"

-- 
2.55.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
