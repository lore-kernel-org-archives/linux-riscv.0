Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B76C606A693
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 19:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R6+XtFNn;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w816lega
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KQskGeSWAi+z6Wn+o7f3kp39UCcF5GUbt7G8yF9QM4o=; b=R6+XtFNnuWfaUo+0C/hyrDidR/
	RyazKZrjFNveWC7FwY/PrMrwQyI6ksHG6w2qWEluhGjvhyZnUJ86VyM3EsJgTlDzDMNUBIvE62AwT
	3ymelGZh5W+Pvw6jxTPGLptGgq1EdGHdb3n+PCLvkw7Qu2jjeVa2OgIk32B6/sCWboGGfm/dA0rEM
	Fv/Xms3baeCSgKHJ3GWuRYx6oZ7OR9n0pLYZyN+fWdr6Z/rC+SgQ5vVmJqgRb5+PsJIyCGTYcEkrm
	f6wB+L4QBGa7huZhEfHvtT3mtSbsfLGuFeJvQMUVFfPEGud1gxrFymHB7C30im9ul4viEZqB1sIpS
	4t/izWDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0W6-0000000A4TM-1i11;
	Tue, 08 Dec 2026 19:06:22 +0000
Received: from out-211.mta0.migadu.com ([2001:41d0:1004:224b::d3] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0W3-0000000A4SW-0NOT
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 19:06:20 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=Eo3k0Xd4TtN8DHNoWZvKybnK4zu87Ip9GNlanHr/MRg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796756775; v=1; x=1797361575;
 b=w816legaajudvtAAZt8qUOri5H9MzTmrCF8naYUa27Fk6cQCMRmz8b3p0obQCVYINMMsb+Ya
 OudFWqXd25ePznBfzyF524wh9g/x2MeOrI6jfufsAAlr+wdlbHpVqpXql8bITglCRdPKdlqe8DO
 WpY9gh2dwDxWUXe3pEzZJ1rI=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 1cd59ad480662273;
	Tue, 08 Dec 2026 19:06:14 +0000
X-Mizu-Trace-ID: 1cd59ad480662273
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Subject: [PATCH 0/4] pinctrl: k230: Keep the IOMUX APB clock enabled
Date: Wed, 09 Dec 2026 03:05:34 +0800
Message-Id: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAP5UGGsC/y2NSw6CQBAFr0J6bZthGEW5imEBbSst8nE+hEi4u
 6O4rJeXqgUcW2EHRbKA5UmcDH2EdJcANVV/Z5RrZNBKH1OtTvjmJsQdW50prA2O0pO3T5ShCzP
 Ss8WzStlok+UHYoie0fJN5l/jUm7sQv1g8l/x/2H5FWLcbzeoK8dIQ9eJL5Ip3xu0pKFc1w/ZO
 jZesQAAAA==
X-Change-ID: 20261208-zehuang-k230-b4-pinctrl-iomux-clk-901e424375ce
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ze Huang <18771902331@163.com>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756753; l=1294;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=Eo3k0Xd4TtN8DHNoWZvKybnK4zu87Ip9GNlanHr/MRg=;
 b=WooBmsQc65BliiB/yMyqaj/ayr+i3bOjWXc3A645Y6GTvl6eTU/chAeqp5a/P1L3l0YYOy7Md
 WvUylaVFmP/CawLBXL3FmOeyTRKXQAb8nhTP9WMYt1W4jz5n4bJ+tgv
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_110619_423227_D5E9B82B 
X-CRM114-Status: UNSURE (   6.74  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The K230 pin controller needs the IOMUX APB clock for register access.
Without a driver keeping it enabled, unused-clock cleanup can gate the
clock and leave the IOMUX registers inaccessible.

Describe the clock in the Devicetree binding and connect it to the
IOMUX APB gate in k230.dtsi. Enable the clock at probe when present,
while allowing older DTBs to omit it. Build both the K230 clock and
pinctrl drivers into the default RISC-V configuration.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
Ze Huang (4):
      dt-bindings: pinctrl: canaan,k230: Describe the APB clock
      pinctrl: k230: Enable the IOMUX APB clock
      riscv: dts: canaan: Supply the K230 IOMUX APB clock
      riscv: defconfig: Enable K230 clock and pinctrl drivers

 .../devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml          | 7 +++++++
 arch/riscv/boot/dts/canaan/k230.dtsi                              | 1 +
 arch/riscv/configs/defconfig                                      | 2 ++
 drivers/pinctrl/pinctrl-k230.c                                    | 8 ++++++++
 4 files changed, 18 insertions(+)
---
base-commit: fd9230005e85472b81c1c7c16afe93dd878996b1
change-id: 20261208-zehuang-k230-b4-pinctrl-iomux-clk-901e424375ce

Best regards,
--  
Ze Huang <huang.ze@linux.dev>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
