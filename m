Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917F0606A336
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 08:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0MYndpZh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5xT0tnx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z3xliin+joKxwgfYjUlUyphG3oRch3fdF6F4mfE9w/Y=; b=0MYndpZhjkXilbpeXAXtzY5J3M
	UzCI0flwXFIr7ZakkwFytZDcZL24dUO0k7LFyIT30rufDY1waaLu3X44+eZdPl9RK2FtdkSS3pnVO
	+m9v8kcgJ1sGEjOl9msmHsJKbNJzvKIp2+b8yFtnaSTmrOkTapi4r+wz3MlyiEeueMUm6y/SidZ/F
	C8G6LTFtg5D5g824NXZo2sPh1T9o6ejIw3ce9xbr9M79brme+vRmI3c7QGFFaBEIoG6tXUolHQTq9
	nHZ171Wt3SgtyQGxLl/EFOZFemVdZVGkfr22TEVEGC3o+HGo9iuvH7FUJ2tUXfGWnfY8/hGRYXkmi
	i6fRJTyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYrQ-00000007Tz2-48Is;
	Mon, 21 Dec 2026 08:35:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYrP-00000007Txc-2mlX
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 08:35:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 43459448F3;
	Mon, 21 Dec 2026 08:35:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797842111;
	b=zvxvfsqhmElCpH7sYnjUObiXCLzI4S3VXFQKPCUd64ERSSRB/yLIoRtK/1lUCgzcN9DZ
	 hbb0H1tXuPyB4D8Y2z3DpalavmedgEX4fNJtuoMG1gfI+CxusHVzRp1++yzOi8lB2tGEv
	 YE9gIHXdoD5Y2daeXZEk9bJe0X7UOPEm9BbGv4JxWHH8Q+UVwOjl2+kMgRdTCu3UjbW9f
	 9YFgjGsCz8aNIwLgKr6lBg06JKorxtaeGSZrgL5Dl4ICfpwtXcOygBpiv6VVkLHlbhx7F
	 qKHmeCcXHb3YRxyXfl6sYzATJqAk268t7K0URfbHP/YM+rBIVdUGnwA0FlrbWdIpmrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797842111;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/wrNu7QYIYE6rCvIi/tvGsLJtGnh227nTP07NhIZnCg=;
	b=ECAxtuvt0QNZ76fJQGUghJIpy8xC/OkM9bcKesemax9kzxwoUVGoRj9g9lYrpiaTFWMy
	 9mw1krVyFNFMxyEonrC628O6ErRL3ADfX5FQ0t4n7VfvQOFvKHusvs1VHIizcW1Zpt2My
	 kqz95ZVjoVTND2PdjALdbvYz3If6bb+svwZFV8yNH0ycRoAU19W4QGJ44ebwSdMcSY0IV
	 72Gg1GPKllbnS3Q5rMpWfnV7SJ2YV3ubSIv0EILp+Jg2p3AmbO51NjcRY+g4E7yHoLG+H
	 UzbZLe/zkAyWgFn5Nn9jyLJlbfgYPRv5jfanOJmLB65jrwpfVUYolyTeuY9DyadYEBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7B1F61F000DE;
	Mon, 21 Dec 2026 08:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842111;
	bh=/wrNu7QYIYE6rCvIi/tvGsLJtGnh227nTP07NhIZnCg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N5xT0tnxL3i/OPK3/0vI23NEE/aDP2027Od9nxKBPibTfwgtpERSOX8RAuNqFz0UA
	 XXPwc8rifqXR2P05I4ZUIs243Oex2RecjVpWjo+JN/5GF40ncCGbTKS/3DzLD2/l82
	 pEeAkcoxU7lzz5WwAcxz50S8kzm8PFdqRSDdlMVkBff1WB4RzUqtMRV+vrEENXCTTv
	 xiE/pq2lXxvo6U+q1W4eHOPklhEGDE/zthR0ZD2d3Er/uAj8szcISg5QeUn/u0kPqY
	 Q99kMFN605BLv4poCO6gNACeC9hbUxUqALTMwUB206PAWaBs/jqoNYpLn5rgOf7Wlb
	 CBLOYn5BnbtNw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0BB7556101;
	Mon, 21 Dec 2026 08:35:10 +0000 (UTC)
From: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:02 +0800
Subject: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP CAN
 controllers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com>
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
In-Reply-To: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797842107; l=3148;
 i=pengshun2007@gmail.com; h=from:subject:message-id;
 bh=sAQOVIGzVygmlwKBmV153Kw4qJvXlVj86SjDJ7xzjxI=;
 b=dettYO7NOc3gsX3wvTowE1ZJVwTj9Jlr8GYzQHTob5DJRQpZSuqzr7Ez6phdIbAFGfniumJ5E
 gp1+pJdtfamBzNebtjEpkmg7o5caF090VwUG5xV1s1v+WQ278enQpHy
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index e89d2cc5ca8c..716c7515d777 100644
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
