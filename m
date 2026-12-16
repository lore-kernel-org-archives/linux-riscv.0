Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9013606A684
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 12:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MYxx+FUj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3y/BABM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kOb5At9k7AUznOxj+Tmbnsf2deyoHjOmtZQ9h08y2cQ=; b=MYxx+FUjswfRHorOOcyhgwPCr/
	XUkELJwVTLFBOEyyegPTz+Gw+5B3RTxDcmtn1Hj59Ylbzlpyq7OU7D3Fcua9ARN09Pb4qumVhBikw
	ETeZxfsiVYzD3JmVG8kAWaXrWSM30s82XeQw0Bwc0CyIAGwbtktJIWc6eCbhO23jxmbbr4Vamhu/k
	rJGfcC0CrObIbr+hqbhnCBfpmwaAaj1TvcC/MibtuOEMzMwQ3OjPEUgPiSu4GMnKhU82aEnBJTRbt
	X7vrpG0BS7f/UzdvjkhLePnlyb41NZRBkSbAuTHbzyBqDl3F8t5SOudeVZuYqy0kR8XEoLKkRO6ax
	DImSaRFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoRg-0000000DlDR-0VSP;
	Wed, 16 Dec 2026 12:49:24 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoRb-0000000Dl82-0JjX
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 12:49:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CE89E45A83;
	Wed, 16 Dec 2026 12:49:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797425358;
	b=lWb8vwQW44aZv0Ib5yOSpo2/Xi8b0nij3c1FHSFtLBxKEELq0mUUkFsjcqoFn4NuoI4B
	 tXXmV6uUTAWwI9wByUf4xPBwtE6sRN0iQqLlvDvhCDlKvS9qByQ9Hxx3QzELo016Nt+0w
	 ozNnc8mTDy27xUfuY/l7Zfl2cO66V2s68NsiTgVLuT7jLzPd+aQxOSR+tzwiSVNxgKEmF
	 vDsXOLMTPO1XeiZEUQY937RrmXZleEVx5Da6+X2TmthZGiwqnVfDIG8GDX6TYHFOIYE33
	 525QkgW++JJ+XzdqzDCUJUxkrVQRkfJ1jgzd47w+H/ubq4J3E5vMknCIHDcfRx6l+XA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425358;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h0oKMNZzGQQ6zYM/x6do74OLc21K0KDk1e7l0rW+pWs=;
	b=UicpQ/9ak2Iv7Ul0drk/TnmnCsav6ChSL9iQTtCdFqgLaO7/AGJ+vryE/Mh43M7XRWg+
	 zF6zA77IXjhxzebMh+Tp0yw29db8oj/jplnPIR8uOGPi3JU5anP4paSmMMpmnluBrgna5
	 j5iO3VVVazh/FvWJ3zquSb9ptCaCWLSCnTkrxuyvhjKbtZ1nYxQ8neUJ3t/2IhqTLG8xy
	 oN3+GO7QF+o1GcoAukbHA0ynYj8Tprn5iJ/rM2rLeZpPh+V4PyzFQkwts9z1G5+MVakZH
	 FpPnip4LQsj2vTeBXVyGdK4rhIoRzYJ/wB8rr6hfI4H4fHJjpf0MU+oOf5Sz1+EaGqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E6E451F0156F;
	Wed, 16 Dec 2026 12:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425358;
	bh=h0oKMNZzGQQ6zYM/x6do74OLc21K0KDk1e7l0rW+pWs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=B3y/BABMuxkZSkaK1S0bcE9djeBZGY10/XDHZBWoe8hHOjwV3TTeaOZK6FHrJDcNB
	 YqAcUjuog6W7P4j8ZYOCkd2BNtkqy4UhqNxhAKE32liAfenIAbgWsP4d0BkSohHf7W
	 ZV+Nbg4aHZn0I7teeiaOLT24G6fOB7ZX8nanosWAkPp6OfhPqueCorZ4itOOZXZvca
	 aWwY+z10n40USvpciDwKwWKIwQLGi9VlSSmKFh76JyEDVNNx2ls6p9S+2p50lLSqG5
	 MotQrlljtQXau/oWLxjbyzcRCUJAiFVqdteJczBmvpb5ChveQprAJ+7nKwHDmUW1Wi
	 Ioy5JL9YfmPQg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6F5A1546CC;
	Wed, 16 Dec 2026 12:49:15 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Wed, 16 Dec 2026 20:45:44 +0800
Subject: [PATCH 11/12] riscv: dts: sophgo: Add the Sophgo SG2042 Pisces
 board
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-sg2042-pisces-v1-11-f0466c2bda53@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797425350; l=6536;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=75FWnLSXraQQaKknxOvK0GWZ46xbIjvpwSg301eptLI=;
 b=HwoAwDboNSJb/N9nE3vD7iYBbjCP4Q5NDWjcBa7C58tU2QRUVCdsvUfkT1P3IdMGTWuGSLeAF
 xNwRiKbrvKeDIwTVNseEjS4+M2exv6FOfOupmyL9p9Q/oGvbA9GubuY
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

Enable the eMMC and SD interfaces on each socket with their local pin
controllers. Describe the four SPI NOR devices and enable the PCIe
root port of each socket. Firmware supplies the memory nodes and their
NUMA assignments.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 arch/riscv/boot/dts/sophgo/Makefile                |   1 +
 .../riscv/boot/dts/sophgo/sg2042-sophgo-pisces.dts | 263 +++++++++++++++++++++
 2 files changed, 264 insertions(+)

diff --git a/arch/riscv/boot/dts/sophgo/Makefile b/arch/riscv/boot/dts/sophgo/Makefile
index 49639cb0888bef8eacefe4b29f622efff40121be..d2a618ed8a642f6e07c15712bfcb2f6c12726a08 100644
--- a/arch/riscv/boot/dts/sophgo/Makefile
+++ b/arch/riscv/boot/dts/sophgo/Makefile
@@ -10,4 +10,5 @@ dtb-$(CONFIG_ARCH_SOPHGO) += sg2002-milkv-duo256m-eth.dtbo
 dtb-$(CONFIG_ARCH_SOPHGO) += sg2042-milkv-pioneer.dtb
 dtb-$(CONFIG_ARCH_SOPHGO) += sg2042-evb-v1.dtb
 dtb-$(CONFIG_ARCH_SOPHGO) += sg2042-evb-v2.dtb
+dtb-$(CONFIG_ARCH_SOPHGO) += sg2042-sophgo-pisces.dtb
 dtb-$(CONFIG_ARCH_SOPHGO) += sg2044-sophgo-srd3-10.dtb
diff --git a/arch/riscv/boot/dts/sophgo/sg2042-sophgo-pisces.dts b/arch/riscv/boot/dts/sophgo/sg2042-sophgo-pisces.dts
new file mode 100644
index 0000000000000000000000000000000000000000..2b6152684956847600031da383f2d41ed58649b5
--- /dev/null
+++ b/arch/riscv/boot/dts/sophgo/sg2042-sophgo-pisces.dts
@@ -0,0 +1,263 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (C) 2022 Sophgo Technology Inc. All rights reserved.
+ * Copyright (C) 2026 Institute of Software, Chinese Academy of Sciences (ISCAS)
+ */
+
+#include "sg2042-dual.dtsi"
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+
+/ {
+	model = "Sophgo SG2042 Pisces";
+	compatible = "sophgo,sg2042-pisces", "sophgo,sg2042-dual", "sophgo,sg2042";
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+
+		key-power {
+			linux,code = <KEY_POWER>;
+			gpios = <&port0a 2 GPIO_ACTIVE_HIGH>;
+			debounce-interval = <100>;
+		};
+	};
+
+	poweroff {
+		compatible = "gpio-poweroff";
+		gpios = <&port0a 3 GPIO_ACTIVE_HIGH>;
+		active-delay-ms = <300>;
+	};
+
+	restart {
+		compatible = "gpio-restart";
+		gpios = <&port0a 5 GPIO_ACTIVE_HIGH>;
+		active-delay = <300>;
+	};
+};
+
+&cgi_main {
+	clock-frequency = <25000000>;
+};
+
+&cgi_dpll0 {
+	clock-frequency = <25000000>;
+};
+
+&cgi_dpll1 {
+	clock-frequency = <25000000>;
+};
+
+&cgi_main_1 {
+	clock-frequency = <25000000>;
+};
+
+&cgi_dpll0_1 {
+	clock-frequency = <25000000>;
+};
+
+&cgi_dpll1_1 {
+	clock-frequency = <25000000>;
+};
+
+&emmc {
+	pinctrl-0 = <&emmc_cfg>;
+	pinctrl-names = "default";
+	bus-width = <4>;
+	no-sdio;
+	no-sd;
+	non-removable;
+	status = "okay";
+};
+
+&emmc1 {
+	pinctrl-0 = <&emmc1_cfg>;
+	pinctrl-names = "default";
+	bus-width = <4>;
+	no-sdio;
+	no-sd;
+	non-removable;
+	status = "okay";
+};
+
+&pcie_rc0 {
+	status = "okay";
+};
+
+&pcie_rc1 {
+	status = "okay";
+};
+
+&pinctrl {
+	emmc_cfg: sdhci-emmc-cfg {
+		sdhci-emmc-wp-pins {
+			pinmux = <PINMUX(PIN_EMMC_WP, 0)>;
+			bias-disable;
+			drive-strength-microamp = <26800>;
+			input-schmitt-disable;
+		};
+
+		sdhci-emmc-cd-pins {
+			pinmux = <PINMUX(PIN_EMMC_CD, 0)>;
+			bias-pull-up;
+			drive-strength-microamp = <26800>;
+			input-schmitt-enable;
+		};
+
+		sdhci-emmc-rst-pwr-pins {
+			pinmux = <PINMUX(PIN_EMMC_RST, 0)>,
+				 <PINMUX(PIN_EMMC_PWR_EN, 0)>;
+			bias-disable;
+			drive-strength-microamp = <26800>;
+			input-schmitt-disable;
+		};
+	};
+
+	sd_cfg: sdhci-sd-cfg {
+		sdhci-sd-cd-wp-pins {
+			pinmux = <PINMUX(PIN_SDIO_CD, 0)>,
+				 <PINMUX(PIN_SDIO_WP, 0)>;
+			bias-pull-up;
+			drive-strength-microamp = <26800>;
+			input-schmitt-enable;
+		};
+
+		sdhci-sd-rst-pwr-pins {
+			pinmux = <PINMUX(PIN_SDIO_RST, 0)>,
+				 <PINMUX(PIN_SDIO_PWR_EN, 0)>;
+			bias-disable;
+			drive-strength-microamp = <26800>;
+			input-schmitt-disable;
+		};
+	};
+
+	uart0_cfg: uart0-cfg {
+		uart0-rx-pins {
+			pinmux = <PINMUX(PIN_UART0_TX, 0)>,
+				 <PINMUX(PIN_UART0_RX, 0)>;
+			bias-pull-up;
+			drive-strength-microamp = <26800>;
+			input-schmitt-enable;
+		};
+	};
+};
+
+&pinctrl1 {
+	emmc1_cfg: sdhci-emmc-cfg {
+		sdhci-emmc-wp-pins {
+			pinmux = <PINMUX(PIN_EMMC_WP, 0)>;
+			bias-disable;
+			drive-strength-microamp = <26800>;
+			input-schmitt-disable;
+		};
+
+		sdhci-emmc-cd-pins {
+			pinmux = <PINMUX(PIN_EMMC_CD, 0)>;
+			bias-pull-up;
+			drive-strength-microamp = <26800>;
+			input-schmitt-enable;
+		};
+
+		sdhci-emmc-rst-pwr-pins {
+			pinmux = <PINMUX(PIN_EMMC_RST, 0)>,
+				 <PINMUX(PIN_EMMC_PWR_EN, 0)>;
+			bias-disable;
+			drive-strength-microamp = <26800>;
+			input-schmitt-disable;
+		};
+	};
+
+	sd1_cfg: sdhci-sd-cfg {
+		sdhci-sd-cd-wp-pins {
+			pinmux = <PINMUX(PIN_SDIO_CD, 0)>,
+				 <PINMUX(PIN_SDIO_WP, 0)>;
+			bias-pull-up;
+			drive-strength-microamp = <26800>;
+			input-schmitt-enable;
+		};
+
+		sdhci-sd-rst-pwr-pins {
+			pinmux = <PINMUX(PIN_SDIO_RST, 0)>,
+				 <PINMUX(PIN_SDIO_PWR_EN, 0)>;
+			bias-disable;
+			drive-strength-microamp = <26800>;
+			input-schmitt-disable;
+		};
+	};
+};
+
+&sd {
+	pinctrl-0 = <&sd_cfg>;
+	pinctrl-names = "default";
+	bus-width = <4>;
+	no-sdio;
+	no-mmc;
+	status = "okay";
+};
+
+&sd1 {
+	pinctrl-0 = <&sd1_cfg>;
+	pinctrl-names = "default";
+	bus-width = <4>;
+	no-sdio;
+	no-mmc;
+	status = "okay";
+};
+
+&spifmc0 {
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <12500000>;
+		spi-tx-bus-width = <1>;
+		spi-rx-bus-width = <1>;
+	};
+};
+
+&spifmc1 {
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <12500000>;
+		spi-tx-bus-width = <1>;
+		spi-rx-bus-width = <1>;
+	};
+};
+
+&spifmc2 {
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <12500000>;
+		spi-tx-bus-width = <1>;
+		spi-rx-bus-width = <1>;
+	};
+};
+
+&spifmc3 {
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <12500000>;
+		spi-tx-bus-width = <1>;
+		spi-rx-bus-width = <1>;
+	};
+};
+
+&uart0 {
+	pinctrl-0 = <&uart0_cfg>;
+	pinctrl-names = "default";
+	status = "okay";
+};

-- 
2.47.3



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
