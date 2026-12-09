Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6F8606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 11:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M7oBuFlL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=oChUB2u1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YkP4AnP5HigOOCM/VSQsMz6Djt4JCrsXfuBVPzONi0o=; b=M7oBuFlLJDdpLe+bzDJHrHhPr3
	vQF1Q7hWwyjpYObOsD2Cz4cCjm+G6sGqR1VMS5PQl+x2wlDLPlGjR3n05z/uQwwAfhpeCzwlnFlva
	MhVt0BNgZ4H0d5GTvi9uCNnvFXW6ovx89F2adseSeNECDX0NtTIsgpDnroAqqczcilSLfbzIYUZoK
	dtu6pHHZn1jUs8AlOwy0TH0w3OGrEKYMfUKi0QPZBLJC4EQWJ6mGtmmnPxYalTXtOdM/HgZqy19/Z
	E5iuodpYwZuvnUmdqsGvK0F0KImcluFi2oRnYqIBr23/TjTe73+oPDBDLpiJobN6Avaue05FgTN4/
	9dC+DOng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG57-0000000Bthw-2SB6;
	Wed, 09 Dec 2026 11:43:34 +0000
Received: from smtpbgbr1.qq.com ([54.207.19.206])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG53-0000000Btet-3h3a
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 11:43:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796816528;
	bh=O5pR+ckX3AP2Tw8iE8qdDBLO+FU+WeMEx+Cof6Cfmrc=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=oChUB2u1qkymv2rdTXoDGHMW4GOPH9kySTiR1Jz+pjEigqZPLkqoVoj+ZvJFWy/8m
	 RLLJKRIJ9rw/PGMFmRwNbRfA2NEJ8QfHdA1026DQsPudkWbPeSSyQ9u7gtBlos3cm8
	 1iMbm4bk9RwsspEujmnjJlwVOg5BeWpoiDVEb4+o=
X-QQ-mid: zesmtpgz9t1796816521tfd94dfba
X-QQ-Originating-IP: Eu5fnGlLyEHGOwaJPK3peiv+UkeRx3m71+EtqC7kKGU=
Received: from snode5.dc.com ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 19:41:59 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15538986689890869039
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
Subject: [PATCH] riscv: dts: spacemit: sort K1/K3 pinctrl configs alphabetically
Date: Wed,  9 Dec 2026 19:31:16 +0800
Message-Id: <20261209113116.1460442-1-chunyan.zhang@linux.spacemit.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: NtG03y8e8tphi6w86hPBIksCN45NNG3PbnZFYYfWig6Dk77kx9hwtNY/
	WRadI34fMUM2nyHiltAj4c1b8cYLxUyFOp+wiIK8c6b2/xNhwatDhAjaC5XqDJeZp+uL6S1
	jODyIUenh33Kh3qZYdwXWRNfTxhoV8lXkV+qVDo6I64hwgux4Kp9g/Z0de8ly/3E1T4qosX
	0WcCQtK0gwtxVXJ2sdDLQ02u2pWqrH0dpZIVvZcemfVMJaxOeSX/LjQxJTKAlKKi3zuRsND
	anVCIY21yfSnfuZyBanU+GOfPGiPZ2/Sh89WxVw5NyL6XMcPatuxWgg3PrI3mIaOvDb5pKa
	gVlM88kVpsUj5BvC9elY4N2UdeHTtjZ98av2JQveEfitDhPLNkmXAkFXS8WUCABZwn49Gla
	HHBhFqGI5MRD7cCFZROLrMYxsCJyftQJBtLtpye2QAQaGuxkzM7C200c49hkoL3lSNQ0BK1
	s2slLS8Cdec4VCdwsVSYX3f7EKUWADwyVdq237fk6lrgT8K4DlNrh2jQZzjHc0b71Zicuhi
	FOLsQwD2lDsQQl8cF35bfffr+v0okAgEfDSoFXCqUDskbhorhrZY037zGxKqbTXxluOvtqX
	ijf0mdr5rrlReYTknvoWDsjLD56DOYny3rmnsPAzz6xcntpoZEGDrCxgYScniIgN4HTKwwD
	KmIaRDfd4hbYlsVnCR8X1x/RK57dYlPTxraK8K88RbtE5+jCv++Zz34U/sJZQHs0gRZZdrK
	JhkbvUtiz7N1juBIxPYxS0a36sCCPchwTbNzkpRqsQZenKDQuBz1XPuCawaVjoPw7k7EzgH
	mUJ7HnbNZq3Cjpih49iRnsNt+KUCi7lRuPomDOm0+Ip5QKuGmoWJx4EZg5Yi4qOrz91FuIp
	koVC2j0ATl1JMH8XY+RkxgFBe1JLypN0ge78O5x7cEM/f+AOAewRUmZy0AVcNOmHKXrac9+
	JUwnjlO3Wphgiyn0kqALR9oSZmhrkPyN/7uWRs1S7hJRIBc9Wr/NSqIw5HGzZTv2KQHr/+J
	j3E5jaW/OeeCGYB6cno1J5U1VmJzXy+BZF2JO6+lMboWeQZWB1/GWenwxbmw8=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_034331_007767_5692ADAF 
X-CRM114-Status: UNSURE (   8.10  )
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
 arch/riscv/boot/dts/spacemit/k1-pinctrl.dtsi | 202 +++++++++----------
 arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi |  88 ++++----
 2 files changed, 145 insertions(+), 145 deletions(-)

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
index cb4f4f4e33af..daa7cedeb5c3 100644
--- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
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
