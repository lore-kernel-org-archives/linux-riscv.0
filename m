Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A50606A68B
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 16:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zGw4JNOJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiyqTGmd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IyAqSrLP1H8Zlq+KBrx+uqqHZ1B+viWy8hyOr8CS5mE=; b=zGw4JNOJ/kbYX3KMPx93w5g8id
	qltqLMtL7PRxOe9dee9j/ih965f0L/YDq5oV36UYGkwmlbhTPPUtNVs6ifvyU2wFOZwQjHG9Qtpwo
	0asyYXSD6Dlqx5gC34xv46i+WWMTxWhbgF8jLK4E9qwLmc7/pmWG0T1BFOmPNMvm1zPGSmca8I6Yj
	juuHt5HFh7diYPgP5b4H40dbRE5yinh/BRbox4nekC0N2rdJLERpOyqbPR6CIv1fctOeBxm9VnBiL
	07HiUvob9RtDuwCOVOJdEmKtm8SvG3NP6WStjESHvVntU6bB5QZXIhnTkh/S9DAK/eE/YTxITl77X
	O7t47wYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabIa-00000006MGY-0xKt;
	Mon, 07 Dec 2026 16:10:44 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabIU-00000006MB8-1Bb9;
	Mon, 07 Dec 2026 16:10:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7CBF86228A;
	Mon,  7 Dec 2026 16:10:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659837;
	b=mi3wr3qb/d3sjzXdfdT8wcqoa+10DBNmmt9x62bxppDpkHEwlacDRM8qixvizrQqzKXk
	 mTVOlG0p++YO3U85nlrpkk4wF7uuK+bney11WGpL6mcq8sDbxc2fI8GfbBRqAXZDAY71O
	 Bx7BGprzdY3AeznWn9R+3FIF9i4Q77zlqndCRm1ySNIA0x7KEl+EJ4NHzK6RZG6+JGS3x
	 HhqGaJFYjqkYlZLuDl66AI9s6jARR/NCSj1PuXkeiBO/F52Hl7LS0nSx3OoUaVLcq4tIj
	 oDGtWC54TVHQqvapQN1ylS8uuGyaa72Iz2iBZSGTd8D4pC9DzPj/d3H/F+VMkkwxaUg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659837;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=geZRq/pMCmDnLHpZQlTN9daFMMsFV9SN6ykeMeTzHmk=;
	b=KYBrWjdSNYogjfRdtPZ0HsGq5xdyGgNxVpK3/3ovgT6TSBsM4q1Kf8+RCHpdhuQoogHp
	 ft8eQZH4FIf+W7q/hmE4WuVEbOMC5SlGIj7M/D7xxxYbPgaXjBujiSX1Wi+QJkwfb/WAe
	 ewtdYTY65fanj+iV//D5v3Bf6/pmv239StidQy1av/Vlvv02FBVdQBzJpXrTa2FJsJ9Nj
	 z9jd3ioNb6YodhcRw5pxfh/SCEcdU2EORjU8ei6BvwQr98LiGhZKbcZij+zssj1XfqQ0L
	 cM8EXb4okNOjqTtji8I8fGGmsUrJmYHsK2Ax+mqb9LetrpDyuYVlKzveuu752rSdPpg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E1F081F00936;
	Mon,  7 Dec 2026 16:10:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659837;
	bh=geZRq/pMCmDnLHpZQlTN9daFMMsFV9SN6ykeMeTzHmk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hiyqTGmdoOWc0Z266ZyIfSkGu4RYxf5f/V8VJMJhHASAIC+Zcms15F5Z+wwrO86Jg
	 MIU2hmRXyRf0LAfv7G8cfXGmZFhww8ukqKAjKIjrVfMcYfdpgs60HCaM90mPF8szJw
	 1TphBwz3sdY4Vsx/o8BU+czlQz5v779g2qIQ2D1R5nmPTOY9Mox+nL10C9mODSLwz3
	 dKX7lkGE/+3XTy/KcMousP+3IeSSbDmxQkKLTP7iLY5evkKk4kfwD0L/3aTpFgMBwp
	 C/mgf4hA04Fr9jG3Tc4VEBj9ngptv4oitM3yO+yP+r/g4kDhK/sCXjj5eH6M26cYPW
	 zcfxkiZEEh9UA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 711D350DF9;
	Mon,  7 Dec 2026 16:10:34 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 08 Dec 2026 00:09:42 +0800
Subject: [PATCH v2 03/17] dt-bindings: interrupt-controller: add the
 Allwinner V861 PLIC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-v861-v2-3-5f227d05c20a@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659831; l=1105;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=knpYuBDRaXafVNrs09VECi+6SXG76j5pgfEJ9qWledY=;
 b=FQ3cGFx73cCvtXfGjqLNNYWopqSDLxVpRtpsmvuqC3vYCrfLoo8sa2+V5t9i7sL1jFDUjpR5x
 L/aBR1uGFEPBkOiIx2c4ZpLsZTvAfOzRS0WOq4JytlfVhrSYbVN1bj1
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

Add the allwinner,sun252i-v861-plic compatible. Like the D1, the V861
uses the XuanTie C900 PLIC. Use thead,c900-plic as the fallback. OpenSBI
and Linux match it.

Reviewed-by: GUO Ren (XuanTie) <guoren@kernel.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 .../devicetree/bindings/interrupt-controller/sifive,plic-1.0.0.yaml      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/sifive,plic-1.0.0.yaml b/Documentation/devicetree/bindings/interrupt-controller/sifive,plic-1.0.0.yaml
index cde4bb691897..6178fea9bbdc 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/sifive,plic-1.0.0.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/sifive,plic-1.0.0.yaml
@@ -72,6 +72,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun20i-d1-plic
+              - allwinner,sun252i-v861-plic
               - canaan,k230-plic
               - sophgo,cv1800b-plic
               - sophgo,cv1812h-plic

-- 
2.55.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
