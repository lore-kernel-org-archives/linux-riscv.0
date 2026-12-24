Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10189606A320
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 13:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mrsgxB4z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=JSpzfVZ4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Qkt+NCQR7CUUOGZcx5ZNAxdAsich1sBps8PuuI4Awmg=; b=mrsgxB4zAUN+2ODGVIlLJMAO82
	FD5SgqpUQsp2D0Rxf3dKbv6iYOUiI6nxtDiSh+sQE8jY6tlwAnPjJZe7pcitt0024Cv5WNQVbzXE6
	GySOJ+l8DOQFFnqqMQnFa/QVu2pBW+we4KaPaTdvh+KtJp7ryj9oXFeu5B31kHnGBcW4gZCjm8jIQ
	3GY9Pfd5hkfgfctzYge7MOOqf4yywZMEiIFBKxjkOioCBkVl42yuwNcPcKXjR2e49VwtCJGHBMJN7
	wZEpVvYiY//xCVy7zZ8347U6+KwXjvDrAbk3ZTQuYldzgPRJwBHZp5uKwa0WKI4p6/suXYeRR02Tl
	Y//d+4Tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiUr-0000000F9Hg-03XT;
	Thu, 24 Dec 2026 13:04:41 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiUo-0000000F9Gf-2Tga
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 13:04:40 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so946005f8f.3
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 05:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798117477; x=1798722277; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hhLOpRvdTqxA1rL4k5T3i4e98Xl5kQT23sc5TScOGLY=;
        b=JSpzfVZ4ooPR6m80o3qONMKbJfIgQpcA2/16XaoZVWEbsb6gk9krjwuWZfvOv5nO8c
         FlTI0z4lAwkWDKli//qgP81rn4G+N11lozg2Yb7+u5vtPkGZ4eu7rznrMxnMHLQ8uov8
         N2T1gDRGsbRFMf8a82t0zh3qYTHHrlWF1DHcll5+n1unnSKpzsHTkSD8yl1byxau+I6L
         pggCkem9jYJG0LTE+Lt7uHeOOwj1PGwyGZjmQ6Gf1AB8vhQh8paRFSodorWBx5w+Bqpz
         XnK7qxFgZ6FCpnmQlReEsra0saJWm1WRB4kkd/KB9vr9LxH8Njjmq2zFN+xRTMSlqmiZ
         xZNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117477; x=1798722277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hhLOpRvdTqxA1rL4k5T3i4e98Xl5kQT23sc5TScOGLY=;
        b=fQpU1KcmZOvFYnv/05J1NagZOCQtm5h0WpX8GSD4FebiQIZHKJMhARhgOo7mT5TvQB
         zmM5RsXq1+IlHxnnBYfxrgKPDlmyvZbCytl781Uo9GUsmIoFG9sdW5pR36pMOCgBG6+6
         aek3PzP5zfksdeR1d5+pocsyeB3Sgb+PIvll53jDX9P/H9rfgyeR2ZnHasg/D5yjKqyd
         xlq9vYke0sOWQKeZZfR1z6gIdW6xtz2aURMDK8B6Txub/8S0B5R2txjnsiwWpG/55N/3
         KepK95hQbkaj9ZRQ26Sw148u1dlzSJg7bdWFh2fIMNCB1DbtX9Vu6FqGxYi96biwV80D
         Getw==
X-Forwarded-Encrypted: i=1; AL+hErFs/+EXFwu2gAQXT7QCB4blQgnmGPSPK3qnG2uMlcwDubSCtkgkP8Z4cKk5+kPQWhAs1Q+SRwS0IIKB6A==@lists.infradead.org
X-Gm-Message-State: AB4q+uHXtNXCgJBYEQ5sITlUJ2A1LF1YZg14kOsZWdzYOFPOPDp+v/9P
	3UwwFxXLPKRm/7qxySY5Ac/X/s9Bq98JTM31Yt3fKyl8HmMooMWPpNEUNhsvUY62dVM=
X-Gm-Gg: AZFdTZf1SYVD9sdXJD2MsClMcB2NoQ982i+oIQ/a/WpH+pWn69GD5ht60OoZ8B79yP7
	nIxCeH4AzZANiD5oonykPy7nuq+Kqb0RksT4Hj1QVnmAqQRDKBq2lFkQC/tXd+Z6hsD3wQYsxd+
	/R24VFDMFmIGWuhxiXLkdaqRX3j4v0b0G7Ty5AB28dULdwCNgrvDk/RlJ0q7bkfj6SdOy5JENYO
	KgE6vEkTsp1n7iTWF8I+Bm5FSaL0sZ7810A+N/ro5iZcshSsbOYCcUcUzVzSYI9yjnpPyreLifn
	PQW6A0SKcc6TLMv7wa0v80r82q6jiLDwVD5ZB+1WXMMlsaogJiTb9W67DNtN2nHYso/kOYqMQ52
	sV3cwBXuusefZdVVaBysbIM0v5C/9tNl4+fH1PghwOurVetnxm5WvUc5iiciTyoWADs8HFVBNr4
	mKu+f0YuuyFI8SUPiMF8eqnvPTRCvWGTZbwDMqCjC7ggtCuQAxdSEj5rgfIWACkNTlNopt3wfYt
	DC9LteKAk+YTGdyylwLf+5xha73k22nPvZvTpa3YzagK9541+2S0AKltbll/yRxI3oewSh92AS9
	iUhgFirZF6MrNocfw6GiOg7vNz8+lQUUkzGeTLRSMzgPr0T15JEiyD6p8Y3b0FfMNJChDIgpjpP
	95cSpS3++ZfndgU6b4knlukWTKsPzIn8FEa7ntPsf2tUa71x1
X-Received: by 2002:a5d:5f47:0:b0:4ef:f30f:28ed with SMTP id ffacd0b85a97d-4f00e1e60femr15560613f8f.53.1798117476581;
        Thu, 24 Dec 2026 05:04:36 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm39817442f8f.53.2026.12.24.05.04.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:04:36 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: geert+renesas@glider.be,
	magnus.damm@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr
Cc: claudiu.beznea@tuxon.dev,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH 1/6] arm64: dts: renesas: rz-smarc: Add CAN transceiver node
Date: Thu, 24 Dec 2026 15:04:17 +0200
Message-ID: <20261224130422.481754-2-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224130422.481754-1-claudiu.beznea@kernel.org>
References: <20261224130422.481754-1-claudiu.beznea@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_050438_689380_B1CF662E 
X-CRM114-Status: GOOD (  11.30  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

The RZ SMARC carrier board has a TCAN1046V-Q1 dual CAN transceiver whose
standby inputs are controlled by the GPIO8_CAN0_STB and GPIO9_CAN1_STB
signals.

Add a device tree node for the CAN transceiver using the "ti,tcan1046"
compatible with "nxp,tja1048" as fallback. This allows putting the
transceiver into standby mode when the CAN interfaces are down, to save
power.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 .../boot/dts/renesas/rz-smarc-common.dtsi     | 19 +++++++++++++++++++
 .../dts/renesas/rzg2l-smarc-pinfunction.dtsi  | 16 ----------------
 .../dts/renesas/rzg2lc-smarc-pinfunction.dtsi |  9 ---------
 arch/arm64/boot/dts/renesas/rzg2lc-smarc.dtsi | 13 +++++++++++++
 .../dts/renesas/rzg2ul-smarc-pinfunction.dtsi | 18 ------------------
 arch/arm64/boot/dts/renesas/rzg2ul-smarc.dtsi | 18 ++++++++++++++++++
 6 files changed, 50 insertions(+), 43 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/rz-smarc-common.dtsi b/arch/arm64/boot/dts/renesas/rz-smarc-common.dtsi
index 63fa5cf1061b..0fa4ddbb1b10 100644
--- a/arch/arm64/boot/dts/renesas/rz-smarc-common.dtsi
+++ b/arch/arm64/boot/dts/renesas/rz-smarc-common.dtsi
@@ -32,6 +32,23 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	can_transceiver: can-phy {
+		compatible = "ti,tcan1046", "nxp,tja1048";
+		#phy-cells = <1>;
+		max-bitrate = <8000000>;
+		standby-gpios =
+#if GPIO8_CAN0_STB == 0
+				<&pinctrl RZG2L_GPIO(42, 2) GPIO_ACTIVE_HIGH>,
+#else
+				<0>,
+#endif
+#if GPIO9_CAN1_STB == 0
+				<&pinctrl RZG2L_GPIO(42, 3) GPIO_ACTIVE_HIGH>;
+#else
+				<0>;
+#endif
+	};
+
 	snd_rzg2l: sound {
 		compatible = "simple-audio-card";
 		simple-audio-card,format = "i2s";
@@ -84,10 +101,12 @@ &canfd {
 	status = "okay";
 
 	channel0 {
+		phys = <&can_transceiver 0>;
 		status = "okay";
 	};
 
 	channel1 {
+		phys = <&can_transceiver 1>;
 		status = "okay";
 	};
 };
diff --git a/arch/arm64/boot/dts/renesas/rzg2l-smarc-pinfunction.dtsi b/arch/arm64/boot/dts/renesas/rzg2l-smarc-pinfunction.dtsi
index ee141993d93a..4b843dcd9186 100644
--- a/arch/arm64/boot/dts/renesas/rzg2l-smarc-pinfunction.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzg2l-smarc-pinfunction.dtsi
@@ -17,27 +17,11 @@ can0_pins: can0 {
 			 <RZG2L_PORT_PINMUX(11, 0, 2)>; /* RX */
 	};
 
-	/* SW7 should be at position 2->3 so that GPIO8_CAN0_STB line is activated */
-	can0-stb-hog {
-		gpio-hog;
-		gpios = <RZG2L_GPIO(42, 2) GPIO_ACTIVE_HIGH>;
-		output-low;
-		line-name = "can0_stb";
-	};
-
 	can1_pins: can1 {
 		pinmux = <RZG2L_PORT_PINMUX(12, 1, 2)>, /* TX */
 			 <RZG2L_PORT_PINMUX(13, 0, 2)>; /* RX */
 	};
 
-	/* SW8 should be at position 2->3 so that GPIO9_CAN1_STB line is activated */
-	can1-stb-hog {
-		gpio-hog;
-		gpios = <RZG2L_GPIO(42, 3) GPIO_ACTIVE_HIGH>;
-		output-low;
-		line-name = "can1_stb";
-	};
-
 	gpt_pins: gpt {
 		pinmux = <RZG2L_PORT_PINMUX(43, 0, 2)>, /* GTIOC4A */
 			 <RZG2L_PORT_PINMUX(43, 1, 2)>; /* GTIOC4B */
diff --git a/arch/arm64/boot/dts/renesas/rzg2lc-smarc-pinfunction.dtsi b/arch/arm64/boot/dts/renesas/rzg2lc-smarc-pinfunction.dtsi
index 92ec7935025c..285b73f030d4 100644
--- a/arch/arm64/boot/dts/renesas/rzg2lc-smarc-pinfunction.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzg2lc-smarc-pinfunction.dtsi
@@ -13,7 +13,6 @@ &pinctrl {
 	pinctrl-names = "default";
 
 #if SW_SCIF_CAN
-	/* SW8 should be at position 2->1 */
 	can1_pins: can1 {
 		pinmux = <RZG2L_PORT_PINMUX(40, 0, 3)>, /* TxD */
 			 <RZG2L_PORT_PINMUX(40, 1, 3)>; /* RxD */
@@ -21,14 +20,6 @@ can1_pins: can1 {
 #endif
 
 #if SW_RSPI_CAN
-	/* SW8 should be at position 2->3 so that GPIO9_CAN1_STB line is activated */
-	can1-stb-hog {
-		gpio-hog;
-		gpios = <RZG2L_GPIO(44, 3) GPIO_ACTIVE_HIGH>;
-		output-low;
-		line-name = "can1_stb";
-	};
-
 	can1_pins: can1 {
 		pinmux = <RZG2L_PORT_PINMUX(44, 0, 3)>, /* TxD */
 			 <RZG2L_PORT_PINMUX(44, 1, 3)>; /* RxD */
diff --git a/arch/arm64/boot/dts/renesas/rzg2lc-smarc.dtsi b/arch/arm64/boot/dts/renesas/rzg2lc-smarc.dtsi
index 0d4c6b37d7a7..5413d74ef35e 100644
--- a/arch/arm64/boot/dts/renesas/rzg2lc-smarc.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzg2lc-smarc.dtsi
@@ -46,6 +46,15 @@ sound-card {
 };
 
 #if (SW_SCIF_CAN || SW_RSPI_CAN)
+&can_transceiver {
+	standby-gpios = <0>,
+#if SW_RSPI_CAN && GPIO9_CAN1_STB == 0
+			<&pinctrl RZG2L_GPIO(44, 3) GPIO_ACTIVE_HIGH>;
+#else
+			<0>;
+#endif
+};
+
 &canfd {
 	pinctrl-0 = <&can1_pins>;
 
@@ -54,6 +63,10 @@ channel0 {
 	};
 };
 #else
+&can_transceiver {
+	status = "disabled";
+};
+
 &canfd {
 	/delete-property/ pinctrl-0;
 	/delete-property/ pinctrl-names;
diff --git a/arch/arm64/boot/dts/renesas/rzg2ul-smarc-pinfunction.dtsi b/arch/arm64/boot/dts/renesas/rzg2ul-smarc-pinfunction.dtsi
index 0be666c9049f..1ca96dbbfdf3 100644
--- a/arch/arm64/boot/dts/renesas/rzg2ul-smarc-pinfunction.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzg2ul-smarc-pinfunction.dtsi
@@ -17,29 +17,11 @@ can0_pins: can0 {
 			 <RZG2L_PORT_PINMUX(1, 2, 3)>; /* RX */
 	};
 
-#if (SW_ET0_EN_N)
-	can0-stb-hog {
-		gpio-hog;
-		gpios = <RZG2L_GPIO(2, 2) GPIO_ACTIVE_HIGH>;
-		output-low;
-		line-name = "can0_stb";
-	};
-#endif
-
 	can1_pins: can1 {
 		pinmux = <RZG2L_PORT_PINMUX(2, 0, 3)>, /* TX */
 			 <RZG2L_PORT_PINMUX(2, 1, 3)>; /* RX */
 	};
 
-#if (SW_ET0_EN_N)
-	can1-stb-hog {
-		gpio-hog;
-		gpios = <RZG2L_GPIO(2, 3) GPIO_ACTIVE_HIGH>;
-		output-low;
-		line-name = "can1_stb";
-	};
-#endif
-
 	i2c0_pins: i2c0 {
 		pins = "RIIC0_SDA", "RIIC0_SCL";
 		input-enable;
diff --git a/arch/arm64/boot/dts/renesas/rzg2ul-smarc.dtsi b/arch/arm64/boot/dts/renesas/rzg2ul-smarc.dtsi
index 433860987f73..68cff1181bb2 100644
--- a/arch/arm64/boot/dts/renesas/rzg2ul-smarc.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzg2ul-smarc.dtsi
@@ -10,11 +10,29 @@
 #include "rz-smarc-common.dtsi"
 
 #if (!SW_ET0_EN_N)
+&can_transceiver {
+	status = "disabled";
+};
+
 &canfd {
 	/delete-property/ pinctrl-0;
 	/delete-property/ pinctrl-names;
 	status = "disabled";
 };
+#else
+&can_transceiver {
+	standby-gpios =
+#if GPIO8_CAN0_STB == 0
+			<&pinctrl RZG2L_GPIO(2, 2) GPIO_ACTIVE_HIGH>,
+#else
+			<0>,
+#endif
+#if GPIO9_CAN1_STB == 0
+			<&pinctrl RZG2L_GPIO(2, 3) GPIO_ACTIVE_HIGH>;
+#else
+			<0>;
+#endif
+};
 #endif
 
 &cpu_dai {
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
