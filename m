Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA33606A329
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 09:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2ZarS+OC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRFrx+PH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X+KSDSWVJOH3uqLEE4O1qSRSz8TDbE/u4knb1ysyKLA=; b=2ZarS+OC5j2SFOfh8RGjuU6Of3
	GfC1yimaSZT7khWHg0fkjYp/2Y8QyBCdM2OAF8llUpBVwiD/Q28nvU+LiCQH0pyU0pQiTg+WsEY1+
	1qhZQ+c36TKwGnYxff7TpDM8c7UCapYrjqc8eflrnwMHYIKgrEMQ04MjppljIxmbOdAEzw+graqc6
	QMEurWrTQ+zbhWaLwfm3peHLylop2rZW4AAQZnxqyM4z4WQLQLemuE3+rc4LMvolO/ZaQXYZLRRT9
	oApsnuTM7zfEqz9pQ2JsToBbjZs3wnFKKc6Yridsj6xEpBHdgdE8ENs5gb1cqDMoP6Hm2QbvWEl1B
	tuQtmCFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2pq-000000071z9-3WOO;
	Mon, 14 Dec 2026 09:59:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2pp-000000071yZ-2K9r
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 09:59:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 410D844364;
	Mon, 14 Dec 2026 09:59:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797242349;
	b=RUtvSg8jJT1ZbOCFBtfn7DqnAL2xysctyapm0Z0RbCs52CBNDkKxQE9boCXU1WNAO7fG
	 VqedjSbCjpDbNr2T9Mm5Jw0GXPvoINNjsMv9qRT0S26QKfb4/dS2RoECE9js+6tfbiK1M
	 37cErO5eFf8sH/9CBL7i9j/T0/2dxqBfLtX5kmUr4oTFdZBn6iEBEV7+451jdNrr4V2Eq
	 3SjEuaI55WwcgQzk2zYq//hKxnL4x3hKoNv+KxWbKIGZX5D5JMJQ9f9k+gU3MJ7PnN4yt
	 IsbpnV9f1PjjnxoRvjcnuO8vFWAZzsEjHtJnRjfXWTpNwS7bH+cBv27TZHkH/lF5HjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797242349;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oe+rCEW1TQ/lptUoQDIjUgILwZx0kZ2OtbBBooESwb8=;
	b=BNNG/OQEHD1f2Hqm8JweBGrW4wNYI2RoRMkVEPAHvUn5p/DfPq917MqQhl8yA0bxi8Rj
	 AGtnGjN7tjnORYEsJdULIHW27QY5eRvrn/EqmTL9wFu5UVoQx67+E9ie4UurmwHSHHLG4
	 9bc+f1n4ITPA3RHSkTqYEOfLJD5R2kOmFy6d5YVk7tvPwnAwgm+qMVvMmO/yEn2NybkMf
	 58RYcJ7bzLJD61WVqtm0QE4HH85lllRuQzL/w8AIwMh8+ja+822qUieNAyUN1+K5YDsNj
	 Iwi3/v6ArTj/T1Hi5PYT3vNOgi/1yTN/fNYG6avjwxfarppbbcRNK3tC0x7kTnLCzRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5046E1F01567;
	Mon, 14 Dec 2026 09:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242349;
	bh=oe+rCEW1TQ/lptUoQDIjUgILwZx0kZ2OtbBBooESwb8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NRFrx+PHH2LZTSG+DcUNvZuHYACVgFvmwg1DMjXFDhkXEWcc0S17rI0Cjxf2ToMzZ
	 DXXvkhHFSYWtU44O8C5f9/kGYIK24gGM6f41l83jiUA6wD5OEro5mLvW9Ocaacazp3
	 ghJahRCa3pQyWJD8vmj4JELVO8JKeGGwCz3gaBnsZWkoo4mVJKcC3yVXRttV++9Hxi
	 s08ce3TI95ep2/6Jjk/4lSqZVG+yfWZVdc2Lfxo0koXIQED3FnKAVNNKDcVp5Gs7f5
	 VUKS3j3F5Izury9UTlxD3aCfnaqiSawQ5xbHnhNwpCTbuHPVAfKvv0JRot20Jp69hN
	 UDMcNS+wQbBjQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D232553AD5;
	Mon, 14 Dec 2026 09:59:06 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 17:58:59 +0800
Subject: [PATCH 2/6] dt-bindings: timer: Add T-HEAD C900 ACLINT supervisor
 timer compare registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-b4-sg2042-stimer-v1-2-1b6fd4be939c@iscas.ac.cn>
References: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
In-Reply-To: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Arnd Bergmann <arnd@arndb.de>, 
 Guo Ren <guoren@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Han Gao <gaohan@iscas.ac.cn>, 
 Peter Zijlstra <peterz@infradead.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797242344; l=2442;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=h92qdaCfFwfvUUMY0uUNxlv0DJhY2h9kY0xwBMSkjQE=;
 b=4RD58/ljyu8F/npJ3bffTvm8zofAUu8DR9tyBdAMSAwayEfq8784sabcjSKGe92GpRMHLPsdA
 TRx1ztN7vpPBBC7/iBhyBslIc1kw/3KCJxp9Vc4COV8oWhKL/FWHiZD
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
Cc: devicetree@vger.kernel.org, Yao Zi <me@ziyao.cc>, Chen Wang <unicorn_wang@outlook.com>, linux-kernel@vger.kernel.org, Inochi Amaoto <inochiama@outlook.com>, sophgo@lists.linux.dev, Han Gao <rabenda.cn@gmail.com>, linux-riscv@lists.infradead.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

Add a binding for the per-hart supervisor timer compare registers of
the T-HEAD C900 CLINT.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 .../bindings/timer/thead,c900-aclint-stimer.yaml   | 58 ++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/Documentation/devicetree/bindings/timer/thead,c900-aclint-stimer.yaml b/Documentation/devicetree/bindings/timer/thead,c900-aclint-stimer.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..42937897f15f2728082eb1af81de63aa812d2d5e
--- /dev/null
+++ b/Documentation/devicetree/bindings/timer/thead,c900-aclint-stimer.yaml
@@ -0,0 +1,58 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/timer/thead,c900-aclint-stimer.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: T-HEAD C900 ACLINT Supervisor Timer Compare Registers
+
+maintainers:
+  - Han Gao <gaohan@iscas.ac.cn>
+
+description:
+  The T-HEAD C900 CLINT has a 64-bit supervisor timer compare register for
+  each hart. When the MTIME value reaches the value of a compare register,
+  the register raises the supervisor timer interrupt of its hart. The
+  ACLINT specification does not define these registers.
+
+  The registers raise interrupts only when firmware enables them, and
+  supervisor software can access them only when firmware allows it. A node
+  describes registers that firmware has made usable in this way.
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - sophgo,sg2042-aclint-stimer
+      - const: thead,c900-aclint-stimer
+
+  reg:
+    items:
+      - description: Supervisor timer compare registers, one 64-bit
+          register for each hart
+
+  interrupts-extended:
+    description:
+      Entry N is the supervisor timer interrupt of the hart whose compare
+      register is at offset N * 8.
+    minItems: 1
+    maxItems: 4095
+
+additionalProperties: false
+
+required:
+  - compatible
+  - reg
+  - interrupts-extended
+
+examples:
+  - |
+    timer@ac00d000 {
+      compatible = "sophgo,sg2042-aclint-stimer", "thead,c900-aclint-stimer";
+      reg = <0xac00d000 0x00001000>;
+      interrupts-extended = <&cpu1intc 5>,
+                            <&cpu2intc 5>,
+                            <&cpu3intc 5>,
+                            <&cpu4intc 5>;
+    };
+...

-- 
2.47.3



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
