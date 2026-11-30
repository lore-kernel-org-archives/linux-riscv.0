Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D53606A32E
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 15:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NP44NR/W;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=muenchen-mail.de header.i=@muenchen-mail.de header.a=rsa-sha256 header.s=r1 header.b=tY9dQ653
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OSI01mFgpBJiKiWKKrYxbiU/PW9NydOGvVr1rN8qmEI=; b=NP44NR/WXrwM10DOdjpeC011tu
	ApQbuXU//R75SC/wUjRRUXgbgjSazjSn0zg/swI+l9Ide6Tw/9+cuItWMGqwkNjOBzOVnyWIvFtM/
	yHcZXhoFyl7avrZ/hk/KXqp/M6n/yhFkcP8fVhLEh1l0CrJ7tNcDWEkOY7koAH3FuIuorcXxatsqy
	bbA83nB0YRFXVYPeEeyo1mMo3Q667+PiNDlU5c6ipQsuq0qPpo9FcNVkLVe6FlNXXOSToOFwM7keA
	W96Muw1aYtrbQWIw2tTku/ASVKNcz9sRK6CRhHKjaw8NKJKDHRol93Z/OX8DuR5QKnqfDu9x2iRxO
	GloAVLng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3Ca-00000005145-0A1C;
	Mon, 30 Nov 2026 15:22:00 +0000
Received: from mail-out.m-online.net ([212.18.0.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3CQ-0000000510t-2S52
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 15:21:58 +0000
Received: from mail-out.m-online.net (localhost [127.0.0.1])
	by mail-out.m-online.net (Postfix) with ESMTP id 4jdSRY2N1wz1sQ4F;
	Mon, 30 Nov 2026 16:21:45 +0100 (CET)
DKIM-Signature: a=rsa-sha256; bh=B2H1wjockQAGyOmkXD0vnJMcGO5rHir4cjSrh4SrL+k=;
        c=relaxed/relaxed; d=muenchen-mail.de;
        h=Date:From:To:Message-ID:Subject;
        s=r1; t=1796052105; v=1;
        b=tY9dQ653tu8NUV354leEJbqa3RQ0SkHq7kr7ZG+YiUSn9ZZ9t24Gh/kLLi+Q15FC
         xbkkvJEva4HTtTj25j18Jh+utLlCnar6or3tlMNVXt/yMQFQ3BhUeoTTlDgxSjTU
         XDhFB1wH2CqW5be+r7XBXtldpFutu2bRKseLrdI7AzNdvJPfEoymZQJ/DVQNKQlg
         b53fu0sKORQzrzXghiYf3mzjqcNzi53KaK+cgxNYG9KNDOetyEPSKoJ6hCzsm7WJ
         6a20ENI1WCxbvSssKUB8haBbcYJxpZtyJbH+nUpfsu68wnZkWOtUrkAuvkBlf8oL
         I5uxarYyzpAnuyvUeq7dBQ==
Received: from frontend03.mail.m-online.net (unknown [192.168.6.182])
	by mail-out.m-online.net (Postfix) with ESMTP id 4jdSRW4DnFz1sQ4D;
	Mon, 30 Nov 2026 16:21:43 +0100 (CET)
X-Auth-Info: D4MEIjDlkrlFSdwtY27N+kcPC2ppGrpyT0M3hRPLAR2/zRg0C2Hgmj5Akw+yA7Zo
Received: from wiesel.intern (ppp-212-114-182-19.dynamic.mnet-online.de [212.114.182.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.mnet-online.de (Postfix) with ESMTPSA id 4jdSRT03q3z1qqlR;
	Mon, 30 Nov 2026 16:21:40 +0100 (CET)
Received: from murmel.intern (unknown [IPv6:fdea:9b79:8984:1:bc7f:36b8:d897:ad34])
	by wiesel.intern (Postfix) with ESMTP id 8B64A79A077B;
	Mon, 30 Nov 2026 16:21:40 +0100 (CET)
From: Thomas Gerner <thomas.gerner@muenchen-mail.de>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Drew Fustini <fustini@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Thomas Gerner <thomas.gerner@muenchen-mail.de>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH v3 2/2] riscv: dts: thead: Bluetooth: Enable bt on BeagleV-Ahead
Date: Mon, 30 Nov 2026 16:20:51 +0100
Message-ID: <20261130152100.164892-3-thomas.gerner@muenchen-mail.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
References: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_072151_572450_98D83DE9 
X-CRM114-Status: GOOD (  14.08  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the BeagleV-Ahead the bluetooth module of the Ampak AP6203BM is
identified by the btbcm driver as BCM4362A2. The module is connected by
UART4, several gpio pins and an I2S interface. The I2S is not yet
used as there is no driver. It may be added in a later patch.

Signed-off-by: Thomas Gerner <thomas.gerner@muenchen-mail.de>
---
Changes in v3:
 - fix some spaces and tabs found by checkpatch
 - As suggested by Drew Fustini use regulator names from the board schema
 - Use regulator properties which fits to the board schema

Changes in v2:
 - use default pinctrl definition for bluetooth in and out pins

 .../boot/dts/thead/th1520-beaglev-ahead.dts   | 84 +++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/arch/riscv/boot/dts/thead/th1520-beaglev-ahead.dts b/arch/riscv/boot/dts/thead/th1520-beaglev-ahead.dts
index e16484a47653..0c2581897a0b 100644
--- a/arch/riscv/boot/dts/thead/th1520-beaglev-ahead.dts
+++ b/arch/riscv/boot/dts/thead/th1520-beaglev-ahead.dts
@@ -76,6 +76,22 @@ led-5 {
 		};
 	};
 
+	reg_dvdd18_ap: regulator-dvdd18-ap {
+		compatible = "regulator-fixed";
+		regulator-always-on;
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		regulator-name = "dvdd18_ap";
+	};
+
+	reg_vdd_3v3: regulator-vdd-3v3 {
+		compatible = "regulator-fixed";
+		regulator-always-on;
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-name = "vdd_3v3";
+	};
+
 	hdmi-connector {
 		compatible = "hdmi-connector";
 		type = "d";
@@ -152,6 +168,28 @@ led-pins {
 };
 
 &padctrl0_apsys {
+	bluetooth_pins: bluetooth-0 {
+		in-pins {
+			bias-disable;
+			drive-strength = <1>;
+			function = "gpio";
+			input-enable;
+			input-schmitt-enable;
+			pins = "GPIO2_30";
+			slew-rate = <0>;
+		};
+
+		out-pins {
+			bias-disable;
+			drive-strength = <3>;
+			input-disable;
+			input-schmitt-disable;
+			pins = "SDIO1_DETN",	/* GPIO2_29 */
+			       "SDIO1_WPRTN";	/* GPIO2_28 */
+			slew-rate = <0>;
+		};
+	};
+
 	gmac0_pins: gmac0-0 {
 		tx-pins {
 			pins = "GMAC0_TX_CLK",
@@ -268,6 +306,30 @@ reg-on-pins {
 	};
 };
 
+&padctrl1_apsys {
+	uart4_pins: uart4-0 {
+		rx-pins {
+			bias-disable;
+			drive-strength = <1>;
+			function = "uart";
+			input-enable;
+			pins = "UART4_RXD", "UART4_CTSN";
+			input-schmitt-enable;
+			slew-rate = <0>;
+		};
+
+		tx-pins {
+			bias-disable;
+			drive-strength = <3>;
+			function = "uart";
+			input-disable;
+			pins = "UART4_TXD", "UART4_RTSN";
+			input-schmitt-disable;
+			slew-rate = <0>;
+		};
+	};
+};
+
 &sdio0 {
 	bus-width = <4>;
 	max-frequency = <198000000>;
@@ -314,3 +376,25 @@ &uart0 {
 	pinctrl-0 = <&uart0_pins>;
 	status = "okay";
 };
+
+&uart4 {
+	pinctrl-0 = <&uart4_pins>;
+	pinctrl-names = "default";
+	uart-has-rtscts;
+
+	status = "okay";
+
+	bluetooth {
+		compatible = "brcm,bcm4329-bt";
+		device-wakeup-gpios = <&gpio2 29 GPIO_ACTIVE_HIGH>;
+		interrupt-parent = <&gpio2>;
+		interrupts = <30 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "host-wakeup";
+		max-speed = <921600>;
+		pinctrl-0 = <&bluetooth_pins>;
+		pinctrl-names = "default";
+		shutdown-gpios = <&gpio2 28 GPIO_ACTIVE_HIGH>;	/* BT-REG-ON */
+		vbat-supply = <&reg_vdd_3v3>;
+		vddio-supply = <&reg_dvdd18_ap>;
+	};
+};
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
