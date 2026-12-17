Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B490D606A6BA
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 13:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cwm2ujbF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:CC
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IXwm6oxi/9gTmvZ4ihqLJOKdLgRbI798VX+kIxByaz4=; b=cwm2ujbFi1CUMbTAoH4IlRxwYQ
	AyRIshUPv82QHoVBduZDBn2Ow8J4bh8L2n/Xx3Snt95roJi3PSGzttxo8nVIYF2qooMBtJMtTsh/6
	qj30aMvqQyq26aKywFx7ybuN0vJm77TQ43sZj/9YKpaRSC57ki9ls1CEExH8PZK/0aw+GYoA4x7TK
	l0Wpj5/GReOXArJS8+PzfRE7LiJlzam+xaQtSHdXoYqlv4JXib5m4kK4eWdJAR2l5g4F8CVZrg+IT
	bkJKHmteGXgGd11FkpS8g56wpVTZMx8Fyrpyb4QGcEcHtdGeSz3a7m/QQb6DAO6MTB2wkV34KFXZe
	CY1ycmYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBkX-0000000Guxx-2m7T;
	Thu, 17 Dec 2026 13:42:25 +0000
Received: from atcsqr.andestech.com ([220.128.198.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBkS-0000000Gutf-3w64
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 13:42:24 +0000
Received: from mail.andestech.com (atcpcs54.andestech.com [10.0.1.154])
	by Atcsqr.andestech.com with ESMTPS id 6BHDfY0D036752
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 21:41:34 +0800 (+08)
	(envelope-from cl634@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs54.andestech.com
 (10.0.1.154) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Thu, 17 Dec
 2026 21:41:34 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Thu, 17 Dec
 2026 21:41:34 +0800
From: CL Wang <cl634@andestech.com>
To: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>,
        "Albert
 Ou" <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
CC: <linux-i2c@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
        "Ben
 Zong-You Xie" <ben717@andestech.com>,
        Tim Shih-Ting Ouyang
	<tim609@andestech.com>,
        CL Wang <cl634@andestech.com>
Subject: [PATCH v6 0/4] i2c: Add support for Andes ATCIIC100 I2C controller
Date: Thu, 17 Dec 2026 21:41:21 +0800
Message-ID: <20261217134125.370158-1-cl634@andestech.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs54.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL: Atcsqr.andestech.com 6BHDfY0D036752
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_054221_289328_ACB4795C 
X-CRM114-Status: GOOD (  13.41  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the Andes ATCIIC100 I2C controller, used in
the Andes AE350 platform and the QiLai SoC. The driver integrates with
the Linux I2C framework and supports:
  - Controller mode
  - Interrupt and polling transfers
  - Up to 256 bytes per message
  - Configurable bus speed

Changes in v6:
  - Rebased on andi.shyti/i2c/i2c-next (v7.4-rc7).
  - v1 to v5 were posted by Ben Zong-You Xie. I am taking over the series
    and will maintain the driver.
  - dt-bindings:
    - Added required `clocks` property for the APB bus clock and updated
      the example.
    - Changed the maintainer to CL Wang.
    - Dropped Conor's Acked-by because of the new property.
  - i2c: atciic100:
    - Renamed the driver to i2c-atciic100.c, the Kconfig symbol to
      I2C_ATCIIC100 and the function prefix to atciic.
    - Made the i2c_algorithm const.
    - Selected REGMAP_MMIO.
    - Reset and set up the controller before requesting the IRQ and
      adding the adapter, and disabled the controller on unbind.
    - Disabled the interrupts and waited for the IRQ handler at the end
      of every transfer.
    - Reset the controller on errors.
    - Replaced the spinlock with synchronize_irq().
    - Handled the FIFO according to the transfer direction and bounded
      it by the remaining length.
    - Sent a STOP only after the last message, so combined transfers use
      a repeated START.
    - Programmed the bus timing from the APB clock and the
      clock-frequency property.
    - Dropped SMBus Quick (zero-length messages are not supported).
    - Checked the return value of the regmap calls in probe and in the
      transfer path.
  - MAINTAINERS:
    - Renamed the entry to ANDES ATCIIC100 I2C DRIVER and updated the
      file path.
    - Changed the maintainer to CL Wang.
  - riscv: dts: andes: qilai:
    - Added a 100 MHz APB clock and referenced it from the I2C node.

v5:
  - https://lore.kernel.org/all/20260811-atciic100-v5-0-1d306c21dba3@andestech.com/
v4:
  - https://lore.kernel.org/all/20260330-atciic100-v4-0-d40822f63e4e@andestech.com/
v3:
  - https://lore.kernel.org/all/20260128-atciic100-v3-0-8c002fcc2bb4@andestech.com/
v2:
  - https://lore.kernel.org/all/20260122-atciic100-v2-0-7559136d07cf@andestech.com/
v1:
  - https://lore.kernel.org/all/20250207021923.2912373-1-ben717@andestech.com/

Ben Zong-You Xie (4):
  dt-bindings: i2c: Add support for Andes ATCIIC100
  i2c: atciic100: Add ATCIIC100 I2C driver
  MAINTAINERS: Add entry for Andes ATCIIC100 I2C
  riscv: dts: andes: qilai: add I2C controller

 .../bindings/i2c/andestech,ae350-i2c.yaml     |  51 ++
 MAINTAINERS                                   |   6 +
 arch/riscv/boot/dts/andes/qilai.dtsi          |  14 +
 drivers/i2c/busses/Kconfig                    |  12 +
 drivers/i2c/busses/Makefile                   |   1 +
 drivers/i2c/busses/i2c-atciic100.c            | 593 ++++++++++++++++++
 6 files changed, 677 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/andestech,ae350-i2c.yaml
 create mode 100644 drivers/i2c/busses/i2c-atciic100.c


base-commit: 7b3612147f0d23c50b2c4dd6d4fd2b02996d0b39
-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
