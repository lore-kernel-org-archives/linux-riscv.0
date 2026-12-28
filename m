Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BFA7606A334
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 01:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nOS42d6R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=c2UkfMgG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2gLmnTIs+7Z8wRxbMNvpt+f+iQyY0ghKko+2Q31G66M=; b=nOS42d6RhoNTRGyp1BtF0Y/6I2
	JPxyGYYUwPH9pBr2K1MHItmEaubWWXREMLgvqj2N7COWL6EbF6zUMn3TiYozZIcXiMsV3NOd3HENq
	Zf8VeAcjntWnWgU3uTVT7ZKwJKYS4LE/qV5h1uncrbCB2jVbRVI0OXC9lGLVZPyl32rwVg3Svny5I
	xkHOzA1SlCIvwTLirFAyjC/VVVL5ZonVUi+A9UrkpHroYfbcb7h/dRhYN51h6U+pgyHrknc94PnBC
	C56XqMdnmx4T8SaTnyszML+11vV7DjW6ORpXVz7++X7507C3iX82Qfg7X6vMGUXk8sYpFWFiLK3O8
	zEmTIU0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzVQ-00000001Q14-3zum;
	Mon, 28 Dec 2026 01:26:32 +0000
Received: from mout-p-202.mailbox.org ([2001:67c:2050:0:465::202])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzVM-00000001PuZ-2Hp9
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 01:26:31 +0000
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jyJZm13m4zMlls;
	Mon, 28 Dec 2026 02:26:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798421184;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AoDuUTfx0RSCD2znwL72SLvQnxQw3sKfHBPmtMnebdI=;
	b=c2UkfMgG7ONtPyt2pEYlwXtHn2Ny+NK6Uz2Y47/9wPQX0KnlwxAUfutN/kPjGUEG08J2XC
	DrVABgx49rhm/xnoMh3Uwz5Z9oAr+EzeF8bEaoOiDAwXLVPxNQuS9l/XMfHrj/BBWp/b4r
	U2mD800tkj8aG8GLXHxuu2C/5T22EVUzE8dn/Pyp/fp8eGHZBVW+D6Xo1L1SuTw4lyvkQ7
	JyaFoAabvgOHaWtFOfDcrvOq7yPYSD99J10rkUBOXZBchyFUvYA3/+lblU9S4r1UwkSaTf
	DSiFaZ9LMNuv43XTk7knfG+NJK5g0DumdycULFQwUAxWVTjEmqHLA7wgZ/FK5g==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Date: Mon, 28 Dec 2026 09:25:01 +0800
Subject: [PATCH 6/7] riscv: dts: sophgo: sg2000: Add camera subsystem nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-sg2000-camera-v1-6-f5e7c5b5377e@mailbox.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798421138; l=2679;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=xTAYINrkfycJO83RXWQjP0HmNYJk+r5za19aDdDJLDQ=;
 b=JWeHyknRYX/uiVi/Gknbg5KM35cOeW11Jtq+xCGu5vz5YpGPw6YLDzHCzB1fNvIijYV4PuJ9y
 0VLG/lxspyTBcutrZM0nb7PwtUDB/9VtHeftv0vPIQvI0FU1cJX/Sx+
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-META: ea3pzp7y1hzicwftd94tx4yfmc6xy1k5
X-MBO-RS-ID: 31c5fd7789f6254c4ef
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_172628_748958_D0FD39BD 
X-CRM114-Status: UNSURE (   7.41  )
X-CRM114-Notice: Please train this message.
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

Add the VIP syscon, MIPI CSI-2 receiver and ISP nodes to the SG2000 SoC
Devicetree.

Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
---
 arch/riscv/boot/dts/sophgo/sg2000.dtsi | 89 ++++++++++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)

diff --git a/arch/riscv/boot/dts/sophgo/sg2000.dtsi b/arch/riscv/boot/dts/sophgo/sg2000.dtsi
index 38462769574f..2bf5b80475ba 100644
--- a/arch/riscv/boot/dts/sophgo/sg2000.dtsi
+++ b/arch/riscv/boot/dts/sophgo/sg2000.dtsi
@@ -34,6 +34,95 @@ clk: clock-controller@3002000 {
 			#clock-cells = <1>;
 		};
 
+		isp: isp@a000000 {
+			compatible = "sophgo,sg2000-isp";
+			reg = <0x0a000000 0x80000>;
+			interrupts = <SOC_PERIPHERAL_IRQ(8) IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk CLK_SRC_VIP_SYS_0>,
+				 <&clk CLK_RAW_VIP>,
+				 <&clk CLK_ISP_TOP_VIP>,
+				 <&clk CLK_CFG_REG_VIP>;
+			clock-names = "sys", "raw", "top", "cfg";
+			resets = <&rst RST_VIPSYS>;
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+
+					isp_in0: endpoint {
+						remote-endpoint = <&csi2_out0>;
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+
+					isp_in1: endpoint {
+						remote-endpoint = <&csi2_out1>;
+					};
+				};
+			};
+		};
+
+		csi2: csi@a0c2000 {
+			compatible = "sophgo,sg2000-csi2";
+			reg = <0x0a0c2000 0x1000>,
+			      <0x0a0c4000 0x1000>,
+			      <0x0a0d0000 0x1000>;
+			reg-names = "mac0", "mac1", "dphy";
+			clocks = <&clk CLK_SRC_VIP_SYS_2>,
+				 <&clk CLK_CSI_BE_VIP>,
+				 <&clk CLK_CSI_MAC0_VIP>,
+				 <&clk CLK_CSI_MAC1_VIP>,
+				 <&clk CLK_CSI0_RX_VIP>,
+				 <&clk CLK_CSI1_RX_VIP>,
+				 <&clk CLK_CFG_REG_VIP>;
+			clock-names = "sys", "be", "mac0", "mac1", "rx0",
+				      "rx1", "cfg";
+			resets = <&rst RST_VIPSYS>, <&rst RST_VIP_CAM0>;
+			reset-names = "vip", "cam0";
+			sophgo,vip-syscon = <&vip_sys>;
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+				};
+
+				port@1 {
+					reg = <1>;
+				};
+
+				port@2 {
+					reg = <2>;
+
+					csi2_out0: endpoint {
+						remote-endpoint = <&isp_in0>;
+					};
+				};
+
+				port@3 {
+					reg = <3>;
+
+					csi2_out1: endpoint {
+						remote-endpoint = <&isp_in1>;
+					};
+				};
+			};
+		};
+
+		vip_sys: system-controller@a0c8000 {
+			compatible = "sophgo,sg2000-vip-sys", "syscon";
+			reg = <0x0a0c8000 0x1000>;
+		};
+
 		plic: interrupt-controller@70000000 {
 			compatible = "sophgo,sg2000-plic", "thead,c900-plic";
 			reg = <0x70000000 0x4000000>;

-- 
2.55.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
