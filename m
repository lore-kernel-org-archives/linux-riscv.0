Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73E3606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DTXoKwet;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVX95XkY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8kXlBJZMr3hK8k/cbp+IBfCZIDsT83+Uqj10Y99DUBk=; b=DTXoKwet3SZRhfHVHPmHX8RkoY
	3pnWLVFS9yPPTqkZZwWubAg+olnTQIgRDGrYBMiDq7uBNC5ZyUHVOSa7PmEZ6tTCGd019liL2+CjY
	PvITk7F0ocR2ugU5f7JkIWMtxVPfKQyPBE/QqX0csiNOlcQnZfdyjpFfOSDpStKBxt4JTByuQ+L3C
	Kw8ei4eJhoayaFdLzeoD1ZKtFLc5sC3qrB90bUtu2OssVMUym9ZcVzkfTAbp4heMEsrUGz8OBafs0
	iBXY8ukecNfkoPTpd4l5q26KU8W/jnpiEEKyc5Zz9QyRa77kL/WwMTP2Ybd9bFVeLhWKLbX5r0WH1
	txpryuVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAgs-00000008V2g-48xd;
	Mon, 14 Dec 2026 18:22:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAgs-00000008V2H-1O2j
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 18:22:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C320162378;
	Mon, 14 Dec 2026 18:22:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797272545;
	b=PW6ZdDpJznCPbKGeZlu7VpzLfj0NfE/fEGxPBDPPJG2mOTHMsgu7VMl3Gm+YKSJ4dRq9
	 mFK0Vbc6btWZ/nFhaq5X1zb2fWsKVHewJevDsGayK0K7kZ90CdKs88ZeQAEWpUpbncKfZ
	 fd1T0O+ijeYC3A0JrLWtuyiRZphIYrGrCocxVOPpCbItnaqQXP2v5CNRtcVHipRQU+po0
	 qt0EmTw5gmhZcDkKeDmBjz8n6G0Z2VdKeO4keL9RCWINzFCcGOGRYs3Ara+gUlWld9uIb
	 WIA1AnT+Gr/dtSfFYLjj6Yj9YDihLKlwQN6yvdJElco42IElhdTkZnoYyfXg0Qga0ZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797272545;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1uHhs7sHe1rKl6we7vDTJe/TeD16QiXK5AwiG5Gksbw=;
	b=HAG5fXs4FWa+TjJ1O5zT6BEM16cTrCjc5VCGwNoJrmo5zdXgwClH4P5lk8JUC1/GD2HR
	 tVhoSAxNXpysXPyT9RQka+NpK2+rhv4CtbSh6iPBiBWHaVpdo6TugYSRDEnRMU3fbWfd9
	 4ss/bz1Itvvfj4BiANpKA/D5uCu6sE2jeWSJP4tO5x2OrWSDei2uG1GJjppDCHhTA+0I6
	 mJtx1KIogxU9v3bMlewKwpGZrYESn++L5G6VqWLPC4AOAYwMg3Jlf7wgMzndYt59a3dIQ
	 jPtIpjMCk0M/yylOYJEoUTtvTUIpZLqhrLXVHE4t+uUn/ljZfEyJ2CY4YrPRz3JIejw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 149A91F0156A;
	Mon, 14 Dec 2026 18:22:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797272545;
	bh=1uHhs7sHe1rKl6we7vDTJe/TeD16QiXK5AwiG5Gksbw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hVX95XkY+8tLp6lQgKLpgLbc+8T8krcJU0JjKcxj1GBhzsJpjY9LMzLdWwt647efF
	 5cK0L4XxU4JQpOfk+3k0V4TG/lNnGy4e8qjx21cLe8XCnGr/j9tzG5uC8EFQaN294v
	 H0KRR6Lwy1Hbi+a+7s88BLvmz2lZJDOkyCEuT343SLAG8rxxDdYIvUC0LdkPTT6k7/
	 nUdhk2ZuyU4LZJPdx6/k2G4pi9kMaCPwaFM8Wb9XwZwDB7n+JZgrbpdxzYDWrejb98
	 wimG+44gRzpcG3upgMVi2i7xNN/s9sBy9L98fJFyhGjGol0MhstrmrjOQoMxBV5Mlw
	 14eL9cfX+DZHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9439553CC3;
	Mon, 14 Dec 2026 18:22:24 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 20:22:23 +0200
Subject: [PATCH v2 2/2] riscv: Disable the xtheadvector unit on kernel
 entry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-riscv-xtheadvector-vs-v2-2-c40e59b94766@gmail.com>
References: <20261214-riscv-xtheadvector-vs-v2-0-c40e59b94766@gmail.com>
In-Reply-To: <20261214-riscv-xtheadvector-vs-v2-0-c40e59b94766@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Andy Chiu <tchiu@tenstorrent.com>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>, stable@vger.kernel.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797272542; l=2157;
 i=dormancygrace@gmail.com; s=20261006; h=from:subject:message-id;
 bh=hAvFfePOGjb9QCMHB/79ALgyHmKQipKKf9OCXH3w8dU=;
 b=RihTXCKcrHQlDUuNkAiKSYzJwNiyXoLlA3GLtxnSIuspxhkiNmk1pr7+Fa8xlDPugW89ueRCL
 SrUg8QeeYYdCFQqdxLgbMJXG3RGs+eH81qta+FLac3J63dryGBUY39f
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=Ha8pk6XE0bhPh/mNtu1MKWgYqiX+CxZdhLyDR1rgD/M=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/20261006 with
 auth_id=1121
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: dormancygrace@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

handle_exception clears SR_FS_VS on entry so that stray floating-point
or vector instructions in the kernel raise an illegal-instruction
exception. xtheadvector keeps its vector status in SR_VS_THEAD
(sstatus bits 24:23), which that mask does not cover. On 64-bit kernels
bit 23 happens to be cleared as SR_SPELP, so the T-Head field is only
partly reset: DIRTY becomes CLEAN, and the vector unit stays enabled in
the kernel after a trap from a context that used it.

Clear the whole SR_VS_THEAD field on cores with xtheadvector. The status
saved in pt_regs still holds the interrupted value, so the vector state
is restored on return exactly as before. Other cores keep the current
mask, because bit 24 is not part of the vector status there.

Fixes: d863910eabaf ("riscv: vector: Support xtheadvector save/restore")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 arch/riscv/kernel/entry.S | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
index 628b85e..4828dc1 100644
--- a/arch/riscv/kernel/entry.S
+++ b/arch/riscv/kernel/entry.S
@@ -16,6 +16,8 @@
 #include <asm/thread_info.h>
 #include <asm/asm-offsets.h>
 #include <asm/errata_list.h>
+#include <asm/vendor_extensions.h>
+#include <asm/vendor_extensions/thead.h>
 #include <linux/sizes.h>
 
 	.section .irqentry.text, "ax"
@@ -176,9 +178,14 @@ SYM_CODE_START(handle_exception)
 	 * actual user copy routines.
 	 *
 	 * Disable the FPU/Vector to detect illegal usage of floating point
-	 * or vector in kernel space.
+	 * or vector in kernel space. xtheadvector keeps its vector status in
+	 * a different sstatus field; those bits are reserved elsewhere.
 	 */
-	li t0, SR_SUM | SR_FS_VS
+	ALTERNATIVE(__stringify(li t0, SR_SUM | SR_FS_VS),
+		    __stringify(li t0, SR_SUM | SR_FS_VS | SR_VS_THEAD),
+		    THEAD_VENDOR_ID,
+		    RISCV_VENDOR_EXT_ALTERNATIVES_BASE + RISCV_ISA_VENDOR_EXT_XTHEADVECTOR,
+		    CONFIG_RISCV_ISA_XTHEADVECTOR)
 #ifdef CONFIG_64BIT
 	li t1, SR_ELP
 	or t0, t0, t1

-- 
2.53.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
