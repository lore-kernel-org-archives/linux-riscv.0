Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D20A606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 01:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HgQaDIyK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=openrv64.org header.i=@openrv64.org header.a=rsa-sha256 header.s=mail header.b=LAKtiyT6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=msyN0g0OffOXD6aQVHSwOOEpm1xXcNzIBq3fREN9IbE=; b=HgQaDIyKGbOAFGsVjrA51shlc1
	wJkiHbvuFawn0oJDSnoM7cT3uHM0owVvJ09EXabCYYA3/vRA/RvTFMXXH5TyY+YaI4RjxW5aYDnqD
	CBzCP4QbSCsfdb08L8kSU2FrD0MzuVFHOec7urDagD1fJExkDStBBd2h+ABifJL7cA373sxXXMhm8
	S3/HghxJzVk5DjIsypHGOHJXuIARyw6GIMCyngIQLMQ8JnzHHUKz+zBhKD/FwCacdlrSgmGQ9L7dC
	Jq9pqrQ1f+79c6zub+Tst+icTOO16lH7isbl2pw4ET9vD/grT4wgadpCpLhDSJWQXE2VQ9vPBKApy
	8+Z3iiyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvfs-0000000D7zj-3avU;
	Thu, 03 Dec 2026 01:31:52 +0000
Received: from ec2-50-18-237-193.us-west-1.compute.amazonaws.com ([50.18.237.193] helo=mail.321.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvfp-0000000D7zD-0Fzq
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 01:31:50 +0000
Received: from xev.wo.x3ns.net (78-73-21-30-no600.tbcn.telia.com [78.73.21.30])
	by mail.321.com (Postfix) with ESMTPSA id 82E659D03C8;
	Thu,  3 Dec 2026 01:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=openrv64.org;
	s=mail; t=1796261508;
	bh=ka0fz1G32yhfT/KiDiJqZklqSoKQjf0BA854wc0KtoQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LAKtiyT6cDXhIYM+b2MFpv7VHKX3mLbuLx8VwG8ZBkQBzuQicyEuP6FNZW8HfH8xa
	 6u8CaKgQUnHJvLdUHlIHGYVsdd3KlEsXOiNv/jC8VbTzQEXRXUU+fclJVdFCbSljd+
	 Eaq3fF6M6do7b9SRNvOQZPSPlQsbMwpVNpUlwGN4/s4/iOuaj7jFBEv6Jn1dwgQKD8
	 LmwHJmt2ym8EjvjszFl09TbDzBEAtBr/Ob2sriWZZpN1Hs8Icegwxw/QNBZ/EE6mGW
	 aprZUrrybBvRwsCZcWCZjMU7aBQm7bGEC7wvenOJylRTtqoAjeYT3Xp+OaRdziO1L4
	 Haqw7RveSRwFg==
From: Ananth Jasty <ananth@openrv64.org>
To: linux-riscv@lists.infradead.org,
	Andy Chiu <tchiu@tenstorrent.com>
Cc: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>
Subject: [PATCH 1/1] riscv: fix FP state corruption during sigreturn
Date: Thu,  3 Dec 2026 01:31:30 +0000
Message-ID: <20261203-riscv-sigreturn-fp-state-1-5ccd3a25d31e@openrv64.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203-riscv-sigreturn-fp-state-0-5ccd3a25d31e@openrv64.org>
References: <20261203-riscv-sigreturn-fp-state-0-5ccd3a25d31e@openrv64.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_173149_100472_33A8A454 
X-CRM114-Status: GOOD (  12.64  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The native and compat signal-return paths copy the user FP image directly
into current->thread.fstate. If the task is preempted during the copy, a
context switch can save the signal handler's live FP registers over the
prefix already copied. A switch after the copy but before fstate_restore()
can overwrite the entire image. Sigreturn then restores corrupted state.

Copy the user image into a temporary first, then disable preemption while
installing the task state and restoring the hardware registers. Keep the
faultable user copy and compat reserved-field accesses outside the
critical section.

The protection added by commit 018fe0700c56 ("riscv: signal: protect
regs->status RMW from concurrent preemption") begins inside
fstate_restore(), after the vulnerable copy. Protect the installation
of the saved FP image too, without disabling preemption across user access.

On a two-core RV64 FPGA, the unmodified path left all 32 FP registers and
FCSR with the signal handler's values on one worker's 260th return. The
same focused reproducer, with this fix applied alongside the independent
asymmetric-FPU RFC, passed 20,002 signal returns and 18,134 blocking
context switches without corruption, SIGILL or reported kernel warnings.
The focused run did not perform CPU hotplug.

OpenAI Codex assisted with the race diagnosis, fix, tests and changelog in
response to prompts to debug the observed FP-state loss on this FPGA and
prepare a standalone upstream fix.

Fixes: e2c0cdfba7f6 ("RISC-V: User-facing API")
Fixes: 7383ee05314b ("riscv: compat: signal: Add rt_frame implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Ananth Jasty <ananth@openrv64.org>
---
 arch/riscv/kernel/compat_signal.c | 7 ++++++-
 arch/riscv/kernel/signal.c        | 7 ++++++-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/kernel/compat_signal.c b/arch/riscv/kernel/compat_signal.c
index cf3eb33a11e4..aea768856452 100644
--- a/arch/riscv/kernel/compat_signal.c
+++ b/arch/riscv/kernel/compat_signal.c
@@ -51,13 +51,18 @@ static long compat_restore_fp_state(struct pt_regs *regs,
 {
 	long err;
 	struct __riscv_d_ext_state __user *state = &sc_fpregs->d;
+	struct __riscv_d_ext_state fstate;
 	size_t i;
 
-	err = __copy_from_user(&current->thread.fstate, state, sizeof(*state));
+	err = __copy_from_user(&fstate, state, sizeof(fstate));
 	if (unlikely(err))
 		return err;
 
+	/* Keep a context switch from overwriting the state being restored. */
+	preempt_disable();
+	current->thread.fstate = fstate;
 	fstate_restore(current, regs);
+	preempt_enable();
 
 	/* We support no other extension state at this time. */
 	for (i = 0; i < ARRAY_SIZE(sc_fpregs->q.reserved); i++) {
diff --git a/arch/riscv/kernel/signal.c b/arch/riscv/kernel/signal.c
index 6f6f3315bc09..dfda75300a06 100644
--- a/arch/riscv/kernel/signal.c
+++ b/arch/riscv/kernel/signal.c
@@ -46,12 +46,17 @@ static long restore_fp_state(struct pt_regs *regs,
 {
 	long err;
 	struct __riscv_d_ext_state __user *state = &sc_fpregs->d;
+	struct __riscv_d_ext_state fstate;
 
-	err = __copy_from_user(&current->thread.fstate, state, sizeof(*state));
+	err = __copy_from_user(&fstate, state, sizeof(fstate));
 	if (unlikely(err))
 		return err;
 
+	/* Keep a context switch from overwriting the state being restored. */
+	preempt_disable();
+	current->thread.fstate = fstate;
 	fstate_restore(current, regs);
+	preempt_enable();
 	return 0;
 }
 
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
