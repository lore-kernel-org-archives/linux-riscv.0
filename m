Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5462C606A31D
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 16:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O+NLkWAA;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=du6AW+Zc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UTZ3wK0ghRlxeZ4+lXhmN0WWXi/YzLz/WlzesCxkOPA=; b=O+NLkWAAntwTYTmGhkkmV9AdI8
	bESxtNG4GqUfXZVtAy+/O6kP2t/ltNCHHk6mCaTncotYklQ59PMyuAGskT1VyWinTe8P80UVqfeCp
	dEjAYWiMDXu7sC3Zd6lrx379xfDc+yZCvsS7RnzbYVYDRTlisEG1I8ZsQ1QlgP1j3ubyHhuisztx4
	1TeQz/WFLj136Zm66E9M4xNFxqHoR3jZiTOxEvSWYWiHHJzlb4cJ9Fw1t2X4JBeVruW1gBaWgMbyV
	0JjArQhdYJFbQDj3MLEgO/JDBHhbXQjWWwua5gTV3ulkZdXwzqXPD/1V3CLSX5lo5vKUM/392vl8l
	Hd/kX6LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsLz-0000000EWHB-2Qvg;
	Wed, 16 Dec 2026 16:59:47 +0000
Received: from out-239.mta0.migadu.com ([2001:41d0:1004:224b::ef] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsLu-0000000EWDu-125N
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 16:59:44 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=Gsr4IdcrfQ6BbyM3EIOgNu3a3GrmunlDMCo79QtsHwo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440378; v=1; x=1798045178;
 b=du6AW+ZcU9kPB+TvWOVc0NVw3nJB90RhxCvJdVvW2xNor5aDKzdFseeKblTbLXBC8rFAhdog
 J37hhHb244AkC5lEx9Fnb4BQ/ko0u8Uvuy+k94GFl0i3OjIxjL95k4Ur8QCgBGFjprV32GYNDfp
 w9I+6VkVWwhesRcogTi5pvN0=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id f36fec898edc1610;
	Wed, 16 Dec 2026 16:59:38 +0000
X-Mizu-Trace-ID: f36fec898edc1610
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Subject: [PATCH v2 0/4] riscv: canaan: add GPIO support for the K230
Date: Thu, 17 Dec 2026 00:58:42 +0800
Message-Id: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAELDImsC/22OQRKCMAxFr8JkbRyIWMGV93BcQEklKqAtdFCGu
 1vRpcufef/nTeDYCjvYRxNY9uKka0OgVQS6Ltozo1QhA8WkEoozfHE9hDteaRNjmeL5Lh2qyqg
 sLTZGkYFQvVs2Mi6zx9M3u6G8sO4/Wz/C8mMI//ovBmXhGHXXNNLvI79bp2g1waddi+s7+1wcf
 bLAP538v45PMEaTqyzXW1WRocNN2mFcV+zhNM/zG5cYeYP2AAAA
X-Change-ID: 20261208-zehuang-k230-b4-gpio-6df684a3f62f
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Conor Dooley <conor@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Hoan Tran <hoan@os.amperecomputing.com>, Conor Dooley <conor+dt@kernel.org>, 
 Serge Semin <fancer.lancer@gmail.com>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440336; l=2476;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=Gsr4IdcrfQ6BbyM3EIOgNu3a3GrmunlDMCo79QtsHwo=;
 b=Mbm5GLcIuMwDQjrh3vec2VshDZS9xkedtsCIhLiJGDbe7BhHkMWoynWni5AlrkB8ow2sBXQy0
 I+I+WdeBH7BBMndAsvG0ZHhpOyTe8l2MuaV/0QkkAZPm5ZVtzYmJ4CM
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_085942_579504_A36D2D09 
X-CRM114-Status: GOOD (  11.77  )
X-Spam-Score: -2.1 (--)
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

The K230 integrates two 32-line Synopsys DesignWare APB GPIO
controllers. Their 64 lines are multiplexed onto the IOMUX pads with
mux 0 selecting GPIO; each line has a dedicated PLIC interrupt.

This series describes the GPIO controllers in the device tree, reuses
the existing DesignWare GPIO driver through a K230-specific compatible,
and adds the pinctrl support needed to switch requested lines to GPIO
mode. Both controllers are enabled on the CanMV-K230 board.

The separate PMU GPIO lines are not covered by this series.

Tested on a CanMV-K230 board with libgpiod.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
Changes in v2:
- Add the canaan,k230-gpio compatible to the DT binding and GPIO nodes
- Implement .function_is_gpio by checking that all pins in the function
  use mux 0, so GPIO-only DT states work with strict pinctrl
- Clear the cached pinctrl group name when a pin switches to GPIO
- Use the divided debounce clock instead of its parent gate in the DTS
- Link to v1: https://patch.msgid.link/20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev

To: Hoan Tran <hoan@os.amperecomputing.com>
To: Linus Walleij <linusw@kernel.org>
To: Bartosz Golaszewski <brgl@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Serge Semin <fancer.lancer@gmail.com>
To: Conor Dooley <conor@kernel.org>
To: Paul Walmsley <pjw@kernel.org>
To: Palmer Dabbelt <palmer@dabbelt.com>
To: Albert Ou <aou@eecs.berkeley.edu>
To: Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-gpio@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-riscv@lists.infradead.org

---
Ze Huang (4):
      dt-bindings: gpio: dw-apb: Add Canaan K230 compatible
      pinctrl: k230: Select GPIO mode when a line is requested
      riscv: dts: canaan: Add GPIO controllers for K230
      riscv: dts: canaan: Enable gpio for CanMV-K230 board

 .../devicetree/bindings/gpio/snps,dw-apb-gpio.yaml |   7 +-
 arch/riscv/boot/dts/canaan/k230-canmv.dts          |   8 ++
 arch/riscv/boot/dts/canaan/k230.dtsi               | 112 +++++++++++++++++++++
 drivers/pinctrl/pinctrl-k230.c                     |  44 ++++++++
 4 files changed, 170 insertions(+), 1 deletion(-)
---
base-commit: fd9230005e85472b81c1c7c16afe93dd878996b1
change-id: 20261208-zehuang-k230-b4-gpio-6df684a3f62f

Best regards,
--  
Ze Huang <huang.ze@linux.dev>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
