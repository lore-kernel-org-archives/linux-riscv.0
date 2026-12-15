Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA7C606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 10:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pK90gkGN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=15ejeQt+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wr3yKpUQF/d74PFu+g+JIJpdcfALCRM5LSj0NNMwelM=; b=pK90gkGNx18IId4ewvugl8Kzor
	3NRx9leGUP5XlYLvX13KJpDyapfBRKHFE4GCFu8lOC5K3keiI8IVTcFoLda4Y3/WvVwwPbN/bnOe0
	FdkKWybs0OwfitnYJNbrBIqvNRuEr0v4LKJjWVclhlVOJqqizeF+i1pCJWL69DxxhBLWmsPLH4P2z
	xAx454kedm7THasbsOc/fk2cNZrMK8daW7Rx0PIJ4T/EkCpUKEaJiwFwFKQ0TE3xYeLi7ws91Uqp6
	tZP9Ucijcocpq05Z5Xpz4cNlxEkILbgK9Wewy69g7ec7+/DPYGdFsgFasV9l+82f+xKILtjlhLnJE
	ifpuudCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPqA-0000000AA7v-0FYu;
	Tue, 15 Dec 2026 10:33:02 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPq7-0000000AA5m-3hri
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 10:33:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797330780; x=1828866780;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=TdUcHp/rZ5iSzmM5SYac2BBIBlFAeQIQuYb9U0AAXTQ=;
  b=15ejeQt+0GvG3aCthKXvkPn9uLKPHGVHn/XqvXDA17MmKpdLqxa5GBoU
   l9FPoHHaWpb79008For3WdkU88k80/Z0gk0K/ERCMB/uL+v4acbVHR9wr
   2kJCSMxgalKVUuA+hg6wcvOYeV6q9cUPe781qZZ86kPQrLeKZBHZTT88/
   Hwx/sgavHGTQeUwDr/IpxqPPuEOOkL+hfD6N70YY0AALy69LnDQsl8a6v
   3m2b/rtg+tXo969OiOrAmgLvPDuJMQkLC+hpac8Ty337rwpmts7RHDdEt
   f/g1JYL8hh8kuv9xx9RNFKdVbguC0gbzp0U4lcacXVYzUgnd8653ffT+V
   g==;
X-CSE-ConnectionGUID: UelDdg4jR4GN9oDAMRno0g==
X-CSE-MsgGUID: 1GhOpajzQGeDj1JxOO8NzQ==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; 
   d="scan'208";a="299342918"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 03:32:59 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Tue, 15 Dec 2026 03:32:58 -0700
Received: from hyd-ld-i35088.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Tue, 15 Dec 2026 03:32:55 -0700
From: shravan kumar <shravan.chippa@microchip.com>
To: <conor.dooley@microchip.com>, <valentina.fernandezalanis@microchip.com>,
	<daire.mcnamara@microchip.com>
CC: <robh@kernel.org>, <krzk+dt@kernel.org>, <pjw@kernel.org>,
	<aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <praveen.kumar@microchip.com>,
	<shravan.chippa@microchip.com>, <linux-riscv@lists.infradead.org>,
	<devicetree@vger.kernel.org>
Subject: [PATCH 2/2] dts: riscv: microchip: add initial DT for Motor Control Kit
Date: Tue, 15 Dec 2026 16:02:42 +0530
Message-ID: <20261215103242.1039298-3-shravan.chippa@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215103242.1039298-1-shravan.chippa@microchip.com>
References: <20261215103242.1039298-1-shravan.chippa@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_023259_932806_82DB169B 
X-CRM114-Status: GOOD (  13.24  )
X-Spam-Score: -5.9 (-----)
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shravan Chippa <shravan.chippa@microchip.com>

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
 .../dts/microchip/mpfs-motor-control-kit.dts  |  66 ++++++++++
 .../riscv/boot/dts/microchip/mpfs095-som.dtsi | 124 ++++++++++++++++++
 3 files changed, 191 insertions(+)
 create mode 100644 arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
 create mode 100644 arch/riscv/boot/dts/microchip/mpfs095-som.dtsi

diff --git a/arch/riscv/boot/dts/microchip/Makefile b/arch/riscv/boot/dts/microchip/Makefile
index 43f91cbf338b..63905a9bdc76 100644
--- a/arch/riscv/boot/dts/microchip/Makefile
+++ b/arch/riscv/boot/dts/microchip/Makefile
@@ -8,3 +8,4 @@ dtb-$(CONFIG_ARCH_MICROCHIP) += mpfs-polarberry.dtb
 dtb-$(CONFIG_ARCH_MICROCHIP) += mpfs-sev-kit.dtb
 dtb-$(CONFIG_ARCH_MICROCHIP) += mpfs-tysom-m.dtb
 dtb-$(CONFIG_ARCH_MICROCHIP) += pic64gx-curiosity-kit.dtb
+dtb-$(CONFIG_ARCH_MICROCHIP) += mpfs-motor-control-kit.dtb
diff --git a/arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts b/arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
new file mode 100644
index 000000000000..5d76b167d19e
--- /dev/null
+++ b/arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
@@ -0,0 +1,66 @@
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
+			gpios = <&gpio2 0 GPIO_ACTIVE_LOW>;
+			color = <LED_COLOR_ID_GREEN>;
+			label = "led1";
+		};
+
+		led-2 {
+			gpios = <&gpio2 1 GPIO_ACTIVE_LOW>;
+			color = <LED_COLOR_ID_GREEN>;
+			linux,default-trigger = "heartbeat";
+			label = "heartbeat";
+			default-state = "off";
+		};
+	};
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
+
+&can1 {
+	status = "okay";
+};
+
diff --git a/arch/riscv/boot/dts/microchip/mpfs095-som.dtsi b/arch/riscv/boot/dts/microchip/mpfs095-som.dtsi
new file mode 100644
index 000000000000..e1c4d24fb788
--- /dev/null
+++ b/arch/riscv/boot/dts/microchip/mpfs095-som.dtsi
@@ -0,0 +1,124 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/* Copyright (c) 2026 Microchip Technology Inc */
+
+/* Clock frequency (in Hz) of the rtcclk */
+#define RTCCLK_FREQ		   1000000
+
+/ {
+	compatible = "microchip,mpfs095-som", "microchip,mpfs";
+
+	cpus {
+		timebase-frequency = <RTCCLK_FREQ>;
+	};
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
+&mbox {
+	status = "okay";
+};
+
+&syscontroller {
+	microchip,bitstream-flash = <&sys_ctrl_flash>;
+	status = "okay";
+};
+
+&syscontroller_qspi {
+	status = "okay";
+
+	sys_ctrl_flash: flash@0 { // W25Q64JWSSIQ
+		compatible = "jedec,spi-nor";
+		#address-cells = <1>;
+		#size-cells = <1>;
+		spi-max-frequency = <20000000>;
+		spi-rx-bus-width = <1>;
+		reg = <0>;
+		status = "okay";
+	};
+};
+
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
