Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29833606A33D
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 01:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XLpvQYJa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=C9gPrXAw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=L0P9Fg83KC8TzU1nLMoo2dSAhyxVOjcvckjWxQ4ap9M=; b=XLpvQYJaf5iXMYvFys9NXqcyOq
	uqiDEKElhzTzNsTsik8y2yZY7FiWHuUmCotw+4yXpJjBP6+XNQkKWZOXn2Mlye1PC2r9Af3mvLLQ2
	fuAFQuaaDuAnZLBkxTfLi6LKCjnjf8Ma644y9XEPEKV/Go21uNxaACmwzhKdbV9o30ivphM5rmdUp
	wrtsSR5HlfKDOLIiBW/tsbVwjz4UAcXubrckRpeHgsu8k+5LU1FoW8QLBZjuSw1yEC/Q63lWWeCtY
	Z6l18OAKvEWOGTuaRsDX9BiByFspZ5kGFuv2nHPUIePxiltEsKKbHaim7J5sLnPs0OR/sOdc0o1pO
	YCzznasQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzV5-00000001Pji-2JM9;
	Mon, 28 Dec 2026 01:26:11 +0000
Received: from mout-p-102.mailbox.org ([80.241.56.152])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzV2-00000001Pi0-1ga7
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 01:26:09 +0000
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jyJZN6JjbzKnDJ;
	Mon, 28 Dec 2026 02:26:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798421164;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wH8HTy1OxA1Ft8Bt9mEHtZu548GNjOH2P6KVIzUTgTE=;
	b=C9gPrXAwe9Pmogns+jMZrRulaHbPCzaseCurhJcLQZmWeMQB5+iaEI/IrYOs3vDE6BZCMC
	y8mLXAEpbtWaCR2O3lBsb00Idq7rB7kPMP0nh95A7O1r8v00tgd/LPVxeYah3dmJu3FIx3
	HVkHKPB62/YfU8lrtY30oCGS69h8q/iWoyTwr16U/Hs9C027mGGp7EJ3i029FaEZm3uOOH
	GxUOTdK1wrzY9r+FqMQC+Dh9Qb5CubQeRe/T76aoJzikwPMPMkWjuD0jBngINtLSF4ANw2
	E0QU4g3nfH+DQjCUgvMEPhgJnFit1WZKTERM8l5l2mQAueTUu3TUbnG9SCexIg==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Date: Mon, 28 Dec 2026 09:24:58 +0800
Subject: [PATCH 3/7] dt-bindings: media: Add Sophgo SG2000 ISP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-sg2000-camera-v1-3-f5e7c5b5377e@mailbox.org>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
In-Reply-To: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Shuwei Wu <shuwei.wu@mailbox.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798421138; l=2886;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=eyxueBZ2BSQO55LVnAxYEKAGCN4YC+lEqQsZ0WiUH1w=;
 b=V97SuQOcVJ+8a2B5msKyMw391CblYysHipHxux8GNTs1sfE8fsjBdP/qzmX5EEBOWLJMZ4X7+
 MXYt/fmlGU7CkIkPeUGNYFAuIR81w0yZpem/rIUEOqeNzXpIHB+mmuI
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-ID: 4299f57b5e6ae87fcf3
X-MBO-RS-META: tsbs8kqx7hkqd3hd8t1hygoujr1up8ku
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_172608_595209_16AB01A5 
X-CRM114-Status: UNSURE (   9.76  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Devicetree binding for the Sophgo SG2000 ISP, which receives video
streams from the two CSI-2 MACs and writes RAW frames to memory.

Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
---
 .../bindings/media/sophgo,sg2000-isp.yaml          | 101 +++++++++++++++++++++
 1 file changed, 101 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml
new file mode 100644
index 000000000000..bdafd7707c88
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml
@@ -0,0 +1,101 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/sophgo,sg2000-isp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Sophgo SG2000 Image Signal Processing Unit
+
+maintainers:
+  - Shuwei Wu <shuwei.wu@mailbox.org>
+
+description:
+  The Sophgo SG2000 ISP is a RAW image processing and capture unit.
+
+properties:
+  compatible:
+    const: sophgo,sg2000-isp
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 4
+
+  clock-names:
+    items:
+      - const: sys
+      - const: raw
+      - const: top
+      - const: cfg
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Video input from CSI-2 MAC 0.
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Video input from CSI-2 MAC 1.
+
+    required:
+      - port@0
+      - port@1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - interrupts
+  - resets
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/sophgo,cv1800.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    isp@a000000 {
+        compatible = "sophgo,sg2000-isp";
+        reg = <0x0a000000 0x80000>;
+        clocks = <&clk CLK_SRC_VIP_SYS_0>,
+                 <&clk CLK_RAW_VIP>,
+                 <&clk CLK_ISP_TOP_VIP>,
+                 <&clk CLK_CFG_REG_VIP>;
+        clock-names = "sys", "raw", "top", "cfg";
+        interrupts = <24 IRQ_TYPE_LEVEL_HIGH>;
+        resets = <&rst 6>;
+
+        ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            port@0 {
+                reg = <0>;
+
+                endpoint {
+                    remote-endpoint = <&csi2_out0>;
+                };
+            };
+
+            port@1 {
+                reg = <1>;
+
+                endpoint {
+                    remote-endpoint = <&csi2_out1>;
+                };
+            };
+        };
+    };

-- 
2.55.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
