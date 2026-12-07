Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78181606A697
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 16:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MBNmH4y/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyPhljSP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4HpjRhML6bZ0TN81v8goU7sMeCOi64LJI6nBZrqTkoE=; b=MBNmH4y/zmisrppKUarH5hD53W
	TNZmF9vAYSHKjTf2PrF4ZxKrCL9nsmwi1AIJPjbUDnxuvdgj+y6KQQ+MdqapieyFUWKel6dsofpCV
	eBWKd+B99Id9zQ+YYwskh5RfR1UA2zP2EZgdLWP39ff8i+cDzffb+AvYv9AN4WUiwwAd2eorAqUFD
	5RVVPaMR6CYrXBXnC0CXNnBRD8ljjYVwZxHOLUdcVsv7xHqkF7UJ+9T7607+7gYQxr9j4U/wGJ6pE
	Gy70HmudimWzsetb0ulz+Xo55JBkcGhuMF1Fhc+yZAzdsLCCV1XC27keCq/udBmVUn+YP300uq1Zy
	zqXzQC/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabIh-00000006MOP-2Z9Q;
	Mon, 07 Dec 2026 16:10:51 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabIW-00000006MCd-0jIS;
	Mon, 07 Dec 2026 16:10:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 99615621A5;
	Mon,  7 Dec 2026 16:10:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659839;
	b=07e0NhOs3/AOCJxm8kDhh/YT2VTHNEltIEiC4+exvLrQfEBgsM35C0HJWPtD24yKfgHr
	 a+HQtKYj1t9hQSSQ9hRMbdThCx6228p1o28JL5dkYOCzZPRmhE1SN7pK6xvOnV4z5/ubS
	 A6wULRIF2FgIiwpNk6U+WxQ41xEuR/Fcbr6RTbHZJEizGuavk9gzegbvmgp3XfnRLUCYi
	 d2++E3OF9sCdjbeem7HlaPLISfc9Vxf7He2yhHAuFnndTIaIjnzv8OpD1qdYaDAg0Bgfe
	 mdO800DS5o784Gw1yFm5EIGYXCEhl0CeKNgQfZZFIs0iOtYSJvXP5yzMQ1yPNGpyXrw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659839;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zVHh3X6vVkg8dWHK7Uf6p+FI9EY2hozoc6FTTbebrjo=;
	b=fcbQ7PoWis3MNIUsLtAgMlLsy4uhwssoQuDFKSiO1riWtA3ZsfP7oH8QvO0ZmzjBOfNs
	 SpZTo9uWasHI+j/P7IjDjPgDozAeLm+PVSkktJRpPJI4qv9LlbN+WelsMjHVNx5zmcBd/
	 EYlxvnWhuU1UARfno7MzqplFYW7+pakEA3+AcNuoa14wnO/0wDAwbIgYhDjX+QPNBlSHB
	 cvidAyLxjj29pQAuDh9DfzZKs2m+IQzh/Flm1Dp2MWoiOUg7zSVU2xs9MAhNwezD6T/Ow
	 Yzv8bL9P46DLx2IGKl4YZ4M+fBd1s4yxJXUUPZvTD9nsiA/whW5z27Jg3s8tdBMTfvw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 19BBA1F00A1C;
	Mon,  7 Dec 2026 16:10:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659839;
	bh=zVHh3X6vVkg8dWHK7Uf6p+FI9EY2hozoc6FTTbebrjo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FyPhljSPoHMNJT8J2AOvAjMSLtCzTdtXHYS3IKEfQieHs2YsVuxXrxAIfZxIi/nV/
	 62mviMSVC9Oit8DPQPJihtMsApGN13phTyr+PJhSM8MttVsCuDxAp3okKvr/Ty80yb
	 PzTGHQaCeml7L9H0mqlG5ha2p5VGwYzRHmM9qUgvZTT0z4FJlkczdJJTmHPphcm6+P
	 3HwDYz9oWOG9hCkbEHT51LJDLmlM9CLMYxaJnbI6C/7TrbNSuMvgyKV0944nERZP7r
	 Q1a2g96ZXPur7MZ1DSe+z/1Uze+iZt+6+5K+w/G3zoxkSk2WnxD1UrAljQfv05Inoo
	 lKBIQjkKHfgSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9BB6750DFD;
	Mon,  7 Dec 2026 16:10:34 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 08 Dec 2026 00:09:43 +0800
Subject: [PATCH v2 04/17] dt-bindings: interrupt-controller: add the
 Allwinner V861 ACLINT MSWI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-v861-v2-4-5f227d05c20a@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659831; l=1098;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=4Sb1GhCE/u8H/+f0Pd253Gu/WloBXTGRW/4lWwphtVE=;
 b=sfFXAVwPoCa3QyDm1rFJRJLnbYDw5T7zRxEnCI855MlY+BFCTtnFWCrU9DzVuwUKnJggtJ8kG
 2HZxBuD5XWuAV1dpkF8TMyuNxJ52058B4zwVp/4HET6q7KYdP/xoPRH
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

The V861 has the XuanTie C900 CLINT. Describe it as ACLINT devices, as
on the SG2044. Add the allwinner,sun252i-v861-aclint-mswi compatible with
thead,c900-aclint-mswi as the fallback. OpenSBI matches the fallback.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 .../devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml
index d17f5613612c..fc7fbeebd9c9 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml
@@ -15,6 +15,7 @@ properties:
       - const: spacemit,k3-aclint-mswi
       - items:
           - enum:
+              - allwinner,sun252i-v861-aclint-mswi
               - sophgo,sg2042-aclint-mswi
               - sophgo,sg2044-aclint-mswi
           - const: thead,c900-aclint-mswi

-- 
2.55.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
