Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BBB606A32D
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 17:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KgqUjdJ/;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lfYMjdHs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9TVsagrJzC+hDGuaX/mczaZFi4dUhPoVAkb7XnLJ02o=; b=KgqUjdJ/LBen5Jm58E8rie9Uh0
	o2sLoy+cr8yfwGs8hJBoqSxFRP5PhG/sNY8t+WrL5+JhuvxG2VDh9lStlDc3B1N/iIi+1kIc9Xm5t
	DHt42TMfes2jpzg1kw/HaBZB4KoUNXIyhl+qPyLvF1zELqsSMo143XdT0gvDKbEm9SaqxeW1HG1Bo
	P3C4Gb3u20jyBSf6OQFbneBkvCZgUF1NgFNf9Tu8vBDywcZSCiOMBV9gim8ka7dRrXx294iv4GG3E
	miB9eyDO65Im/MyRwk0KchGTU6lontARAJPt/DZx2DBKW9CjmB0v4lZFzlgX99IQcpgaOVQjHu6Tn
	kQwwMyrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsMR-0000000EWbx-3sHf;
	Wed, 16 Dec 2026 17:00:16 +0000
Received: from out-251.mta1.migadu.com ([2001:41d0:203:375::fb] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsMM-0000000EWUf-15Dx
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 17:00:14 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=qe82oRclf/R2+F8JLrYsUznujOC6Uw9fRL+Ujr9yP1o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440404; v=1; x=1798045204;
 b=lfYMjdHsLWUuWqZf3WZCQQXCBI8Gjsi5bjINuQrL5D4Pge/bbuhGaSgZPVZTC314zMLkAXom
 sCBicuN/9SYLZdxk3Q1yl5epG+xk67uyNZaRZvTM3/EoKEZj/fk1O9A3HpJ9BEClI0oY98fEJDv
 3I2vHDi7KTCI3LR74sTD8ktw=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id a599440933937736;
	Wed, 16 Dec 2026 17:00:03 +0000
X-Mizu-Trace-ID: a599440933937736
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Thu, 17 Dec 2026 00:58:45 +0800
Subject: [PATCH v2 3/4] riscv: dts: canaan: Add GPIO controllers for K230
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-zehuang-k230-b4-gpio-v2-3-e12d4ad43fe9@linux.dev>
References: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
In-Reply-To: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Conor Dooley <conor@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Hoan Tran <hoan@os.amperecomputing.com>, Conor Dooley <conor+dt@kernel.org>, 
 Serge Semin <fancer.lancer@gmail.com>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440336; l=4625;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=qe82oRclf/R2+F8JLrYsUznujOC6Uw9fRL+Ujr9yP1o=;
 b=DGkKsAzIjVC+8DgsUNwL7ywcmLKHbVfVE0P3Vk8NIyBtjenrjSqHh5wCPZdPl5n2/T6zNfDjf
 PijXMFlpvPCBHzewaVEgyI1sg6gDWGzlFjeTyu/HpRPf4Slq4CilZMj
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_090010_545187_DC08B589 
X-CRM114-Status: UNSURE (   6.84  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The K230 SoC contains two Synopsys DesignWare APB GPIO controllers,
GPIO0 at 0x9140b000 and GPIO1 at 0x9140c000, with 32 lines each.

Map the lines to the pinctrl pins with gpio-ranges, so that requesting a
GPIO switches the pad to its GPIO function through the pinctrl driver.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 arch/riscv/boot/dts/canaan/k230.dtsi | 112 +++++++++++++++++++++++++++++++++++
 1 file changed, 112 insertions(+)

diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dts/canaan/k230.dtsi
index 6dcb628a960b..86929ad3c528 100644
--- a/arch/riscv/boot/dts/canaan/k230.dtsi
+++ b/arch/riscv/boot/dts/canaan/k230.dtsi
@@ -109,6 +109,118 @@ sysclk: clock-controller@91102000 {
 			#clock-cells = <1>;
 		};
 
+		gpio0: gpio@9140b000 {
+			compatible = "canaan,k230-gpio", "snps,dw-apb-gpio";
+			reg = <0x0 0x9140b000 0x0 0x1000>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			clocks = <&sysclk K230_LS_GPIO_APB_GATE>,
+				 <&sysclk K230_LS_GPIO_DEBOUNCE_RATE>;
+			clock-names = "bus", "db";
+			resets = <&rst RST_GPIO_APB>;
+
+			status = "disabled";
+
+			gpio0_porta: gpio-port@0 {
+				compatible = "snps,dw-apb-gpio-port";
+				reg = <0>;
+				gpio-controller;
+				#gpio-cells = <2>;
+				ngpios = <32>;
+				interrupt-controller;
+				#interrupt-cells = <2>;
+				interrupts = <32 IRQ_TYPE_LEVEL_HIGH>,
+					     <33 IRQ_TYPE_LEVEL_HIGH>,
+					     <34 IRQ_TYPE_LEVEL_HIGH>,
+					     <35 IRQ_TYPE_LEVEL_HIGH>,
+					     <36 IRQ_TYPE_LEVEL_HIGH>,
+					     <37 IRQ_TYPE_LEVEL_HIGH>,
+					     <38 IRQ_TYPE_LEVEL_HIGH>,
+					     <39 IRQ_TYPE_LEVEL_HIGH>,
+					     <40 IRQ_TYPE_LEVEL_HIGH>,
+					     <41 IRQ_TYPE_LEVEL_HIGH>,
+					     <42 IRQ_TYPE_LEVEL_HIGH>,
+					     <43 IRQ_TYPE_LEVEL_HIGH>,
+					     <44 IRQ_TYPE_LEVEL_HIGH>,
+					     <45 IRQ_TYPE_LEVEL_HIGH>,
+					     <46 IRQ_TYPE_LEVEL_HIGH>,
+					     <47 IRQ_TYPE_LEVEL_HIGH>,
+					     <48 IRQ_TYPE_LEVEL_HIGH>,
+					     <49 IRQ_TYPE_LEVEL_HIGH>,
+					     <50 IRQ_TYPE_LEVEL_HIGH>,
+					     <51 IRQ_TYPE_LEVEL_HIGH>,
+					     <52 IRQ_TYPE_LEVEL_HIGH>,
+					     <53 IRQ_TYPE_LEVEL_HIGH>,
+					     <54 IRQ_TYPE_LEVEL_HIGH>,
+					     <55 IRQ_TYPE_LEVEL_HIGH>,
+					     <56 IRQ_TYPE_LEVEL_HIGH>,
+					     <57 IRQ_TYPE_LEVEL_HIGH>,
+					     <58 IRQ_TYPE_LEVEL_HIGH>,
+					     <59 IRQ_TYPE_LEVEL_HIGH>,
+					     <60 IRQ_TYPE_LEVEL_HIGH>,
+					     <61 IRQ_TYPE_LEVEL_HIGH>,
+					     <62 IRQ_TYPE_LEVEL_HIGH>,
+					     <63 IRQ_TYPE_LEVEL_HIGH>;
+				gpio-ranges = <&pinctrl 0 0 32>;
+			};
+		};
+
+		gpio1: gpio@9140c000 {
+			compatible = "canaan,k230-gpio", "snps,dw-apb-gpio";
+			reg = <0x0 0x9140c000 0x0 0x1000>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			clocks = <&sysclk K230_LS_GPIO_APB_GATE>,
+				 <&sysclk K230_LS_GPIO_DEBOUNCE_RATE>;
+			clock-names = "bus", "db";
+			resets = <&rst RST_GPIO_APB>;
+
+			status = "disabled";
+
+			gpio1_porta: gpio-port@0 {
+				compatible = "snps,dw-apb-gpio-port";
+				reg = <0>;
+				gpio-controller;
+				#gpio-cells = <2>;
+				ngpios = <32>;
+				interrupt-controller;
+				#interrupt-cells = <2>;
+				interrupts = <64 IRQ_TYPE_LEVEL_HIGH>,
+					     <65 IRQ_TYPE_LEVEL_HIGH>,
+					     <66 IRQ_TYPE_LEVEL_HIGH>,
+					     <67 IRQ_TYPE_LEVEL_HIGH>,
+					     <68 IRQ_TYPE_LEVEL_HIGH>,
+					     <69 IRQ_TYPE_LEVEL_HIGH>,
+					     <70 IRQ_TYPE_LEVEL_HIGH>,
+					     <71 IRQ_TYPE_LEVEL_HIGH>,
+					     <72 IRQ_TYPE_LEVEL_HIGH>,
+					     <73 IRQ_TYPE_LEVEL_HIGH>,
+					     <74 IRQ_TYPE_LEVEL_HIGH>,
+					     <75 IRQ_TYPE_LEVEL_HIGH>,
+					     <76 IRQ_TYPE_LEVEL_HIGH>,
+					     <77 IRQ_TYPE_LEVEL_HIGH>,
+					     <78 IRQ_TYPE_LEVEL_HIGH>,
+					     <79 IRQ_TYPE_LEVEL_HIGH>,
+					     <80 IRQ_TYPE_LEVEL_HIGH>,
+					     <81 IRQ_TYPE_LEVEL_HIGH>,
+					     <82 IRQ_TYPE_LEVEL_HIGH>,
+					     <83 IRQ_TYPE_LEVEL_HIGH>,
+					     <84 IRQ_TYPE_LEVEL_HIGH>,
+					     <85 IRQ_TYPE_LEVEL_HIGH>,
+					     <86 IRQ_TYPE_LEVEL_HIGH>,
+					     <87 IRQ_TYPE_LEVEL_HIGH>,
+					     <88 IRQ_TYPE_LEVEL_HIGH>,
+					     <89 IRQ_TYPE_LEVEL_HIGH>,
+					     <90 IRQ_TYPE_LEVEL_HIGH>,
+					     <91 IRQ_TYPE_LEVEL_HIGH>,
+					     <92 IRQ_TYPE_LEVEL_HIGH>,
+					     <93 IRQ_TYPE_LEVEL_HIGH>,
+					     <94 IRQ_TYPE_LEVEL_HIGH>,
+					     <95 IRQ_TYPE_LEVEL_HIGH>;
+				gpio-ranges = <&pinctrl 0 32 32>;
+			};
+		};
+
 		uart0: serial@91400000 {
 			compatible = "snps,dw-apb-uart";
 			reg = <0x0 0x91400000 0x0 0x1000>;

-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
