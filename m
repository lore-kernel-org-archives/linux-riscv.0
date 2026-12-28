Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23276606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 01:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TlbUc51O;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=LIkQkJQK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y5wqMKTCIMkD45la0k7TO5T5IOIJp/Gyz14Ts8DUFhc=; b=TlbUc51O6QfwPzfXn/uH/AcQt6
	L/epsOkVSLwamakWOgWKQ0dOGXsPDWItY7YtTCABJjAp5IN+kTkuD7aXbK+KiDCDkCro5WQvz0E6M
	MM2e2wMNYySSd0J3pNL33ozRvuebjZ9TMCsRealhCOGMtAOcvE7bdV069QYnCzNPPUe7ssJENTNdF
	7GkVUwktG3G/FULkb9sggM/FmcNRv4M+4JHsdNfZUbTCq82n8+JZRRn0l7joNxyJ6TSFB2X1Vhh+I
	k6ZJm5Xf3JjKIbNJlN92M2F+oeDrw4Q9diwDHRl/q1YGlSlSAvYjFXkGUha1r2kwBNgpkkT+GcZSl
	oquJJ8Yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzVc-00000001Q9C-0Gz8;
	Mon, 28 Dec 2026 01:26:44 +0000
Received: from mout-p-101.mailbox.org ([2001:67c:2050:0:465::101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzVS-00000001Q13-0akg
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 01:26:43 +0000
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jyJZt3gk6z8tRK;
	Mon, 28 Dec 2026 02:26:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798421191;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=trn4VmwovQSfaAryeHWlqFAwUR3893PyVjhGP5rF2Co=;
	b=LIkQkJQKkpA8CuoebM5k+c7TNw3SUhMBRfr5PrSuBuptSaHPlZtfREwXF1wVnEr2ComYgs
	LsDnYEUb12mxhNfZdPJUZCQkKKoI37CR2uAlNwiueFaGB8B2hu+Mh1pHrfB2xAzngup9QN
	iB2gZxWzTt+K0NkgxBkSYlDvAgmdTEEqaBUqR/FngtQRJLwqjirq2GRcJDEqRa4h7rzLJ4
	Y2X/OqivFLtCRc4y7+kQtwRxDxICAJ7s/aCjZZ4z/2sBHKdhxMj3l//M+hEt7CuGoZSkTH
	TAbf4GfnCsEIjgfUNK7Otx01GqmIBMzljrOvhPIPlDXy94UV9dgKX1weqYWa8A==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Date: Mon, 28 Dec 2026 09:25:02 +0800
Subject: [PATCH 7/7] riscv: dts: sophgo: Add Milk-V Duo S OV5647 camera
 overlay
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-sg2000-camera-v1-7-f5e7c5b5377e@mailbox.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798421138; l=3271;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=Sbjh3raSwl/4im4n9MdHMm5Rqfk20fDhZoZF042Fs6Q=;
 b=PZV2fYSQvGE7bQxlxLGqNcIfOmA0UjnBbkbB62yVTNjwb+XcWgoabAfUb0pwrcLVqeWSQGv8X
 ZMYANqphT95AhaKYyJKUpD4MS7i4sPCWHMyHCofpdwHX3v9L/SIrGkV
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-ID: 4e15cc55cee354f5c9d
X-MBO-RS-META: 7pdfiztjs9cwgotn66oyyc8ks8mgx7ic
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_172634_374871_4DF919F3 
X-CRM114-Status: GOOD (  10.69  )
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

Add a Devicetree overlay enabling an optional OV5647 camera module on
connector J2 of the Milk-V Duo S, together with the SG2000 MIPI CSI-2
receiver and ISP.

Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
---
 arch/riscv/boot/dts/sophgo/Makefile                |  3 +
 .../boot/dts/sophgo/sg2000-milkv-duo-s-ov5647.dtso | 85 ++++++++++++++++++++++
 2 files changed, 88 insertions(+)

diff --git a/arch/riscv/boot/dts/sophgo/Makefile b/arch/riscv/boot/dts/sophgo/Makefile
index 49639cb0888b..bd57b918d1e5 100644
--- a/arch/riscv/boot/dts/sophgo/Makefile
+++ b/arch/riscv/boot/dts/sophgo/Makefile
@@ -2,6 +2,9 @@
 dtb-$(CONFIG_ARCH_SOPHGO) += cv1800b-milkv-duo.dtb
 dtb-$(CONFIG_ARCH_SOPHGO) += cv1812h-huashan-pi.dtb
 dtb-$(CONFIG_ARCH_SOPHGO) += sg2000-milkv-duo-s.dtb
+sg2000-milkv-duo-s-ov5647-dtbs := sg2000-milkv-duo-s.dtb sg2000-milkv-duo-s-ov5647.dtbo
+dtb-$(CONFIG_ARCH_SOPHGO) += sg2000-milkv-duo-s-ov5647.dtb
+dtb-$(CONFIG_ARCH_SOPHGO) += sg2000-milkv-duo-s-ov5647.dtbo
 dtb-$(CONFIG_ARCH_SOPHGO) += sg2002-licheerv-nano-b.dtb
 dtb-$(CONFIG_ARCH_SOPHGO) += sg2002-milkv-duo256m.dtb
 sg2002-milkv-duo256m-eth-dtbs := sg2002-milkv-duo256m.dtb sg2002-milkv-duo256m-eth.dtbo
diff --git a/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s-ov5647.dtso b/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s-ov5647.dtso
new file mode 100644
index 000000000000..7809206b31a9
--- /dev/null
+++ b/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s-ov5647.dtso
@@ -0,0 +1,85 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/*
+ * Device Tree Overlay for an OV5647 camera module on connector J2 of the
+ * Milk-V Duo S board.
+ *
+ * Copyright (C) 2026 Shuwei Wu <shuwei.wu@mailbox.org>
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/clock/sophgo,cv1800.h>
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/media/video-interfaces.h>
+#include <dt-bindings/pinctrl/pinctrl-sg2000.h>
+
+&csi2 {
+	status = "okay";
+
+	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		port@0 {
+			reg = <0>;
+
+			csi2_in0: endpoint {
+				bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+				clock-lanes = <5>;
+				data-lanes = <3 4>;
+				remote-endpoint = <&ov5647_out>;
+			};
+		};
+	};
+};
+
+&i2c2 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+	pinctrl-0 = <&i2c2_cfg>;
+	pinctrl-names = "default";
+	status = "okay";
+
+	ov5647: camera@36 {
+		compatible = "ovti,ov5647";
+		reg = <0x36>;
+		clocks = <&clk CLK_CAM1>;
+		assigned-clocks = <&clk CLK_CAM1>;
+		assigned-clock-rates = <25000000>;
+		pinctrl-0 = <&ov5647_cfg>;
+		pinctrl-names = "default";
+		pwdn-gpios = <&porta 4 GPIO_ACTIVE_LOW>;
+
+		port {
+			ov5647_out: endpoint {
+				bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+				clock-lanes = <0>;
+				data-lanes = <1 2>;
+				remote-endpoint = <&csi2_in0>;
+			};
+		};
+	};
+};
+
+&isp {
+	status = "okay";
+};
+
+&pinctrl {
+	i2c2_cfg: i2c2-cfg {
+		i2c2-pins {
+			pinmux = <PINMUX(PIN_IIC2_SCL, 0)>,
+				 <PINMUX(PIN_IIC2_SDA, 0)>;
+			power-source = <1800>;
+		};
+	};
+
+	ov5647_cfg: ov5647-cfg {
+		ov5647-pins {
+			pinmux = <PINMUX(PIN_CAM_MCLK1, 0)>,
+				 <PINMUX(PIN_CAM_PD1, 3)>;
+			power-source = <1800>;
+		};
+	};
+};

-- 
2.55.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
