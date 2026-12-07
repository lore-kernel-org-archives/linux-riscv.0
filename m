Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94AC5606A326
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 16:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YjXCMbQ8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhcoULxe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AF3v1Tjl2NiQbdTE3nKP3CH+NH33yADL+ipIAgas8Sw=; b=YjXCMbQ8RmoCoIKWXLmMmWlsNr
	pkEyACEHbkQU9g7ynOIPgulgDVnq+fcAGPvWGlYr34gK3qQ9ETS4SmzliYDVWwArGc8hJdM/SdwAB
	LAo3Mqklz71i6k727uAg/LflHhxHYPkteXj0HwdgyDmFLT4EVGM9PBpsbVDDXkUxmTfvvRbEf1fD6
	CR/XYlPyCOquLtUa62mowvGadV9xnIhHKhjxdeFa5kAQjTWWmEjBvb3C3s7UMGoUjT8F7Y4V1vbxk
	GVlq85YsqTOU4/L79khMjoDkaXcclXS1nLMAw6wDCbgH5iuliUPZZKSO9JgaehYGHTkTqRiDwbhuA
	bm6Su0UA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabIs-00000006Mgy-3kIn;
	Mon, 07 Dec 2026 16:11:02 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabId-00000006MJV-1nGN;
	Mon, 07 Dec 2026 16:10:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CFC67622B0;
	Mon,  7 Dec 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659846;
	b=ygqGP1XyyF8LARskvv+oUfEnS42235TZInTCJsbAvsyGd4Q34ojTiT+Gqxt5Ubk7N4q+
	 Z6N4zZ6efEIXMneRhhscxPtExNqcBTdM+m6uJXdqtIUeBJl7Z8oI5f5NDiKYWibjzIYyh
	 BGvsz6Wip248nNsHgSgoE6SKrsuW2XLPM6XjHoj2pTUAQOqk2QvezXK4WDKesE7z/E1Sr
	 9J9vrPXFIjUZQeiNvigrGjh+sCpwSzrrjzSuc3Uaw/iDobzUvm4V2WeSNdWQqaisPG0O3
	 u8wQdSIFyKOD+CNiMzJsidwklWa3M4fJ2H8nigLA3wv2Kpd1JruzIMnZpvI6bo3ytXA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659846;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2z2Z/ebqSPVSY1R6zl20x9x4oyg3ePpLTgmqFgGzFqw=;
	b=J5k6bFFKqdPi4lO0gJSVkoGdLgZR+rzBWlX7d8hxoueVfnA1rF/GpPzbuK9C8/mqG9jf
	 FtlpDuvjj8cx8pnePDn3nQd3Mcpx/lh0isDjfMg44Cfky0PwMBdT/psdcoc7q6y3sSqo2
	 587SA0hboArw/xwzUEAXOV54mIZF8kOrc4FiulB3N56ERRgZ48YR4Rb24ujqOfvJATX6O
	 Ifgijpsxc7h7jLdWV2bAL3yHJpkUbgdVHZwTFC3TTlWIVrK9lZ9m0GHIQwIZxH9h4/MbY
	 hPduRyokTYC130lBehAwNJ/TZzu/+IlD/4Am/GVNRQ5pj+l6H1GY/QGVp1A5WUCpPZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6ED561F01813;
	Mon,  7 Dec 2026 16:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659846;
	bh=2z2Z/ebqSPVSY1R6zl20x9x4oyg3ePpLTgmqFgGzFqw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hhcoULxeH0YVP0jXzW37c6u94ElMPrVW+c0S0DcxRb7rkwHVrX38g7VrrNGJAhWma
	 AIqUWbBPZ4LH/tlfsDcScrpFDiT2arl54NoKIREB4T7mhKALJZzoMUMPQM+nk1w+tZ
	 XKHcDWINNBCUTfp09CW3Q6D3BINcstrl0L5iIxR4d4+dHts7fvlaLWKBY0dbO73CB9
	 z9KNVQCVju6KxXz3ETUe6Py0P7pReZM3wAXD+92lVJTME0gnguMhMQqzWsAnwmuFc3
	 ahux5Oy7Vidrpki9kPi+b6eOa7Yd8kkisBCrtODLoNaHJjm1FLiTS1xu6Ehw3iqHCE
	 vV1SRDCYKJQ/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DC61250E19;
	Mon,  7 Dec 2026 16:10:35 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 08 Dec 2026 00:09:50 +0800
Subject: [PATCH v2 11/17] dt-bindings: rtc: sun6i: add the Allwinner V861
 RTC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-v861-v2-11-5f227d05c20a@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659831; l=1019;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=YXpjV4eAXEmXDFBnVOfrE9nGUVoiqCJZOLuDHl1CjYY=;
 b=wnN9z4tg8Xz+KEgyfIgB5H3yi4gekL3kSaUAB7VflBtNamIbRF3r++ApPg3ZjGJB35YGmsO7h
 bB89NGvSeUzA/w82OCwhK5e1SvqqLkZsdHPoglvpLrIA4sjJE/SYJR1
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
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Palmer Dabbelt <palmer@sifive.com>, linux-kernel@vger.kernel.org, Conor Dooley <conor@kernel.org>, linux-sunxi@lists.linux.dev, linux-csky@vger.kernel.org, Paul Walmsley <paul.walmsley@sifive.com>, linux-riscv@lists.infradead.org, Han Gao <rabenda.cn@gmail.com>, linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org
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

Add the allwinner,sun252i-v861-rtc compatible with
allwinner,sun50i-r329-rtc as the fallback. The V861 RTC is compatible
with the R329 one.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 Documentation/devicetree/bindings/rtc/allwinner,sun6i-a31-rtc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/rtc/allwinner,sun6i-a31-rtc.yaml b/Documentation/devicetree/bindings/rtc/allwinner,sun6i-a31-rtc.yaml
index ebe35f893f8c..9d05b61acedd 100644
--- a/Documentation/devicetree/bindings/rtc/allwinner,sun6i-a31-rtc.yaml
+++ b/Documentation/devicetree/bindings/rtc/allwinner,sun6i-a31-rtc.yaml
@@ -33,6 +33,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun20i-d1-rtc
+              - allwinner,sun252i-v861-rtc
               - allwinner,sun55i-a523-rtc
               - allwinner,sun60i-a733-rtc
           - const: allwinner,sun50i-r329-rtc

-- 
2.55.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
