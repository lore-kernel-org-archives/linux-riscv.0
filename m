Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9DE606A330
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 01:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S0G9TiRS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ultrarisc.com header.i=@ultrarisc.com header.a=rsa-sha256 header.s=dkim header.b=VLPPygfn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TmqRoGCyoCLN5sT/Pcy/cEh7VKfRBe3MYQ72EM3i+nA=; b=S0G9TiRSmhuxv4qqEFbVSMPo61
	nGu0tCsm+ahQG2qf3R6Z6O2ZCy7FMFKkhFhYFfmAYIKj1L9DF5OefdXibq9aXRXI+tT3YTUAXLAfo
	1mlPKHZkgzk1PXHkarFc7nagYID7JS41KHcfw6zaGj3C+yl3d9FmSqVYpmZD4ZDT0wdfCr+8XR1Sa
	KQeyibL5RRuAkY6PC4p4rs/nyag6hb8sve6KZuP+5g7DPc7QJmZLw0zirxv5d7uD207ONI2vzn5bh
	FMNpBqqVh1FopFHtc/YS6X680wjikGBLbgekCNrLcPyzpJjENdHFW0xfIwhu1exPLGtG5jK36BA+2
	fRUvyu4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqaf-00000002s0O-1DQ7;
	Mon, 30 Nov 2026 01:54:01 +0000
Received: from [218.76.62.146] (helo=ultrarisc.com)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqaa-00000002s00-4BTO
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 01:53:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=ultrarisc.com; s=dkim; h=Received:From:Date:Subject:
	MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	To:Cc; bh=vfMVZRncHqUMaBMa445593Ij+AshkNQMrPItwwp9CMI=; b=VLPPyg
	fnSTbCvQTeGRnlZ0anMxf2Br4jX7z4ftxptj6tL8bmqaHwXlZtlqAkP2IyVx597q
	8stn8Wjpk+s9KJhzYxKUN0hL58ShYU9O7VNepY3ymzmXSyBzCw6OfBk+VOLnDvhR
	c1FaknOJmxPmPc3oZW3STgAquzwYiw5EnILuw=
Received: from [127.0.0.1] (unknown [192.168.100.1])
	by localhost.localdomain (Coremail) with SMTP id AQAAfwCnYwUJ1wxrZPAEAA--.2114S2;
	Mon, 30 Nov 2026 09:53:13 +0800 (CST)
From: Xincheng Ji <jixincheng@ultrarisc.com>
Date: Mon, 30 Nov 2026 09:53:01 +0800
Subject: [PATCH v2] MAINTAINERS: Add UltraRISC driver co-maintainers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-ultrarisc-maintainer-v2-1-6e16e8ba081f@ultrarisc.com>
X-B4-Tracking: v=1; b=H4sIAPzWDGsC/22NQQ6CMBBFr0JmbQ1TpIIr72FYlDLIGCmmLURDu
 LsFoysXs3jJm/9m8OSYPJySGRxN7HmwEeQuAdNpeyXBTWSQqVSImIrxHpx27I3oNdsQj5woVd4
 UeYlSZzXE14ejlp/b7KX6sB/rG5mwbq1Gxz4M7rV1J1y9b0L9T0woULR5cUyVpkNWmPNP25uhh
 2pZljfTx19VzgAAAA==
X-Change-ID: 20261110-ultrarisc-maintainer-965d85912a3b
To: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Linus Walleij <linusw@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Rob Herring <robh@kernel.org>, linux-pci@vger.kernel.org, 
 linux-clk@vger.kernel.org, netdev@vger.kernel.org, 
 linux-gpio@vger.kernel.org, Fei Chen <chenfei@ultrarisc.com>, 
 Conor Dooley <conor@kernel.org>, linux-riscv@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Jia Wang <wangjia@ultrarisc.com>, 
 Xincheng Zhang <zhangxincheng@ultrarisc.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, linux-kernel@vger.kernel.org, 
 Xincheng Ji <jixincheng@ultrarisc.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796003602; l=3351;
 i=jixincheng@ultrarisc.com; s=20260922; h=from:subject:message-id;
 bh=KkSmezCG0J4I18rNVED8GgH0XQwu+z7fnPoRRdB7DSI=;
 b=ykQDAhHpQBXuAu3d1EIBsnH7hfe8o+lm8Wpob60LIDwh0gJMl8MgjV2uWMZ9DUo4Q3jyYblXs
 XCJU7uGUC3KBkIT2iIvTeKWpZb+yK6B9YohO8AUNF96/mIEj+1AA/xw
X-Developer-Key: i=jixincheng@ultrarisc.com; a=ed25519;
 pk=n848dcS5D6g0vLad/rjp4Gf/1eedTe1a3pYUrkt2260=
X-CM-TRANSID: AQAAfwCnYwUJ1wxrZPAEAA--.2114S2
X-Coremail-Antispam: 1UD129KBjvJXoWxZry7ZF18CF4xGFyfZw15CFg_yoW5tF4xpr
	4DCF15Ar1kJr15Wan7K3WfAas5Jay0kry5G3WDKw15AF45Kw18JF98Ka15Z3WDuF4UCrZ0
	yw1a9rn7ta18Za7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9G14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4j6r
	4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0
	I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r
	4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628v
	n2kIc2xKxwCY1x0262kKe7AKxVW8ZVWrXwCY02Avz4vE-syl42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26rWY6r4UJwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20x
	vE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v2
	0xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxV
	W8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7sRiuWl3UUUUU==
X-CM-SenderInfo: pml0x0xfkh0wg6xo325dul2uoofrz/1tbiAQAEDmsH1zIAHwAGsb
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_175357_492426_37F57C51 
X-CRM114-Status: GOOD (  11.98  )
X-Spam-Score: -1.3 (-)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Xincheng Ji and Fei Chen as co-maintainers for the UltraRISC DP1000
PCIe, clock, DWMAC and pinctrl drivers. They will share maintenance and
patch review to provide continuity when either is unavailable.

Retain Jia Wang and Xincheng Zhang in their existing entries while
awaiting confirmation of their future involvement, following the v1
review feedback. The new maintainers can take on review work without
waiting for that confirmation.

Link: https://lore.kernel.org/all/20261112-legend-outcast-c2226b5e02a1@spud/

Signed-off-by: Xincheng Ji <jixincheng@ultrarisc.com>
---
Hi all,

This v2 adds Fei Chen and myself as co-maintainers for the UltraRISC
DP1000 PCIe, clock, DWMAC and pinctrl drivers. We will share maintenance
and patch review for these drivers.

Following Jerome's feedback, this revision keeps all existing maintainer
entries. I have not been able to contact Jia Wang or Xincheng Zhang to
confirm their plans. Their entries are retained to allow a reasonable
response period before considering any removal separately.

Thanks to Jerome for the clock-specific Ack and to Conor for offering
to take the update through the RISC-V tree if the subsystem maintainers
do not pick it up.

Thanks,
Xincheng
---
Changes in v2:
- Retain Jia Wang and Xincheng Zhang in their existing maintainer entries.
- Add Xincheng Ji and Fei Chen as co-maintainers of the four driver entries.
- Describe the change as an addition rather than a maintainer replacement.
- Link to v1: https://patch.msgid.link/20261116-ultrarisc-maintainer-v1-1-f58706ae438c@ultrarisc.com
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ccbcdc0799b9..703323f929d1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -21871,6 +21871,8 @@ F:	drivers/pci/controller/plda/pcie-starfive.c
 PCIE DRIVER FOR ULTRARISC DP1000
 M:	Xincheng Zhang <zhangxincheng@ultrarisc.com>
 M:	Jia Wang <wangjia@ultrarisc.com>
+M:	Xincheng Ji <jixincheng@ultrarisc.com>
+M:	Fei Chen <chenfei@ultrarisc.com>
 L:	linux-pci@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/pci/ultrarisc,dp1000-pcie.yaml
@@ -28750,6 +28752,8 @@ F:	include/linux/ulpi/
 
 ULTRARISC DP1000 CLOCK DRIVER
 M:	Jia Wang <wangjia@ultrarisc.com>
+M:	Xincheng Ji <jixincheng@ultrarisc.com>
+M:	Fei Chen <chenfei@ultrarisc.com>
 L:	linux-clk@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/clock/ultrarisc,dp1000-clk.yaml
@@ -28758,12 +28762,16 @@ F:	include/dt-bindings/clock/ultrarisc,dp1000-clk.h
 
 ULTRARISC DP1000 DWMAC GLUE LAYER
 M:	Jia Wang <wangjia@ultrarisc.com>
+M:	Xincheng Ji <jixincheng@ultrarisc.com>
+M:	Fei Chen <chenfei@ultrarisc.com>
 S:	Maintained
 F:	Documentation/devicetree/bindings/net/ultrarisc,dp1000-gmac.yaml
 F:	drivers/net/ethernet/stmicro/stmmac/dwmac-ultrarisc.c
 
 ULTRARISC DP1000 PINCTRL DRIVER
 M:	Jia Wang <wangjia@ultrarisc.com>
+M:	Xincheng Ji <jixincheng@ultrarisc.com>
+M:	Fei Chen <chenfei@ultrarisc.com>
 L:	linux-gpio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/pinctrl/ultrarisc,dp1000-pinctrl.yaml

---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261110-ultrarisc-maintainer-965d85912a3b

Best regards,
--  
Xincheng Ji <jixincheng@ultrarisc.com>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
