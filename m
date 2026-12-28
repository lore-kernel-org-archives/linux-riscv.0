Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310A3606A33B
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 01:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nMs2ngrZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=d3Z6IANL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=os3qFLpk0/4ftIkNpCs2M5bMxzAsWNQGak++fRCIx8c=; b=nMs2ngrZQuu6RxM/Mst6OfmzZ/
	X4i9luNPH3ouxOdOcLNyCGaT5qYqZq4p/MIevwzpsVdsfjDt2eSL+jt4obvuk1Sl6WTloabruBkYp
	SZcqZJQyorKLWEeRUhV8ZTbb5F0e43hitmGmEzTYlMLD20goH2pZ7kC4lJ76sN/W20MiXu/y7RGBw
	erQy3AnIonimj7PR6uQHndg/wES6kpfxxHlPGSIlKqvYBGf1Zqmx4moFsPgQBMwJi/n+PGi9qweRS
	O1deZhedSNeoKAB9X1dW7UIam5bRUDG2ptbSTkon7N6+Z4h9Spcowy2XOWUmULPXweYJYGCOhqu51
	YCxeJMTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzUz-00000001PhH-1vLP;
	Mon, 28 Dec 2026 01:26:05 +0000
Received: from mout-p-202.mailbox.org ([80.241.56.172])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzUw-00000001PgF-2zxL
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 01:26:04 +0000
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jyJZG5Fq4zMlGc;
	Mon, 28 Dec 2026 02:25:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798421158;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=c8GAD0S32e0HNv1C3jIDzBUICt/o3pPhR61J+W5J6SA=;
	b=d3Z6IANL1uuWl42YYLtL95E+Cy0l4T7yviiBxIeJk6WBHYE+/jPLeXoH8AJxpKcXX44Bvh
	0VGTQHOboJ2FKp/VbQBpmBqHfuCmhk9efy1ER3HBZLTOjiwgWjFAXjNhoJTmpkN8n0GWuz
	6YZhmFg8u7QrXcGZ+H5iU3KTrv6iMekDWnnLItrpHPSngHrBR2xJqMw93QMQa/Z/RBv9cq
	EFTya2FVM/s7wEjA4MZoHNFg/jpOy/mNEoGQWnZEL9nu0my0TT/MXRAhiqYiI9yjO4kTCL
	WHAqW44Kx8Z/IVRHrXmAKxCcz9cpCaiT7VshHzEtc3b13dznO87X4ZzpEZEfJw==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Date: Mon, 28 Dec 2026 09:24:57 +0800
Subject: [PATCH 2/7] dt-bindings: media: Add Sophgo SG2000 MIPI CSI-2
 receiver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-sg2000-camera-v1-2-f5e7c5b5377e@mailbox.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798421138; l=6205;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=h+BlBuW0UAN+OQ+ZEQfSUKqkRs77GpnhunNuAJXZofE=;
 b=R4CDCX3tqjTimtYREkQp0auHsUZ1JjvO61+sgsYrK7szjkjeWMaid+Ye1wvHPQZmRRaAwJpgK
 26XJBtddgJsBcjUwWPHVhv2wUzEYQ3ZW4Zx27+HIwtwbpKaKKfpDah4
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-ID: f331b86d414ac6233a0
X-MBO-RS-META: gf7dxyk4ixeh6gcr4gbbm88gacs5q5ox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_172602_911708_8CF2CA4C 
X-CRM114-Status: GOOD (  10.62  )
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

Add Devicetree binding for the Sophgo SG2000 dual-MAC MIPI CSI-2
receiver sharing a six-lane D-PHY.

Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
---
 .../bindings/media/sophgo,sg2000-csi2.yaml         | 220 +++++++++++++++++++++
 1 file changed, 220 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
new file mode 100644
index 000000000000..ad99a71934d1
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
@@ -0,0 +1,220 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/sophgo,sg2000-csi2.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Sophgo SG2000 MIPI CSI-2 receiver
+
+maintainers:
+  - Shuwei Wu <shuwei.wu@mailbox.org>
+
+description:
+  MIPI CSI-2 receiver for Sophgo SG2000 SoCs with two MACs sharing a
+  six-lane D-PHY. It operates either in unified 1C4D mode on MAC 0 or
+  in split 1C2D+1C2D mode across MAC 0 and MAC 1.
+
+properties:
+  compatible:
+    const: sophgo,sg2000-csi2
+
+  reg:
+    maxItems: 3
+
+  reg-names:
+    items:
+      - const: mac0
+      - const: mac1
+      - const: dphy
+
+  clocks:
+    maxItems: 7
+
+  clock-names:
+    items:
+      - const: sys
+      - const: be
+      - const: mac0
+      - const: mac1
+      - const: rx0
+      - const: rx1
+      - const: cfg
+
+  resets:
+    maxItems: 2
+
+  reset-names:
+    items:
+      - const: vip
+      - const: cam0
+
+  sophgo,vip-syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      VIP system controller providing the per-MAC reset controls.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description: MIPI CSI-2 input port for MAC 0.
+
+        properties:
+          endpoint:
+            $ref: video-interfaces.yaml#
+            unevaluatedProperties: false
+
+            properties:
+              bus-type:
+                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
+
+              clock-lanes:
+                maximum: 5
+
+              data-lanes:
+                oneOf:
+                  - minItems: 1
+                    maxItems: 2
+                  - minItems: 4
+                    maxItems: 4
+                items:
+                  maximum: 5
+
+              lane-polarities:
+                oneOf:
+                  - minItems: 2
+                    maxItems: 3
+                  - minItems: 5
+                    maxItems: 5
+
+            required:
+              - clock-lanes
+              - data-lanes
+
+      port@1:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description: MIPI CSI-2 input port for MAC 1.
+
+        properties:
+          endpoint:
+            $ref: video-interfaces.yaml#
+            unevaluatedProperties: false
+
+            properties:
+              bus-type:
+                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
+
+              clock-lanes:
+                minimum: 3
+                maximum: 5
+
+              data-lanes:
+                minItems: 1
+                maxItems: 2
+                items:
+                  minimum: 3
+                  maximum: 5
+
+              lane-polarities:
+                minItems: 2
+                maxItems: 3
+
+            required:
+              - clock-lanes
+              - data-lanes
+
+      port@2:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Video output from MAC 0 to ISP.
+
+      port@3:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Video output from MAC 1 to ISP.
+
+    required:
+      - port@2
+      - port@3
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+  - sophgo,vip-syscon
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/sophgo,cv1800.h>
+    #include <dt-bindings/media/video-interfaces.h>
+
+    csi@a0c2000 {
+        compatible = "sophgo,sg2000-csi2";
+        reg = <0x0a0c2000 0x1000>,
+              <0x0a0c4000 0x1000>,
+              <0x0a0d0000 0x1000>;
+        reg-names = "mac0", "mac1", "dphy";
+        clocks = <&clk CLK_SRC_VIP_SYS_2>,
+                 <&clk CLK_CSI_BE_VIP>,
+                 <&clk CLK_CSI_MAC0_VIP>,
+                 <&clk CLK_CSI_MAC1_VIP>,
+                 <&clk CLK_CSI0_RX_VIP>,
+                 <&clk CLK_CSI1_RX_VIP>,
+                 <&clk CLK_CFG_REG_VIP>;
+        clock-names = "sys", "be", "mac0", "mac1", "rx0", "rx1", "cfg";
+        resets = <&rst 6>, <&rst 99>;
+        reset-names = "vip", "cam0";
+        sophgo,vip-syscon = <&vip_sys>;
+
+        ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            port@0 {
+                reg = <0>;
+
+                endpoint {
+                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+                    clock-lanes = <2>;
+                    data-lanes = <0 1>;
+                    remote-endpoint = <&sensor0_out>;
+                };
+            };
+
+            port@1 {
+                reg = <1>;
+
+                endpoint {
+                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+                    clock-lanes = <5>;
+                    data-lanes = <3 4>;
+                    remote-endpoint = <&sensor1_out>;
+                };
+            };
+
+            port@2 {
+                reg = <2>;
+
+                endpoint {
+                    remote-endpoint = <&isp_in0>;
+                };
+            };
+
+            port@3 {
+                reg = <3>;
+
+                endpoint {
+                    remote-endpoint = <&isp_in1>;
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
