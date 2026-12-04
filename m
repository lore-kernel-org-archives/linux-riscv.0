Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49223606A33E
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 06:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=COl6zS40;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=EGpTydrV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=uqOF4jK5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sySlYzwmqHrhbZe0kAZ4Ys+wZHPpNeZ2Gu1mCpj7b+8=; b=COl6zS40EMz5zaqV7CiztvdFTu
	5yJctJacW5rKvGSUDGQpcMMTQhmt4MXy6DpsTEhE/HkTQ2lX6CBqkbN7hyDe8l8WvSb6g3Nn/9vrZ
	deCrRnauY235G+bgCViVVo6BqBySX9aWWNjjnNjMmrfKQUOWMhlKLlRoJuhYpePY/OEPGJkb2aNdH
	oZPQK09UDypZ4p3zyT+ouCo2AJMGT6PpzQNSa9207xYj+0vpi6ypc93AhDKbe0JxvVi/tETUFstqC
	zXAAWSTl+K/cm4S/uF9+ZTjVa+0V2WqL6JVXQ8+0YXEMYCtdfBYyUo14LGYPfD1P9u36aTarJOOA2
	5/efS2Kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMNX-0000000Gk4H-3vKp;
	Fri, 04 Dec 2026 06:02:43 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMNU-0000000Gk1w-0Emx
	for linux-riscv@bombadil.infradead.org;
	Fri, 04 Dec 2026 06:02:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=OcHVUL7P1GwI55y+KcQ25pDcVmyywWRaeaEaruoT1sA=; b=EGpTydrVexLAkQ7cbRsYrUPBh0
	Ympmf7LxHw8Vbs3uj2pMIxfZlm8DqFBuOI53/HRAq8Ze4DJvzG/LECwbV+SqNA8WQJxSRfuDjoh43
	dwpY6K9vj141t2Aoa5VH6T3T35YvFJ93WWHGTWz7snQu5nOnbV7M0hBwA4yNq5apaJyVZzIeo/cbB
	6d9kLibQCapkhsh168T8saTAx7hocTNkwQQvuMG5aAdmBd06MP8Yurw/UvZCVI/4YX33GpBb77OEQ
	igL6tMwdcYF7heG2uVhJWsEPx7llM5JUH73FxMs6iD2SeErboVhDbGNPKA1cmtTcGLtBMIonKQabi
	KZE4sn+w==;
Received: from smtpbgjp3.qq.com ([54.92.39.34])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMNN-0000000E1dC-00Fy
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 06:02:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796364118;
	bh=OcHVUL7P1GwI55y+KcQ25pDcVmyywWRaeaEaruoT1sA=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=uqOF4jK5PtYzhHdizgzB+xAvusihr2MehOy16qbxcfBt0inpOwTmOFrI2vCMkNyAT
	 Ai5rb0F8cjvlwh/MUejQvAyu3DybUCFvmbVG0knbwVDapCX6dqj1YHBlW9jZmnr1GS
	 Bu40PAGOsNJ/Q+/uYXA+FGfFY6uHCwgZyiS4xin0=
X-QQ-mid: zesmtpgz8t1796364116tf8fc6896
X-QQ-Originating-IP: runBg+002fD7zF8ch7ojoDFxuUs/9i6akVlzB8+7QSQ=
Received: from = ( [183.48.244.222])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 14:01:53 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5069307111577790227
EX-QQ-RecipientCnt: 18
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Fri, 04 Dec 2026 06:01:34 +0000
Subject: [PATCH v5 4/5] riscv: dts: spacemit: Add the K3 APB timer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-spacemit-soc-timer-v5-4-c863b6ffc645@linux.spacemit.com>
References: <20261204-spacemit-soc-timer-v5-0-c863b6ffc645@linux.spacemit.com>
In-Reply-To: <20261204-spacemit-soc-timer-v5-0-c863b6ffc645@linux.spacemit.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1484;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=JChpqalPA/ZDgJGHsR+bgD7AcQUT3Yyo3PUJcXmqVCU=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNlC4bZz51uU3TF7c5s5k10/j8GAqeaUz3JR1cOVmW231
 yVJ7+LpKGVhEONikBVTZOl+wLOtwCfKtkCg0BdmDisTyBAGLk4BmAjPbkaGxf7rK5X23hDPkfd9
 sn3y5qKUE7np5/rYflz48lTn2Z5Qbob/xX2MwnxH0w7NbdLk7/7uuNdncbFS9fTl7us/XJw7e+t
 mPgA=
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: Noy+ibaQGaj1UNoj2QF5aeaWaP+ccRTyg81FWIY4J4A8FiPKPGgQYazG
	kYxWf0dR74o0+i7gzKKM/SmuRu2O3niYnzj1ZieRPyZ0+w/9c8kupfguePb2mYscbFnieas
	gAf5Sczz+bLXonfzQ6B+F9rxlKS8zKEXKDMKaESgJJ/BgCCQWKAUIXKZd4XPi5VanEv8mFW
	yFQBX9y9p5ff5IYh6lc3gMGC5KeK+Tbzf2559W6HKXKaKkTqEQsSsneLD1ri0nFVHkvvIg+
	X+9YB1KbzhRxu03SC4zv2I4e5O/BZ8EhjgYM3Y9NylA/VHCxeJBqFa4/YIko261/uZ2YB7P
	KqT7dsa19udQIIfId6IsVqcGcnepHcR/Fk8yEke47dNQsrwTK5zDTl83ZlbdIEStVqDPrpf
	3jY8yQXYTF9vajsPJRz8/FfHm9ow0kJ8ZJmkEdRCepMCwEv5S6N00f10QbASbMBo9ilBlZt
	e/UitsaEFrfL6enynR5Y690AJ/6OazlBPOMDQDVvCIooG8gTvBqjggtg8oik5qsTQP/x40Y
	FBmyDlcxTzmL7ja79/tPdjES1pw/VbDWl18KVs3dsxtdaNvAar70n3+g7FjU9iuOx8tLfjY
	AjqDORp3E2mDfhOPUfw7lkanS/ikMFgGPeux4eQmVKwdsSVD+E8HoktPjnuaRHz1qb8tHtd
	D+disVUP3X1oGoOZFYHC+igY56KTgrVovmE3iluvLbEalBCE3+wyb2jIEDJmSC3/SUIOQUR
	mtPS2oPsgF+FQNAks9WgheCA5AxlA1w2DbImMUrz57O+tGzI+N4ZE6toTNxSuEsRq8wAR7w
	QNLrvzXUcY11t+TY33tMCTjl7f83EWcXqmmJcxrDcUNEhKiW4+swECy8hw99tjCVRgtTWoo
	Ty8/vcTiUsXvQFSTcTL9SfuGDeDpGtUupR62sMOCyPFy/YyiQgfPWNVWI7ImQbUIyj/7H3G
	0OSoIat/+Z8vCmLN9AoG+80mIh+0TwLfzvkEhrS4svdV3KJ1MdvLaYp0SpuzeF37trXl0ET
	lkETH2IjEIAdcg+fAoyNYxFkx/KTAwwtKkDMEshw0h3qdi7oMPMWOWYdrFHps/92CwolEmn
	cXVrtZMJ5//sZ9xXAIOen7j/lDbEviLvku7o63OwX5BJvqU7aZVQ1Xx6PVUaOZK0A==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_060236_398091_3EE2BF16 
X-CRM114-Status: UNSURE (   8.24  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, Iker Pedrosa <ikerpedrosam@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the APB timer at 0xd4016000 and its counter 0 interrupt so it can
provide a shared clockevent. Select the oscillator-derived 1 MHz input
and connect the functional clock, bus clock and reset.

The register interface is compatible with K1, so use the K1 fallback
following the K3 compatible.

Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
Reviewed-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8c..7c78fce0ebec 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -777,6 +777,18 @@ syscon_apbc: system-controller@d4015000 {
 			#reset-cells = <1>;
 		};
 
+		timer1: timer@d4016000 {
+			compatible = "spacemit,k3-timer", "spacemit,k1-timer";
+			reg = <0x0 0xd4016000 0x0 0x100>;
+			clocks = <&syscon_apbc CLK_APBC_TIMERS1>,
+				 <&syscon_apbc CLK_APBC_TIMERS1_BUS>;
+			clock-names = "func", "bus";
+			assigned-clocks = <&syscon_apbc CLK_APBC_TIMERS1>;
+			assigned-clock-rates = <1000000>;
+			interrupts = <26 IRQ_TYPE_LEVEL_HIGH>;
+			resets = <&syscon_apbc RESET_APBC_TIMERS1>;
+		};
+
 		uart0: serial@d4017000 {
 			compatible = "spacemit,k3-uart", "intel,xscale-uart";
 			reg = <0x0 0xd4017000 0x0 0x100>;

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
