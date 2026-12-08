Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80866606A31D
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 16:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J82oe3DF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6QTdOJp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cNZQDkXQTpOJydMYyod+t1em5KQRZ2hui/BZK9Qknfw=; b=J82oe3DF+wyfRd+y5s/Yk4YtRb
	AT/mQAEXRtxhWIhAJxsSzuQ0EDkYDc9SYznCfQov9Y7m1Zw3yicu8nRPUP47oo127a/mpFGWHdt79
	Dg7MEIZkNlQhrhV1p2NmoarivPlJhzdYxP6jcmE029Dpuj0AiuxE/HTdWPcfL6fe0/Yr5husdy1dL
	rajgyfPYW0IgCGy0sASx0uB7H6C3zkytcF787uQ7XfK1CkIXCoHQl3BBhtJi39sIZ4Pvf8GMKTuYZ
	HShcnd9+5HLZXWHL7g7adBYcDiUeyK92YbFJ+aryNHPN6p/+jVQrB1kMIV5QzIfKkiYbZQTO6evT6
	T8R4OEEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay5P-00000009bvf-3gXW;
	Tue, 08 Dec 2026 16:30:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay5J-00000009bti-3S4A
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 16:30:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4705845021;
	Tue,  8 Dec 2026 16:30:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 379831F00A14;
	Tue,  8 Dec 2026 16:30:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747433;
	bh=MH6KunfFwJpBl25wOy/ElyGqt7f2NRy8eQl9LHCxYqE=;
	h=From:To:Cc:Subject:Date;
	b=B6QTdOJpYrxrC5b1bPWGTfw5F9Y5PgyeF9RJ+6njact6exVDulskA7b1xD+MnLWlx
	 V49DMjMEQHy2LSd3pqp5hucQZdlh4BNqYhulqY8MLYBO/+8sbp+EDvGjxLps23rBuU
	 BeNea2L8HT2xTOKN6OHu17tgd0Oa9l8sEkOmb8NSeAQEL1VcVKzqlTP1taO4JSNjsx
	 EupQ7amrjAvrEP1VFLhkcC8cM+0AfeYjrxIxeACIPkOj6IC6W0Lt8wXIMgIg3QkF7r
	 HSi63nfeFLLTvh9vUj/PP+LHZ90yae33lR6ZwVunCaRP38RBrjSFtcVrpTe6eryEpb
	 WG0uo8PZETaWw==
From: Conor Dooley <conor@kernel.org>
To: linux-riscv@lists.infradead.org
Cc: conor@kernel.org,
	Conor Dooley <conor.dooley@microchip.com>,
	Jamie Gibbons <jamie.gibbons@microchip.com>,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1] riscv: dts: microchip: add beagle qspi pinctrl configuration
Date: Tue,  8 Dec 2026 16:30:18 +0000
Message-ID: <20261208163018.3221072-2-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2987; i=conor.dooley@microchip.com; h=from:subject; bh=ja32RovheN5aUyUb+DMK3JVFDMZioI73wSu7ROC07+U=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNkSBrOqa7lsdP8c/v/Qf5Xw0SJFmag1te/XJs/Pq0mf9 dbTgnVKRykLgxgXg6yYIkvi7b4WqfV/XHY497yFmcPKBDKEgYtTACZS/46R4cav1RannbribjPG R7960skyY8q/jFKxfQnixvuaLPbl7WH4K+fs8jUk6+3+TT9mJ0+dHHtuwVRORkltnc0SO+ojPmf eZQUA
X-Developer-Key: i=conor.dooley@microchip.com; a=openpgp; fpr=F9ECA03CF54F12CD01F1655722E2C55B37CF380C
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Conor Dooley <conor.dooley@microchip.com>

The original beaglev-fire design used QSPI for the ADC and sdcard
support. Subsequently, the folks at beagle swapped it to SPI to avoid a
warning during boot about the inability to lower the bus clock rate
sufficiently to satisfy the worst sdcards. There is however no U-Boot
driver for the SPI controller, so use pinctrl make new designs behave
like the old ones, rather than vice versa.

Disable spi1 as part of this operation, since on new designs it was
routed to MSSIOs but has been replaced there by QSPI. Old designs will
lose spi1 without dts modifications - but nothing is connected by
default anyway so using it would require dts modifications to begin
with.

Tested-by: Jamie Gibbons <jamie.gibbons@microchip.com>
Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
CC: Conor Dooley <conor.dooley@microchip.com>
CC: Valentina Fernandez <valentina.fernandezalanis@microchip.com>
CC: Daire McNamara <daire.mcnamara@microchip.com>
CC: Rob Herring <robh@kernel.org>
CC: Krzysztof Kozlowski <krzk+dt@kernel.org>
CC: linux-riscv@lists.infradead.org
CC: devicetree@vger.kernel.org
CC: linux-kernel@vger.kernel.org
---
 .../boot/dts/microchip/mpfs-beaglev-fire.dts  |  7 +++----
 .../boot/dts/microchip/mpfs-pinctrl.dtsi      | 20 +++++++++++++++++++
 2 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/boot/dts/microchip/mpfs-beaglev-fire.dts b/arch/riscv/boot/dts/microchip/mpfs-beaglev-fire.dts
index a09371d9d064..41b6e476c5ab 100644
--- a/arch/riscv/boot/dts/microchip/mpfs-beaglev-fire.dts
+++ b/arch/riscv/boot/dts/microchip/mpfs-beaglev-fire.dts
@@ -6,6 +6,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/interrupt-controller/irq.h>
 #include "mpfs.dtsi"
+#include "mpfs-pinctrl.dtsi"
 #include "mpfs-beaglev-fire-fabric.dtsi"
 
 /* Clock frequency (in Hz) of MTIMER */
@@ -227,14 +228,12 @@ &spi0 {
 	status = "okay";
 };
 
-&spi1 {
-	status = "okay";
-};
-
 &qspi {
 	status = "okay";
 	cs-gpios = <&gpio1 17 GPIO_ACTIVE_LOW>, <&gpio0 12 GPIO_ACTIVE_LOW>;
 	num-cs = <2>;
+	pinctrl-names = "default";
+	pinctrl-0 = <&qspi_mssio>, <&bfv_qspi_cfg>;
 
 	adc@0 {
 		compatible = "microchip,mcp3464r";
diff --git a/arch/riscv/boot/dts/microchip/mpfs-pinctrl.dtsi b/arch/riscv/boot/dts/microchip/mpfs-pinctrl.dtsi
index d37cabc6438a..0fd5acafbd47 100644
--- a/arch/riscv/boot/dts/microchip/mpfs-pinctrl.dtsi
+++ b/arch/riscv/boot/dts/microchip/mpfs-pinctrl.dtsi
@@ -164,4 +164,24 @@ spi1-pins {
 			microchip,ibufmd = <0x1>;
 		};
 	};
+
+	bfv_qspi_cfg: bfv-qspi-cfg {
+		 qspi-pins {
+			pins = <30>, <32>, <33>;
+			function = "qspi";
+			bias-pull-up;
+			drive-strength = <8>;
+			power-source = <3300000>;
+			microchip,ibufmd = <0x1>;
+		};
+
+		 qspi-gpiocs-pins {
+			pins = <31>;
+			function = "gpio";
+			bias-pull-up;
+			drive-strength = <8>;
+			power-source = <3300000>;
+			microchip,ibufmd = <0x1>;
+		};
+	};
 };
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
