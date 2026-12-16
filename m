Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 427B4606A326
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 17:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kvyJQeqV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=SobQrPGO;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ojAbGgde
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GpVyX6O7vbOq0xJrDi8uJBPuq9rNHsO/y78wG5LCFpo=; b=kvyJQeqVwPXCElxGvnNMjfQmrO
	LXIej2+fpXzljylTEhdfN5vzvDpeQT3q3HoqIkfaVNMXZMhjleWusb5KndIrwIxa6KG6W2KI3m2IB
	o0roajirQ2wUuSOGE0mowlbH8huBQQWRW9zDl9OrDtKNMW6KWIMPhHle7L8HR/kEd0NFmsIZrURIe
	13dAULI5S/k6rkasogyO70XOvAOe/pQgUunj8QAMoOQYLAWnRiVecgQJPq5Evu5sTA8aDnA3BcRai
	/B/zhTI0MIYa3WErf//HFgVASpY6a8Nkpj4F92j7wYy3VSziFYtk+fejEooIdgiibN5xzg3GkdYZo
	2O89mxHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsNl-0000000EXP2-2iG2;
	Wed, 16 Dec 2026 17:01:37 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsNh-0000000EXMa-46cJ
	for linux-riscv@bombadil.infradead.org;
	Wed, 16 Dec 2026 17:01:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=1bD0VGQY7a+34odjg+zKnHy2ufO6y+a37T3W78k+guk=; b=SobQrPGOUb4NiSOR9oAWrsZgx4
	n74rMZGJSrEQMqDuPO70Rj76+Yi12M2Spl6UG/uFDHp4wV+NwHcYPnKr3SvtmMQG8VzEugj/50Tzy
	eRKFx9b5PTOLjpV4o+PyPnYNQGxDgqzGpCVNTNt3bn9x/3AYAS7BjxZhscQ5chiuUdwrM1qocmlZA
	OVapqr2y/E05qonHm+cI1xRDRRQSOzqWMooM5pEjgjBVE05/56qxD1vYXgEDP+SrWZ5O2y/alTbIm
	mn6GJxHkQCBzBkr5lb/MtMoNrFQ7L6/CVRfEK3ZG/2mnQo3HJio/AvJRzlk5ukR8EsPnPwRmIr62W
	hG2S2kyA==;
Received: from out-57.mta1.migadu.com ([2001:41d0:203:375::39] helo=mta1.migadu.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsNe-00000006mTO-0fF7
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 17:01:32 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=ldxYdPoxa6k2zsFL47+vlusWKnCeWk+2XDm4jxWksGg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440486; v=1; x=1798045286;
 b=ojAbGgde15fe4VEafBi+HJsrdlq0NzXWyGvHIZNtOQJ05P6mksfMqNPlHa3sWxvWvIj25fjs
 2gXEjGxxE68UP8F4kyO/sTRKcEh37aIuge0fb0Tlmu6qgeBLgAmP8yssVU8sDrxwc6j8g91L8m7
 jygfefdS5ZOBhPWaOt9MMCFs=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 017eae86e7dca452;
	Wed, 16 Dec 2026 17:01:26 +0000
X-Mizu-Trace-ID: 017eae86e7dca452
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Thu, 17 Dec 2026 00:59:51 +0800
Subject: [PATCH v2 4/4] riscv: defconfig: Enable K230 clock and pinctrl
 drivers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-4-c22810a91272@linux.dev>
References: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
In-Reply-To: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ze Huang <18771902331@163.com>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Xukai Wang <kingxukai@zohomail.com>, 
 Troy Mitchell <TroyMitchell988@gmail.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Ze Huang <huang.ze@linux.dev>, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440410; l=955;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=ldxYdPoxa6k2zsFL47+vlusWKnCeWk+2XDm4jxWksGg=;
 b=SuwsEkwVhMEIXza95ljdaJWCwUBWbJ/CT/1fdNnbwuAw3W0RDQPcD2G3PYa89Z16YF5FDAut7
 ScNXNfCDlrFDMTI3fuNwfMD4ejd2fHoTNI5aJXvkODwxkrK7cY7fB1g
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_170131_291990_D918F970 
X-CRM114-Status: UNSURE (   7.30  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

K230 pin controller gets IOMUX APB clock from K230 clock controller.
Build both drivers in so pin controller can probe with default riscv
config.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 arch/riscv/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 04ae305d5511..3178077df04a 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -167,6 +167,7 @@ CONFIG_SPI_PL022=m
 CONFIG_SPI_SIFIVE=y
 CONFIG_SPI_SUN6I=y
 # CONFIG_PTP_1588_CLOCK is not set
+CONFIG_PINCTRL_K230=y
 CONFIG_PINCTRL_TH1520=y
 CONFIG_PINCTRL_SOPHGO_CV1800B=y
 CONFIG_PINCTRL_SOPHGO_CV1812H=y
@@ -255,6 +256,7 @@ CONFIG_VIRTIO_PCI=y
 CONFIG_VIRTIO_BALLOON=y
 CONFIG_VIRTIO_INPUT=y
 CONFIG_VIRTIO_MMIO=y
+CONFIG_COMMON_CLK_K230=y
 CONFIG_CLK_SOPHGO_CV1800=y
 CONFIG_CLK_SOPHGO_SG2042_PLL=y
 CONFIG_CLK_SOPHGO_SG2042_CLKGEN=y

-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
