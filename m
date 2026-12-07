Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB207606A322
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 16:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EGeFP8G7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eITqDnLk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OSIWSgA6ZSS2AHrAUtoe0ImPzkBNNO/yySr/kSNuW6U=; b=EGeFP8G7RrfTUB3Hv0rFM24Oj6
	bcs3HfTQJyb4FwOIauCyu7kIAHR2UMw0HaEJdiUqfCQ8TEYq1lhyVVCnCLh1Ae8meZKx0m10PXt7k
	d1WKRbjCKLHkvi9IE9o4boidmB2/3PudquKb15sH+RB9ZCzSWBXoEEeG6FwR8FxTqmV/RTClT2fWx
	gdQVwFlTpJYpjJS7sULGCnIhLfzUAJReTA22Lee51hRWMBaagwp3x/wCE/pNhr5JkP+Z4a6+CqImm
	L16JQn11828ntbaEtToSCwotDw5Ce0TGye/1O00W02Un0Cv84KlY5OSFYLuCsYmj8eCeCDHb82Gj3
	RUw82VxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabIy-00000006Mwv-49RB;
	Mon, 07 Dec 2026 16:11:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabIf-00000006MLh-3oAk;
	Mon, 07 Dec 2026 16:10:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A3C564555E;
	Mon,  7 Dec 2026 16:10:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659849;
	b=wl4BaaZOyJLDTrGqcJH+j0FxhTdRYImdrq0R/fMNxRGjLU9cFqVjB2gou52nqC1tZWP5
	 8+MiZIpG4LCcgM2n0ohbhhyJLKJM50b37RglrZyjdgTcxJA4tERu9fJxJwmpRVsxlEhs6
	 OAmKPgxDK12hnaf/3quBz4Zemx0R4hw+7f1CpkpCRxZh4c4Pw48BeNdf/AAs8Kz/3F+gN
	 iovpfr9uD9JxnA8CqprC+X7c4pzyFCZBXDYh6+FSd8UqV2FtRpStZd6dA9Cy3kIUzet6q
	 EHpsD2s3rCMohHXOLiDKaoqEIl6K9Uh47ebTeiMfXBl+CiiNyNuhUuvmfEAeB/3oniQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659849;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IDJeJk9jM+3YGC/ihoyQ1PxnpCsXxWlP0/htSt76a7o=;
	b=JxeIQkF5xj8xjFES0RL9pOoet63QSUdg9P/DvheTQEBHKBULwRUtJIif8u5k/Rf/4kd+
	 K8rjFBdYQbFUYvHq8E7u07vZtZmv0ZnoGQailQ3ZZvaCpdbQ+aart97F7QPSe5rt7Jd49
	 hutlzs7V6MbXeaxnUdp4v/+oJhFQ+Drn0NsCZ7p8p3P6ZWclssy4+a4kbenTmBnKsp9Bf
	 Xl2soV5gf2rQJfoc0wndmv+NCJdG1L1OJjqLigfQAop0C/kFrqOj8iMia5TiJ5T1IyKDU
	 pW3pKWZG8QxlTBDK1IBUc0bLo08Jnv9M6wpvRIBI/VGDR6oz2JIUAQzjj/59rvbWlTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 287D01F00A10;
	Mon,  7 Dec 2026 16:10:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659849;
	bh=IDJeJk9jM+3YGC/ihoyQ1PxnpCsXxWlP0/htSt76a7o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eITqDnLk3BA7M5Y8FCwSv0SXwqBCG5aeCtFXooD08zeWFsVJns9DJ5Pug/mn7t/yH
	 IyL33KF9R+Q4qDyimnU/pp2amzqCtAq098aVtVSHkg6gUjwxEGFSwye68/z/rNFrDj
	 RL1sCm0jrqExvG4HzlToEkresw7KCNNZkW78o0y+bezgjmt8IwRENSe9IgiqfPqLr5
	 bo8hNP6qPaeJe3hCE1lVZpY0xQrv3ItZtSd2pUfvUi5uV/l/sllaF3CpIDxzoaWsYB
	 65uldmZhw2p95cZd+16VsyM/ZsNFjHgeQ1sMuoeItOfCm3SmS5IM1Z7WMEGptmsEyu
	 LVNtoV2J694gg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9907150E29;
	Mon,  7 Dec 2026 16:10:36 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 08 Dec 2026 00:09:54 +0800
Subject: [PATCH v2 15/17] dt-bindings: riscv: sunxi: add the YuzukiHD
 Avaota F2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-v861-v2-15-5f227d05c20a@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659831; l=884;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=indD9xQLP+kyseIggWOa29aPQgsaN2A3O4NP9Ky2ATg=;
 b=S9oGC09R3F3BD6LsKZ0pnML2j2/xcNhkM2gGt1XpzRmSCHhScaNmesUUTd5k0K/CpyDaMgpAd
 0UnHVPLgk0cC9ifntqpxIHq/IvfXGrElbNKG946F7brSEvXvZHkgjov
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

Document the YuzukiHD Avaota F2 board, which is based on the Allwinner
V861 SoC.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 Documentation/devicetree/bindings/riscv/sunxi.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/riscv/sunxi.yaml b/Documentation/devicetree/bindings/riscv/sunxi.yaml
index b36e313e13a6..9e993a5752e4 100644
--- a/Documentation/devicetree/bindings/riscv/sunxi.yaml
+++ b/Documentation/devicetree/bindings/riscv/sunxi.yaml
@@ -69,6 +69,11 @@ properties:
           - const: widora,mangopi-mq-r-f133
           - const: allwinner,sun20i-d1s
 
+      - description: YuzukiHD Avaota F2
+        items:
+          - const: yuzukihd,avaota-f2
+          - const: allwinner,sun252i-v861
+
 additionalProperties: true
 
 ...

-- 
2.55.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
