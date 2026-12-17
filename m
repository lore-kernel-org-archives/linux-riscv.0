Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C7F606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 13:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SRPUetFz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0/IIGN0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=y+DbELBKBqfLGYrGbwSfY83WwRCIBIBJ5W+vmAA7Vp4=; b=SRPUetFzOyMT+IiHuSAfit7iAF
	fCjEOuUWRhGjV6/RpfNru7P/Mc8KGTWMO9w3hdnbUU95ofVj8O7MrSFFYplN7NniP2bx7FgmjPi6s
	VtQ00WejeIHeFtgofLkRylWI8gycfhrw7rV0Ce6qhb6XWjj1hMxH6s+iZf4lDtGxoR0dn+6XQ3nHT
	VxlOg4x9x3V+5fOw6yfARmlgVd9lOHnKILo3eYPNou+spH3osljgdBkWoJEoQqh+rssvUVJWp91zQ
	jkU2FdFqSC8dSynSq6Hkf7YcnQ8sCsz+MyxT/73rW7Vs7RyQQmBtiu7WA7vn0RAzWDWN6SLLZ0rt3
	eT2hOxPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBz8-0000000Gx3O-2EGg;
	Thu, 17 Dec 2026 13:57:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBz6-0000000Gx2x-3f8k
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 13:57:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4229F43960;
	Thu, 17 Dec 2026 13:57:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBCAF1F00936;
	Thu, 17 Dec 2026 13:57:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515848;
	bh=EbZij3X03f+oPwUn1J5UoOVjsGEKKjOP2zJxWAgX+v8=;
	h=From:To:Cc:Subject:Date;
	b=F0/IIGN0RllFzUoz+MMxyd1CXoZngGSTeBfROj/EWnfDgGuWWyEL3YNQmldJIznAT
	 3QRNnI2xYTL8nAr/Rn8Z5MFs2V3TGfBl3ZTtkb48Jq/lRPubAteYuhfUjc7+N0a/aA
	 fUoiW02z8DWIgDiyOUV0t3v5vWIVKdlCmj4WaU+kJe6FCyZ6l2L5zhXnw/x5/cNEiK
	 dY13lOOXSmx/Sv+sUe78SP+McB46BVY0bT+A3I1xmZsBlfP7WHaYFJnS+HzCtUrm2N
	 2wENCa/uNtI2s5JbU3fUyGD5DGp5pT4qqEGs6Kf4I1JwfB3Mz2y7BuycFOe3CEURzX
	 BVRBXa31TZ20A==
From: Jisheng Zhang <jszhang@kernel.org>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] riscv: skip sstatus CSR writes during ctxt switch when SR_SUM is clear
Date: Thu, 17 Dec 2026 21:37:00 +0800
Message-ID: <20261217133700.21862-1-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Modifying supervisor CSR registers introduces pipeline stalls and
execution overhead. In the vast majority of Linux context switches,
tasks execute with the SR_SUM (Supervisor User Memory access) bit
disabled.

Optimize __switch_to by adding inline conditional checks for both the
save and restore legs. By testing the isolated SR_SUM bit before
execution, we can entirely bypass costly csrrc and csrs instructions
for typical tasks, avoiding unnecessary CSR writes and their
associated pipeline serialization overhead.

Tested below cmd on TH1520 Lichee Pi4A:
./perf bench sched pipe -l 1000000

Before the patch:
56587 ops/sec

After the patch:
57489 ops/sec

Improved by 1.59%

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
---
 arch/riscv/kernel/entry.S | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
index 628b85e3915a..4afeff82a01f 100644
--- a/arch/riscv/kernel/entry.S
+++ b/arch/riscv/kernel/entry.S
@@ -443,17 +443,23 @@ SYM_FUNC_START(__switch_to)
 	REG_S s10, TASK_THREAD_S10_RA(a3)
 	REG_S s11, TASK_THREAD_S11_RA(a3)
 
-	/* Save and clear the user space access flag. */
+	/* Save and clear the user space access flag if set */
+	csrr  s0, CSR_STATUS
 	li    s1, SR_SUM
-	csrrc s0, CSR_STATUS, s1
+	and   s0, s0, s1
+	beqz  s0, 1f
+	csrc  CSR_STATUS, s1
+1:
 	REG_S s0, TASK_THREAD_SUM_RA(a3)
 
 	/* Save the kernel shadow call stack pointer */
 	scs_save_current
 	/* Restore context from next->thread */
 	REG_L s0,  TASK_THREAD_SUM_RA(a4)
-	and   s0,  s0, s1
+	/* Restore user space access flag if set */
+	beqz  s0, 2f
 	csrs  CSR_STATUS, s0
+2:
 	REG_L ra,  TASK_THREAD_RA_RA(a4)
 	REG_L sp,  TASK_THREAD_SP_RA(a4)
 	REG_L s0,  TASK_THREAD_S0_RA(a4)
-- 
2.55.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
