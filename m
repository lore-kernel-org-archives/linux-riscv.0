Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FA4606A689
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 05:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1ZkHbh8V;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=m8z8/r5R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fzbC33Xr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=58PlXWwQCM43nbXQlRBSGkP7MiUVTtcamrh0yediI5c=; b=1ZkHbh8VEh4lrEB9dSm/D+P8Me
	iNidvx+I5m/I/0nhVg73qGsCmje6O6AdnISMOwHMHfHtrlFcQ7hSEZ3W2W1yJfYYZWyzUpx1END4z
	Hg/Br4pWXoIpxmniROstgip7TBkX/l/FDOJvpF5JyThkBDXR8vct1DX9M+W54LkFPvTiOcbWnKyfP
	YIlkM/kjgYEdroiHE8rfQ/1tOw2MXki6+HJTXSO+cVor8GiwruCZowupB9a85KjupYhMwQ5z7ajTh
	a4CB3RPCCNBnS302sesz//GamZlxlC9Z5H9ENXZcOXWhqnmWQ4WS6uHthaC3aUNNtOAkJm0n/xdFe
	ToZq28ZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4Ks-0000000FmR3-23IG;
	Thu, 17 Dec 2026 05:47:26 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4Kq-0000000FmNu-3E8c
	for linux-riscv@bombadil.infradead.org;
	Thu, 17 Dec 2026 05:47:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=RylcMsiXqfxmT4IyxT2FQqOWoas0sprVCmgHfuGIF1I=; b=m8z8/r5RQuIc6Fmj4FB4EiEomD
	yDft27NADPmROIJnFHvNwFpOpaVAMvXWmp8RdhFO+C2V9IWbQgo8N0buG9ZK/5IiOj1tK+5PuUsX6
	NyT5QziFhVCCXj29VqmpfKsM4MXjbnAeTugTpcZeVhtxit6iuX79tg2JPXHfN63OyHN6Y/6tSKWqs
	lacJwtqb4pwdjg+6DPSCLsO4eHXt47zBEvRIfwFWQ9l2fHbggb+R0R1mtB0mSojPwTjSEfvsSgWKy
	/vO5EbcuNdfcoWpqaAyCEpOorO3HZl+XvaVLfzAcFYeS8tCG7akZiLTHvjuqrp9Ahfp3yb8GXtywl
	UMPoRAfg==;
Received: from mail-dl1-x1247.google.com ([2607:f8b0:4864:20::1247])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4Kl-00000007I2a-2zlU
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 05:47:22 +0000
Received: by mail-dl1-x1247.google.com with SMTP id a92af1059eb24-1b5d6036854so1038364c88.1
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 21:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486437; x=1798091237; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RylcMsiXqfxmT4IyxT2FQqOWoas0sprVCmgHfuGIF1I=;
        b=fzbC33XrAQ4T6t7Wim85mcVSxww6FZoXCiUp0e1e0O5nFsz9z/RSpMNg7TZUh2vcrH
         9tfZvBI2xMurhQt4xAI6i5sMP/FfaknCVW1WZ7R+TulxgQweAHojSFawmdjv2cCSQtRH
         x73qsFLj6IUIQ8yjo96PMFdfDjJRd9n0hWt/3/p/F+KTrpcG4a0tLjx/auiRRRsM5bC4
         /HlUAY3/kEuv8Fvq43SRJ9KrjZqUUr6OjLJiDWMj+M6VJQPseQPv3m1lHJWwneqnySJn
         28AfY4rhTZtDdB7OiQjtyj5xDRB65ZfuScM+sEqcF/e/u2fcizx/IMaacHeYqo0fvbVR
         hE+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486437; x=1798091237;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RylcMsiXqfxmT4IyxT2FQqOWoas0sprVCmgHfuGIF1I=;
        b=pvBEXTiRV7T6pZxbnghYzdaDQte8+YPowAGo6qhE8Z4zMRycJ1/23pqm017aRl8Mxn
         NvZ4e9pfdiX1Cl3HJGk+oxc8bLkdVGNPXyE7drOSvsbmv958CWhiZalgip9eL72IA+El
         at++6clvV8a0+1vsGvKDiZCHEFNAh8H8eAZLnQBqEV+j4jAJ3D6R0JO/52I4opXdzL/T
         dDL34wliTT1RwzZHbP5RZ/f8UddJPTTBR0h1CsaQuAUkQ/mMpOmYCpbiXALLgstk/ovU
         HePamhqhiuEFZpTjSNK2ZLxZFf4qFJ7JVe5HL/hH64ZyyLvoeaXoq8V6e8E4+cxTasym
         h/Zg==
X-Forwarded-Encrypted: i=1; AL+hErH8RoIF2vELYg6BLSkm9fq7LoDq5Iq4Nbon22ONXbnfeHFLeBeBzrAodw7J535FpN71q5NZQH1n4ceakw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGY3sd6WVkIH+j5alTRqP8rp0Kar56w/9+P7+HXW1AEKYPQ4DRc
	q6g6bBRiIn8RT6ov03QfDMowrJsG1pdYrCQLqUiLZJGsXAFgONmYWtCcrNR3AOtv7ewgut0rvo8
	CyOJ0IQfEkw==
X-Received: from dli21-n1.prod.google.com ([2002:a05:7022:295:10b0:1a0:a0b4:204c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:695f:20b0:1b7:8522:1de9
 with SMTP id a92af1059eb24-1bc0a40d5efmr702498c88.7.1797486436401; Wed, 16
 Dec 2026 21:47:16 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:23 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-9-irogers@google.com>
Subject: [RFC PATCH v6 08/15] riscv: unwind_user: Support Minimal DWARF CFI
 and FP user unwinding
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
X-CRM114-CacheID: sfid-20261217_054719_873640_8DD48F19 
X-CRM114-Status: GOOD (  21.44  )
X-Spam-Score: -7.6 (-------)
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
MMU-enabled RISC-V kernels by adding arch/riscv/include/asm/unwind_user.h
and unwind_user_sigreturn():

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

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/riscv/Kconfig                   |  2 +
 arch/riscv/include/asm/signal32.h    |  9 +++
 arch/riscv/include/asm/unwind_user.h | 85 ++++++++++++++++++++++++++++
 arch/riscv/kernel/compat_signal.c    | 59 +++++++++++++++++++
 arch/riscv/kernel/signal.c           | 71 +++++++++++++++++++++++
 arch/riscv/kernel/vdso.c             |  2 +-
 6 files changed, 227 insertions(+), 1 deletion(-)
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
index 000000000000..660021ae3aad
--- /dev/null
+++ b/arch/riscv/include/asm/unwind_user.h
@@ -0,0 +1,85 @@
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
2.98.0.rc1.299.g237ac43ce3-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
