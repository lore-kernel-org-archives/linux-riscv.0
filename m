Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3035F606A6A1
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 16:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ktLJE5Dr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/mTploO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GfdZavc5uVxB61T7nBi0XHojYH9HleloiZEyT5cTCgY=; b=ktLJE5DrTr/GkVUvNIrVr4JrVS
	r9vunua7TpTg1MYAgE2Dd74KB7YiX5oaizffgb5ifz+PFGtpUx3sAh/X1GvHLwUH0kf6sd48eRC/g
	P+H38zLPY9jrTDzAoIMKbcUfemCxQmMthuLIROTDa9Snel/Eii+duSBlfxz9fbEMA/z8sLtWcTHlG
	Lb3ksLQRzkADWfF6XKr+OwNJWE0oRfRTqFPjADF74lcM10ROgxtIiiLhXB46B+CaL9hjhDsZuSL7P
	AodVb22h1lZLAlevEFMP0U85rNRVbcG25ni/h3AY03ryy5t3hhQsEeS0qYLfOMhICwgJlH+wL9fNm
	hpOdIPsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabIi-00000006MQ4-1LOZ;
	Mon, 07 Dec 2026 16:10:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabIY-00000006MDi-04sl;
	Mon, 07 Dec 2026 16:10:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B39FB403E9;
	Mon,  7 Dec 2026 16:10:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659841;
	b=3QqgpHfXbmO1GuYeuDiJZlzt+otFoS5I1+f1renxMr5j74TQR1vXCQ/MoxlHDUrpUeCG
	 EEVcQPM4CkJQ9XKVM5jS7+cDNwQqmCpP5LMauKNg05hsHikw4xHimlgqecsY9JSUt0DvE
	 F2etDVpaT6pEofGtP+ProzvsIII64Rm1yTqiGOMy5yWagreKPejfT7uhGGWvPOahLkbbT
	 +nzo+qkJXuwjSbQYexS/ADS4jurS3Yf0grXOeCCjaJJ0Hp2Uia4FcsQQC/YAUv6/MwtaM
	 HTyEOtql0++mcGzG1oS+AKfQ9FrdY/xbmbgCS7uEU//u3dFlkMSmhem86OJWps8jOgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659841;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cXC/S9xf6zahLxf8hrJIuBSYXecx7HaOWRxjDTYBEnM=;
	b=fHpHrFSrtvq5lr+JgMyjHWcNoF6L5MZDXGckthtF1iPh4a+n4KZh6WsHou2njHuCqq/b
	 I1ZHRGQxRRAEgQEMRVSjKuwGFg0bfrXc8lOY357TJJvEwKNZuN/SU2nZp/92utlo73ZDQ
	 lz5w0auM8bmaWuzs1L/TJUeOEzwrg6yIXBwnb6txZua0R/vpVhhup/BfujDx2B2Zg/bM+
	 9jMFO3bI7QGAnM+7PE3qHaY5ZBD1dgO0l+snNJJU9Loxl2ke3dXHayR6y42ULBUuDf3XV
	 h++FGp5YS8Nu+vRyK4QlZV2iR1nGaKioj4Ym9/991Cxm2u1owFWGCASYtXFhQkpKUIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 35D4D1F00A1E;
	Mon,  7 Dec 2026 16:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659841;
	bh=cXC/S9xf6zahLxf8hrJIuBSYXecx7HaOWRxjDTYBEnM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=e/mTploOCFvx/PjHRw9VhGjHzwRpH2giMxTIER/Y+INtKTZjC2I3Xe64SaDpf16PM
	 BXBtdfcGeYOPqQMu+yVKZJ9bSc8XuB3BC4dRDDlR1EAREEeZqQ04IURnXseC1Ndb1p
	 Is61tgHbqOca3/uVlILfB75nDvF1LClKdAB/kVfbB8h26UHta7vXSyDgivDRNYbeO0
	 CLPPggwBWrZbC3p3BLCxiw33IpEZ5ER+YkRwhunEDfEL/04xnEs3Yct62F0s+W6Ix7
	 DlnxoimPY0D9KNkAdJLbpLg2E/8hsdy4b3OozZ+u3vzioScGFEO6IaS6uEAABKi6Nn
	 bigC/OdF4QhiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F21E350E05;
	Mon,  7 Dec 2026 16:10:34 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 08 Dec 2026 00:09:45 +0800
Subject: [PATCH v2 06/17] dt-bindings: timer: add the Allwinner V861 ACLINT
 MTIMER
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-v861-v2-6-5f227d05c20a@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659831; l=970;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=W87LM0tPoSHbrpBbow6PBuhPCLyfdD8dEHf2JgCZaV8=;
 b=zp8GAn7HmfhhN3Dehc3Wc0OW+qevQ3RaTzKGfx+K4B9o5iKz8x9Q+HhytpCXa+l+Sy9QDSsqq
 +5uFH5jw8FiClW1JfWk/mQZp9O25HXnmDNIpLatiTCJLCwEDSPVgt1Z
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

Add the allwinner,sun252i-v861-aclint-mtimer compatible with
thead,c900-aclint-mtimer as the fallback. OpenSBI matches the fallback.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml b/Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml
index 082378b04d72..be73581a7589 100644
--- a/Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml
+++ b/Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml
@@ -15,6 +15,7 @@ properties:
       - const: spacemit,k3-aclint-mtimer
       - items:
           - enum:
+              - allwinner,sun252i-v861-aclint-mtimer
               - sophgo,sg2042-aclint-mtimer
               - sophgo,sg2044-aclint-mtimer
           - const: thead,c900-aclint-mtimer

-- 
2.55.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
