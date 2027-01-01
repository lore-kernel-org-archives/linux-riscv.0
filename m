Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F04606A688
	for <linux-riscv@archiver.kernel.org>; Fri,  1 Jan 2027 10:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ilueWa0T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ag5zKNFQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ysvIa8Mpn1iFWKy/phZnqeiNqV5e48ZvRc8IH+FWZ+8=; b=ilueWa0Tq4EKJLZlw1m4i8Um9L
	Vebh+0GqlEIZ/oD151gIBNu5CGLUW2s+xR1OVq0w6r3YS0Qdu7xK3zz+JVkq+AcQ6RNOZgom0KZX7
	r4QW2GgPNuRJ11+kawU5OL4R3mAJ1XMiaTuu/2bLP3RmqgXMzl7NB8asvjgoC/JoHxxK6HBwmvOYs
	ddJxzccTuN4mbY5NZaA2HzP58LBCv7DTAbdNUmUcKniyysgqLF1ocVLfTjXDkN9ZXbEElVlFkrV45
	iQx++Bmd20ADnRhEwBGV8yUNm1/OSb4RgwLiHnfPwjhsdtktWiEC8J8MaTO/GyvPKB7+kWEju1ICN
	wnF6VaLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjZej-000000014mX-2vEt;
	Fri, 01 Jan 2027 10:14:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjZeh-000000014m5-41GV
	for linux-riscv@lists.infradead.org;
	Fri, 01 Jan 2027 10:14:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5DD36440C7;
	Fri,  1 Jan 2027 10:14:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798798479;
	b=tsz7MEZY/1vLR/y1CtTLDdOaHJpYmAzteUEGDtvHXY2EDijgxDfCF7HUeIcc8FwWBELW
	 z/q/pchl7Eh2XiUq3GGOMNsmcRbYl/UF/LaPU8tdgi04mYXlKSzDMRATmO54Swlef6l7Z
	 20inrt64LsavVwRBmbHSO3ZyKwswpAjlb3O5kFjFO0XnsycOpmB7eOQBTukTZmkZ9gS4j
	 h4G93Nv/Tj2qKk+kGlpfYYxh9nx9ur5dEvk1p+PyztmGt9VwZDopABB9Iz7X95K1/Az3h
	 f6CSvyyE+r2aFREIVOBaPolOrNLcHVORY25GXO+2dHQAxREeDOHxO0BTiZSGWa4Fd8w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798798479;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N0a4h6NMjFoBXeZ+W9YK1uhjeD6w3pf+BTt7zbLxmjo=;
	b=etpgq4ZEepEohcR3Lyk5MswAhF5CcwQtByPOAO8zhPP6EsmcwaK+tqZ6JnuRfl0KNpcD
	 nfBTbDGn7BRqJgusgpE1WLI1a9jGVvwjQVWQ+z+uq5CGV29O9qeFZG3EQiri5oSfL0HSa
	 YSZu3VRC7WKJZefQa8dEJQ+vTWvjLMOfS2J4gWRfIVrBbY4y+/Ie4FhkF6Rto17lOqXmr
	 ETxs06yZuqb7GGAhhL0vSMm0GugF+Nb2KPrWMn9atlgiWn3jq1J27wn5d1PmAefgPHcN5
	 B3woas5sIlu8MVGZNWF7qApgjFjmlDvqPC1kw6aaLZhK4DDXFoVeGuFQT/quYXZQz4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC94B1F000CA;
	Fri,  1 Jan 2027 10:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798798479;
	bh=N0a4h6NMjFoBXeZ+W9YK1uhjeD6w3pf+BTt7zbLxmjo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ag5zKNFQ2zrSJOUoQzAIj0KACtnNYJrC1oOx3bYZRDo8tQNcQDJNvIHMNEjFvRndS
	 aXdSugYiXB39esAx3dFMLJcUX3S7YnTaZ2WL7Xf+obsrOzUeBPlPyjOaI1s4KceqAV
	 TqRnwCN7hvk+O04c+fK3mQK21BiY08O8TYdHjuFgeg+kT+NUrZuIO7RAJsWys/QCPu
	 zHPAgVlDlKyRp3duCSjQ9DYGp9sTZ7cKfv7h/C70pZ1nqH03c6uDsw2AslfvZ4Uw7g
	 NCOQ7Dx4XcSWVek0s1gfm2ad09CWhIMNDvWbNuuOb4YSeUfD4vEKWLrvt58ECy9fz5
	 Y4yPaoTAKRCeg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 44DBD55023;
	Fri,  1 Jan 2027 10:14:38 +0000 (UTC)
From: Albert Wong via B4 Relay <devnull+nanami.yosoro.hk@kernel.org>
Date: Fri, 01 Jan 2027 18:14:23 +0800
Subject: [PATCH 1/3] dt-bindings: iio: adc: Add Canaan Kendryte K230 SAR
 ADC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20270101-k230-adc-v1-v1-1-44bda47fdd35@yosoro.hk>
References: <20270101-k230-adc-v1-v1-0-44bda47fdd35@yosoro.hk>
In-Reply-To: <20270101-k230-adc-v1-v1-0-44bda47fdd35@yosoro.hk>
To: Albert Wong <nanami@yosoro.hk>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798798472; l=2569;
 i=nanami@yosoro.hk; h=from:subject:message-id;
 bh=rL7k3Jl771iOdQtCgDZ5VwIlEXgxq9ea2lrz7ZkueGI=;
 b=xNBDJN/yJX9yXC6FYamVyRFboQ4ixR3lA15SH1+gwofYzDGbCNn2XsqMDH/t2TCyG0ncMuCH2
 G5viFpVUt9tCBrCtoIFD0M5Yu/5MpvZeIP2U0wOwfSdZLrcCs3MgyyQ
X-Developer-Key: i=nanami@yosoro.hk; a=ed25519;
 pk=547Q2jsqEWm9bjQGtAn/OBVUeMr6sXvlFoaDP8VMPnc=
X-Endpoint-Received: by B4 Relay for nanami@yosoro.hk/default with
 auth_id=1742
X-Original-From: Albert Wong <nanami@yosoro.hk>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: nanami@yosoro.hk
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Albert Wong <nanami@yosoro.hk>

Add the Device Tree binding for the 6-channel 12-bit low-speed SAR ADC
integrated in the Canaan Kendryte K230 SoC.

Signed-off-by: Albert Wong <nanami@yosoro.hk>
---
 .../bindings/iio/adc/canaan,k230-adc.yaml          | 84 ++++++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/canaan,k230-adc.yaml b/Documentation/devicetree/bindings/iio/adc/canaan,k230-adc.yaml
new file mode 100644
index 000000000..665f24ad4
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/adc/canaan,k230-adc.yaml
@@ -0,0 +1,84 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/adc/canaan,k230-adc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Canaan Kendryte K230 Low-Speed SAR ADC
+
+maintainers:
+  - Albert Wong <nanami@yosoro.hk>
+
+description:
+  The Canaan Kendryte K230 integrates a 6-channel 12-bit Successive
+  Approximation Register (SAR) low-speed ADC (LSADC).
+
+properties:
+  compatible:
+    const: canaan,k230-adc
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: APB bus clock
+      - description: ADC sampling clock
+
+  clock-names:
+    items:
+      - const: apb
+      - const: adc
+
+  resets:
+    items:
+      - description: APB interface reset
+      - description: ADC core reset
+
+  reset-names:
+    items:
+      - const: apb
+      - const: adc
+
+  avdd-supply:
+    description:
+      Analog power supply (AVDD1P8_ADC), also used as the external reference
+      voltage.
+
+  '#io-channel-cells':
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+  - avdd-supply
+  - '#io-channel-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/canaan,k230-clk.h>
+    #include <dt-bindings/reset/canaan,k230-rst.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        adc@9140d000 {
+            compatible = "canaan,k230-adc";
+            reg = <0x0 0x9140d000 0x0 0x1000>;
+            clocks = <&sysclk K230_LS_ADC_APB_GATE>,
+                     <&sysclk K230_LS_ADC_RATE>;
+            clock-names = "apb", "adc";
+            resets = <&rst RST_ADC_APB>,
+                     <&rst RST_ADC>;
+            reset-names = "apb", "adc";
+            avdd-supply = <&vdd_1v8>;
+            #io-channel-cells = <1>;
+        };
+    };

-- 
2.56.1



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
