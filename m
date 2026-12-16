Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EDC606A31D
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 17:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iA2aYikK;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kjRK1f84
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oou3XILrHdqUds5qA7BgOL7OA1etIFZFgmFlKmWKtkw=; b=iA2aYikKCHBjESx4KOdN78WoVp
	GVUp9tykS3uZ+xTE1LFx9ycLTppchAVgMfCVwdf17N/xMBMTygC4YlRTXzTcO+GzgOoWXgoE4x1ML
	YhmOqFH/kwEphP+pIifXRz1LaC0akXGWbzFxQ604auxQ40GUeLxwlMymG0Q0n5PFOumOQuvIVd8sa
	yCdO9i6jd6otedgxz3d2JtbcEGuFXwCEDDN+lFFdvySS1EyBENt+ZrmmBfhPrOkGzFMeijYeCWDfS
	5hwCsAlJducKdlzD+lMtl6X1gG585C/I7nTUw1DeV3mskyL4aUQ73rZ1u5qXQkEBm0KcFEA7OgA2u
	zo1/JJCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsN9-0000000EX5r-3f3r;
	Wed, 16 Dec 2026 17:00:59 +0000
Received: from out-32.mta0.migadu.com ([2001:41d0:1004:224b::20] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsN6-0000000EX3P-1aXQ
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 17:00:58 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=X4n+t1o9W9BQT6acMUykAYdUKWz6B5OJ7xd86cBPkoE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440454; v=1; x=1798045254;
 b=kjRK1f84F1dZhberLBjFogJKi2VKVRyfZg6+yKYtNUq2TVc8PeWoXo0e32O7QCfeRO+CSRIP
 0h11mTEeUeL3mswNLSUTLs/hXxTEznMRwGcLJZd8Vnq91bJ/OMYjOE8AFxhC78cMWOVkzhfGVpF
 fpjrQEbjsM+dGa1J5M1vU8b8=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id e432183fc70db60f;
	Wed, 16 Dec 2026 17:00:54 +0000
X-Mizu-Trace-ID: e432183fc70db60f
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Subject: [PATCH v2 0/4] pinctrl: k230: Keep the IOMUX APB clock enabled
Date: Thu, 17 Dec 2026 00:59:47 +0800
Message-Id: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAIPDImsC/42OSw7CMAxEr1J5jVGShkK74h6IBQ2GGvqB/FRAv
 TuhcACWz3qemRc4skwOquwFliI7HvoEapGBaQ79mZCPiUEJVUglNvikJqQ7XlUusNZ449542yI
 PXRjRtFcshSStdL5eGYKUc7N04nHu2O2/7EJ9IeM/wT/D0j2kcv/VoD44QjN0Hfsqi+ulRmsUf
 L4bdn6wj3lwlLP821b+sS1KFCi1VFSYMi90uW25D+PySBH20zS9AZhWTlsQAQAA
X-Change-ID: 20261208-zehuang-k230-b4-pinctrl-iomux-clk-901e424375ce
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440410; l=2199;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=X4n+t1o9W9BQT6acMUykAYdUKWz6B5OJ7xd86cBPkoE=;
 b=S1+BlrSAA5epwC3SR+iUyTvvmw6Y5jAGx8WmwPrX77H0Sil1KtMkV3XLUqm8YMRDduSOOlRgc
 6s7rB2OMeTrBmb/d17W+ATqody1xUKxPINzt/NUYim8HfD89gbmcHvW
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_090056_625919_C8D0D282 
X-CRM114-Status: UNSURE (   9.54  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Changes in v2:
- Require the IOMUX APB clock in the DT binding
- Add the missing Fixes tag to the DTS patch and binding patch
- Link to v1: https://patch.msgid.link/20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev

To: Linus Walleij <linusw@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Ze Huang <18771902331@163.com>
To: Conor Dooley <conor@kernel.org>
To: Paul Walmsley <pjw@kernel.org>
To: Palmer Dabbelt <palmer@dabbelt.com>
To: Albert Ou <aou@eecs.berkeley.edu>
To: Alexandre Ghiti <alex@ghiti.fr>
To: Xukai Wang <kingxukai@zohomail.com>
To: Troy Mitchell <TroyMitchell988@gmail.com>
Cc: linux-gpio@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: Conor Dooley <conor.dooley@microchip.com>
Cc: linux-riscv@lists.infradead.org

---
Ze Huang (4):
      dt-bindings: pinctrl: canaan,k230: Require the APB clock
      pinctrl: k230: Enable the IOMUX APB clock
      riscv: dts: canaan: Supply the K230 IOMUX APB clock
      riscv: defconfig: Enable K230 clock and pinctrl drivers

 .../devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml          | 8 ++++++++
 arch/riscv/boot/dts/canaan/k230.dtsi                              | 1 +
 arch/riscv/configs/defconfig                                      | 2 ++
 drivers/pinctrl/pinctrl-k230.c                                    | 8 ++++++++
 4 files changed, 19 insertions(+)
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
