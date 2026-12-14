Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40E9606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 23:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UlsCOf0D;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RqjCpzk/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=1CzxJRI3lwBnyksysQuD27N/EiK2DihFwnPjZqdeEY0=; b=UlsCOf0DtX4EozXetA5ct0Xu2C
	9e9jFRUtUfBYyljkC+RD9GcsdxP2ngnV0hzqfZO9fhjxZLvuuYXPF2r9qqZtJBxGxKuwJT7kqlc9T
	bSFp3ikDCR+eOy9QZSL6llbuI9FilmdcgPaNZ4cpJQVBdw6HIuseaROZzTgio+5bOvpa5+HujRGxC
	2D3vyYd75mSdNVqIGWzKnuc2uv0r7PILWOLWcce7YBvmD0asalOOPh/F18/4tAlcPq5s2Xb/y+UFR
	O1cBuKHkIk+KH1Sva7a21MGrM//kHErxwQysJHoR/4pvmvM0QzlrT8EmAiinni42q4aMxhoLoz164
	kVzDrE8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFbx-00000009BM0-2HLx;
	Mon, 14 Dec 2026 23:37:41 +0000
Received: from mail-dy1-x1347.google.com ([2607:f8b0:4864:20::1347])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFbM-00000009AUq-1LLt
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 23:37:13 +0000
Received: by mail-dy1-x1347.google.com with SMTP id 5a478bee46e88-386c3309469so159892eec.0
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 15:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291423; x=1797896223; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f71snCefe6Y916aCasLqQHqnFOwFrjLxaBEQq1irLVI=;
        b=RqjCpzk/GZbhVT3oKXmzKfL4f6cVk+A22meuM27GJYQU7f2KkrazCkG87tp5/zYYrv
         9PhzMOBU/L96uoKB1L+K80WJz+uDq/F5ps1A6Rp8dICqhIHKSrJUsoG6aIca3aIzwUKC
         Bw0RAeYdWdOzeQEjGrQouSZ80rsr2FbEhnFMUF+tv86hwZvzuoSlyGzWyOa8gL/U6DeQ
         NyHNd50UzOs1vl1cIZgGo2stYtkrTNnQsL+XEfYTWouIMh2ifWQWa77GbfhLRpfghlIK
         PMALnYgms4nJFvzSmOPCr1Jr7azpQXJ1XXGTRcrQWC9JFX/iJSzgfhNyX1FZRIMIC+hc
         qGLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291423; x=1797896223;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f71snCefe6Y916aCasLqQHqnFOwFrjLxaBEQq1irLVI=;
        b=2dQngIpsEKsqnXtHJklzI4LIT5p8t5EU144BPQ+xJ87e55Xz7RnNOOktmm+lsQvBHc
         ddHxssE0qs+Yvm6+ua9bTwcUG0+q1c+SCCAEWHTt9fP/R2FvlITReVy3Xbc2tp/wvzDu
         8ABHxXA5nhLpXjlde8sr5sbSiwNrBPSO9MmEsR8H4TCUEPZ4aw3EKqCtdDqlFzkFO36t
         lkTXWAArY07sTNDqpPwo1FuKEVDkjadVSCGUgLyAYPmKNaLJfoSRIXAQs/R0TjH7QOrj
         A8zJDHuMe/Kf4Ve9PmufUzPFTr9jIdy/8pYA4gwwl+oXLXXBen9s8XlSyawDdH4Q3HRG
         gE0w==
X-Forwarded-Encrypted: i=1; AL+hErHme+MG69vfe8StT2n7TQeGEG72H/Gbn4nclP3JJU/QJp6eCd+GL8lcGM8e0ZaUfoRzFU+3PuzfZSIR+w==@lists.infradead.org
X-Gm-Message-State: AB4q+uF0O3971fSFg2kz/OHhGb7IGEtSTCqxDmhR4ZOYiaJBhpJCPepK
	IZofJDK2JUgMSoE3KU/5e4X7hZg7GPvnnwW/b9zZyT3wlRk6E+8E5WJOIjFafwl+LDtXhatPVFC
	5gF58Fzgd1w==
X-Received: from dyvt17.prod.google.com ([2002:a05:7301:d811:b0:386:9d73:d06d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7241:b0:387:217d:98d
 with SMTP id 5a478bee46e88-38a40b5e706mr288668eec.32.1797291422513; Mon, 14
 Dec 2026 15:37:02 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:21 -0800
In-Reply-To: <20261214233628.2800829-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214233628.2800829-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233628.2800829-9-irogers@google.com>
Subject: [RFC PATCH v4 08/15] riscv: unwind_user: Support Minimal DWARF CFI
 and FP user unwinding
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, acme@kernel.org, namhyung@kernel.org, 
	dylanbhatch@google.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, wnliu@google.com, 
	Ian Rogers <irogers@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_153704_443375_134985DA 
X-CRM114-Status: GOOD (  21.17  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Wire up CONFIG_HAVE_UNWIND_USER_CFI and CONFIG_HAVE_UNWIND_USER_FP on
MMU-enabled RISC-V kernels by adding arch/riscv/include/asm/unwind_user.h,
unwind_user_sigreturn(), and unwind_user_cfi_plt_frame():

 - Define DWARF CFI register mappings for RV64 and RV32/compat user
   tasks (sp=2, fp/s0=8, ra=1).
 - Provide unwind_user_link_register() reading regs->ra for leaf-frame
   unwinding and ARCH_INIT_USER_FP_FRAME matching the RISC-V psABI
   frame layout (CFA = s0, RA at s0 - ws, saved s0 at s0 - 2*ws).
 - Implement unwind_user_sigreturn() (and compat_unwind_user_sigreturn())
   to validate the user rt_sigframe via access_ok() and recover pc, ra,
   sp, and s0 from rt_sigframe.uc.uc_mcontext.sc_regs across
   __vdso_rt_sigreturn (whose vDSO FDE omits register rules so libgcc
   takes its instruction-matching sigcontext fallback), handling
   sigret + 4 on topmost and nested signal frames, reading
   mm->context.vdso once via READ_ONCE() paired with WRITE_ONCE() in
   vdso_mremap(), and setting state->done on sigframe recovery failure
   so unwinding terminates cleanly instead of self-stepping through the
   empty vDSO FDE.
 - Implement unwind_user_cfi_plt_frame() in arch/riscv/kernel/stacktrace.c
   to recognize canonical RV64 and RV32 .plt and .plt0 stubs emitted
   without .eh_frame FDEs (e.g. ld.lld).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/riscv/Kconfig                   |  2 +
 arch/riscv/include/asm/signal32.h    |  9 +++
 arch/riscv/include/asm/unwind_user.h | 92 ++++++++++++++++++++++++++++
 arch/riscv/kernel/compat_signal.c    | 59 ++++++++++++++++++
 arch/riscv/kernel/signal.c           | 71 +++++++++++++++++++++
 arch/riscv/kernel/stacktrace.c       | 88 ++++++++++++++++++++++++++
 arch/riscv/kernel/vdso.c             |  2 +-
 7 files changed, 322 insertions(+), 1 deletion(-)
 create mode 100644 arch/riscv/include/asm/unwind_user.h

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index d2db8f40c616..8f3149b2b1d7 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -202,6 +202,8 @@ config RISCV
 	select HAVE_SAMPLE_FTRACE_DIRECT_MULTI
 	select HAVE_STACKPROTECTOR
 	select HAVE_SYSCALL_TRACEPOINTS
+	select HAVE_UNWIND_USER_CFI if MMU
+	select HAVE_UNWIND_USER_FP if MMU
 	select HOTPLUG_PARALLEL if HOTPLUG_CPU
 	select IRQ_DOMAIN
 	select IRQ_FORCED_THREADING
diff --git a/arch/riscv/include/asm/signal32.h b/arch/riscv/include/asm/signal32.h
index 96dc56932e76..c1cbcb681aa7 100644
--- a/arch/riscv/include/asm/signal32.h
+++ b/arch/riscv/include/asm/signal32.h
@@ -3,9 +3,12 @@
 #ifndef __ASM_SIGNAL32_H
 #define __ASM_SIGNAL32_H
 
+struct unwind_user_state;
+
 #if IS_ENABLED(CONFIG_COMPAT)
 int compat_setup_rt_frame(struct ksignal *ksig, sigset_t *set,
 			  struct pt_regs *regs);
+bool compat_unwind_user_sigreturn(struct unwind_user_state *state);
 #else
 static inline
 int compat_setup_rt_frame(struct ksignal *ksig, sigset_t *set,
@@ -13,6 +16,12 @@ int compat_setup_rt_frame(struct ksignal *ksig, sigset_t *set,
 {
 	return -1;
 }
+
+static inline
+bool compat_unwind_user_sigreturn(struct unwind_user_state *state)
+{
+	return false;
+}
 #endif
 
 #endif
diff --git a/arch/riscv/include/asm/unwind_user.h b/arch/riscv/include/asm/unwind_user.h
new file mode 100644
index 000000000000..e77918721790
--- /dev/null
+++ b/arch/riscv/include/asm/unwind_user.h
@@ -0,0 +1,92 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef _ASM_RISCV_UNWIND_USER_H
+#define _ASM_RISCV_UNWIND_USER_H
+
+#ifdef CONFIG_UNWIND_USER
+
+#include <linux/compat.h>
+#include <linux/unwind_dwarf_cfi.h>
+#include <linux/unwind_user_types.h>
+#include <asm/ptrace.h>
+
+/**
+ * unwind_user_word_size() - Return the user-space word size in bytes on RISC-V
+ * @regs: User-mode register state.
+ *
+ * Return: 4 for RV32 compat user tasks, or sizeof(unsigned long) otherwise.
+ */
+static inline int unwind_user_word_size(struct pt_regs *regs)
+{
+	if (IS_ENABLED(CONFIG_COMPAT) && is_compat_task())
+		return 4;
+	return sizeof(unsigned long);
+}
+
+/**
+ * unwind_user_link_register() - Fetch the user link register (ra/x1) from @regs
+ * @regs: User-mode register state.
+ * @ra: Output link register value.
+ *
+ * Return: Always true on RISC-V.
+ */
+static inline bool unwind_user_link_register(struct pt_regs *regs,
+					     unsigned long *ra)
+{
+	*ra = regs->ra;
+	return true;
+}
+
+#define unwind_user_link_register unwind_user_link_register
+
+/**
+ * unwind_user_cfi_arch() - Populate RISC-V DWARF register numbers
+ * @ws: User word size in bytes (4 for RV32, 8 for RV64).
+ * @arch: Output DWARF CFI architecture descriptor.
+ *
+ * Return: true if @ws is 4 or 8, false otherwise.
+ */
+static inline bool unwind_user_cfi_arch(unsigned int ws,
+					struct dwarf_cfi_arch *arch)
+{
+	if (ws == 8 || ws == 4) {
+		*arch = (struct dwarf_cfi_arch){
+			.ws	= (u8)ws,
+			.sp_reg	= 2,	/* sp (x2) */
+			.fp_reg	= 8,	/* s0/fp (x8) */
+			.ra_reg	= 1,	/* ra (x1) */
+		};
+		return true;
+	}
+	return false;
+}
+
+bool unwind_user_sigreturn(struct unwind_user_state *state);
+#define unwind_user_sigreturn unwind_user_sigreturn
+
+#ifdef CONFIG_HAVE_UNWIND_USER_CFI
+int unwind_user_cfi_plt_frame(struct unwind_user_state *state,
+			      unsigned long vma_start, unsigned long vma_end,
+			      struct unwind_user_frame *out_frame);
+#define unwind_user_cfi_plt_frame unwind_user_cfi_plt_frame
+#endif
+
+#endif /* CONFIG_UNWIND_USER */
+
+#ifdef CONFIG_HAVE_UNWIND_USER_FP
+
+/*
+ * Standard RISC-V psABI frame record stores {saved_s0, saved_ra} at
+ * [s0 - 2 * ws, s0), with s0 pointing to the caller's stack pointer (CFA).
+ */
+#define ARCH_INIT_USER_FP_FRAME(ws)			\
+	.cfa_rule	= UNWIND_USER_CFA_FP,		\
+	.cfa_off	=  0,				\
+	.sp_rule	= UNWIND_USER_REG_SAME,		\
+	.ra_rule	= UNWIND_USER_REG_OFFSET,	\
+	.ra_off		= -1 * (ws),			\
+	.fp_rule	= UNWIND_USER_REG_OFFSET,	\
+	.fp_off		= -2 * (ws),
+
+#endif /* CONFIG_HAVE_UNWIND_USER_FP */
+
+#endif /* _ASM_RISCV_UNWIND_USER_H */
diff --git a/arch/riscv/kernel/compat_signal.c b/arch/riscv/kernel/compat_signal.c
index cf3eb33a11e4..e8518582a994 100644
--- a/arch/riscv/kernel/compat_signal.c
+++ b/arch/riscv/kernel/compat_signal.c
@@ -5,6 +5,7 @@
 #include <linux/uaccess.h>
 #include <linux/syscalls.h>
 #include <linux/linkage.h>
+#include <linux/unwind_user.h>
 
 #include <asm/csr.h>
 #include <asm/signal32.h>
@@ -243,3 +244,61 @@ int compat_setup_rt_frame(struct ksignal *ksig, sigset_t *set,
 
 	return 0;
 }
+
+#ifdef CONFIG_UNWIND_USER
+/**
+ * compat_unwind_user_sigreturn() - Unwind an RV32 compat vDSO rt_sigreturn frame
+ * @state: Current user unwind state.
+ *
+ * Return: true if @state was at the compat vDSO __vdso_rt_sigreturn trampoline
+ * and advanced to the interrupted 32-bit user context, false otherwise.
+ */
+bool compat_unwind_user_sigreturn(struct unwind_user_state *state)
+{
+	struct mm_struct *mm = current->mm;
+	struct compat_rt_sigframe __user *frame;
+	struct compat_user_regs_struct cregs;
+	unsigned long sigret;
+	void *vdso;
+
+	if (!mm)
+		return false;
+
+	vdso = READ_ONCE(mm->context.vdso);
+	if (!vdso)
+		return false;
+
+	sigret = (unsigned long)COMPAT_VDSO_SYMBOL(vdso, rt_sigreturn);
+	if (state->ip != sigret &&
+	    !((state->topmost || state->signal) && state->ip == sigret + 4))
+		return false;
+
+	if (!state->sp_valid || (state->sp & 3UL)) {
+		state->done = true;
+		return false;
+	}
+
+	frame = (struct compat_rt_sigframe __user *)state->sp;
+	if (!access_ok(frame, sizeof(*frame)) ||
+	    copy_from_user(&cregs, &frame->uc.uc_mcontext.sc_regs,
+			   offsetofend(struct compat_user_regs_struct, s0))) {
+		state->done = true;
+		return false;
+	}
+
+	if ((cregs.sp & 3U) || !cregs.pc) {
+		state->done = true;
+		return false;
+	}
+
+	state->ip = cregs.pc;
+	state->ra = cregs.ra;
+	state->sp = cregs.sp;
+	state->fp = cregs.s0;
+	state->ra_valid = true;
+	state->sp_valid = true;
+	state->signal = true;
+	state->topmost = false;
+	return true;
+}
+#endif
diff --git a/arch/riscv/kernel/signal.c b/arch/riscv/kernel/signal.c
index 6f6f3315bc09..1daf9824e3e8 100644
--- a/arch/riscv/kernel/signal.c
+++ b/arch/riscv/kernel/signal.c
@@ -13,6 +13,7 @@
 #include <linux/resume_user_mode.h>
 #include <linux/linkage.h>
 #include <linux/entry-common.h>
+#include <linux/unwind_user.h>
 
 #include <asm/ucontext.h>
 #include <asm/vdso.h>
@@ -589,3 +590,73 @@ bool sigaltstack_size_valid(size_t ss_size)
 	return ss_size > get_rt_frame_size(false);
 }
 #endif /* CONFIG_DYNAMIC_SIGFRAME */
+
+#ifdef CONFIG_UNWIND_USER
+/**
+ * unwind_user_sigreturn() - Unwind a RISC-V rt_sigreturn user signal frame
+ * @state: Current user unwind state.
+ *
+ * __vdso_rt_sigreturn carries an empty .cfi_signal_frame FDE without register
+ * rules so user-space unwinders such as libgcc take their instruction-matching
+ * sigcontext fallback. Recover pc, ra, sp, and s0 directly from
+ * &rt_sigframe.uc.uc_mcontext.sc_regs so interrupted leaf functions,
+ * -fomit-frame-pointer code, and alternate signal stacks unwind cleanly.
+ *
+ * Return: true if @state was at the rt_sigreturn trampoline and advanced to
+ * the interrupted user context, false otherwise.
+ */
+bool unwind_user_sigreturn(struct unwind_user_state *state)
+{
+	struct mm_struct *mm = current->mm;
+	struct rt_sigframe __user *frame;
+	struct user_regs_struct sc_regs;
+	unsigned long sigret;
+	void *vdso;
+
+	if (!mm)
+		return false;
+
+	if (IS_ENABLED(CONFIG_COMPAT) && state->ws == 4)
+		return compat_unwind_user_sigreturn(state);
+
+	if (state->ws != sizeof(unsigned long))
+		return false;
+
+	vdso = READ_ONCE(mm->context.vdso);
+	if (!vdso)
+		return false;
+
+	sigret = (unsigned long)VDSO_SYMBOL(vdso, rt_sigreturn);
+	if (state->ip != sigret &&
+	    !((state->topmost || state->signal) && state->ip == sigret + 4))
+		return false;
+
+	if (!state->sp_valid || (state->sp & (sizeof(unsigned long) - 1))) {
+		state->done = true;
+		return false;
+	}
+
+	frame = (struct rt_sigframe __user *)state->sp;
+	if (!access_ok(frame, sizeof(*frame)) ||
+	    copy_from_user(&sc_regs, &frame->uc.uc_mcontext.sc_regs,
+			   offsetofend(struct user_regs_struct, s0))) {
+		state->done = true;
+		return false;
+	}
+
+	if ((sc_regs.sp & (sizeof(unsigned long) - 1)) || !sc_regs.pc) {
+		state->done = true;
+		return false;
+	}
+
+	state->ip = sc_regs.pc;
+	state->ra = sc_regs.ra;
+	state->sp = sc_regs.sp;
+	state->fp = sc_regs.s0;
+	state->ra_valid = true;
+	state->sp_valid = true;
+	state->signal = true;
+	state->topmost = false;
+	return true;
+}
+#endif
diff --git a/arch/riscv/kernel/stacktrace.c b/arch/riscv/kernel/stacktrace.c
index c7555447149b..14340b84c727 100644
--- a/arch/riscv/kernel/stacktrace.c
+++ b/arch/riscv/kernel/stacktrace.c
@@ -11,6 +11,8 @@
 #include <linux/sched/task_stack.h>
 #include <linux/stacktrace.h>
 #include <linux/ftrace.h>
+#include <linux/uaccess.h>
+#include <linux/unwind_user.h>
 
 #include <asm/stacktrace.h>
 
@@ -224,3 +226,89 @@ void arch_stack_walk_user(stack_trace_consume_fn consume_entry, void *cookie,
 	while (fp && !(fp & 0x7))
 		fp = unwind_user_frame(consume_entry, cookie, fp, 0);
 }
+
+#if defined(CONFIG_UNWIND_USER) && defined(CONFIG_HAVE_UNWIND_USER_CFI)
+/**
+ * unwind_user_cfi_plt_frame() - Match RISC-V PLT stubs lacking CFI FDEs
+ * @state: Current user unwind state (topmost or signal-interrupted).
+ * @vma_start: Start address of the executable ELF VMA containing @state->ip.
+ * @vma_end: End address (exclusive) of the executable ELF VMA.
+ * @out_frame: Output frame recovery rule for unwind_user_next_common().
+ *
+ * Recognizes canonical RV64 and RV32 .plt and .plt0 stubs emitted without
+ * .eh_frame FDEs by linkers such as ld.lld. Neither modifies sp, s0, or ra.
+ *
+ * Return: 0 on match, or -ENOENT if @state->ip is not a recognized PLT stub.
+ */
+int unwind_user_cfi_plt_frame(struct unwind_user_state *state,
+			      unsigned long vma_start, unsigned long vma_end,
+			      struct unwind_user_frame *out_frame)
+{
+	unsigned long before, after;
+	unsigned int n, ip_idx, i, k;
+	u32 ld_t3_t3, ld_t3_t2, srli_t1, ld_t0_t0;
+	__le32 raw[15];
+	u32 insns[15];
+
+	if (!state->sp_valid || (state->ws != 8 && state->ws != 4) ||
+	    state->ip < vma_start || state->ip >= vma_end || (state->ip & 3))
+		return -ENOENT;
+
+	before = min_t(unsigned long, (state->ip - vma_start) / 4, 7);
+	after = min_t(unsigned long, (vma_end - state->ip) / 4, 8);
+	n = before + after;
+	ip_idx = before;
+	if (!after || n < 3)
+		return -ENOENT;
+
+	if (copy_from_user(raw, (const void __user *)(state->ip - before * 4),
+			   n * sizeof(raw[0])))
+		return -ENOENT;
+
+	for (i = 0; i < n; i++)
+		insns[i] = le32_to_cpu(raw[i]);
+
+	ld_t3_t3 = state->ws == 8 ? 0x000e3e03U : 0x000e2e03U;
+	ld_t3_t2 = state->ws == 8 ? 0x0003be03U : 0x0003ae03U;
+	srli_t1 = state->ws == 8 ? 0x00135313U : 0x00235313U;
+	ld_t0_t0 = state->ws == 8 ? 0x0082b283U : 0x0042a283U;
+
+	/* .plt entry: auipc t3, hi; ld/lw t3, lo(t3); jalr t1, t3 */
+	for (k = 0; k + 2 < n; k++) {
+		if (ip_idx < k || ip_idx > k + 2)
+			continue;
+		if ((insns[k] & 0x00000fffU) == 0x00000e17U &&
+		    (insns[k + 1] & 0x000fffffU) == ld_t3_t3 &&
+		    insns[k + 2] == 0x000e0367U)
+			goto matched;
+	}
+
+	/* .plt0 resolver trampoline */
+	for (k = 0; k + 7 < n; k++) {
+		if (ip_idx < k || ip_idx > k + 7)
+			continue;
+		if ((insns[k] & 0x00000fffU) == 0x00000397U &&
+		    insns[k + 1] == 0x41c30333U &&
+		    (insns[k + 2] & 0x000fffffU) == ld_t3_t2 &&
+		    insns[k + 3] == 0xfd430313U &&
+		    (insns[k + 4] & 0x000fffffU) == 0x00038293U &&
+		    (insns[k + 2] >> 20) == (insns[k + 4] >> 20) &&
+		    insns[k + 5] == srli_t1 &&
+		    insns[k + 6] == ld_t0_t0 &&
+		    insns[k + 7] == 0x000e0067U)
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
diff --git a/arch/riscv/kernel/vdso.c b/arch/riscv/kernel/vdso.c
index 5666cec180ac..fc942d87934f 100644
--- a/arch/riscv/kernel/vdso.c
+++ b/arch/riscv/kernel/vdso.c
@@ -35,7 +35,7 @@ static struct __vdso_info compat_vdso_info;
 static int vdso_mremap(const struct vm_special_mapping *sm,
 		       struct vm_area_struct *new_vma)
 {
-	current->mm->context.vdso = (void *)new_vma->vm_start;
+	WRITE_ONCE(current->mm->context.vdso, (void *)new_vma->vm_start);
 
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
