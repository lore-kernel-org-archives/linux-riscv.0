Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF632606A682
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 14:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lLdLtRF1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Te2l761m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i62Z4s6jLqgbUHMU76975nel+XwB2YqcaGdWibrHPz4=; b=lLdLtRF1eSSqTGvQjLCTm/Ub1u
	KSy+PjMbMdOl4QH5k8hsT5uBGln+zOuMbCW/c9OqL8wlfyOKJrb5t0b3bQkzFcUwtC2NefSG0Avpp
	rDlLzcXJj9k7BeyfO5msbA5jZCsi7WAqChlkaa+pEcH/2xD9MpdgPd8YMlGOE2K8D7LOBYjIIJI3J
	2r3a3FLLk2TG2jR1Tr87GPMj59bIS3afzFcgvfXk2bqO7Asi2T9uku6wuTwfLELaJ2kvAqWZTvlXo
	YWX0C3a35js2hgDxtscN+KauyLAaTv6cN7khMue9mvblVszicQEkVQnjPX5QWLHd4zZ5JZA/tt/eF
	uHpMLAeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBdy-00000002QyW-3FJR;
	Mon, 28 Dec 2026 14:24:10 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBdq-00000002QrL-3f0e
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 14:24:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798467842;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=frOTBs4vTvZhv+K7d8EUrCZT05GVv8pFgz+eEDsZQbc=;
	b=Te2l761myolN3FjNyQsPc50//jhE2aAGop6lfZ0xOBy37soM0PK/dsIqokMDva5nxAFeQG
	NYwSLu+emFcvJfVlx2Vd++LSwcRdzCsUkxvBfY/M3ovVqmICQSzsneg/dapbGOooI0D2xq
	2xXfxh+z7qXXrW4J0Xx1J1+o/myJT2Q=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-310-YvOza2aFNpuT72t19ntzJw-1; Mon,
 28 Dec 2026 14:23:58 +0000
X-MC-Unique: YvOza2aFNpuT72t19ntzJw-1
X-Mimecast-MFC-AGG-ID: YvOza2aFNpuT72t19ntzJw_1798467836
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 3067A1956095;
	Mon, 28 Dec 2026 14:23:55 +0000 (UTC)
Received: from ipedrosa-thinkpadx1carbongen12.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B6C121956088;
	Mon, 28 Dec 2026 14:23:50 +0000 (UTC)
From: Iker Pedrosa <ipedrosa@redhat.com>
Date: Mon, 28 Dec 2026 15:23:16 +0100
Subject: [PATCH 5/5] riscv: dts: spacemit: k3-pico-itx: enable USB-C
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-usb3-phy-driver-v1-5-afedf9d632da@redhat.com>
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
X-Mimecast-MFC-PROC-ID: prlt8t6WeG_JsdEttXQY-0p8bvwxaAPzt4Jux8Q8Je8_1798467836
X-Mimecast-Originator: redhat.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_062403_089293_35291E5A 
X-CRM114-Status: GOOD (  10.40  )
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

Enable USB Port A, the board's USB-C data connector. The FUSB301 CC
controller drives the orientation mux autonomously through its DIR pin
on GPIO86, so no orientation graph is needed. Until the CC controller
gets a driver the port is limited to peripheral mode at high speed.

Mux GPIO86 to its usb30 drd dir function. The group sets no
drive-strength on purpose: the pad is an input, and setting
drive-strength makes the pinctrl driver rewrite the bank-wide IO power
domain register (pins 76-98), which the pcie0 perst and clkreq pads in
the same bank require at 1.8 V.

Tested on the board: the port enumerates on a host PC as a high-speed
mass storage gadget (0525:a4a5).

Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
---
 arch/riscv/boot/dts/spacemit/k3-pico-itx.dts | 19 +++++++++++++++++++
 arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi | 13 +++++++++++++
 2 files changed, 32 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
index 18d299b0f7fb..3a072090ae88 100644
--- a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
+++ b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
@@ -375,6 +375,25 @@ &usb2_phy {
 	status = "okay";
 };
 
+&usb3a {
+	phys = <&usb3a_u2phy>, <&usb3a_u3phy>;
+	phy-names = "usb2-phy", "usb3-phy";
+	maximum-speed = "high-speed";
+	dr_mode = "peripheral";
+	status = "okay";
+};
+
+&usb3a_u2phy {
+	status = "okay";
+};
+
+&usb3a_u3phy {
+	/* PHY copy selected by the FUSB301 DIR output on GPIO86 */
+	pinctrl-names = "default";
+	pinctrl-0 = <&usb30_drd_dir_0_cfg>;
+	status = "okay";
+};
+
 &usb3b {
 	phys = <&usb3b_u2phy>;
 	phy-names = "usb2-phy";
diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
index 94b9d6698265..81dd3702bed1 100644
--- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
@@ -821,4 +821,17 @@ mmc1-uhs-clk-pins {
 			power-source = <1800>;
 		};
 	};
+
+	usb30_drd_dir_0_cfg: usb30-drd-dir-0-cfg {
+		usb30-drd-dir-0-pins {
+			/*
+			 * Input pad: no drive-strength on purpose, setting
+			 * it would rewrite the bank-wide IO power domain
+			 * (pins 76-98) that pcie0 keeps at 1.8 V.
+			 */
+			pinmux = <K3_PADCONF(86, 6)>;	/* usb30 drd dir */
+
+			bias-pull-down;
+		};
+	};
 };

-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
