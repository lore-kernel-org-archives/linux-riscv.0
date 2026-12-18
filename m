Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4C0606A32E
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 17:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ElhRDztp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbRlJ79f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UXmTFQkSrf7XumIkpbt+XmnU0n1CYduUL4ZpoWfqTXg=; b=ElhRDztp9Zixfrwbt0JUIr65GR
	Q+gfuD7a0QcBtWDUEbaHbeGruf1gW+vinNuyQ0ANetCeYKzUbZ58Ir5x9a1yX+6d0q2zecvibHTl0
	3DjwFgdA5EDw9EdFyBB7laLGo8MAvfzplnOpcbja96Jt9OB6Mc7fCGGejpmZslqr/Na/YinF0Gv6a
	jds/tYA1M6uY8wi/aZ/Kr8rzLkfqo/xxzqJjr9zy+h5ocIbaILbtXCxgTbNqqn/BCGdKfofoIVODK
	b2tK6RR1O5DJ9FqmAFxExz/ycgrqEMQLGuGvbZbcNq7iJ2Jv70mTQLD/khoaTMcXLL0zEPlpika3+
	eej9E7qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebux-00000003HrA-0Ksp;
	Fri, 18 Dec 2026 17:38:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebuv-00000003Hqh-2OUp
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 17:38:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1A98D45A5D;
	Fri, 18 Dec 2026 17:38:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797615533;
	b=2xYhVB3kqtl6B8tZVQ5dC/phbl3CeMZH2yWSIbZ9p2xGlWHK5fetwd1yswfEcpsa/uqE
	 btZbaH2dZpWfNdpJsp8dnQXZWbQssAUCnRG231zN7sGz1xXmT/y3NTfZ2DSO8UOGHYdla
	 tpVZ4q0rRg9LHvdwbqKo8oeZlkY/2+x+gJdRZ3IHZTJx2dsXmLV6d1xBSj6Vc0wgcwgDf
	 v+IdfZXSTA1rp0m9AxUoipbFsg1h2Raaskw+tt3VCTRFFdW4xHSXYUHlrLHISI0t2UB5t
	 6gKSP9Wtp+LFlTYHzlP2so+RdXTSTnWFh+eLgBuTRVId+kwDIP2etCirpTvM1z6WQ+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797615533;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=10jxh2+pvaHvB3em8tYAEplUH0WqYvhuxvGjivMregA=;
	b=Ibz6q39bv/D1JE8gT4rHeyQ/nkmUN3VBlPk5OsspjdiURn0p7p/QeEpk7HknKgqNFkCC
	 DpFvgSG6LD/zVDnguH7NiY8lwRqzQll9gIH/99kbnMIpxosHZH+Ue2aeZnvxuU8OYGuov
	 5jRqjZkGvDUQljhTEF8DmRvN8W5i6zO7K/bX1wQjR6o3KyMpO76vZu0CWenroHZhXQGPX
	 nSWu95q9mTxaMZXDODjg6KbU8qBf/VEAsReUGjccabF3t2nEQUWIcfJkf7XNB0W1XFgMn
	 PVQ3YULZQL5pq8N6IHqcxBH9b+y2H6H1P6ngHHUXXIJNqJ5UpZOAloqqGDlcNHOGmaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6A1BE1F000DB;
	Fri, 18 Dec 2026 17:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615533;
	bh=10jxh2+pvaHvB3em8tYAEplUH0WqYvhuxvGjivMregA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XbRlJ79fCST53XRNyrf881un/y9syE6mBhEpDic3REBWx4/LroJeKegda4Pje10OF
	 /yfOsI+boE5Zh+/ZA1x9N8MYGTyYuHzL37tcFGXpAkHJh5xNPbqvGczRprivWayKy7
	 NOaPoilA+kb3VTyZGz7xoliNShf8/4YlWf8xonRUEvOgAbXrP3dm7FUkCQqvS3G5F4
	 2KPWBVR44ylF1m+oeI5mDsK38LKk0B0DMpfjLzOZPab1grsVHtjH9fiRgJAf3K46zD
	 JVHjc2zwIiTnbzDyzdKwTUOK++kcXnMZRvuE+/MTuIcscDuNQIUTbKO7uEvVpVnoiq
	 BV29Hlw9+4sUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E6BC155422;
	Fri, 18 Dec 2026 17:38:51 +0000 (UTC)
From: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 01:38:48 +0800
Subject: [PATCH 2/2] riscv: dts: spacemit: k3: Describe the five AP CAN
 controllers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-k3-flexcan-v1-2-420f5025a676@gmail.com>
References: <20261219-k3-flexcan-v1-0-420f5025a676@gmail.com>
In-Reply-To: <20261219-k3-flexcan-v1-0-420f5025a676@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>, Yixun Lan <dlan@kernel.org>
Cc: Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>, 
 Peng Shun <pengshun2007@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797615530; l=3138;
 i=pengshun2007@gmail.com; h=from:subject:message-id;
 bh=t4sALEel/F1oqchxRLjiud+TrN7SmmNBJo0Man4ePYw=;
 b=UddNPN44A9YSHwQ+8gzOFDPht+8t3e0Lilpfqw8y1YO7AgaNlHtQYbRKziFTmGDASXzW3PN7r
 oeHOj7jTmvgDQeZr/HpJxU6gTQRYqCjRQw0KX/ylMhxlQ7r9wm1s7VJ
X-Developer-Key: i=pengshun2007@gmail.com; a=ed25519;
 pk=PcxB1P611n3ND8UiPiuKGNas9VBq2nchxephyca3YYk=
X-Endpoint-Received: by B4 Relay for pengshun2007@gmail.com/default with
 auth_id=1927
X-Original-From: Peng Shun <pengshun2007@gmail.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: pengshun2007@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peng Shun <pengshun2007@gmail.com>

Add the five FlexCAN controllers in the application processor
domain. Each has a 16 KiB register window, an APB bus clock, a
functional clock and an APBC reset.

Select protocol clock source 0 as in the vendor device tree. The
driver defaults to source 1 if the property is absent. Leave the
functional clock rate unchanged and use the INT0 interrupt for
each controller, matching the vendor configuration.

Keep the nodes disabled so boards can enable the controllers they
route to a transceiver.

Signed-off-by: Peng Shun <pengshun2007@gmail.com>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 60 ++++++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc..716c751 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -1276,6 +1276,66 @@
 			status = "disabled";
 		};
 
+		can0: can@d4028000 {
+			compatible = "spacemit,k3-flexcan", "spacemit,k1-flexcan";
+			reg = <0x0 0xd4028000 0x0 0x4000>;
+			clocks = <&syscon_apbc CLK_APBC_CAN0_BUS>,
+				 <&syscon_apbc CLK_APBC_CAN0>;
+			clock-names = "ipg", "per";
+			resets = <&syscon_apbc RESET_APBC_CAN0>;
+			interrupts = <161 IRQ_TYPE_LEVEL_HIGH>;
+			fsl,clk-source = /bits/ 8 <0>;
+			status = "disabled";
+		};
+
+		can1: can@d402c000 {
+			compatible = "spacemit,k3-flexcan", "spacemit,k1-flexcan";
+			reg = <0x0 0xd402c000 0x0 0x4000>;
+			clocks = <&syscon_apbc CLK_APBC_CAN1_BUS>,
+				 <&syscon_apbc CLK_APBC_CAN1>;
+			clock-names = "ipg", "per";
+			resets = <&syscon_apbc RESET_APBC_CAN1>;
+			interrupts = <163 IRQ_TYPE_LEVEL_HIGH>;
+			fsl,clk-source = /bits/ 8 <0>;
+			status = "disabled";
+		};
+
+		can2: can@d4034000 {
+			compatible = "spacemit,k3-flexcan", "spacemit,k1-flexcan";
+			reg = <0x0 0xd4034000 0x0 0x4000>;
+			clocks = <&syscon_apbc CLK_APBC_CAN2_BUS>,
+				 <&syscon_apbc CLK_APBC_CAN2>;
+			clock-names = "ipg", "per";
+			resets = <&syscon_apbc RESET_APBC_CAN2>;
+			interrupts = <165 IRQ_TYPE_LEVEL_HIGH>;
+			fsl,clk-source = /bits/ 8 <0>;
+			status = "disabled";
+		};
+
+		can3: can@d4038000 {
+			compatible = "spacemit,k3-flexcan", "spacemit,k1-flexcan";
+			reg = <0x0 0xd4038000 0x0 0x4000>;
+			clocks = <&syscon_apbc CLK_APBC_CAN3_BUS>,
+				 <&syscon_apbc CLK_APBC_CAN3>;
+			clock-names = "ipg", "per";
+			resets = <&syscon_apbc RESET_APBC_CAN3>;
+			interrupts = <167 IRQ_TYPE_LEVEL_HIGH>;
+			fsl,clk-source = /bits/ 8 <0>;
+			status = "disabled";
+		};
+
+		can4: can@d403c000 {
+			compatible = "spacemit,k3-flexcan", "spacemit,k1-flexcan";
+			reg = <0x0 0xd403c000 0x0 0x4000>;
+			clocks = <&syscon_apbc CLK_APBC_CAN4_BUS>,
+				 <&syscon_apbc CLK_APBC_CAN4>;
+			clock-names = "ipg", "per";
+			resets = <&syscon_apbc RESET_APBC_CAN4>;
+			interrupts = <169 IRQ_TYPE_LEVEL_HIGH>;
+			fsl,clk-source = /bits/ 8 <0>;
+			status = "disabled";
+		};
+
 		spi0: spi@d4040000 {
 			compatible = "spacemit,k3-spi", "spacemit,k1-spi";
 			reg = <0x0 0xd4040000 0x0 0x30>;

-- 
2.56.1



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
