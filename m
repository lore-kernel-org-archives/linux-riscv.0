Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF27606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 02:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kDbW3O3w;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=Flrt8LLl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3lc2/W8yCflxG6wlL2scjzkbZuo0OI0SuP7bjou/ffo=; b=kDbW3O3wvCiNPsZQMlIMTXLS+2
	/5xhltvPcYEEj2XAhW+mLvh1yK4EWcy2Yek83FCn2GdyQv3c8I56tcD2ZJAdo5E2b6KVNLR0e3Z9w
	TGQSWIG4ldOE6d+4+96HJgVUS77cbvyBsrvdT9QdG9Rqyt12K5AgjY3+8HsT2IDBTsrGTYx3bQy87
	yWYx1Ixh9NQLp/sYfDi0kQTp5YWBP2cnkzTKuwanrMbsySLaqCVDWOA3jygm3b+imaUXjikIXzm2k
	mbGzh3CXTeR5NTcdaXfBO7d6k8v/H+3Yg2iXy8+CtXFUwTmxrDla5J3drbDnA9PNLSWCqo/6wk2sp
	8caZH97w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTd3-0000000DgEZ-1DeV;
	Thu, 10 Dec 2026 02:11:29 +0000
Received: from smtpbgsg2.qq.com ([54.254.200.128])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTcv-0000000DgEF-1t4H
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 02:11:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796868633;
	bh=ogIAv3npJlNJSClcCWJzXGtU1DPUulmrm18v/P5W0VA=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=Flrt8LLlwimJIl8WX53a1AIh6sEy+X+qefRcsmxTjfmcSd98n6DnjJyICL+ac5bPQ
	 CipY45Iwl/aCXu5ca73vxPNOVsZhxkc+phA+/6R7tJI987Nssj99xc2pUjZiWjXIk0
	 627IBYB62OatsoSjWJ74P3O5+Y2FPydUTLtSyvOk=
X-QQ-mid: esmtpsz11t1796868621t62ccbd5b
X-QQ-Originating-IP: 5B+ikuOxeM6rnlf48xDFWI2i7QXxfef3ZuzRnUKjJWc=
Received: from snode5.dc.com ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 10 Dec 2026 10:10:18 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8328810487399920174
EX-QQ-RecipientCnt: 14
From: Chunyan Zhang <chunyan.zhang@linux.spacemit.com>
To: Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: spacemit@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Chunyan Zhang <zhang.lyra@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH V2] riscv: dts: spacemit: sort K1/K3 pinctrl configs alphabetically
Date: Thu, 10 Dec 2026 10:10:11 +0800
Message-Id: <20261210021011.4136442-1-chunyan.zhang@linux.spacemit.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MIq1RSCuHBVZE+nCQPQKooRpSVAGTSlZz8XgmU7CsTO1BPtIT46fJVj8
	VWhN4+YD8VwHxMHDofFXOsX2/e/oELqVlZDr06ibIsPdoKD5NHW+h3qAabtrinsQMDLkSQ4
	Ia5mID7TEhTCTjjXc4D8CMuwCW1F+3FVpWcZH0fSlFksPVf23riKZvNaqQ9q4DMrF6U41ZV
	lwgtTXWnjyk+V5bUXLj5Hmufb05sleYwV0UVSvqM1dlfK/OmmRwOD2gYqt3HYIG5Y2p+nxr
	YluJQjyqlAPsPgrirKSJtnEoiljktX6sPqDWMiZfVxGbMkEAlsZ2dHpEPRqwl4AcEhGQUIc
	JAryvFhUnV3y4WHyvh0JJ9L6EJxClkJYFDSB3yMTWeJZgpmvdZLb9LaSc9ZgqOO2bzdTRrX
	LMUxxNtv2UdpfDiQ5VRPaaO062Dq3AYQpVupF/yZffIryVjjvMIsH5yg4nlizNd1MxiLr4f
	Z7sDcR2gxgh+L2ddHliG6SWSBm5QAsFhVeBjpyg98JRuiPbb4CAEQcDtKMUEc7vYLzVwUfa
	n451THnhryGmxJunV1/X19JJ5EIwrdDkVSGhAyxgoWgia5uyifR/HBytSOWIcXokc1opvQR
	vru1dvUYZs0GASoqYqj8THi3tPl7PYm2QVKK5vk0QRx1dlJ5A56ijRTbPbBjFu6zXYWOzwS
	tY1oMahcg72CsM+q5Rf/GN+lJysAxalrELuIeGnY2wyFcvTNHSej4w7zhbTdkD3RsT94ESc
	YQHTtvkhxYKLSb9yshcxLfIZCSeXbTAxVV+/cJH33dN5aWJGyz9qO1U2AyQk/2X7Oq0A99Y
	BYMwENkNjbsLYudM9h54r4Z6dzaZNRhuv+4LuQt1r2/P2oPoXje/k6c+p17eeaNwSr7cDWT
	YNTY1980ZRJbA00p/J5GMMGhdh786syw/XfqeY99XV7jI0Ijf/kH3dWLBI/ZWtNL0owpJAW
	WxlHz31RYd8iICg3+7c4EYr5xhfeUkbQUI78k8pKrfbcIhJxiRw3RMmdtkTsTlPvpB8reks
	V1zgFSVGuKyZmww5muf+DxNxykRChgBwYChpgkIQPkgbcV66obquPT1fvyZJFNP3w04LGca
	t2vNVS8sfdd3GEme/Gl4u6c+SNIg2Nmug==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_181126_797298_FEF36BE3 
X-CRM114-Status: UNSURE (   8.64  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sort the pin configuration nodes alphabetically in the K1 and K3
pinctrl files.

No functional change.

Signed-off-by: Chunyan Zhang <chunyan.zhang@linux.spacemit.com>
---
V2:
- Place gmac0/1 phy nodes before rgmii in k3-pinctrl.dtsi.

V1: https://lore.kernel.org/all/20261209113116.1460442-1-chunyan.zhang@linux.spacemit.com/
---
 arch/riscv/boot/dts/spacemit/k1-pinctrl.dtsi | 202 +++++++++----------
 arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi | 114 +++++------
 2 files changed, 158 insertions(+), 158 deletions(-)

diff --git a/arch/riscv/boot/dts/spacemit/k1-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k1-pinctrl.dtsi
index 8c57ca05dabd..5cf245703bdf 100644
--- a/arch/riscv/boot/dts/spacemit/k1-pinctrl.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k1-pinctrl.dtsi
@@ -89,6 +89,87 @@ i2c8-0-pins {
 		};
 	};
 
+	mmc1_cfg: mmc1-cfg {
+		mmc1-data-cmd-pins {
+			pinmux = <K1_PADCONF(104, 0)>,   /* mmc1_d3 */
+				 <K1_PADCONF(105, 0)>,   /* mmc1_d2 */
+				 <K1_PADCONF(106, 0)>,   /* mmc1_d1 */
+				 <K1_PADCONF(107, 0)>,   /* mmc1_d0 */
+				 <K1_PADCONF(108, 0)>;   /* mmc1_cmd */
+			bias-pull-up = <1>;
+			drive-strength = <19>;
+			power-source = <3300>;
+		};
+
+		mmc1-clk-pins {
+			pinmux = <K1_PADCONF(109, 0)>;   /* mmc1_clk */
+			bias-pull-down = <1>;
+			drive-strength = <19>;
+			power-source = <3300>;
+		};
+	};
+
+	mmc1_uhs_cfg: mmc1-uhs-cfg {
+		mmc1-data-cmd-pins {
+			pinmux = <K1_PADCONF(104, 0)>,   /* mmc1_d3 */
+				 <K1_PADCONF(105, 0)>,   /* mmc1_d2 */
+				 <K1_PADCONF(106, 0)>,   /* mmc1_d1 */
+				 <K1_PADCONF(107, 0)>,   /* mmc1_d0 */
+				 <K1_PADCONF(108, 0)>;   /* mmc1_cmd */
+			bias-pull-up = <1>;
+			drive-strength = <42>;
+			power-source = <1800>;
+		};
+
+		mmc1-clk-pins {
+			pinmux = <K1_PADCONF(109, 0)>;   /* mmc1_clk */
+			bias-pull-down = <1>;
+			drive-strength = <42>;
+			power-source = <1800>;
+		};
+	};
+
+	pcie0_3_cfg: pcie0-3-cfg {
+		pcie0-3-pins {
+			pinmux = <K1_PADCONF(54, 3)>,	/* PERST# */
+				 <K1_PADCONF(55, 3)>,	/* WAKE# */
+				 <K1_PADCONF(53, 3)>;	/* CLKREQ# */
+
+			bias-pull-up = <0>;
+			drive-strength = <21>;
+		};
+	};
+
+	pcie1_3_cfg: pcie1-3-cfg {
+		pcie1-3-pins {
+			pinmux = <K1_PADCONF(59, 4)>,	/* PERST# */
+				 <K1_PADCONF(60, 4)>,	/* WAKE# */
+				 <K1_PADCONF(61, 4)>;	/* CLKREQ# */
+
+			bias-pull-up = <0>;
+			drive-strength = <21>;
+		};
+	};
+
+	pcie2_4_cfg: pcie2-4-cfg {
+		pcie2-4-pins {
+			pinmux = <K1_PADCONF(62, 4)>,	/* PERST# */
+				 <K1_PADCONF(112, 3)>,	/* WAKE# */
+				 <K1_PADCONF(117, 4)>;	/* CLKREQ# */
+
+			bias-pull-up = <0>;
+			drive-strength = <21>;
+		};
+	};
+
+	pwm14_1_cfg: pwm14-1-cfg {
+		pwm14-1-pins {
+			pinmux = <K1_PADCONF(44, 4)>;
+			bias-pull-up = <0>;
+			drive-strength = <32>;
+		};
+	};
+
 	qspi_cfg: qspi-cfg {
 		qspi-pins {
 			pinmux = <K1_PADCONF(98, 0)>,    /* QSPI_DATA3 */
@@ -110,6 +191,26 @@ qspi-cs1-pins {
 		};
 	};
 
+	ssp3_0_cfg: ssp3-0-cfg {
+		ssp3-0-pins {
+			pinmux = <K1_PADCONF(75, 2)>,	/* SCLK */
+				 <K1_PADCONF(77, 2)>,	/* MOSI  */
+				 <K1_PADCONF(78, 2)>;	/* MISO */
+
+			bias-disable;
+			drive-strength = <19>;
+			power-source = <3300>;
+		};
+
+		ssp3-0-frm-pins {
+			pinmux = <K1_PADCONF(76, 2)>;	/* FRM (frame) */
+
+			bias-pull-up = <0>;
+			drive-strength = <19>;
+			power-source = <3300>;
+		};
+	};
+
 	/omit-if-no-ref/
 	uart0_0_cfg: uart0-0-cfg {
 		uart0-0-pins {
@@ -545,105 +646,4 @@ uart9-2-pins {
 			drive-strength = <32>;
 		};
 	};
-
-	pcie0_3_cfg: pcie0-3-cfg {
-		pcie0-3-pins {
-			pinmux = <K1_PADCONF(54, 3)>,	/* PERST# */
-				 <K1_PADCONF(55, 3)>,	/* WAKE# */
-				 <K1_PADCONF(53, 3)>;	/* CLKREQ# */
-
-			bias-pull-up = <0>;
-			drive-strength = <21>;
-		};
-	};
-
-	pcie1_3_cfg: pcie1-3-cfg {
-		pcie1-3-pins {
-			pinmux = <K1_PADCONF(59, 4)>,	/* PERST# */
-				 <K1_PADCONF(60, 4)>,	/* WAKE# */
-				 <K1_PADCONF(61, 4)>;	/* CLKREQ# */
-
-			bias-pull-up = <0>;
-			drive-strength = <21>;
-		};
-	};
-
-	pcie2_4_cfg: pcie2-4-cfg {
-		pcie2-4-pins {
-			pinmux = <K1_PADCONF(62, 4)>,	/* PERST# */
-				 <K1_PADCONF(112, 3)>,	/* WAKE# */
-				 <K1_PADCONF(117, 4)>;	/* CLKREQ# */
-
-			bias-pull-up = <0>;
-			drive-strength = <21>;
-		};
-	};
-
-	pwm14_1_cfg: pwm14-1-cfg {
-		pwm14-1-pins {
-			pinmux = <K1_PADCONF(44, 4)>;
-			bias-pull-up = <0>;
-			drive-strength = <32>;
-		};
-	};
-
-	ssp3_0_cfg: ssp3-0-cfg {
-		ssp3-0-pins {
-			pinmux = <K1_PADCONF(75, 2)>,	/* SCLK */
-				 <K1_PADCONF(77, 2)>,	/* MOSI  */
-				 <K1_PADCONF(78, 2)>;	/* MISO */
-
-			bias-disable;
-			drive-strength = <19>;
-			power-source = <3300>;
-		};
-
-		ssp3-0-frm-pins {
-			pinmux = <K1_PADCONF(76, 2)>;	/* FRM (frame) */
-
-			bias-pull-up = <0>;
-			drive-strength = <19>;
-			power-source = <3300>;
-		};
-	};
-
-	mmc1_cfg: mmc1-cfg {
-		mmc1-data-cmd-pins {
-			pinmux = <K1_PADCONF(104, 0)>,   /* mmc1_d3 */
-				 <K1_PADCONF(105, 0)>,   /* mmc1_d2 */
-				 <K1_PADCONF(106, 0)>,   /* mmc1_d1 */
-				 <K1_PADCONF(107, 0)>,   /* mmc1_d0 */
-				 <K1_PADCONF(108, 0)>;   /* mmc1_cmd */
-			bias-pull-up = <1>;
-			drive-strength = <19>;
-			power-source = <3300>;
-		};
-
-		mmc1-clk-pins {
-			pinmux = <K1_PADCONF(109, 0)>;   /* mmc1_clk */
-			bias-pull-down = <1>;
-			drive-strength = <19>;
-			power-source = <3300>;
-		};
-	};
-
-	mmc1_uhs_cfg: mmc1-uhs-cfg {
-		mmc1-data-cmd-pins {
-			pinmux = <K1_PADCONF(104, 0)>,   /* mmc1_d3 */
-				 <K1_PADCONF(105, 0)>,   /* mmc1_d2 */
-				 <K1_PADCONF(106, 0)>,   /* mmc1_d1 */
-				 <K1_PADCONF(107, 0)>,   /* mmc1_d0 */
-				 <K1_PADCONF(108, 0)>;   /* mmc1_cmd */
-			bias-pull-up = <1>;
-			drive-strength = <42>;
-			power-source = <1800>;
-		};
-
-		mmc1-clk-pins {
-			pinmux = <K1_PADCONF(109, 0)>;   /* mmc1_clk */
-			bias-pull-down = <1>;
-			drive-strength = <42>;
-			power-source = <1800>;
-		};
-	};
 };
diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
index cb4f4f4e33af..5a8ae84da34d 100644
--- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
@@ -11,6 +11,16 @@
 #define K3_GPIO(x)	(x / 32) (x % 32)
 
 &pinctrl {
+	gmac0_phy_0_cfg: gmac0-phy-0-cfg {
+		gmac0-phy-0-pins {
+			pinmux = <K3_PADCONF(14, 1)>;   /* gmac0_int */
+
+			bias-disable;
+			drive-strength = <25>;
+			power-source = <1800>;
+		};
+	};
+
 	gmac0_rgmii_0_cfg: gmac0-rgmii-0-cfg {
 		gmac0-rgmii-0-pins {
 			pinmux = <K3_PADCONF(0, 1)>,	/* gmac0_rxdv */
@@ -35,9 +45,9 @@ gmac0-rgmii-0-pins {
 
 	};
 
-	gmac0_phy_0_cfg: gmac0-phy-0-cfg {
-		gmac0-phy-0-pins {
-			pinmux = <K3_PADCONF(14, 1)>;   /* gmac0_int */
+	gmac1_phy_0_cfg: gmac1-phy-0-cfg {
+		gmac1-phy-0-pins {
+			pinmux = <K3_PADCONF(35, 1)>;	/* gmac1 int */
 
 			bias-disable;
 			drive-strength = <25>;
@@ -68,16 +78,6 @@ gmac1-rgmii-0-pins {
 		};
 	};
 
-	gmac1_phy_0_cfg: gmac1-phy-0-cfg {
-		gmac1-phy-0-pins {
-			pinmux = <K3_PADCONF(35, 1)>;	/* gmac1 int */
-
-			bias-disable;
-			drive-strength = <25>;
-			power-source = <1800>;
-		};
-	};
-
 	/omit-if-no-ref/
 	i2c1_1_cfg: i2c1-1-cfg {
 		i2c1-1-pins {
@@ -123,6 +123,50 @@ i2c8-pins {
 		};
 	};
 
+	mmc1_cfg: mmc1-cfg {
+		mmc1-data-cmd-pins {
+			pinmux = <K3_PADCONF(132, 0)>,	/* mmc1 dat3 */
+				 <K3_PADCONF(133, 0)>,	/* mmc1 dat2 */
+				 <K3_PADCONF(134, 0)>,	/* mmc1 dat1 */
+				 <K3_PADCONF(135, 0)>,	/* mmc1 dat0 */
+				 <K3_PADCONF(136, 0)>;	/* mmc1 cmd */
+
+			bias-pull-up = <0>;
+			drive-strength = <25>;
+			power-source = <3300>;
+		};
+
+		mmc1-clk-pins {
+			pinmux = <K3_PADCONF(137, 0)>;	/* mmc1 clk */
+
+			bias-pull-down;
+			drive-strength = <25>;
+			power-source = <3300>;
+		};
+	};
+
+	mmc1_uhs_cfg: mmc1-uhs-cfg {
+		mmc1-uhs-data-cmd-pins {
+			pinmux = <K3_PADCONF(132, 0)>,	/* mmc1 dat3 */
+				 <K3_PADCONF(133, 0)>,	/* mmc1 dat2 */
+				 <K3_PADCONF(134, 0)>,	/* mmc1 dat1 */
+				 <K3_PADCONF(135, 0)>,	/* mmc1 dat0 */
+				 <K3_PADCONF(136, 0)>;	/* mmc1 cmd */
+
+			bias-pull-up = <0>;
+			drive-strength = <21>;
+			power-source = <1800>;
+		};
+
+		mmc1-uhs-clk-pins {
+			pinmux = <K3_PADCONF(137, 0)>;	/* mmc1 clk */
+
+			bias-pull-down;
+			drive-strength = <21>;
+			power-source = <1800>;
+		};
+	};
+
 	/omit-if-no-ref/
 	pwm0_0_cfg: pwm0-0-cfg {
 		pwm0-0-pins {
@@ -744,48 +788,4 @@ uart0-0-pins {
 			drive-strength = <25>;
 		};
 	};
-
-	mmc1_cfg: mmc1-cfg {
-		mmc1-data-cmd-pins {
-			pinmux = <K3_PADCONF(132, 0)>,	/* mmc1 dat3 */
-				 <K3_PADCONF(133, 0)>,	/* mmc1 dat2 */
-				 <K3_PADCONF(134, 0)>,	/* mmc1 dat1 */
-				 <K3_PADCONF(135, 0)>,	/* mmc1 dat0 */
-				 <K3_PADCONF(136, 0)>;	/* mmc1 cmd */
-
-			bias-pull-up = <0>;
-			drive-strength = <25>;
-			power-source = <3300>;
-		};
-
-		mmc1-clk-pins {
-			pinmux = <K3_PADCONF(137, 0)>;	/* mmc1 clk */
-
-			bias-pull-down;
-			drive-strength = <25>;
-			power-source = <3300>;
-		};
-	};
-
-	mmc1_uhs_cfg: mmc1-uhs-cfg {
-		mmc1-uhs-data-cmd-pins {
-			pinmux = <K3_PADCONF(132, 0)>,	/* mmc1 dat3 */
-				 <K3_PADCONF(133, 0)>,	/* mmc1 dat2 */
-				 <K3_PADCONF(134, 0)>,	/* mmc1 dat1 */
-				 <K3_PADCONF(135, 0)>,	/* mmc1 dat0 */
-				 <K3_PADCONF(136, 0)>;	/* mmc1 cmd */
-
-			bias-pull-up = <0>;
-			drive-strength = <21>;
-			power-source = <1800>;
-		};
-
-		mmc1-uhs-clk-pins {
-			pinmux = <K3_PADCONF(137, 0)>;	/* mmc1 clk */
-
-			bias-pull-down;
-			drive-strength = <21>;
-			power-source = <1800>;
-		};
-	};
 };
-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
