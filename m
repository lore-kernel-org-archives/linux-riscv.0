Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF722606A685
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 14:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M7yvKK9v;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aVJdyNid
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mcnvxUBk6XEo8Um5iL97iOUTB8b012l7QeP0V/A/ce8=; b=M7yvKK9vLDLZ5H6Vq8gtl4RbLL
	mledfUktO0iafwSTb2E81o9ZvwLZ0MSSfGfTkiGPvf81Q/FvscHYWonGOxbsUvtfdSnNW6W6U4GHF
	Eo3hGBtl9PW1IZLkEVel5/tq3fJnHvkUce8iCSIU5xh8hM9BL8231ylCdymg5kYUsYgjXyatZUzPy
	0ESneZBhJvuYP2zcXj7cl4bvZP90phyPlYculWngmYeB4LGCWQiZi7VZ+ua5j6Jmnoo/E8KN7HmIr
	Lgdk6aIqG7QqM5QXFj78IYJl8ZKm7iU+80HyxDxVQUyrMILLQJnlZpm7N4X6x4hAsiFr4JayRv3+y
	3TN9Ocvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBdX-00000002QgZ-2pxa;
	Mon, 28 Dec 2026 14:23:43 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBdV-00000002Qfl-31sb
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 14:23:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798467816;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=WOxMAWAfmN8erSrgc6ch9SRgdhL+SDq2kdT9AKQs5uQ=;
	b=aVJdyNidr3n0PFIcGIf8TGtLxosw/mZzEAolHo35UZ4NwVXeY9GuEC4UUyC8HUKZKvkCzI
	etSEFMuTXT0Riu1k77lOD7lVv4NwKfLg51r7ov4U5eh5DoS3wFHRRuMaJWaona3CJ52zAW
	LrLU1lgI4Jgkm72VxhX1lmjcbHkE4c0=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-189-dTYc3CfLPdSWMkprq34gpA-1; Mon,
 28 Dec 2026 14:23:34 +0000
X-MC-Unique: dTYc3CfLPdSWMkprq34gpA-1
X-Mimecast-MFC-AGG-ID: dTYc3CfLPdSWMkprq34gpA_1798467811
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B87E3180047B;
	Mon, 28 Dec 2026 14:23:29 +0000 (UTC)
Received: from ipedrosa-thinkpadx1carbongen12.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6C5921956088;
	Mon, 28 Dec 2026 14:23:23 +0000 (UTC)
From: Iker Pedrosa <ipedrosa@redhat.com>
Subject: [PATCH 0/5] Add USB3 Port A PHY support for SpacemiT K3
Date: Mon, 28 Dec 2026 15:23:11 +0100
Message-Id: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDQAwF0KuEvzbQyaClcxXpQjtRs7GSoYMi3
 l3oO8A7UdRNCxKdcK1W7LsiUWgIn2VYZ2XLSAR5SBdEIv/KGHlbDs5uVZ2fU+zyOGh8SYuGsLl
 Otv/H/n1dN7uro9xhAAAA
X-Change-ID: 20261223-usb3-phy-driver-7f36dbae3925
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Inochi Amaoto <inochiama@gmail.com>, 
 Junzhong Pan <junzhong.pan@spacemit.com>, 
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Iker Pedrosa <ipedrosa@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: _YjZtu6V7RqWyxaFsmewbUY2poosCyPoBhLXlavHKik_1798467811
X-Mimecast-Originator: redhat.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_062341_894669_C9056D1E 
X-CRM114-Status: GOOD (  12.65  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SpacemiT K3 Pico-ITX board exposes SoC USB Port A as its USB-C data
port. Unlike ports B, C and D, which are served by the combo PHY driver,
Port A has a dedicated USB 3.0 PHY outside the combo matrix,
consisting of two identical copies, one per USB-C plug orientation;
the APMU orientation mux selects the active one.

This series adds the binding, the driver and the SoC nodes and
enables the port on the Pico-ITX in peripheral mode.

Validated on a K3 Pico-ITX: the board enumerates on a host as a
high-speed mass-storage gadget (0525:a4a5) with no
manual register pokes, and the phy exit/init round trip works cleanly
through dwc3 unbind/rebind. System suspend cannot be woken from on
this board yet, so suspend was not exercised directly.

Full dual-role operation and SuperSpeed require a driver for the
on-board FUSB301 CC controller, which will follow as a separate
series. On this board orientation is handled in hardware through the
controller's DIR pin, so no orientation graph is needed here.

The DT nodes are based on an earlier withdrawn patch by Chunyan
Zhang; the register sequence of the driver is based on the downstream
driver by Junzhong Pan, credited in the commit.

Link: https://lore.kernel.org/r/20261105103125.2727341-1-chunyan.zhang@linux.spacemit.com
Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
---
Iker Pedrosa (5):
      dt-bindings: phy: add spacemit,k3-usb3-phy binding
      phy: spacemit: export USB3 port init helper
      phy: spacemit: add K3 USB3 Port A PHY driver
      riscv: dts: spacemit: k3: add USB3 Port A nodes
      riscv: dts: spacemit: k3-pico-itx: enable USB-C

 .../bindings/phy/spacemit,k3-usb3-phy.yaml         | 117 +++++++++
 arch/riscv/boot/dts/spacemit/k3-pico-itx.dts       |  19 ++
 arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi       |  13 +
 arch/riscv/boot/dts/spacemit/k3.dtsi               |  38 +++
 drivers/phy/spacemit/Kconfig                       |  12 +
 drivers/phy/spacemit/Makefile                      |   1 +
 drivers/phy/spacemit/phy-k3-common.c               |   9 +-
 drivers/phy/spacemit/phy-k3-common.h               |   1 +
 drivers/phy/spacemit/phy-k3-usb3.c                 | 287 +++++++++++++++++++++
 9 files changed, 493 insertions(+), 4 deletions(-)
---
base-commit: 73c7df93ca82b2ee8c8c3b91770361d0a3ea7519
change-id: 20261223-usb3-phy-driver-7f36dbae3925

Best regards,
-- 
Iker Pedrosa <ipedrosa@redhat.com>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
