Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C24D606A335
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 10:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HhV5wau+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JhTdds5TZfoieIh0GXyymudhMWUb6T9q+y61xpaQDKs=; b=HhV5wau+t5YGBYWFrZuUkHi0ka
	qGgeh1mtzRZDdK6FRBNcBhTXvDk5/3Vntjv42umOFIc1+SFVxsvNhyxbdHf2DwqZK9VOZouOzezGd
	yPNyEguqTtDgh4o4MRVhQafb59hEuHTfueINDTyN9jarOHlBFKRbqv/pjcZocdeEqJg1G8opsoL5x
	aKrQ0w1Cr3+hOCGF0cc0ZzBx+R4N9RrrLrmbAg5j+P8UbmYQUTdFuWDa1953iL2b0+FaagERJdb8w
	PAa9mVF638jwvS6Ss7JgA3iTa4n5Q28v+pY09aouBJZ5t8JPvh2xYGxOOGj1CJY3JY1OFUY2FWDop
	0kt4kUrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8L-0000000AyAj-2tnP;
	Wed, 02 Dec 2026 10:00:17 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8E-0000000Ay0f-21MP
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 10:00:14 +0000
Received: from Vostro-3710.. (unknown [14.220.232.40])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56d1ff3f6;
	Wed, 2 Dec 2026 18:00:05 +0800 (GMT+08:00)
From: Chukun Pan <amadeus@jmu.edu.cn>
To: Yixun Lan <dlan@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Conor Dooley <conor+dt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	devicetree@vger.kernel.org,
	Chukun Pan <amadeus@jmu.edu.cn>
Subject: [PATCH 1/2] riscv: dts: spacemit: correct regulator for BPI-F3
Date: Wed,  2 Dec 2026 18:00:00 +0800
Message-Id: <20261202100001.1278152-1-amadeus@jmu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa23632723d03a2kunm76ffe0d24bf171
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGE0aVktOGktITxhKHU9PS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKT1VJSUtVSUhJVU9LWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020010_784912_B72F9099 
X-CRM114-Status: UNSURE (   6.55  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Correct the regulators name based on the schematic. Remove
regulators that do not have driver/device dependencies.

Signed-off-by: Chukun Pan <amadeus@jmu.edu.cn>
---
As per previous discussions[1], remove regulators that do not
have driver/device dependencies.
[1] https://lore.kernel.org/lkml/20260516134602-GKA3679294@kernel.org/
---
 .../boot/dts/spacemit/k1-bananapi-f3.dts      | 60 ++++++++-----------
 1 file changed, 25 insertions(+), 35 deletions(-)

diff --git a/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts b/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
index 7994d8eaf337..32b62f9522e9 100644
--- a/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
+++ b/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
@@ -37,50 +37,40 @@ led1 {
 		};
 	};
 
-	pcie_vcc_3v3: regulator-pcie-vcc3v3 {
+	pcie_vcc3v3: regulator-pcie-vcc3v3 {
 		compatible = "regulator-fixed";
-		regulator-name = "PCIE_VCC3V3";
+		regulator-name = "pcie_vcc3v3";
 		regulator-min-microvolt = <3300000>;
 		regulator-max-microvolt = <3300000>;
 		regulator-always-on;
 	};
 
-	reg_dc_in: regulator-dc-in-12v {
+	vcc4v0_sys: regulator-vcc4v0-sys {
 		compatible = "regulator-fixed";
-		regulator-name = "dc_in_12v";
-		regulator-min-microvolt = <12000000>;
-		regulator-max-microvolt = <12000000>;
-		regulator-boot-on;
-		regulator-always-on;
-	};
-
-	reg_vcc_4v: regulator-vcc-4v {
-		compatible = "regulator-fixed";
-		regulator-name = "vcc_4v";
+		regulator-name = "vcc4v0_sys";
 		regulator-min-microvolt = <4000000>;
 		regulator-max-microvolt = <4000000>;
 		regulator-boot-on;
 		regulator-always-on;
-		vin-supply = <&reg_dc_in>;
 	};
 
-	regulator-usb3-vbus-5v {
+	vcc5v_vbus: regulator-vcc5v-vbus {
 		compatible = "regulator-fixed";
-		regulator-name = "USB30_VBUS";
+		enable-active-high;
+		gpio = <&gpio K1_GPIO(97) GPIO_ACTIVE_HIGH>;
+		regulator-name = "5v_vbus";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
 		regulator-always-on;
-		gpio = <&gpio K1_GPIO(97) GPIO_ACTIVE_HIGH>;
-		enable-active-high;
 	};
 
-	usb3_hub_5v: regulator-usb3-hub-5v {
+	vcc5v0_hub: regulator-vcc5v0-hub {
 		compatible = "regulator-fixed";
-		regulator-name = "USB30_HUB";
+		enable-active-high;
+		gpio = <&gpio K1_GPIO(123) GPIO_ACTIVE_HIGH>;
+		regulator-name = "vcc5v0_hub";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
-		gpio = <&gpio K1_GPIO(123) GPIO_ACTIVE_HIGH>;
-		enable-active-high;
 	};
 };
 
@@ -226,13 +216,13 @@ pmic@41 {
 		reg = <0x41>;
 		bootph-pre-ram;
 		interrupts = <64>;
-		vin1-supply = <&reg_vcc_4v>;
-		vin2-supply = <&reg_vcc_4v>;
-		vin3-supply = <&reg_vcc_4v>;
-		vin4-supply = <&reg_vcc_4v>;
-		vin5-supply = <&reg_vcc_4v>;
-		vin6-supply = <&reg_vcc_4v>;
-		aldoin-supply = <&reg_vcc_4v>;
+		vin1-supply = <&vcc4v0_sys>;
+		vin2-supply = <&vcc4v0_sys>;
+		vin3-supply = <&vcc4v0_sys>;
+		vin4-supply = <&vcc4v0_sys>;
+		vin5-supply = <&vcc4v0_sys>;
+		vin6-supply = <&vcc4v0_sys>;
+		aldoin-supply = <&vcc4v0_sys>;
 		dldoin1-supply = <&buck5>;
 		dldoin2-supply = <&buck5>;
 
@@ -352,11 +342,11 @@ &pcie1_phy {
 
 &pcie1_port {
 	phys = <&pcie1_phy>;
-	vpcie3v3-supply = <&pcie_vcc_3v3>;
+	vpcie3v3-supply = <&pcie_vcc3v3>;
 };
 
 &pcie1 {
-	vpcie3v3-supply = <&pcie_vcc_3v3>;
+	vpcie3v3-supply = <&pcie_vcc3v3>;
 	status = "okay";
 };
 
@@ -368,11 +358,11 @@ &pcie2_phy {
 
 &pcie2_port {
 	phys = <&pcie2_phy>;
-	vpcie3v3-supply = <&pcie_vcc_3v3>;
+	vpcie3v3-supply = <&pcie_vcc3v3>;
 };
 
 &pcie2 {
-	vpcie3v3-supply = <&pcie_vcc_3v3>;
+	vpcie3v3-supply = <&pcie_vcc3v3>;
 	status = "okay";
 };
 
@@ -418,7 +408,7 @@ &usb_dwc3 {
 	hub_2_0: hub@1 {
 		compatible = "usb2109,2817";
 		reg = <0x1>;
-		vdd-supply = <&usb3_hub_5v>;
+		vdd-supply = <&vcc5v0_hub>;
 		peer-hub = <&hub_3_0>;
 		reset-gpios = <&gpio K1_GPIO(124) GPIO_ACTIVE_LOW>;
 	};
@@ -426,7 +416,7 @@ hub_2_0: hub@1 {
 	hub_3_0: hub@2 {
 		compatible = "usb2109,817";
 		reg = <0x2>;
-		vdd-supply = <&usb3_hub_5v>;
+		vdd-supply = <&vcc5v0_hub>;
 		peer-hub = <&hub_2_0>;
 		reset-gpios = <&gpio K1_GPIO(124) GPIO_ACTIVE_LOW>;
 	};
-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
