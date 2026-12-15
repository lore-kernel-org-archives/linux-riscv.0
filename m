Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13EA4606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 10:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lIA09ZmP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=eCZv5E0z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:CC
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RPv32ySjcE6uiFY1DWnFwna77KUG13xIJe7RkURHapE=; b=lIA09ZmP/m37feUO3pBl+Lzclw
	kWtPjJZVFq9Lcapbnq6ioom2lSsAczH69zeA7QGgDXt/NR0qvPxvUTgkKS1n1aYZwg0n/gRCGS+R+
	HVcWNT+NrdI/7HSEF/9aDnlrZZt82Oc93PGJwfwqNRzUs4BbGwS7ViEqeUkZdl404bvUbvJEQdSp0
	Jelw5labAUE3xPy12eLm7UO0w+HQRWeaRZdzOkZrFs8QSo2QvY24togMVTT+GSZY0t3hjbzwQg0RK
	xOLd05/HyDEI+4thziPNVJ+faRPRuipiMWY2F110CTdLpdbsu81/D1rHdvRJq9VnLJpSb02ZOb8gU
	ewdqoUFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPq3-0000000AA6K-3aBt;
	Tue, 15 Dec 2026 10:32:55 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPq1-0000000AA5m-35JG
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 10:32:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797330773; x=1828866773;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Zjv5DZGsaQ59INeaxHolKiuZPELFDDgSWkpiqmy72HQ=;
  b=eCZv5E0z1xWajXwYoz05mmsS3eBRFVX9LYjEbv3auceOD7NJOvfv0W+/
   Q+N6hTqXz8E8ygJFDxdDwSyli/2g4dmuMSfl3bMNIQiKX8wIocylIPv7Z
   4PTNzpp6MSOcvOIU+8JvOifF5BW4Ljm3htcIHIOBGKSe38QBfzNJk8LOn
   y93TZ3W3oEmf/w1rkJZFJkzdavbqqHxhC/bMv4y3LNdB056D/NhIa48P6
   CKb/cHtF/ZM1lAwLDdl09x+0qQnwKHtSX7G2797Y3Bjj99sertbRd40j/
   wuUQ8DJC0PWYpQ8m4K7gKRF3lEFCvc8jnorAMyB9e6bN7L7bZFyEPqu43
   A==;
X-CSE-ConnectionGUID: 6QOLEHCkQXSQTc+n5U2ObQ==
X-CSE-MsgGUID: ZZjhjwdURIa/V0GDNnlpsw==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; 
   d="scan'208";a="299342906"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 03:32:51 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Tue, 15 Dec 2026 03:32:50 -0700
Received: from hyd-ld-i35088.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Tue, 15 Dec 2026 03:32:46 -0700
From: shravan kumar <shravan.chippa@microchip.com>
To: <conor.dooley@microchip.com>, <valentina.fernandezalanis@microchip.com>,
	<daire.mcnamara@microchip.com>
CC: <robh@kernel.org>, <krzk+dt@kernel.org>, <pjw@kernel.org>,
	<aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <praveen.kumar@microchip.com>,
	<shravan.chippa@microchip.com>, <linux-riscv@lists.infradead.org>,
	<devicetree@vger.kernel.org>, svc-fpga-sol <svc-fpga-sol@microchip.com>
Subject: [PATCH 0/2] riscv: dts: microchip: add Motor Control Kit support
Date: Tue, 15 Dec 2026 16:02:40 +0530
Message-ID: <20261215103242.1039298-1-shravan.chippa@microchip.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_023253_798394_96BFC15C 
X-CRM114-Status: UNSURE (   8.03  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.9 (-----)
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: svc-fpga-sol <svc-fpga-sol@microchip.com>

This series adds initial device tree support for the Microchip PolarFire
SoC Motor Control Kit development board, which is built on the MPFS095
SoM.

  - mpfs095-som.dtsi: SoM-level description covering the memory layout,
    reserved memory regions, eMMC/SD, USB, RTC, system controller, QSPI
    flash.
  - mpfs-motor-control-kit.dts: top-level board DTS that selects the SoM
    and enables UART, CAN, I2C, and GPIO LEDs.
  - Makefile: adds the new board DTB to the build.

Shravan Chippa (2):
  dt-bindings: riscv: microchip: document Motor Control Kit
  dts: riscv: microchip: add initial DT for Motor Control Kit

 .../devicetree/bindings/riscv/microchip.yaml  |   6 +
 arch/riscv/boot/dts/microchip/Makefile        |   1 +
 .../dts/microchip/mpfs-motor-control-kit.dts  |  66 ++++++++++
 .../riscv/boot/dts/microchip/mpfs095-som.dtsi | 124 ++++++++++++++++++
 4 files changed, 197 insertions(+)
 create mode 100644 arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
 create mode 100644 arch/riscv/boot/dts/microchip/mpfs095-som.dtsi

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
