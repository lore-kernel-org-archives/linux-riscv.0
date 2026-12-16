Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 616F5606A31D
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 05:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BYDagLmG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eDexmaCz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=kOQzyQdSoPAFAWxDnDgORgu5JvLdecm3oOxGUsHhLVM=; b=BYDagLmGV9RL2fzd1/sjdY3PiC
	7oeT8QrKDCXj7yHJXrXlRfYPrDWehqggAJw4xI1dHi2xlhnORqkHLOtkcW7cWAy6K4agHWUKPlAsU
	POzpVwWv26spsv4TWpPSJ8FKPpUjsNKQHkCOeuQtioGMcs0N2lhz1uKUWg/tW+SZ7jZ0Xc96P5aNy
	TWzTe6VF6h9HIknOwqfxDA8mHdAR2wYMfvcUCmTpM9Qcx0kZHKZdM/1ikmtD6+iICo6vFWrvQDmLg
	i06Im2ozNMPQY+BFTxdZgN4YfKyD2vs2K88aGpNH6lhE6HhPDLrfyiYtTr87ZTmA1fIXARfV9Va8t
	uKVnSqvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhdr-0000000CW9J-23QW;
	Wed, 16 Dec 2026 05:33:31 +0000
Received: from mail-oi1-x248.google.com ([2607:f8b0:4864:20::248])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhdR-0000000CVSO-0INA
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 05:33:16 +0000
Received: by mail-oi1-x248.google.com with SMTP id 5614622812f47-4c55ba309c2so1757657b6e.1
        for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 21:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399184; x=1798003984; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/A4oLLB5nKAj4lh5gFLZiM5+0CS6mcJ3q9Z9Oy+ykX8=;
        b=eDexmaCziFCq6RbgcXACjCpQUC1U+JEDU6ft+jJmR5vKNV3JkLrBy4pohaHwycINSG
         Gq8ardL8HspJcTi9IUm17aH0pgXbazkvZMlz3YVywb3AQsNPyri+LlM2UAARx7j3PShP
         sKOx4ud7yrNiyyoUk3/tjUMZi9ubBoo/Fn2xvE4e98Vy3O8vAmAURab+MqtiTyBF4WYe
         +VQfedv1AyL9mwUyHNDLXGSFRAFolv2fthl0DVz5e7+gH5yqXA734RSmQabHcp7ex6EU
         rcy9O5pRC+BT6SuKRsvRfMpeXOVcwVFjcrBGbZrtUIOqnP7q+ZJP4xWStePBEY2uKtSO
         jtcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399184; x=1798003984;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/A4oLLB5nKAj4lh5gFLZiM5+0CS6mcJ3q9Z9Oy+ykX8=;
        b=OrZPqm4pvFCiR4hkraxi3tlXotsTuWDRgvcnMO+5TiOfnz+8xkAjP19MtpVaed2+JL
         8K4Zn0IoTtsdGKm+lwQiZ2AJVCZTCcOU5XAkdRRUGYJVYOu9GvDeOUxCkxki7yt1hGqR
         Oi5YBd6lvoaK1ZHNY3APclaKpF1x6QDwL+eUacsbH30zk3M8krXbgW+YytGZZ93dYNJI
         53zF59yI0gDEu5mdPppwiCMBbtsxfUX977aAZS0sGP946VwtrEwm6G6v0r5tNhYp04e5
         7wFn8mwm3pT4Aq2X20yVzHsLpexh04bZIkH4h5v68jdvFu9WZt5/vVgfkgFm5X4ZJpbC
         cwNA==
X-Forwarded-Encrypted: i=1; AL+hErFd6lgDFFTAb6NuSlzzNmCgqDs85ij803o4ByzcADvwWhB01CO7TlqpDWc7hHPdVQVC+3axa/z42gcPdQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEwYYDjDIv1SpaaTDJg+4ZQmjuvotWLm0z9zce/LFt23zGoojtB
	4Ckhh32l+pBR4mPzLG3JzCgCmW+zMhC8CvC0KkxxginOQlxBwEZz7Z9G0qAzeexQ7fswDUkn+Gj
	2r7xR+L0zHw==
X-Received: from oiaj6-n2.prod.google.com ([2002:a05:6808:8186:20b0:580:3917:5585])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1985:b0:57f:da60:f118
 with SMTP id 5614622812f47-581f1e19033mr1902315b6e.10.1797399183571; Tue, 15
 Dec 2026 21:33:03 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:24 -0800
In-Reply-To: <20261216053228.145757-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216053228.145757-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216053228.145757-13-irogers@google.com>
Subject: [RFC PATCH v5 12/16] s390: unwind_user: Add lazy FPU save, Spectre v1
 guard, and PLT fallback
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com, 
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org, arnd@arndb.de, 
	linux-arch@vger.kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_213305_165830_A7040427 
X-CRM114-Status: GOOD (  25.54  )
X-Spam-Score: -9.5 (---------)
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
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Refine the s390 Minimal DWARF CFI user unwinder in three ways:

1. Defer saving user FPU registers lazily:
   Most user callchains never evaluate an FPR DW_CFA_register rule.
   Track whether state->fprs was populated via a new fprs_valid flag in
   ARCH_UNWIND_USER_REGS: unwind_user_init_regs() only copies GPRs and
   clears fprs_valid, while unwind_user_get_reg() calls
   save_user_fpu_regs() on demand if a DWARF FPR (16..31) is actually
   requested for the topmost frame.  unwind_user_sigreturn() continues
   copying _sigregs.fpregs.fprs from the signal frame and sets
   fprs_valid = true so signal-interrupted frames read the saved signal
   context rather than the signal handler's live FPU state.

2. Harden unwind_user_get_reg() GPR indexing against Spectre v1:
   The DWARF register number passed to unwind_user_get_reg() originates
   from untrusted user .eh_frame bytecode (u8, 0..255). Clamp @regnum
   with array_index_nospec(regnum, ARRAY_SIZE(state->gprs)) before
   indexing state->gprs[] so speculative execution past the bounds check
   cannot read past the end of state->gprs[] (the FPR path already masks
   bits 0..3 into 0..15).

3. Add unwind_user_cfi_plt_frame() in arch/s390/kernel/stacktrace.c:
   Match canonical 64-bit s390x .plt (larl/lg/br/basr/lgf/jg) and .plt0
   (stg/larl/mvc/lg/br) stubs lacking linker-synthesized .eh_frame FDEs
   (such as those emitted by ld.lld).  Neither modifies r15 (SP),
   r11 (FP), or r14 (RA), so returning CFA = SP with SAME rules for SP,
   FP, and RA recovers the caller cleanly from topmost or
   signal-interrupted PLT frames.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/s390/include/asm/unwind_user.h       | 41 +++++++---
 arch/s390/include/asm/unwind_user_types.h | 10 ++-
 arch/s390/kernel/signal.c                 |  4 +-
 arch/s390/kernel/stacktrace.c             | 98 +++++++++++++++++++++++
 4 files changed, 137 insertions(+), 16 deletions(-)

diff --git a/arch/s390/include/asm/unwind_user.h b/arch/s390/include/asm/unwind_user.h
index f172b988396f..8fba18d50016 100644
--- a/arch/s390/include/asm/unwind_user.h
+++ b/arch/s390/include/asm/unwind_user.h
@@ -7,8 +7,8 @@
 #include <linux/array_size.h>
 #include <linux/build_bug.h>
 #include <linux/errno.h>
+#include <linux/nospec.h>
 #include <linux/sched.h>
-#include <linux/sched/task_stack.h>
 #include <linux/stddef.h>
 #include <linux/string.h>
 #include <linux/unwind_dwarf_cfi.h>
@@ -41,19 +41,15 @@ static inline int unwind_user_word_size(struct pt_regs *regs)
  *
  * Copy all GPRs, which includes the SP (r15), the preferred frame pointer
  * (r11), and the link register (r14).  s390 has no HAVE_UNWIND_USER_FP, but
- * CFI may define the CFA relative to r11.  Also copy all FPRs, which requires
- * saving the user FPU state.  GCC saves call-saved GPRs in FPRs in leaf
- * functions.
+ * CFI may define the CFA relative to r11.  FPRs are saved lazily in
+ * unwind_user_get_reg() only when a leaf function actually references an FPR
+ * via DW_CFA_register.
  */
 static inline void unwind_user_init_regs(struct unwind_user_state *state,
 					 struct pt_regs *regs)
 {
-	int i;
-
 	memcpy(state->gprs, regs->gprs, sizeof(state->gprs));
-	save_user_fpu_regs();
-	for (i = 0; i < ARRAY_SIZE(state->fprs); i++)
-		state->fprs[i] = current->thread.ufpu.vxrs[i].high;
+	state->fprs_valid = false;
 	state->sp_valid = true;
 	state->ra_valid = true;
 	state->regs_valid = true;
@@ -94,14 +90,21 @@ static inline bool unwind_user_cfi_arch(unsigned int ws,
  * @regnum: DWARF register number (0..15 GPRs, 16..31 FPRs).
  *
  * Resolves register rules in the topmost frame and in a frame interrupted by
- * a signal.  GCC saves call-saved GPRs in FPRs in leaf functions.
+ * a signal.  GCC saves call-saved GPRs in FPRs in leaf functions; for the
+ * topmost frame, user FPU state is flushed lazily on first FPR lookup.
  *
  * Return: 0 on success, or -EINVAL for an unsupported register number.
  */
 static inline int unwind_user_get_reg(struct unwind_user_state *state,
 				      unsigned long *val, unsigned int regnum)
 {
-	if (regnum <= 15) {
+	if (regnum < ARRAY_SIZE(state->gprs)) {
+		/*
+		 * @regnum originates from untrusted user .eh_frame bytecode;
+		 * clamp it before indexing @state->gprs to prevent Spectre v1
+		 * speculative out-of-bounds reads.
+		 */
+		regnum = array_index_nospec(regnum, ARRAY_SIZE(state->gprs));
 		*val = state->gprs[regnum];
 		return 0;
 	}
@@ -111,12 +114,19 @@ static inline int unwind_user_get_reg(struct unwind_user_state *state,
 		/*
 		 * Convert the DWARF FPR number (16..31) to the FPR number
 		 * (0..15): rotate the lower three bits left, keep bit 3.
+		 * The explicit bitmasks keep @fpr unconditionally in 0..15
+		 * even under speculation.
 		 */
 		fpr  = (regnum & 3) << 1;
 		fpr |= (regnum & 4) >> 2;
 		fpr |= (regnum & 8);
 
-		*val = state->fprs[fpr];
+		if (state->fprs_valid) {
+			*val = state->fprs[fpr];
+		} else {
+			save_user_fpu_regs();
+			*val = current->thread.ufpu.vxrs[fpr].high;
+		}
 		return 0;
 	}
 	return -EINVAL;
@@ -127,6 +137,13 @@ static inline int unwind_user_get_reg(struct unwind_user_state *state,
 bool unwind_user_sigreturn(struct unwind_user_state *state);
 #define unwind_user_sigreturn unwind_user_sigreturn
 
+#ifdef CONFIG_HAVE_UNWIND_USER_CFI
+int unwind_user_cfi_plt_frame(struct unwind_user_state *state,
+			      unsigned long vma_start, unsigned long vma_end,
+			      struct unwind_user_frame *out_frame);
+#define unwind_user_cfi_plt_frame unwind_user_cfi_plt_frame
+#endif
+
 #endif /* CONFIG_UNWIND_USER */
 
 #endif /* _ASM_S390_UNWIND_USER_H */
diff --git a/arch/s390/include/asm/unwind_user_types.h b/arch/s390/include/asm/unwind_user_types.h
index f9bbc5446142..7238624e58c4 100644
--- a/arch/s390/include/asm/unwind_user_types.h
+++ b/arch/s390/include/asm/unwind_user_types.h
@@ -2,13 +2,18 @@
 #ifndef _ASM_S390_UNWIND_USER_TYPES_H
 #define _ASM_S390_UNWIND_USER_TYPES_H
 
+#include <linux/types.h>
+
 /*
  * Register state of the interrupted context: All GPRs and FPRs, to resolve
  * register rules, such as CFA in r1 with stack clash protection, or call-saved
  * GPRs saved in other GPRs or in FPRs in leaf functions.
  *
  * The SP (r15), preferred FP (r11), and RA (r14) alias their GPR.  The FPRs
- * are in hardware order, i.e. not in DWARF register order.
+ * are in hardware order, i.e. not in DWARF register order.  @fprs_valid is
+ * false for the topmost frame so user FPU state is only saved lazily if an
+ * FPR register rule is actually evaluated, and true after signal-frame
+ * recovery where @fprs was copied from user _sigregs.
  */
 #define ARCH_UNWIND_USER_REGS				\
 	union {						\
@@ -21,6 +26,7 @@
 			unsigned long sp;		\
 		};					\
 	};						\
-	unsigned long fprs[16];
+	unsigned long fprs[16];				\
+	bool fprs_valid;
 
 #endif /* _ASM_S390_UNWIND_USER_TYPES_H */
diff --git a/arch/s390/kernel/signal.c b/arch/s390/kernel/signal.c
index f01dac397239..59efcfb35b46 100644
--- a/arch/s390/kernel/signal.c
+++ b/arch/s390/kernel/signal.c
@@ -497,7 +497,7 @@ void arch_do_signal_or_restart(struct pt_regs *regs)
 bool unwind_user_sigreturn(struct unwind_user_state *state)
 {
 	const _sigregs __user *sr;
-	struct unwind_user_regs regs;
+	struct unwind_user_regs regs = {};
 	unsigned long ip;
 	unsigned short insn;
 	size_t frame_end;
@@ -531,11 +531,11 @@ bool unwind_user_sigreturn(struct unwind_user_state *state)
 
 	BUILD_BUG_ON(sizeof(regs.gprs) != sizeof(sr->regs.gprs));
 	BUILD_BUG_ON(sizeof(regs.fprs) != sizeof(sr->fpregs.fprs));
-	BUILD_BUG_ON(sizeof(regs) != sizeof(regs.gprs) + sizeof(regs.fprs));
 	if (get_user(ip, &sr->regs.psw.addr) ||
 	    copy_from_user(regs.gprs, &sr->regs.gprs, sizeof(regs.gprs)) ||
 	    copy_from_user(regs.fprs, &sr->fpregs.fprs, sizeof(regs.fprs)))
 		goto bad_sigframe;
+	regs.fprs_valid = true;
 
 	if (!ip || (ip & 1) || (regs.sp & 7))
 		goto bad_sigframe;
diff --git a/arch/s390/kernel/stacktrace.c b/arch/s390/kernel/stacktrace.c
index 191f8a93371e..8ccc61905a96 100644
--- a/arch/s390/kernel/stacktrace.c
+++ b/arch/s390/kernel/stacktrace.c
@@ -7,7 +7,9 @@
 
 #include <linux/perf_event.h>
 #include <linux/stacktrace.h>
+#include <linux/string.h>
 #include <linux/uaccess.h>
+#include <linux/unwind_user.h>
 #include <asm/asm-offsets.h>
 #include <asm/stacktrace.h>
 #include <asm/unwind.h>
@@ -146,3 +148,99 @@ void arch_stack_walk_user(stack_trace_consume_fn consume_entry, void *cookie,
 {
 	arch_stack_walk_user_common(consume_entry, cookie, NULL, regs, false);
 }
+
+#if defined(CONFIG_UNWIND_USER) && defined(CONFIG_HAVE_UNWIND_USER_CFI)
+/**
+ * unwind_user_cfi_plt_frame() - Match s390x PLT stubs lacking CFI FDEs
+ * @state: Current user unwind state (topmost or signal-interrupted).
+ * @vma_start: Start address of the executable ELF VMA containing @state->ip.
+ * @vma_end: End address (exclusive) of the executable ELF VMA.
+ * @out_frame: Output frame recovery rule for unwind_user_next_common().
+ *
+ * Recognizes canonical 64-bit s390x .plt and .plt0 stubs emitted without
+ * .eh_frame FDEs by linkers such as ld.lld. Neither modifies r15 (SP),
+ * r11 (FP), or r14 (RA).
+ *
+ * Return: 0 on match, or -ENOENT if @state->ip is not a recognized PLT stub.
+ */
+int unwind_user_cfi_plt_frame(struct unwind_user_state *state,
+			      unsigned long vma_start, unsigned long vma_end,
+			      struct unwind_user_frame *out_frame)
+{
+	static const u8 s390_plt_body[18] = {
+		0xe3, 0x10, 0x10, 0x00, 0x00, 0x04,	/* lg   %r1, 0(%r1) */
+		0x07, 0xf1,				/* br   %r1 */
+		0x0d, 0x10,				/* basr %r1, 0 */
+		0xe3, 0x10, 0x10, 0x0c, 0x00, 0x14,	/* lgf  %r1, 12(%r1) */
+		0xc0, 0xf4,				/* jg   .plt0 */
+	};
+	static const u8 s390_plt0_head[8] = {
+		0xe3, 0x10, 0xf0, 0x38, 0x00, 0x24,	/* stg  %r1, 56(%r15) */
+		0xc0, 0x10,				/* larl %r1, GOT */
+	};
+	static const u8 s390_plt0_tail[14] = {
+		0xd2, 0x07, 0xf0, 0x30, 0x10, 0x08,	/* mvc  48(8,%r15), 8(%r1) */
+		0xe3, 0x10, 0x10, 0x10, 0x00, 0x04,	/* lg   %r1, 16(%r1) */
+		0x07, 0xf1,				/* br   %r1 */
+	};
+	unsigned long before, after;
+	unsigned int n, ip_off, k;
+	u8 buf[52];
+
+	if (!state->sp_valid || state->ws != 8 ||
+	    state->ip < vma_start || state->ip >= vma_end || (state->ip & 1))
+		return -ENOENT;
+
+	before = min_t(unsigned long, state->ip - vma_start, 24);
+	after = min_t(unsigned long, vma_end - state->ip, 28);
+	n = before + after;
+	ip_off = before;
+	if (after < 2 || n < 26)
+		return -ENOENT;
+
+	if (copy_from_user(buf, (const void __user *)(state->ip - before), n))
+		return -ENOENT;
+
+	/* .plt entry: larl %r1; lg %r1,0(%r1); br %r1; basr %r1,0; lgf %r1,12(%r1); jg */
+	for (k = 0; k + 28 <= n; k += 2) {
+		unsigned int off;
+
+		if (ip_off < k || ip_off > k + 22)
+			continue;
+		off = ip_off - k;
+		if (off != 0 && off != 6 && off != 12 &&
+		    off != 14 && off != 16 && off != 22)
+			continue;
+		if (buf[k] == 0xc0 && buf[k + 1] == 0x10 &&
+		    !memcmp(&buf[k + 6], s390_plt_body, sizeof(s390_plt_body)))
+			goto matched;
+	}
+
+	/* .plt0 resolver stub */
+	for (k = 0; k + 26 <= n; k += 2) {
+		unsigned int off;
+
+		if (ip_off < k || ip_off > k + 24)
+			continue;
+		off = ip_off - k;
+		if (off != 0 && off != 6 && off != 12 &&
+		    off != 18 && off != 24)
+			continue;
+		if (!memcmp(&buf[k], s390_plt0_head, sizeof(s390_plt0_head)) &&
+		    !memcmp(&buf[k + 12], s390_plt0_tail, sizeof(s390_plt0_tail)))
+			goto matched;
+	}
+
+	return -ENOENT;
+
+matched:
+	*out_frame = (struct unwind_user_frame){
+		.cfa_rule	= UNWIND_USER_CFA_SP,
+		.cfa_off	= 0,
+		.sp_rule	= UNWIND_USER_REG_SAME,
+		.ra_rule	= UNWIND_USER_REG_SAME,
+		.fp_rule	= UNWIND_USER_REG_SAME,
+	};
+	return 0;
+}
+#endif /* CONFIG_UNWIND_USER && CONFIG_HAVE_UNWIND_USER_CFI */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
