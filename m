Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5CB606A31A
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 06:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xwEKqm1/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=CA+Szmit
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:CC
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3RjSILU5ru/Aqy5vVt1ucTg/fEHs47Psdl93SynI/hY=; b=xwEKqm1/l5jKRkq9oypr/OlaN0
	fjgPy+JmJxqJiepLD9TBZOGJVja7HP2mf+jC2RKqiHjO3JEOoNj+LI8x8EU6EuDQnaOcDgV0jM0Wf
	fxS+1UT5ggtEBedj2R+E/bdlk+cKF+ogYOOfQxkHOh/Ph1n30N8u827jdGrumoJqozTevNax9RL7N
	nX/M/Pj1WkXIxAFyg4BLiHj3L9djCdsrBWfP+933ujSSTUjKMokTH/X3AeJrtG6yofA1IiVQK+0zM
	way9Q+UZ+r7kVyuyv7fOrueAGFlv1XXodzIzf5bizgKzmCL7fn/jbf6WXFRghkKSVQvSyPs3dY1LW
	j5w53Spw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWVT-00000007Exx-3dwE;
	Mon, 21 Dec 2026 06:04:23 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWVP-00000007ExG-28U4
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 06:04:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797833059; x=1829369059;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=YhaFbF16A4iYfm9ETBK5qX3fRmnwtUGEPwSM+5q6sC8=;
  b=CA+Szmit0aHH/aDfoTZ1yfuEH0t0zroipZ8zRfOwK+TghUCh2abVhUBF
   jo1XMHrzKQRBxO8g+2FopCK6AC6WVkWhjmilGgIQoXssqo8RHOnnJ7c2K
   RWrm1mHuQ/3TokbIbdAr/OT4J2D7zfoYZvt1p++IFoRvl3aUygeWXYyJI
   AJVCBHLFB8bU5E2uK15tNO4TW43YZF1ubgsztZieATv7uDWqL0LfY5D+W
   SvBk1FM1fsKS6lcipvwxGeQm3AjO50R4gsYEX3+iBoFyanzMHOLVynw5U
   Pi1MCZIAWRJItTRX3RykSPpSpXCcMHBX3Z7B62goetAaFqvzvBeqQCLfG
   A==;
X-CSE-ConnectionGUID: 7SVtU7xSSC2D2W0ery5yPQ==
X-CSE-MsgGUID: 77aUgFGrQRm/f1QADZpCwg==
X-IronPort-AV: E=Sophos;i="6.29,117,1794898800"; 
   d="scan'208";a="79249480"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 23:04:18 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Sun, 20 Dec 2026 23:04:17 -0700
Received: from hyd-ld-i35088.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Sun, 20 Dec 2026 23:04:13 -0700
From: Shravan Chippa <shravan.chippa@microchip.com>
To: Conor Dooley <conor.dooley@microchip.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
CC: Valentina Fernandez <valentina.fernandezalanis@microchip.com>, "Daire
 McNamara" <daire.mcnamara@microchip.com>, Alexandre Ghiti <alex@ghiti.fr>,
	<linux-riscv@lists.infradead.org>, <devicetree@vger.kernel.org>, "Shravan
 Chippa" <shravan.chippa@microchip.com>
Subject: [PATCH v2 0/2] riscv: dts: microchip: add Motor Control Kit support
Date: Mon, 21 Dec 2026 11:34:07 +0530
Message-ID: <20261221060409.1448973-1-shravan.chippa@microchip.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_220419_793460_DCF380EE 
X-CRM114-Status: UNSURE (   8.80  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.8 (-----)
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds initial device tree support for the Microchip PolarFire
SoC Motor Control Kit development board, which is built on the MPFS095
SoM.

  - mpfs095-som.dtsi: SoM-level description covering the memory layout,
    reserved memory regions, eMMC/SD, USB, RTC, system controller, QSPI
    flash.
  - mpfs-motor-control-kit.dts: top-level board DTS that selects the SoM
    and enables UART, CAN, I2C, and GPIO LEDs.
  - Makefile: adds the new board DTB to the build.


Changes from v1 -> v2:
- Resolved Sashiko AI review 
- Resolved warning: 2 lines add whitespace errors


Shravan Chippa (2):
  dt-bindings: riscv: microchip: document Motor Control Kit
  dts: riscv: microchip: add initial DT for Motor Control Kit

 .../devicetree/bindings/riscv/microchip.yaml  |   6 +
 arch/riscv/boot/dts/microchip/Makefile        |   1 +
 .../dts/microchip/mpfs-motor-control-kit.dts  |  65 ++++++++++
 .../riscv/boot/dts/microchip/mpfs095-som.dtsi | 112 ++++++++++++++++++
 4 files changed, 184 insertions(+)
 create mode 100644 arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
 create mode 100644 arch/riscv/boot/dts/microchip/mpfs095-som.dtsi

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
