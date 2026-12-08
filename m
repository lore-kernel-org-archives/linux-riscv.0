Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C1E606A32F
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 19:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N/d82gUq;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jeD0DHvH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZxPY/aWBNuIGO/ajVnEEos58Aj2R3HPvhSLuNgF28bY=; b=N/d82gUqhS9z8sk+CvuF6U3Xa7
	hZnhX23SmfP7qz/JC96i/x29GTwwJCr03Sx6f1HX/NkFIHbdOopNN2k6HsEWwVKLBSrKFRA+bZ8QS
	Ab4lmgAgnjqIhJtT0h9Ycn4D4COVF1bg/FtPQ15dRFT2mbH61ERzGtLwMKF8eKMBo5ZCggkRKGvOa
	5/rOIHIXAhCFlTRijLd89eBttRl1Ux0xNh8nqO9FtquGd+X/q//2020bW9x4IuekWK01Ux64DZLDa
	nqsIob9yUdZyKei9bk6/Kvr4DeIc0X7vGMh4AZDFMaxs18RvMAn5XPDjqQYeu4Fxl/J3dvnRZkgAN
	nb6yS80g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0YI-0000000A5TI-444Z;
	Tue, 08 Dec 2026 19:08:39 +0000
Received: from out-249.mta0.migadu.com ([2001:41d0:1004:224b::f9] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0Y2-0000000A5LY-12bS
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 19:08:37 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=61uwnEQPnJRGAq82hfCNEljE6MZ8Jw821znGxaRmEM0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796756897; v=1; x=1797361697;
 b=jeD0DHvHWuwrXb7lLDtymck+glIkb8Ahop87yzgE9TbkW7ZYRvAFX5V/1eJdfhIJJbAf8kZ3
 t4DSS1P+nGwasN4iBH4Ex+QjP5VaA/0LrEo1RSpti0OjB8+LL7gI7yKxx15JWHG41+HYTzUEnsN
 CLJSGZel9X5lgGbskn/Drt/s=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id aa630ddbdb04dff6;
	Tue, 08 Dec 2026 19:08:17 +0000
X-Mizu-Trace-ID: aa630ddbdb04dff6
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Subject: [PATCH 0/3] riscv: canaan: add GPIO support for the K230
Date: Wed, 09 Dec 2026 03:07:37 +0800
Message-Id: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAHlVGGsC/y2NwQ6CMBBEf6XZs2ugkEr4FcOhlC2sBgptIUbCv
 1vF45vMvNkhkGcKUIsdPG0c2E0J8osAM+ipJ+QuMchMqlxmFb5pWFOOT1lk2JbYz+xQdVZVpS6
 skhbSdPZk+fXT3puTw9o+yMSv69/wtKzpL541aHUgNG4cOdZiu11L9EZCcxwfek9ddKQAAAA=
X-Change-ID: 20261208-zehuang-k230-b4-gpio-6df684a3f62f
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Conor Dooley <conor@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756879; l=1042;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=61uwnEQPnJRGAq82hfCNEljE6MZ8Jw821znGxaRmEM0=;
 b=wQ3G5noY8YMADHdVyrLlBR65jydr2yUSkbdvjqFuWxFMYVASf3LS2YbV7KN857UXc2jh5pIpj
 3kC5CBpV7FzCsXsYcUpm+Jt8L+RVVD6fuTp9NwX7B81LYmn1MdY3cBT
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_110833_741848_91ED61DB 
X-CRM114-Status: UNSURE (   5.65  )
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

The K230 has two Synopsys DesignWare APB GPIO controllers with 32 lines
each and a dedicated PLIC interrupt per line. Describe both controllers
in the SoC device tree and use gpio-ranges to map the GPIO lines to
their pads. Switch each pad to GPIO mode when a consumer requests the
line. Enable both controllers in the CanMV-K230 board device tree.

Tested on a CanMV-K230 with libgpiod.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
Ze Huang (3):
      pinctrl: k230: Select GPIO mode when a line is requested
      riscv: dts: canaan: add GPIO controllers for K230
      riscv: dts: canaan: Enable gpio for CanMV-K230 board

 arch/riscv/boot/dts/canaan/k230-canmv.dts |   8 +++
 arch/riscv/boot/dts/canaan/k230.dtsi      | 110 ++++++++++++++++++++++++++++++
 drivers/pinctrl/pinctrl-k230.c            |  15 ++++
 3 files changed, 133 insertions(+)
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
