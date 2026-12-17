Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F4F606A321
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 05:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wBP+/Shm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=WNUJm1Vm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PRxy6lcU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=83AXEYpEaOYnBz3HtqVecubwQ+WnDYx+9GwgPG+H5mE=; b=wBP+/Shmuin68n6OkMJCWbO1D5
	5G9c2t5y4h/r4v0nr0z+EevoVRzOdO3Otquz4DZd9ZHFzKihcOJr8UX/UQRvhe4SHAtYAt3VNQZFy
	CV/7ljUOp4KDTfZIp9Wb5d8aIV9UbmF69Jz6BwZbcJrEayF4Olm1umwIdU3lkEILSEGXyBwbowreE
	QWJuFlcwPQcbtVyXDcs/dLF1NLNo0KC5ofWuY5QpLAi/ycSPs86DQkSzs7TXPbdx6ekYr3E1P6aY1
	1PKz7KpLJb1rb5+XRYSin0zGjhaILJVCDIw6uLA2Psu65qcoLWlyvNoibQjChiTK8Bv389YI+Q+/V
	OIgGVmhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4L9-0000000Fmtf-0NSK;
	Thu, 17 Dec 2026 05:47:43 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4L7-0000000FmpR-2dIw
	for linux-riscv@bombadil.infradead.org;
	Thu, 17 Dec 2026 05:47:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=JXRdiU4X/TA3xuR3uL7zWz1Az/tLNqkSFnYcBOZiej8=; b=WNUJm1VmdlDA2zmQriMAH62mII
	rBD2ttlSqJ2Q6gWpEkYajpJAGkae6n8YKyzT37AGW9aBw+k3j0fi3w7osKDX8TmQgnNy5bZCfLKhS
	w3G+NXEbYR1uOER9GBXpVRW5hOL98bPk2lxxHR8L9tYhwHNp8EV1B+EKmtT2TqfmxxljE6+jf7iuo
	QK4hk7UXM9U5krjb3aGsMIxhiG/2oNUaPlwso9XVLaMNZ3A/FS7qsXEjbiw+qkhqvS18fj1St0N9G
	PgoZ2L+665LVqCP3YOpCiMIS5N0+IpqpjoLUHhzNLngA9z/Is4g7hjy0XQhGqZ1Rew6Vye+ETu3xS
	4bbnWuCQ==;
Received: from mail-dl1-x1247.google.com ([2607:f8b0:4864:20::1247])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4Ky-0000000DJgq-2jlp
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 05:47:36 +0000
Received: by mail-dl1-x1247.google.com with SMTP id a92af1059eb24-1b620482f57so251911c88.1
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 21:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486449; x=1798091249; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JXRdiU4X/TA3xuR3uL7zWz1Az/tLNqkSFnYcBOZiej8=;
        b=PRxy6lcUX/c7TnD+I28+nK9n6XDAgxeCiPesKd2QfmoZ4WY4nKUYrfpJugQmOAaoHg
         4JjS/I6PZqVxdX8S+l/EqxB4x9gQZbwNxIz3mIeoDkXnrH2X9yNySKa+kWB4G2NHJVsy
         CGv1sZ67icx6KhkkmXErBEOMcApQ1eaHlrKqZHEznhVQDWvvDpd/uoSl0kXwkv3/pUCC
         VcRymLzCOVobBrVEnEDNQBEdbgD+2AdCcsnSVpYTSoxVHTN9nTdBPaEQErGxPgz7emWT
         M1e/esR/6KtxBhGkTxbR6NSijLqXyXxjNc4una+dTjRw/6zxZz0GC3+TS8r6tagsfdQX
         tXTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486449; x=1798091249;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JXRdiU4X/TA3xuR3uL7zWz1Az/tLNqkSFnYcBOZiej8=;
        b=lu32ds9UgNYbgIv6fU8Ev+UGLrAYN0Z+amSplip9jktc2l3CEroH4oQ++zZY9PRTCJ
         EVHQt2O2nhP4oWKFhXlU7P9PDnAxgKSkO/nlMNW7qDjwegSTRfyOuG1fddZobmkANboz
         EHdP+EbRUFx0BWanmYcf/Qx8m/L1GCvrmCkhrxKJ7UdPDo8cQGK3/mCiMr1cOMwFnzhI
         2h1jF6x9U2lf9IrURaiU6xR9YRrCD+dKQD5PV16h4MUEKFETrkFnDj5StiwkM7a0QUNH
         p+uNrqApfi8rZNSKfo0GX0QGy+m0eQUsd3xuVn9oUOjtXvMkE7P2VjA6KcIRTxlWKhTm
         6nJQ==
X-Forwarded-Encrypted: i=1; AL+hErEUhnY2W5LaKdAaXD/j4fhD4MMPjm342o6mkOYMzQqR7oOf3k3TwaJdxcFLQs4SFsBhqHsW4CIFbQvF7Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uFYcUxMh596Hx668+ci4zexpA3J4sR5DsxV+graX4iBR7behqxc
	FqEC9kUuER1XK1vHw224ZOJd7Qi7br/YVO7rmIs3yO2CITITSkmZBMki3I/QJmxxVprTMFHWJhV
	S0qGhVw8kDQ==
X-Received: from dlgv30-n2.prod.google.com ([2002:a05:701a:cb9e:20b0:1ba:a4:a0bb])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:815d:10b0:1bb:f3a1:f542
 with SMTP id a92af1059eb24-1bc0a6fb7b7mr752048c88.14.1797486449121; Wed, 16
 Dec 2026 21:47:29 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:26 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-12-irogers@google.com>
Subject: [RFC PATCH v6 11/15] s390: unwind_user: Support Minimal DWARF CFI
 user unwinding
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_054733_048896_D57C34FB 
X-CRM114-Status: GOOD (  24.50  )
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

From: Jens Remus <jremus@linux.ibm.com>

Select HAVE_UNWIND_USER_CFI and provide the s390 hooks required by the
generic DWARF CFI based user space unwinder:

- unwind_user_word_size(): Always 8.  s390 has no 32-bit compat support.

- unwind_user_cfi_arch(): The ABI defines the CFA as caller's SP plus
  160 bytes (size of the caller-provided register save area).  Compilers
  emit no rule for SP (r15).  Use r15 as designated SP, r11 as preferred
  FP, r14 as designated RA, and an SP value offset of -160 from the CFA.

- ARCH_UNWIND_USER_REGS: Provide all GPRs and FPRs as register state of
  the interrupted context.  SP (r15), preferred FP (r11), and RA (r14)
  alias their GPR.  This allows to resolve register rules and a CFA based
  on any GPR, which GCC emits for stack clash protection, and register
  rules for FPRs, as GCC saves call-saved GPRs in FPRs in leaf functions.

- unwind_user_init_regs(): Copy the GPRs and FPRs of the interrupted
  context.  This also provides r15 as SP, r11 as FP, and r14 as RA.  The
  FPRs are the high half of the corresponding vector registers, which
  requires saving the user FPU state.  HAVE_UNWIND_USER_FP is not
  selected, but CFI may define the CFA relative to r11 as preferred FP.

- unwind_user_get_reg(): Resolve DW_CFA_register rules from the register
  state.  Support GPRs (DWARF registers 0..15) and FPRs (16..31).  DWARF
  FPR numbers are not in hardware order, so convert them.

Implement unwind_user_sigreturn() to unwind signal frames.  A signal
frame is recognized by the IP pointing at "svc __NR_sigreturn" or
"svc __NR_rt_sigreturn" and not by a vDSO symbol address.  That also
covers SA_RESTORER stubs in user space.  The interrupted PSW address
as IP and the GPRs, including r15 as SP, r11 as preferred FP, and r14
as RA, as well as the FPRs are taken from the _sigregs in the signal
frame.  The IP and SP alignment is validated, as is the saved IP.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
[irogers: validate sigframe user range against overflow before offset
 arithmetic, set state->done when sigframe recovery fails, and omit the
 on_sig_stack() monotonic SP check so SS_AUTODISARM altstacks are not
 falsely rejected (generic unwind_user_next() already bounds signal
 frames via UNWIND_USER_MAX_SIGNALS)]

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/s390/Kconfig                         |   1 +
 arch/s390/include/asm/unwind_user.h       | 132 ++++++++++++++++++++++
 arch/s390/include/asm/unwind_user_types.h |  26 +++++
 arch/s390/kernel/signal.c                 |  89 +++++++++++++++
 4 files changed, 248 insertions(+)
 create mode 100644 arch/s390/include/asm/unwind_user.h
 create mode 100644 arch/s390/include/asm/unwind_user_types.h

diff --git a/arch/s390/Kconfig b/arch/s390/Kconfig
index 7138d923d86f..e5c4ca498be2 100644
--- a/arch/s390/Kconfig
+++ b/arch/s390/Kconfig
@@ -257,6 +257,7 @@ config S390
 	select HAVE_SOFTIRQ_ON_OWN_STACK
 	select HAVE_STACKPROTECTOR if CC_HAS_STACKPROTECTOR_GLOBAL
 	select HAVE_SYSCALL_TRACEPOINTS
+	select HAVE_UNWIND_USER_CFI
 	select HAVE_VIRT_CPU_ACCOUNTING
 	select HAVE_VIRT_CPU_ACCOUNTING_IDLE
 	select HOTPLUG_SMT
diff --git a/arch/s390/include/asm/unwind_user.h b/arch/s390/include/asm/unwind_user.h
new file mode 100644
index 000000000000..f172b988396f
--- /dev/null
+++ b/arch/s390/include/asm/unwind_user.h
@@ -0,0 +1,132 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_S390_UNWIND_USER_H
+#define _ASM_S390_UNWIND_USER_H
+
+#ifdef CONFIG_UNWIND_USER
+
+#include <linux/array_size.h>
+#include <linux/build_bug.h>
+#include <linux/errno.h>
+#include <linux/sched.h>
+#include <linux/sched/task_stack.h>
+#include <linux/stddef.h>
+#include <linux/string.h>
+#include <linux/unwind_dwarf_cfi.h>
+#include <linux/unwind_user_types.h>
+#include <asm/fpu.h>
+#include <asm/ptrace.h>
+
+static_assert(offsetof(struct unwind_user_regs, fp) ==
+	      offsetof(struct unwind_user_regs, gprs[11]));
+static_assert(offsetof(struct unwind_user_regs, ra) ==
+	      offsetof(struct unwind_user_regs, gprs[14]));
+static_assert(offsetof(struct unwind_user_regs, sp) ==
+	      offsetof(struct unwind_user_regs, gprs[15]));
+
+/**
+ * unwind_user_word_size() - Return the user-space word size in bytes on s390
+ * @regs: User-mode register state.
+ *
+ * Return: Always 8. 32-bit compat is no longer supported on s390.
+ */
+static inline int unwind_user_word_size(struct pt_regs *regs)
+{
+	return 8;
+}
+
+/**
+ * unwind_user_init_regs() - Populate the register state from @regs
+ * @state: Unwind state to populate.
+ * @regs: User-mode register state.
+ *
+ * Copy all GPRs, which includes the SP (r15), the preferred frame pointer
+ * (r11), and the link register (r14).  s390 has no HAVE_UNWIND_USER_FP, but
+ * CFI may define the CFA relative to r11.  Also copy all FPRs, which requires
+ * saving the user FPU state.  GCC saves call-saved GPRs in FPRs in leaf
+ * functions.
+ */
+static inline void unwind_user_init_regs(struct unwind_user_state *state,
+					 struct pt_regs *regs)
+{
+	int i;
+
+	memcpy(state->gprs, regs->gprs, sizeof(state->gprs));
+	save_user_fpu_regs();
+	for (i = 0; i < ARRAY_SIZE(state->fprs); i++)
+		state->fprs[i] = current->thread.ufpu.vxrs[i].high;
+	state->sp_valid = true;
+	state->ra_valid = true;
+	state->regs_valid = true;
+}
+
+#define unwind_user_init_regs unwind_user_init_regs
+
+/**
+ * unwind_user_cfi_arch() - Populate s390 64-bit (s390x) DWARF register numbers
+ * @ws: User word size in bytes (8).
+ * @arch: Output DWARF CFI architecture descriptor.
+ *
+ * On s390, the CFA is defined as the SP at the call site plus 160 (size of
+ * the register save area).  Compilers emit no rule for SP (r15), hence the
+ * SP offset of -160 from the CFA.
+ *
+ * Return: true if @ws is 8, false otherwise.
+ */
+static inline bool unwind_user_cfi_arch(unsigned int ws,
+					struct dwarf_cfi_arch *arch)
+{
+	if (ws != 8)
+		return false;
+	*arch = (struct dwarf_cfi_arch){
+		.ws	= 8,
+		.sp_reg	= 15,	/* r15 (SP) */
+		.fp_reg	= 11,	/* r11 (preferred FP) */
+		.ra_reg	= 14,	/* r14 (RA) */
+		.sp_off	= -160,	/* caller SP = CFA - 160 */
+	};
+	return true;
+}
+
+/**
+ * unwind_user_get_reg() - Fetch a user register by DWARF register number
+ * @state: Current user unwind state.
+ * @val: Output register value.
+ * @regnum: DWARF register number (0..15 GPRs, 16..31 FPRs).
+ *
+ * Resolves register rules in the topmost frame and in a frame interrupted by
+ * a signal.  GCC saves call-saved GPRs in FPRs in leaf functions.
+ *
+ * Return: 0 on success, or -EINVAL for an unsupported register number.
+ */
+static inline int unwind_user_get_reg(struct unwind_user_state *state,
+				      unsigned long *val, unsigned int regnum)
+{
+	if (regnum <= 15) {
+		*val = state->gprs[regnum];
+		return 0;
+	}
+	if (regnum <= 31) {
+		unsigned int fpr;
+
+		/*
+		 * Convert the DWARF FPR number (16..31) to the FPR number
+		 * (0..15): rotate the lower three bits left, keep bit 3.
+		 */
+		fpr  = (regnum & 3) << 1;
+		fpr |= (regnum & 4) >> 2;
+		fpr |= (regnum & 8);
+
+		*val = state->fprs[fpr];
+		return 0;
+	}
+	return -EINVAL;
+}
+
+#define unwind_user_get_reg unwind_user_get_reg
+
+bool unwind_user_sigreturn(struct unwind_user_state *state);
+#define unwind_user_sigreturn unwind_user_sigreturn
+
+#endif /* CONFIG_UNWIND_USER */
+
+#endif /* _ASM_S390_UNWIND_USER_H */
diff --git a/arch/s390/include/asm/unwind_user_types.h b/arch/s390/include/asm/unwind_user_types.h
new file mode 100644
index 000000000000..f9bbc5446142
--- /dev/null
+++ b/arch/s390/include/asm/unwind_user_types.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_S390_UNWIND_USER_TYPES_H
+#define _ASM_S390_UNWIND_USER_TYPES_H
+
+/*
+ * Register state of the interrupted context: All GPRs and FPRs, to resolve
+ * register rules, such as CFA in r1 with stack clash protection, or call-saved
+ * GPRs saved in other GPRs or in FPRs in leaf functions.
+ *
+ * The SP (r15), preferred FP (r11), and RA (r14) alias their GPR.  The FPRs
+ * are in hardware order, i.e. not in DWARF register order.
+ */
+#define ARCH_UNWIND_USER_REGS				\
+	union {						\
+		unsigned long gprs[16];			\
+		struct {				\
+			unsigned long __gprs0[11];	\
+			unsigned long fp;		\
+			unsigned long __gprs12[2];	\
+			unsigned long ra;		\
+			unsigned long sp;		\
+		};					\
+	};						\
+	unsigned long fprs[16];
+
+#endif /* _ASM_S390_UNWIND_USER_TYPES_H */
diff --git a/arch/s390/kernel/signal.c b/arch/s390/kernel/signal.c
index 70094d533866..f01dac397239 100644
--- a/arch/s390/kernel/signal.c
+++ b/arch/s390/kernel/signal.c
@@ -16,6 +16,7 @@
 #include <linux/mm.h>
 #include <linux/smp.h>
 #include <linux/kernel.h>
+#include <linux/limits.h>
 #include <linux/signal.h>
 #include <linux/entry-common.h>
 #include <linux/errno.h>
@@ -28,6 +29,7 @@
 #include <linux/binfmts.h>
 #include <linux/syscalls.h>
 #include <linux/uaccess.h>
+#include <linux/unwind_user.h>
 #include <asm/ucontext.h>
 #include <asm/vdso-symbols.h>
 #include <asm/access-regs.h>
@@ -470,3 +472,90 @@ void arch_do_signal_or_restart(struct pt_regs *regs)
 	/* If there's no signal to deliver, put the saved sigmask back. */
 	restore_saved_sigmask();
 }
+
+#ifdef CONFIG_UNWIND_USER
+
+#define S390_SVC_OPCODE			0x0a
+#define S390_INSN_SVC_SIGRETURN		((S390_SVC_OPCODE << 8) | __NR_sigreturn)
+#define S390_INSN_SVC_RT_SIGRETURN	((S390_SVC_OPCODE << 8) | __NR_rt_sigreturn)
+
+/**
+ * unwind_user_sigreturn() - Unwind an s390 signal frame
+ * @state: Current user unwind state.
+ *
+ * A signal frame has the IP pointing at svc __NR_sigreturn or
+ * svc __NR_rt_sigreturn, either in the vDSO or in a SA_RESTORER stub in user
+ * space, and the SP pointing at the signal frame. Recover the interrupted
+ * IP, all GPRs, including SP (r15), FP (r11) and RA (r14), and all FPRs from
+ * the frame's _sigregs, so that interrupted leaf functions, which may have
+ * register rules for GPRs and FPRs, and alternate signal stacks unwind
+ * accurately.
+ *
+ * Return: true if @state was at a sigreturn trampoline and advanced to the
+ * interrupted user context, false otherwise.
+ */
+bool unwind_user_sigreturn(struct unwind_user_state *state)
+{
+	const _sigregs __user *sr;
+	struct unwind_user_regs regs;
+	unsigned long ip;
+	unsigned short insn;
+	size_t frame_end;
+
+	if (!state->sp_valid)
+		return false;
+	/* The ABI requires the IP to be 2-byte and the SP 8-byte aligned */
+	if ((state->ip & 1) || (state->sp & 7))
+		return false;
+	if (get_user(insn, (unsigned short __user *)state->ip))
+		return false;
+
+	switch (insn) {
+	case S390_INSN_SVC_SIGRETURN:
+		frame_end = offsetofend(struct sigframe, sregs);
+		if (state->sp > ULONG_MAX - frame_end ||
+		    !access_ok((const void __user *)state->sp, frame_end))
+			goto bad_sigframe;
+		sr = &((const struct sigframe __user *)state->sp)->sregs;
+		break;
+	case S390_INSN_SVC_RT_SIGRETURN:
+		frame_end = offsetofend(struct rt_sigframe, uc.uc_mcontext);
+		if (state->sp > ULONG_MAX - frame_end ||
+		    !access_ok((const void __user *)state->sp, frame_end))
+			goto bad_sigframe;
+		sr = &((const struct rt_sigframe __user *)state->sp)->uc.uc_mcontext;
+		break;
+	default:
+		return false;
+	}
+
+	BUILD_BUG_ON(sizeof(regs.gprs) != sizeof(sr->regs.gprs));
+	BUILD_BUG_ON(sizeof(regs.fprs) != sizeof(sr->fpregs.fprs));
+	BUILD_BUG_ON(sizeof(regs) != sizeof(regs.gprs) + sizeof(regs.fprs));
+	if (get_user(ip, &sr->regs.psw.addr) ||
+	    copy_from_user(regs.gprs, &sr->regs.gprs, sizeof(regs.gprs)) ||
+	    copy_from_user(regs.fprs, &sr->fpregs.fprs, sizeof(regs.fprs)))
+		goto bad_sigframe;
+
+	if (!ip || (ip & 1) || (regs.sp & 7))
+		goto bad_sigframe;
+
+	state->ip = ip;
+	state->regs = regs;
+	state->ra_valid = true;
+	state->sp_valid = true;
+	state->regs_valid = true;
+	state->signal = true;
+	state->topmost = false;
+	return true;
+
+bad_sigframe:
+	/*
+	 * Avoid falling through to the empty vDSO sigreturn FDE when a
+	 * sigframe cannot be recovered.
+	 */
+	state->done = true;
+	return false;
+}
+
+#endif /* CONFIG_UNWIND_USER */
-- 
2.98.0.rc1.299.g237ac43ce3-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
