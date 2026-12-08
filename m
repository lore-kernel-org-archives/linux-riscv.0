Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B80606A68E
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 19:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WeZkUjCP;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HnLE7zkw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mWQSkmnZ8m0XvWh2Zsf/dvfYwIE3rA884hzb+B5MyZ0=; b=WeZkUjCPTaaCENfeE1snykyJnh
	mu+CrMWpnxiAd71BwkBOD+avzzENhjocS0b/+TmTzrH8NPUBhj5wS+CDysi4Kwn9v4rSjFMWyG4v8
	JzbYZUbZDmxMHGBqaCldmjrA3gZh8YxVy2MvEHOQavPzub5IIDVeEVIOQtwoqkgMSad30QB3CJxnW
	zu3fNfXmR3AsXiSLmwSt1NkeCkbjojwJ/OlBVD1pkZr+WLSlVwtV4kFUcVchcCM6hfGTj82R7KKmh
	OoTkZolAzNBU7xYK8tHPfh7Vd19ctfxh27PYzDi9iJmFiejsn7pNk1LccbomFZvEzKkdbL2WTVMKV
	Kq8iB4lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0YL-0000000A5Vg-1YN5;
	Tue, 08 Dec 2026 19:08:41 +0000
Received: from out-2.mta0.migadu.com ([2001:41d0:1004:224b::2] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0YI-0000000A5S1-3Ql7
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 19:08:40 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=7F6m0wqSUfeATbCUzzPaNLbcKO/VCHY5Ia+ayb1IeHo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796756916; v=1; x=1797361716;
 b=HnLE7zkwjxE6BS3E14snJHIiKzVpfMjAPYEawZlNnSQav2hXxn+2DrwlkWCmJi+gOZWwfU0n
 boLU+PaT/tgBNMNqriU4RqiKkDSDIxTXyf1203xKIs3WjTCrlBr8I7rQHW22KvoZH/qz3Ad2dl7
 upgIA8sBYyPM3mO0r0TmZuU8=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 62373a41448d70ff;
	Tue, 08 Dec 2026 19:08:36 +0000
X-Mizu-Trace-ID: 62373a41448d70ff
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Wed, 09 Dec 2026 03:07:40 +0800
Subject: [PATCH 3/3] riscv: dts: canaan: Enable gpio for CanMV-K230 board
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-zehuang-k230-b4-gpio-v1-3-f9689c56d2f2@linux.dev>
References: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
In-Reply-To: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Conor Dooley <conor@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756879; l=633;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=7F6m0wqSUfeATbCUzzPaNLbcKO/VCHY5Ia+ayb1IeHo=;
 b=IDK+8aFkvTWAIX+6ksjokv/sbM+k+SXPDfOW0qz7Fz1Mdlk/u1mz+YCN39XvWBy9VyRysuay+
 T8KXV46TzwLAIJek6WiWLrOseAH6uAujj50a6FCnW7U2rawHOkPEdzJ
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_110839_072319_2C029A6B 
X-CRM114-Status: UNSURE (   6.08  )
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

Enable both GPIO controllers on CanMV K230 board.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 arch/riscv/boot/dts/canaan/k230-canmv.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/riscv/boot/dts/canaan/k230-canmv.dts b/arch/riscv/boot/dts/canaan/k230-canmv.dts
index 2ba555f6de13..8b9c30ca2846 100644
--- a/arch/riscv/boot/dts/canaan/k230-canmv.dts
+++ b/arch/riscv/boot/dts/canaan/k230-canmv.dts
@@ -29,6 +29,14 @@ timerx_pulse_in: clock-50000000 {
 	};
 };
 
+&gpio0 {
+	status = "okay";
+};
+
+&gpio1 {
+	status = "okay";
+};
+
 &uart0 {
 	status = "okay";
 };

-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
