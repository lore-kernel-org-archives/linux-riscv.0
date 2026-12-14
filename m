Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD57606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 11:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H9Uheh7w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSHuVlwB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H0WKBu2rcS07vq7WxNN2boaqFGnkMM56GBVze8hMAp8=; b=H9Uheh7wAq2zzMM1zYHHUtCn0q
	wZauDTaPqgQmp3tuyNs29IifK8BrzDuMFNXOmhpCw/SarWRW2MeSrv4obkWqOYhkYYOesWH7HP6+D
	fbHkn0XdjefFKi9avB4WByMxYOpgb06BM2e022teMo1xYe6v+JQuSAw82v45piRxl7HcUkr8l99Ii
	kCnX2w5Tf8y6rS3Sj8zzvj892yswKDA8lFK9U+0MKnn3hLco5rDtajJ424tbvTtsFfk3zdQgWIbeW
	cHW+4e2JSsBgAutrQbNi8U/YSypWWaiAdwAvHZorS2sTqgQ4EhvEKvnO/88H4kLVreuXYpnBitKQy
	y2RVSWvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Sm-00000007Oat-11pV;
	Mon, 14 Dec 2026 11:43:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Sj-00000007OYU-2hoI
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 11:43:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4A698447B2;
	Mon, 14 Dec 2026 11:43:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797248605;
	b=ljsR4SJK/ngJKu56pab30lBb1a9ohLAZeDVQUZYf/pTBUl6pMBJQNW511BKVG0bo0FUr
	 zVExJEDSj48CYSP2V/tOFzvZXnjY7XKNT1JUWv13Ijniw84ef23ZelKga8kCEQnEKsMjL
	 qmV0KlUZS0Aq5oQ3HUmOFHDud2Mjk5nooLvhXAi5oLslWNnroafMvS8Abx4hmVxM02/Cd
	 bMGTaz1AsznpaA14FgF/bZBcmrm/Ayikk2rDcvvk04sDBUd9ubg3MDpgHSWTgGkyK+Thi
	 K3nfUkuIx6UJQpNxknEEztVfykL0V18X5bKOIw2YDC/gP6zZwY4T/jSFusE7CfLPdJA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797248605;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=G3DqfY2C74nAVn4Yv07Gu5cQSSJ5yZzLw1v5Ql3e2io=;
	b=YrdlJ0PAOb8mGbeI47gJOuvGtYh9FGYuJ3NY2mX8ZONhFD9ZP+Ex2ZwuNp+s4DwCfRo3
	 LG2XTYDwx9F90rhl+VoQ353H2+TSPxI0cKYN1ENo2SswteFRLu2bs937UfSNg7Hobv+s0
	 bSGjLCz0zB5n9Rb83nE7GqklQkNbz7/v5afFhTbt4iD2aWpcJN5kLzDFkMnmdTINEFbc1
	 6yabwJcSS1f887xwBuRWCKaOh5YVMiOkRcdjB579vprxSejDJHP2gaphGCGj19LMaHfiH
	 dxq+bfEjL7bg2TUhjt0Jx2VBmDEdLHOYmzrCzQWtnZ+WhraDFLTO0GucIQ7RxPpwPPA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D07601F0156B;
	Mon, 14 Dec 2026 11:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248605;
	bh=G3DqfY2C74nAVn4Yv07Gu5cQSSJ5yZzLw1v5Ql3e2io=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BSHuVlwBCDavRiEc1tVd2Of2dKWYo1S861jdAstNe7KilAgoEaqicyy8OUIsgB3Ie
	 uNCBegSVI4u8QzzR+mUY+Jj8J9LvE47PpDFL59pZLBLRK4699ymgIqkMq+s14wT1+r
	 gT0L4UKa0CLyuzSqxLbRuXomrDOywqiPbVaE9tWG0Ro96B2aWN4eP5/WEiMrhyVMbC
	 HvqtcM7wLEEFaapiV5+J3j8L8YCmtX8JMSU0vZ41QxH3mSuFaJ34JeK3DI3iGkVfi7
	 aNPS06Ul7Iewwh36q/cjSH5bLq+5QNPocb7FZSkM50SJfMt83EhDGcj3f26lIQe1wS
	 FTLWlOy//bCXA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6045553B65;
	Mon, 14 Dec 2026 11:43:23 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 19:43:19 +0800
Subject: [PATCH v5 11/12] riscv: defconfig: enable A210 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-a210-scmi-v5-11-11697f355c38@iscas.ac.cn>
References: <20261214-a210-scmi-v5-0-11697f355c38@iscas.ac.cn>
In-Reply-To: <20261214-a210-scmi-v5-0-11697f355c38@iscas.ac.cn>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Samuel Holland <samuel.holland@sifive.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Anup Patel <anup@brainfault.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Michal Simek <michal.simek@amd.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Michal Wilczynski <m.wilczynski@samsung.com>, 
 Icenowy Zheng <uwu@icenowy.me>, Inochi Amaoto <inochiama@gmail.com>, 
 Yao Zi <me@ziyao.cc>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Vivian Wang <dram+linux@dram.page>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Paul Walmsley <paul.walmsley@sifive.com>, 
 linux-serial@vger.kernel.org, Han Gao <rabenda.cn@gmail.com>, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797248598; l=2127;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=WaVlv+/XxU+r5Hh46lmPVEE/dzLzvuuydE6IvD4gFl4=;
 b=FMLmQPUXXL3KtOD+AfxOpeHJDCpaNMSui6u6B/7SE01BXQ5BROOH9nSngLj7q0+jU4aaOGvl/
 pX6VycPUpowDNsdP/TvCJ1LurSP2pqT//R2A9fjPuAD4GmAdobUwH1f
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: gaohan@iscas.ac.cn
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UPPERCASE_50_75,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

Enable the A210 pinctrl and mailbox drivers, SCMI and the SCMI clock
driver. The SCMI mailbox transport and reset driver follow SCMI by
default.

The A210 has 10 UARTs. With the default of 4, UARTs beyond the 4th
don't get a fixed ttyS index and end up in whatever slot is free. Set
SERIAL_8250_NR_UARTS and SERIAL_8250_RUNTIME_UARTS to 10 to keep the
index stable.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 arch/riscv/configs/defconfig | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 383fdd07a99f..05c7e64bfd38 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -34,6 +34,7 @@ CONFIG_ARCH_SUNXI=y
 CONFIG_ARCH_TENSTORRENT=y
 CONFIG_ARCH_THEAD=y
 CONFIG_ARCH_ULTRARISC=y
+CONFIG_ARCH_ZHIHE=y
 CONFIG_ARCH_VIRT=y
 CONFIG_ARCH_CANAAN=y
 CONFIG_SMP=y
@@ -112,6 +113,7 @@ CONFIG_PCIE_STARFIVE_HOST=m
 CONFIG_DEVTMPFS=y
 CONFIG_DEVTMPFS_MOUNT=y
 CONFIG_SIFIVE_CCACHE=y
+CONFIG_ARM_SCMI_PROTOCOL=y
 CONFIG_MTD=y
 CONFIG_MTD_BLOCK=y
 CONFIG_MTD_CFI=y
@@ -150,6 +152,8 @@ CONFIG_KEYBOARD_GPIO=y
 CONFIG_KEYBOARD_SUN4I_LRADC=m
 CONFIG_SERIAL_8250=y
 CONFIG_SERIAL_8250_CONSOLE=y
+CONFIG_SERIAL_8250_NR_UARTS=10
+CONFIG_SERIAL_8250_RUNTIME_UARTS=10
 CONFIG_SERIAL_8250_DW=y
 CONFIG_SERIAL_OF_PLATFORM=y
 CONFIG_SERIAL_EARLYCON_RISCV_SBI=y
@@ -169,6 +173,7 @@ CONFIG_SPI_SIFIVE=y
 CONFIG_SPI_SUN6I=y
 # CONFIG_PTP_1588_CLOCK is not set
 CONFIG_PINCTRL_TH1520=y
+CONFIG_PINCTRL_ZHIHE_A210=y
 CONFIG_PINCTRL_SOPHGO_CV1800B=y
 CONFIG_PINCTRL_SOPHGO_CV1812H=y
 CONFIG_PINCTRL_SOPHGO_SG2000=y
@@ -257,6 +262,7 @@ CONFIG_VIRTIO_PCI=y
 CONFIG_VIRTIO_BALLOON=y
 CONFIG_VIRTIO_INPUT=y
 CONFIG_VIRTIO_MMIO=y
+CONFIG_COMMON_CLK_SCMI=y
 CONFIG_CLK_SOPHGO_CV1800=y
 CONFIG_CLK_SOPHGO_SG2042_PLL=y
 CONFIG_CLK_SOPHGO_SG2042_CLKGEN=y
@@ -264,6 +270,7 @@ CONFIG_CLK_SOPHGO_SG2042_RPGATE=y
 CONFIG_SPACEMIT_K1_CCU=y
 CONFIG_SPACEMIT_K3_CCU=y
 CONFIG_SUN8I_DE2_CCU=m
+CONFIG_THEAD_TH1520_MBOX=y
 CONFIG_SUN50I_IOMMU=y
 CONFIG_RPMSG_CHAR=y
 CONFIG_RPMSG_CTRL=y

-- 
2.55.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
