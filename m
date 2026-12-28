Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F091B606A337
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 01:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NBR39hZ9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=IaLhdXiG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=esLv+YyMQDpDh6wGKCP36l4z6OLhDvD8Z4aYP26cEQw=; b=NBR39hZ9NtDU0QGnp3XIPJEtyc
	ueng06Bz8lQGFavZ8n4dMp6Ek0KVujFGetmvk5XOTINJkpbIfDYXtM5HPRvXbJZgLb/46nkxdlPnv
	00kmnT2F6LGyK5IC+1+jgNb5qJfFB9+V0lBzi42GaEQ+VRlG8a7RfFo8GlVadZQO8JRMuE6xhTu97
	dZb+fP43Quku8Jz8Oka9cy4YX9DL5orkvYjl5nsZk21kohjoLCbZuD9zoSp7U9ofaj4bgLYi8qT7d
	msNVtEkeG+aCBkXvUsoKHUpNp0bjptGFuHt4XZ0WPLVvwq7y3EW9+EQiZABdROqOZfcbkAPiWNijr
	IsILP8wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzUo-00000001Pf4-1CR5;
	Mon, 28 Dec 2026 01:25:54 +0000
Received: from mout-p-103.mailbox.org ([80.241.56.161])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzUl-00000001Pei-3RYz
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 01:25:53 +0000
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jyJZ15mqXzKnGg;
	Mon, 28 Dec 2026 02:25:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798421146;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=btARFPtd6/TC3p5uTOPj2KgleflFSxrUrelRQDl9Fig=;
	b=IaLhdXiGdh4O+KJXtrqYBvtFtLA8YEokMFaqSj/oCm3R+2yJPsuDKJtSl6jRKnmr6LG8si
	oE0IQI8+3/jslesQIoB6SJuRHFlnwDyxbRNP9WD2r5jYxES9BIcZ/ENkFXoMqHg/ZcshaA
	NWZIsXK8vKkZcQ90K0mzWSwjnGcbIX7SSHUHTfW6Sa1J06NdImgdgY9SfzYbrA5/3Ji+AD
	FanVTqFIZMTFcSXQG5KSqcpSk6kYKmla97t3iFkQIT7R4ghIgwm+/92hz9nhjAZvau2L5t
	opMmjuMtsEQS7NiJEDQCH5dcx8H66VLINUIk538+J6xXU0pwcRfgOFYV802pwg==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Subject: [PATCH 0/7] media: sophgo: Add SG2000 MIPI CSI-2 and ISP RAW
 capture support
Date: Mon, 28 Dec 2026 09:24:55 +0800
Message-Id: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAGe6MWsC/zWNzW7DIBAGX8XiXKplbcPGqqq+R5UD4MWlCqEFO
 4oU5d1Lfqo9jfTtzEVULpGrmLqLKHyKNeZjA/XSCf9ljwvLODcWCKgVYi/rggAgvU1crCQISDg
 y7bwX7eencIjnu+9z/+C6uW/2603yXBT+3VpofcxE4lrtPTR1b8+Olm74T81brnKzZR3kSUmQt
 h80KYUOtPlINh5cPr/msrzf9M5Wlj6nFNepI+P0zoyjD3MPAZBCO0K0Jii2RNDrYGYisb9e/wA
 y5lNPCgEAAA==
X-Change-ID: 20261223-sg2000-camera-80f2825e89cc
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Shuwei Wu <shuwei.wu@mailbox.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798421138; l=5679;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=WA2NTa1l7tMwUZCL3iYwEjpeSKACM+GlfUupo89lqaA=;
 b=4T897rRxjRfSUHuq3KGVJT5/p149970/27TZGz9QPxdrJlVr2uJQQniYCgNTqDvs0sAohvsdr
 i8O4BfcGDIsDmaBm6UBnae/jcO+aESJy7XPN6cu0tqlDM2kwUSVHpO0
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-ID: b7c171d339bdd336ef1
X-MBO-RS-META: i37fuiip5bjgtxpnjcabyjyiop3t5ffd
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_172552_149823_D27F6AAB 
X-CRM114-Status: UNSURE (   7.41  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.8 (---)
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds Devicetree bindings, V4L2/Media Controller drivers,
SoC Devicetree nodes and a Milk-V Duo S camera overlay for MIPI CSI-2
reception and ISP front-end RAW capture on Sophgo SG2000 SoCs.

Hardware overview:

        Sensor 0                        Sensor 1
           |                               |
           v                               v
+-- CSI-2 receiver -----------------------------------+
|  +-----------------------------------------------+  |
|  |                    PHY TOP                    |  |
|  +-----------------------------------------------+  |
|          |                               |          |
|          v                               v          |
|  +---------------+               +---------------+  |
|  |  PHY 4L wrap  |               |  PHY 2L wrap  |  |
|  +---------------+               +---------------+  |
|          |                               |          |
|          v                               v          |
|  +---- MAC0 -----+               +---- MAC1 -----+  |  +---------+
|  |  CSI-2 ctrl   |               |  CSI-2 ctrl   |  |..| VIP_SYS |
|  |       |       |               |       |       |  |  |  reset  |
|  |       v       |               |       v       |  |  +---------+
|  |    MAC top    |               |    MAC top    |  |
|  +---------------+               +---------------+  |
+-----------------------------------------------------+
           |                               |
           v                               v
+-- ISP ----------------------------------------------+
|  +----- FE0 -----+  +---------+  +----- FE1 -----+  |
|  |  CSIBDG0 CH0  |  |         |  |  CSIBDG1 CH0  |  |
|  |       |       |..| ISP_TOP |..|       |       |  |
|  |       v       |  |         |  |       v       |  |
|  |   DMA_CTL6    |  |         |  |   DMA_CTL12   |  |
|  +---------------+  +---------+  +---------------+  |
+-----------------------------------------------------+
           |                               |
           v                               v
          DDR                             DDR

    --->  Pixel data flow
    ...   Control and interrupts

sophgo-sg2000-csi2 exposes one V4L2 subdevice per MAC and handles the
shared six-lane D-PHY internally. In unified 1C4D mode, PHY TOP routes
up to four data lanes across lanes 0..5 to PHY 4L and MAC0; in split
1C2D+1C2D mode, lanes 0..2 go to MAC0 and lanes 3..5 go to MAC1.
Per-MAC resets come from the VIP_SYS syscon.

sophgo-sg2000-isp registers the media device and two RAW capture video
nodes for FE0 and FE1. ISP_TOP handles hardware triggers and the shared
IRQ, and bypasses the ISP back end so linear Bayer RAW10 goes straight
to DDR as packed RAW12P. Back-end image processing is out of scope for
this series.

Testing:
Tested on Linux v7.4 on a Milk-V Duo S board with Sophgo SG2000 and
a mainline OV5647 sensor. Both paths, PHY 4L -> MAC0 -> FE0 and
PHY 2L -> MAC1 -> FE1, were verified separately with the same sensor
across 640x480, 1296x972, 1920x1080 and 2592x1944; packed RAW12P
frames were unpacked and demosaiced offline and visually matched the
live camera scene.

---
Shuwei Wu (7):
      dt-bindings: mfd: syscon: Add Sophgo SG2000 VIP syscon
      dt-bindings: media: Add Sophgo SG2000 MIPI CSI-2 receiver
      dt-bindings: media: Add Sophgo SG2000 ISP
      media: sophgo: Add SG2000 MIPI CSI-2 receiver driver
      media: sophgo: Add SG2000 ISP RAW capture driver
      riscv: dts: sophgo: sg2000: Add camera subsystem nodes
      riscv: dts: sophgo: Add Milk-V Duo S OV5647 camera overlay

 .../bindings/media/sophgo,sg2000-csi2.yaml         | 220 ++++++
 .../bindings/media/sophgo,sg2000-isp.yaml          | 101 +++
 Documentation/devicetree/bindings/mfd/syscon.yaml  |   1 +
 arch/riscv/boot/dts/sophgo/Makefile                |   3 +
 .../boot/dts/sophgo/sg2000-milkv-duo-s-ov5647.dtso |  85 +++
 arch/riscv/boot/dts/sophgo/sg2000.dtsi             |  89 +++
 drivers/media/platform/Kconfig                     |   1 +
 drivers/media/platform/Makefile                    |   1 +
 drivers/media/platform/sophgo/Kconfig              |   3 +
 drivers/media/platform/sophgo/Makefile             |   3 +
 drivers/media/platform/sophgo/sg2000/Kconfig       |   4 +
 drivers/media/platform/sophgo/sg2000/Makefile      |   4 +
 drivers/media/platform/sophgo/sg2000/csi2/Kconfig  |  17 +
 drivers/media/platform/sophgo/sg2000/csi2/Makefile |   4 +
 .../platform/sophgo/sg2000/csi2/sg2000-csi2-regs.h | 123 ++++
 .../platform/sophgo/sg2000/csi2/sg2000-csi2.c      | 746 +++++++++++++++++++++
 .../platform/sophgo/sg2000/csi2/sg2000-csi2.h      |  99 +++
 .../platform/sophgo/sg2000/csi2/sg2000-dphy.c      | 303 +++++++++
 drivers/media/platform/sophgo/sg2000/isp/Kconfig   |  19 +
 drivers/media/platform/sophgo/sg2000/isp/Makefile  |   4 +
 .../sophgo/sg2000/isp/sg2000-isp-capture.c         | 637 ++++++++++++++++++
 .../platform/sophgo/sg2000/isp/sg2000-isp-common.h | 130 ++++
 .../platform/sophgo/sg2000/isp/sg2000-isp-dev.c    | 472 +++++++++++++
 .../platform/sophgo/sg2000/isp/sg2000-isp-fe.c     | 174 +++++
 .../platform/sophgo/sg2000/isp/sg2000-isp-regs.h   | 143 ++++
 25 files changed, 3386 insertions(+)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261223-sg2000-camera-80f2825e89cc
prerequisite-message-id: <20261226-b4-sg2000-duos-uart4-v1-0-a3468112b067@mailbox.org>
prerequisite-patch-id: af144a2a2087ca443919ed16ea9efff3742d1cf7
prerequisite-patch-id: a2bf524f11d1ae0ddf5b144e1db50e6e97c744d3

Best regards,
--  
Shuwei Wu <shuwei.wu@mailbox.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
