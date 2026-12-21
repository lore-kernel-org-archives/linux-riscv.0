Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9C7606A31A
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 06:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZYaVWkJD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=ih7N16dk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oSEkFBEhVrAciDbZDfUFlVxtU/JSTOMpb5cKxTiv2xQ=; b=ZYaVWkJDqBAf2kH455WakHeg4a
	Y6qDKX1RFi4y1LuHMKngJKBgOgGUu827xBnMZDYyPGJZXjkSzRJcUvKQfYD89Zw0G33Ht7HNCXQ07
	xirDREzW2C9MurYIWCMN2aH2GPsrFBdUuhxMxVcfo3wgItp7fdtBf4sNtWvKYiaWSRNV5YTFfVLAb
	Cwy/oVn4nczGI7n+IEBeO93Zx7FuEAhDRTvToGSK/FIH0oXuO9RvsHvAp/Z+MNLrK9aVpRheDnSTH
	3CfkM+LjatP7IvuDEvFobSav+VK47PEzEHETlAJrIaDsOqtzgIruuHq7KaYp6tBj3d9XFapjDfu7d
	b8SGiK4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWVZ-00000007Eyz-0P6m;
	Mon, 21 Dec 2026 06:04:29 +0000
Received: from esa.microchip.iphmx.com ([68.232.154.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWVX-00000007Exh-1U0V
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 06:04:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797833067; x=1829369067;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=AzLpgl31Rp9FabF5gXHmOTfqL0pCy2a/ubN7R/fXjqg=;
  b=ih7N16dkqoMMyu4PCtvKMnIdo1hLGRPtpnAMyi92YpIgVi/bN/N65/D6
   XyvtrwkcBljOI6IdbPhcP2RwIe0Pys4RuqpGGa54s1LyZaJrRZJFH9q01
   iBH0pyWaYXHB8S87W4W8CFwjjRv3jZQDnmqE8S/AD3RCFMPeREGRyBcVh
   hpNbHWNRH7wIVSC753AM6F7569dfqUB/2tLfp7yUWloVD8bwV102T/9c7
   pow68M6VmyUvn7uHRCjNgMvtOBlrDlvI5VS9oUGK9gDSPaNm8ls82apsv
   EgKHv4YfZwKl4oirMOBopsrvt+nXw0gFNjYzOhLxSMMNF0xOZG+j+jQhS
   Q==;
X-CSE-ConnectionGUID: HQg2GA4MSJ62m6G36h5OMg==
X-CSE-MsgGUID: Mp7pzqseSUOe388FM1edlA==
X-IronPort-AV: E=Sophos;i="6.29,117,1794898800"; 
   d="scan'208";a="68381601"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 20 Dec 2026 23:04:27 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Sun, 20 Dec 2026 23:04:26 -0700
Received: from hyd-ld-i35088.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Sun, 20 Dec 2026 23:04:22 -0700
From: Shravan Chippa <shravan.chippa@microchip.com>
To: Conor Dooley <conor.dooley@microchip.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
CC: Valentina Fernandez <valentina.fernandezalanis@microchip.com>, "Daire
 McNamara" <daire.mcnamara@microchip.com>, Alexandre Ghiti <alex@ghiti.fr>,
	<linux-riscv@lists.infradead.org>, <devicetree@vger.kernel.org>, "Shravan
 Chippa" <shravan.chippa@microchip.com>
Subject: [PATCH v2 2/2] dts: riscv: microchip: add initial DT for Motor Control Kit
Date: Mon, 21 Dec 2026 11:34:09 +0530
Message-ID: <20261221060409.1448973-3-shravan.chippa@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221060409.1448973-1-shravan.chippa@microchip.com>
References: <20261221060409.1448973-1-shravan.chippa@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_220427_439522_B139D453 
X-CRM114-Status: GOOD (  13.33  )
X-Spam-Score: -5.8 (-----)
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Device Tree Source files for the Microchip PolarFire SoC Motor
Control Kit development board based on the MPFS095 SoM. This includes:

- mpfs095-som.dtsi: SoM-level definitions covering memory layout,
  reserved memory regions, eMMC/SD, USB, RTC, system controller,
  and QSPI flash.
- mpfs-motor-control-kit.dts: Top-level board DTS enabling UART,
  CAN, I2C, GPIO LEDs, and selecting the SoM

Signed-off-by: Shravan Chippa <shravan.chippa@microchip.com>
---
 arch/riscv/boot/dts/microchip/Makefile        |   1 +
 .../dts/microchip/mpfs-motor-control-kit.dts  |  65 ++++++++++
 .../riscv/boot/dts/microchip/mpfs095-som.dtsi | 112 ++++++++++++++++++
 3 files changed, 178 insertions(+)
 create mode 100644 arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
 create mode 100644 arch/riscv/boot/dts/microchip/mpfs095-som.dtsi

diff --git a/arch/riscv/boot/dts/microchip/Makefile b/arch/riscv/boot/dts/microchip/Makefile
index 43f91cbf338b..a1f5d0d65113 100644
--- a/arch/riscv/boot/dts/microchip/Makefile
+++ b/arch/riscv/boot/dts/microchip/Makefile
@@ -4,6 +4,7 @@ dtb-$(CONFIG_ARCH_MICROCHIP) += mpfs-disco-kit.dtb
 dtb-$(CONFIG_ARCH_MICROCHIP) += mpfs-icicle-kit.dtb
 dtb-$(CONFIG_ARCH_MICROCHIP) += mpfs-icicle-kit-prod.dtb
 dtb-$(CONFIG_ARCH_MICROCHIP) += mpfs-m100pfsevp.dtb
+dtb-$(CONFIG_ARCH_MICROCHIP) += mpfs-motor-control-kit.dtb
 dtb-$(CONFIG_ARCH_MICROCHIP) += mpfs-polarberry.dtb
 dtb-$(CONFIG_ARCH_MICROCHIP) += mpfs-sev-kit.dtb
 dtb-$(CONFIG_ARCH_MICROCHIP) += mpfs-tysom-m.dtb
diff --git a/arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts b/arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
new file mode 100644
index 000000000000..239cf7b1d36e
--- /dev/null
+++ b/arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
@@ -0,0 +1,65 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/* Copyright (c) 2026 Microchip Technology Inc */
+
+/dts-v1/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/leds/common.h>
+#include "mpfs.dtsi"
+#include "mpfs095-som.dtsi"
+
+/ {
+	#address-cells = <2>;
+	#size-cells = <2>;
+	model = "Microchip PolarFire-SoC Motor Control Kit";
+	compatible = "microchip,mpfs-motor-control-kit-base-rtl-v2601",
+		     "microchip,mpfs-motor-control-kit",
+		     "microchip,mpfs095-som",
+		     "microchip,mpfs";
+
+	aliases {
+		serial0 = &mmuart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	leds {
+		compatible = "gpio-leds";
+
+		led-1 {
+			function = LED_FUNCTION_STATUS;
+			gpios = <&gpio2 0 GPIO_ACTIVE_LOW>;
+			color = <LED_COLOR_ID_GREEN>;
+		};
+
+		led-2 {
+			function = LED_FUNCTION_HEARTBEAT;
+			color = <LED_COLOR_ID_GREEN>;
+			gpios = <&gpio2 1 GPIO_ACTIVE_LOW>;
+			linux,default-trigger = "heartbeat";
+			default-state = "off";
+		};
+	};
+};
+
+&can1 {
+	status = "okay";
+};
+
+&gpio2 {
+	status = "okay";
+};
+
+&i2c1 {
+	status = "okay";
+};
+
+&mmuart0 {
+	status = "okay";
+};
+
+&mmuart1 {
+	status = "okay";
+};
diff --git a/arch/riscv/boot/dts/microchip/mpfs095-som.dtsi b/arch/riscv/boot/dts/microchip/mpfs095-som.dtsi
new file mode 100644
index 000000000000..25066561b540
--- /dev/null
+++ b/arch/riscv/boot/dts/microchip/mpfs095-som.dtsi
@@ -0,0 +1,112 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/* Copyright (c) 2026 Microchip Technology Inc */
+
+/ {
+	compatible = "microchip,mpfs095-som", "microchip,mpfs";
+
+	ddrc_cache_lo: memory@80000000 {
+		device_type = "memory";
+		reg = <0x0 0x80000000 0x0 0x40000000>;
+	};
+
+	ddrc_cache_hi: memory@1040000000 {
+		device_type = "memory";
+		reg = <0x10 0x40000000 0x0 0x40000000>;
+	};
+
+	reserved-memory {
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		hss_payload: region@bfc00000 {
+			reg = <0x0 0xbfc00000 0x0 0x400000>;
+			no-map;
+		};
+	};
+};
+
+&i2c0 {
+	status = "okay";
+	clock-frequency = <400000>;
+	eeprom@51 {
+		compatible = "atmel,24c64";
+		reg = <0x51>;
+		status = "okay";
+	};
+};
+
+&irqmux {
+	interrupt-map = <0 &plic 13>, <1 &plic 14>, <2 &plic 15>,
+			<3 &plic 16>, <4 &plic 17>, <5 &plic 18>,
+			<6 &plic 19>, <7 &plic 20>, <8 &plic 21>,
+			<9 &plic 22>, <10 &plic 23>, <11 &plic 24>,
+			<12 &plic 25>, <13 &plic 26>,
+
+			<32 &plic 27>, <33 &plic 28>, <34 &plic 29>,
+			<35 &plic 30>, <36 &plic 31>, <37 &plic 32>,
+			<38 &plic 33>, <39 &plic 34>, <40 &plic 35>,
+			<41 &plic 36>, <42 &plic 37>, <43 &plic 38>,
+			<44 &plic 39>, <45 &plic 40>, <46 &plic 41>,
+			<47 &plic 42>, <48 &plic 43>, <49 &plic 44>,
+			<50 &plic 45>, <51 &plic 46>, <52 &plic 47>,
+			<53 &plic 48>, <54 &plic 49>, <55 &plic 50>,
+
+			<64 &plic 53>, <65 &plic 53>, <66 &plic 53>,
+			<67 &plic 53>, <68 &plic 53>, <69 &plic 53>,
+			<70 &plic 53>, <71 &plic 53>, <72 &plic 53>,
+			<73 &plic 53>, <74 &plic 53>, <75 &plic 53>,
+			<76 &plic 53>, <77 &plic 53>, <78 &plic 53>,
+			<79 &plic 53>, <80 &plic 53>, <81 &plic 53>,
+			<82 &plic 53>, <83 &plic 53>, <84 &plic 53>,
+			<85 &plic 53>, <86 &plic 53>, <87 &plic 53>,
+			<88 &plic 53>, <89 &plic 53>, <90 &plic 53>,
+			<91 &plic 53>, <92 &plic 53>, <93 &plic 53>,
+			<94 &plic 53>, <95 &plic 53>;
+};
+
+&mbox {
+	status = "okay";
+};
+
+&mmc {
+	bus-width = <4>;
+	disable-wp;
+	cap-sd-highspeed;
+	cap-mmc-highspeed;
+	mmc-ddr-1_8v;
+	mmc-hs200-1_8v;
+	sd-uhs-sdr12;
+	sd-uhs-sdr25;
+	sd-uhs-sdr50;
+	sd-uhs-sdr104;
+	status = "okay";
+};
+
+&refclk {
+	clock-frequency = <125000000>;
+};
+
+&usb {
+	status = "okay";
+	dr_mode = "otg";
+};
+
+&rtc {
+	status = "okay";
+};
+
+&syscontroller {
+	microchip,bitstream-flash = <&sys_ctrl_flash>;
+};
+
+&syscontroller_qspi {
+	status = "disabled";
+
+	sys_ctrl_flash: flash@0 { // W25Q64JWSSIQ
+		compatible = "jedec,spi-nor";
+		spi-max-frequency = <20000000>;
+		spi-rx-bus-width = <1>;
+		reg = <0>;
+	};
+};
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
