Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AAB606A33E
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 12:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dh91ykjk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpE1BYCq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=S4I2FOaGC3qYPySyihUUDsvYXtz2ROYTK7k+wP1mZIU=; b=Dh91ykjkRr760W6I3Q5iMLAXHC
	lFYnfOWieUKGIc4rS61MejBAgZKyAGebwutZsPzAWW5H26bsufuU19EG8Gcid3hVJ22aFepYCs65P
	r9S30d0HM54Y/IET0E6/rpGfLxGFrsvOFLpETBtZa3c+u/yMIvM7z0vUDbvi+OU0cwGwfvAFtNFqZ
	GFLYxfWLWc0Tn/g7Gk1W6pY4dpxyGQvepy23mUJvCE1/xfGIck1Ksu5gZQ4Nv6MFKH4FgpCNCdwGj
	GGl1Ytgwarv/9ZBgZDA2P0bekbcjaiSJNJ4zhRHSk3fpz9XeZlCEmZKEij6DKNr4nCZoBBk2hF6MN
	/sfm0Fxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoRX-0000000Dl6S-3oTj;
	Wed, 16 Dec 2026 12:49:16 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoRW-0000000Dl63-40hj
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 12:49:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9DD3941A80;
	Wed, 16 Dec 2026 12:49:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797425354;
	b=vpnVU8F9ERXgiJQwtXv8O7TCavACRDBNii2clKmTWdQuqyIQYbEST1N2/vV0tRAhhXnA
	 97BUr4Xgj+cPnCh1aMcJDQn9MS+Dt0p5SSJppYdtoBHZ2JfDMzVMLVHvZW/nEAA7dKCF0
	 CyAfxqP6mPGW7ca6PNYWrwxmpm8EtVX0iHc67NV8wZ1MDjIm9PjoS3KVQEhfq7bFAnV0M
	 UPDwJQhPNCvAX8dh0KoLPbHwVeGaepkiPxVZqrBOcJrUY2DW6V6Fxo4fl+tN5ZuYYuUnm
	 nmpmVkLcNd/VOwBISm2RCz0JwfBZGZuNvvGvjjjMu0qX5ACgrwTy7Bk4JRi2k3QC7Zw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425354;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+f57lmT3x/6YveK84Z5p/T+qBYyKKdweFOWMkSG8Gtc=;
	b=vGlTGy+JpLJURluRVJpY8r3X/0RYznaVrrVukPUZg8SVk8xlU2s5XD5BbcWor/HWpVWl
	 12+nefhAbLgBBfWYswuwYkAdlfnwIia0Hj8YMqHTdtjlRDS5OPlrE4YuBTn3H/XsY1lEY
	 NYYRIkCoXPfFjM8KPxdUjcnfDX8SLxqWUmPeB7rFifnPpAYoMcDMJ+LRWDqjcBCIyHLxw
	 oECxQm4FSSP7Z42NZwPHfPGGsBik76hEcx+z8y2LAJHLfzye9Iy55mXgfqkJXxMTMq++9
	 Qdedimwcb1TGZ01eXbF4WOYM0XJV7C67XEuMgBUaQXpGUJ2N2p/u6fDeHA75IztT2bg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E0D6B1F01565;
	Wed, 16 Dec 2026 12:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425354;
	bh=+f57lmT3x/6YveK84Z5p/T+qBYyKKdweFOWMkSG8Gtc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZpE1BYCqwkykPBo+HnOshOLdoouZ3pj+reeXWclG7cLHufDiB60n6g1FkX3ivANrK
	 GrVIu5Ajh4hVRH10jAe9DA1Cb0vCkmlQEnZZlGzwsS/XVEwFuAFRKi4eqEulEebnCn
	 JXOf4RVEcm7/E2Fmg0cfDQJqhCOpzTEYEX7A21BHi8MfHQrqDObWbf+Ex6KtvVEJyD
	 JGOWzpv0SqiJBhWBqHE9Gh8hXGJPy6vU37PUYNG2zr/n69c9peR0H0am1MwYeJVe0P
	 DOQ/eMJ+5GA9GeZCBkS7QAbzHBB459kosiPjYNQHAMEXu0u+/JMlodPzdeb94/uE3o
	 CQgxKeuWUe39w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 69094546AD;
	Wed, 16 Dec 2026 12:49:13 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Wed, 16 Dec 2026 20:45:35 +0800
Subject: [PATCH 02/12] dt-bindings: timer: snps,dw-apb-timer: Add the
 Sophgo SG2042 timer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-sg2042-pisces-v1-2-f0466c2bda53@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797425350; l=1622;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=LpOeI5PYsQndUAYHYOtm0HfrBCWG6lfE4O6EAdLUAyg=;
 b=AnIrP66CL1xCYVWx/gNi9GGmcIisLHHEO11W26+zo0MXDPgXlQUi65772EcJWEtFm4+KNg6x9
 v6bIZosg9b8CB7XPWtHPtLyJqoabM3XBnWEx2r+lDUjMs4RL5XRgeDR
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

Add a compatible for the SG2042 DesignWare APB timer that the harts of
both sockets of a dual-socket system read at the same address. It runs
as a free-running counter and needs both of its clocks.

The generic DW APB timer driver would claim a node with the
snps,dw-apb-timer fallback as a clock event device, so the compatible
has no fallback.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 .../devicetree/bindings/timer/snps,dw-apb-timer.yaml | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/timer/snps,dw-apb-timer.yaml b/Documentation/devicetree/bindings/timer/snps,dw-apb-timer.yaml
index d33c9205a9093c1da564d4d508f9ea7261486c52..baea8d63f8e0925217cabfbff8786734b7d6a479 100644
--- a/Documentation/devicetree/bindings/timer/snps,dw-apb-timer.yaml
+++ b/Documentation/devicetree/bindings/timer/snps,dw-apb-timer.yaml
@@ -12,7 +12,9 @@ maintainers:
 properties:
   compatible:
     oneOf:
-      - const: snps,dw-apb-timer
+      - enum:
+          - snps,dw-apb-timer
+          - sophgo,sg2042-timer
       - enum:
           - snps,dw-apb-timer-sp
           - snps,dw-apb-timer-osc
@@ -48,6 +50,22 @@ required:
   - reg
   - interrupts
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: sophgo,sg2042-timer
+    then:
+      properties:
+        clocks:
+          minItems: 2
+        clock-names:
+          minItems: 2
+      required:
+        - clocks
+        - clock-names
+
 oneOf:
   - required:
       - clocks

-- 
2.47.3



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
