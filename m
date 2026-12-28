Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7332606A682
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 14:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WDKXmBNm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GCftOctD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tfTdZMu4V2U23BZ8YZpeLoIu8uLxdKJPB4jbOA9bHYs=; b=WDKXmBNmeyzMpfjkTK4SmDAU3K
	tSUyvZ8myaXI19A3VR8tpIIfmt0oNa32+KlYNDkD6YpnRuT3Dr6g0IZx7i4srxVdpEJM+V0MY9eK5
	xBWQUC0WKQNJJmQy2ATYrIM2RkuLILbnbLd5RdQD4eR7egKT3oaqePL70G9N1qXVjrhRQLX2OWS98
	HZ0IwdyulyRsCEN7JdVuq4hyhO3GugSZ1MV00D0Xkp+7rhX8Q81sl1MJlIKC6s61eQ/xggQ7mTDnz
	7x7UaFaNR9zB3aP+pKyVqQakJ7qWmXu+4lcdhR0wQnA+31mXp0TPkLg3I6msFMkJBFp55GhBgEbQl
	wmQXsyjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBdZ-00000002Qhi-3fnt;
	Mon, 28 Dec 2026 14:23:45 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBdX-00000002QgN-2gKF
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 14:23:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798467822;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sGKifR3Yu+dH5GICSM110Rot0b0MYW2FYWz5ZbOemTo=;
	b=GCftOctDgwM0LOnG19EelHUey9UpRvLMSg0rVnAgV4eYOhcSK2KkIwPRyIyXQilN7gfTxi
	2IUeUpvJPl3T35RIT6jOvIWZlUiAc7jVvmqAK6tvut7eoEvXwdZFh92s280/hU2Y/whB/D
	Ab6P27y/mfnrBqoxo4UKf05l1J1DnNE=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-333-5Jkxk0gwNNiKgDQ6r9lioA-1; Mon,
 28 Dec 2026 14:23:39 +0000
X-MC-Unique: 5Jkxk0gwNNiKgDQ6r9lioA-1
X-Mimecast-MFC-AGG-ID: 5Jkxk0gwNNiKgDQ6r9lioA_1798467816
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 73D8A195608D;
	Mon, 28 Dec 2026 14:23:35 +0000 (UTC)
Received: from ipedrosa-thinkpadx1carbongen12.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1B5AC195608B;
	Mon, 28 Dec 2026 14:23:29 +0000 (UTC)
From: Iker Pedrosa <ipedrosa@redhat.com>
Date: Mon, 28 Dec 2026 15:23:12 +0100
Subject: [PATCH 1/5] dt-bindings: phy: add spacemit,k3-usb3-phy binding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-usb3-phy-driver-v1-1-afedf9d632da@redhat.com>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
In-Reply-To: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Inochi Amaoto <inochiama@gmail.com>, 
 Junzhong Pan <junzhong.pan@spacemit.com>, 
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Iker Pedrosa <ipedrosa@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: SVJbdIlj_8vqcglaDjxUFFgHBiDVoX665nNQSUniTLU_1798467816
X-Mimecast-Originator: redhat.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_062343_877489_5842BDC5 
X-CRM114-Status: GOOD (  12.30  )
X-Spam-Score: 0.5 (/)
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The K3 SoC embeds a dedicated USB 3.0 PHY for USB Port A, the dual-role
port, separate from the PCIe/USB3 combo-matrix PHYs that serve ports B,
C and D.

The PHY has two identical register copies. A Type-C orientation mux in
the APMU selects which copy drives the SuperSpeed lanes, either
autonomously from the DIR pin of the CC controller or by software
through the Type-C switch class.

Document the two register regions, the APMU and APB SPARE syscon
phandles, and the orientation-switch property with its graph, after the
pattern of the qcom QMP USB3 PHY bindings.

Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
---
 .../bindings/phy/spacemit,k3-usb3-phy.yaml         | 117 +++++++++++++++++++++
 1 file changed, 117 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/spacemit,k3-usb3-phy.yaml b/Documentation/devicetree/bindings/phy/spacemit,k3-usb3-phy.yaml
new file mode 100644
index 000000000000..13fe7c95bf70
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/spacemit,k3-usb3-phy.yaml
@@ -0,0 +1,117 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/spacemit,k3-usb3-phy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SpacemiT K3 USB3 Port A PHY
+
+maintainers:
+  - Iker Pedrosa <ipedrosa@redhat.com>
+
+description:
+  The SpacemiT K3 SoC embeds a dedicated USB 3.0 PHY for USB Port A
+  (the dual-role port), separate from the PCIe/USB3 combo-matrix PHYs
+  that serve ports B, C and D (spacemit,k3-combo-phy).
+
+  The PHY has two identical register copies. A Type-C orientation mux
+  in the APMU selects which copy drives the SuperSpeed lanes, either
+  autonomously from the DIR pin of the CC controller or by software
+  through the Type-C switch class.
+
+properties:
+  compatible:
+    const: spacemit,k3-usb3-phy
+
+  reg:
+    items:
+      - description: first PHY register copy
+      - description: second PHY register copy, identical to the first,
+          used for reversed cable orientation
+
+  "#phy-cells":
+    const: 0
+
+  spacemit,apb-spare:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the APB SPARE system controller interface, used for
+      PHY calibration.
+
+  spacemit,apmu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the APMU system controller, used to control the
+      Type-C orientation mux.
+
+  orientation-switch:
+    type: boolean
+    description:
+      Flag the PHY as handler of USB Type-C orientation switching for
+      a Type-C connector described by a graph. When set, the driver
+      registers with the Type-C switch class.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+    maxItems: 1
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Output endpoint to the USB Type-C connector
+
+  pinctrl-0: true
+
+  pinctrl-names: true
+
+required:
+  - compatible
+  - reg
+  - "#phy-cells"
+  - spacemit,apb-spare
+  - spacemit,apmu
+
+allOf:
+  - if:
+      required: [orientation-switch]
+    then:
+      required:
+        - ports
+
+additionalProperties: false
+
+examples:
+  # Orientation handled in hardware: the DIR pin of the CC controller
+  # selects the PHY copy.
+  - |
+    phy@cad30000 {
+      compatible = "spacemit,k3-usb3-phy";
+      reg = <0xcad30000 0x200>, <0xcad40000 0x200>;
+      spacemit,apmu = <&apmu>;
+      spacemit,apb-spare = <&apb_spare>;
+      pinctrl-names = "default";
+      pinctrl-0 = <&usb_drd_dir_cfg>;
+      #phy-cells = <0>;
+    };
+
+  # Orientation handled in software through the Type-C switch class.
+  - |
+    phy@cad30000 {
+      compatible = "spacemit,k3-usb3-phy";
+      reg = <0xcad30000 0x200>, <0xcad40000 0x200>;
+      spacemit,apmu = <&apmu>;
+      spacemit,apb-spare = <&apb_spare>;
+      orientation-switch;
+      #phy-cells = <0>;
+
+      ports {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        port@0 {
+          reg = <0>;
+          endpoint {
+            remote-endpoint = <&typec_connector>;
+          };
+        };
+      };
+    };

-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
