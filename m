Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED70E606A323
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 11:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kT4WV1zk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=openrv64.org header.i=@openrv64.org header.a=rsa-sha256 header.s=mail header.b=vYA7vtxV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Hrtm74WSQWokgOq6a/rgs7DbI97Y4Eyf0PUeGF8JfLM=; b=kT4WV1zkjZgQ+sCIe6/PvJUmvo
	TtEiYYkD91pJXR2tZlFTG9/ro+sT9kxSjUF8TFxmT3HW3Qb73pSYhhUxVt7JRMIUL7HyZPpwExuao
	tabrjsAsXrWblPA1K6dzV9leM5JaVV7qujO72F7SmyjjbL+rx6IxnpaC7wtM0bwDKYwh0TxLQN14I
	5+LSQUkCkAYZWnfd/oA7cJdHJlwReYEDHGVfTUGETKStu6vPfb6mOrV26Ft+E7K+i99TnVcPU/DNe
	uXVRA6UXJszDDRLeXhydvC7QN8HiKafkhZV8sLUgvvzmEppSa31R2ZA0EDYfIIOZUPoCV69z8wtUn
	V5UG36fA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiAI-0000000BGWR-2H2d;
	Wed, 02 Dec 2026 11:06:22 +0000
Received: from ec2-50-18-237-193.us-west-1.compute.amazonaws.com ([50.18.237.193] helo=mail.321.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiAE-0000000BGUm-3Csq
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 11:06:20 +0000
Received: from xev.wo.x3ns.net (78-73-21-30-no600.tbcn.telia.com [78.73.21.30])
	by mail.321.com (Postfix) with ESMTPSA id 8309D9D87BD;
	Wed,  2 Dec 2026 11:06:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=openrv64.org;
	s=mail; t=1796209578;
	bh=fYim0TzqUHq77w+EoRZrKlraMBZsu292JsCWOCm4HTM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vYA7vtxVUQ66QHJxDBzcDSYHQUDj2X6X18qxtf2p9z9+XPfW5bgagjU/bn/nm3sbp
	 ciHHYpJwwBLrfnJAt3WgHp1pLBruBPi96sPbTzkCGIp/iWMcz7NGWRRv27+gvR7pjT
	 YJbcBX5bobte8UxXd16wsjAVtGPOvwSTAyBRX/wLvINGvh+8YegexIgILLLOf+JjS5
	 TBAScJ0+ZsOW5wbSzhwXg1knpCUdhaNFkkhWdEk3n30pPJOWsXQBt1BUQ2s/i4Hnl0
	 UwgMssT3mBfFIitjLS6Q43QX8GxPToiRBpc8PANuLM+6zRcVSNDsvyAUfWn+lkbXsR
	 lSd3almPwRS5A==
From: Ananth Jasty <ananth@openrv64.org>
To: linux-riscv@lists.infradead.org
Cc: Ananth Jasty <ananth@openrv64.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	=?utf-8?b?UmFkaW0gS3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>,
	Andy Chiu <tchiu@tenstorrent.com>
Subject: [RFC PATCH 1/4] riscv: prepare FPU state handling for per-CPU availability
Date: Wed,  2 Dec 2026 11:06:07 +0000
Message-ID: <20261201-asymmetric-fpu-rfc-1-af15b40d06de@openrv64.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-asymmetric-fpu-rfc-0-af15b40d06de@openrv64.org>
References: <20261201-asymmetric-fpu-rfc-0-af15b40d06de@openrv64.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_030619_668865_0F207AB5 
X-CRM114-Status: GOOD (  22.73  )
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

Move the common has_fpu() predicate into fpu.h and distinguish system-wide
FPU support from the availability of an FPU on the current CPU. Keep
kernel_fpu_available() tied to system-wide support.

Protect preemptible userspace FP state accesses against migration and
check CPU capability once in the scheduler context-switch path. Use the
userspace policy when initializing FP state and building signal frames.

The asymmetric policy key remains disabled. This patch prepares the state
paths without exposing FP execution on mismatched CPUs yet.

Assisted-by: LLM
Signed-off-by: Ananth Jasty <ananth@openrv64.org>
---
Rebased on the upstream preemption-safe FP accessors. No sigreturn
race correction is included. This preparatory patch leaves policy off.
OpenAI Codex assistance includes code, tests and message preparation.

 arch/riscv/include/asm/fpu.h       | 50 +++++++++++++++++++++++++++++-
 arch/riscv/include/asm/switch_to.h | 23 +++++++++-----
 arch/riscv/kernel/Makefile         |  1 +
 arch/riscv/kernel/compat_signal.c  |  4 +--
 arch/riscv/kernel/fpu_asymmetric.c | 23 ++++++++++++++
 arch/riscv/kernel/process.c        |  3 +-
 arch/riscv/kernel/signal.c         |  4 +--
 7 files changed, 94 insertions(+), 14 deletions(-)
 create mode 100644 arch/riscv/kernel/fpu_asymmetric.c

diff --git a/arch/riscv/include/asm/fpu.h b/arch/riscv/include/asm/fpu.h
index 91c04c244e12..555b918ecd1c 100644
--- a/arch/riscv/include/asm/fpu.h
+++ b/arch/riscv/include/asm/fpu.h
@@ -6,10 +6,58 @@
 #ifndef _ASM_RISCV_FPU_H
 #define _ASM_RISCV_FPU_H
 
-#include <asm/switch_to.h>
+#include <linux/jump_label.h>
+#include <asm/cpufeature-macros.h>
 
 #define kernel_fpu_available()	has_fpu()
 
+#ifdef CONFIG_FPU
+static __always_inline bool has_fpu(void)
+{
+	/* D extension depends on F, so checking D alone is sufficient. */
+	return riscv_has_extension_likely(RISCV_ISA_EXT_D);
+}
+
+DECLARE_STATIC_KEY_FALSE(riscv_mismatched_fpu);
+
+bool riscv_cpu_has_fpu(unsigned int cpu);
+bool riscv_userspace_has_fpu(void);
+
+static inline bool riscv_cpu_has_usable_fpu(unsigned int cpu)
+{
+	return static_branch_unlikely(&riscv_mismatched_fpu) &&
+	       riscv_cpu_has_fpu(cpu);
+}
+
+static inline bool riscv_fpu_is_asymmetric(void)
+{
+	return static_branch_unlikely(&riscv_mismatched_fpu);
+}
+#else
+static __always_inline bool has_fpu(void) { return false; }
+
+static inline bool riscv_cpu_has_fpu(unsigned int cpu)
+{
+	return false;
+}
+
+static inline bool riscv_cpu_has_usable_fpu(unsigned int cpu)
+{
+	return false;
+}
+
+static inline bool riscv_fpu_is_asymmetric(void)
+{
+	return false;
+}
+
+static inline bool riscv_userspace_has_fpu(void)
+{
+	return false;
+}
+
+#endif
+
 void kernel_fpu_begin(void);
 void kernel_fpu_end(void);
 
diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/switch_to.h
index 970f89935f0e..51913b2181a0 100644
--- a/arch/riscv/include/asm/switch_to.h
+++ b/arch/riscv/include/asm/switch_to.h
@@ -15,8 +15,15 @@
 #include <asm/ptrace.h>
 #include <asm/csr.h>
 #include <asm/qos.h>
+#include <asm/fpu.h>
 
 #ifdef CONFIG_FPU
+static __always_inline bool riscv_current_cpu_has_usable_fpu(void)
+{
+	return has_fpu() ||
+	       riscv_cpu_has_usable_fpu(raw_smp_processor_id());
+}
+
 extern void __fstate_save(struct task_struct *save_to);
 extern void __fstate_restore(struct task_struct *restore_from);
 
@@ -55,7 +62,8 @@ static inline void fstate_save(struct task_struct *task,
 			       struct pt_regs *regs)
 {
 	preempt_disable();
-	fstate_save_preempt_off(task, regs);
+	if (riscv_current_cpu_has_usable_fpu())
+		fstate_save_preempt_off(task, regs);
 	preempt_enable();
 }
 
@@ -63,7 +71,8 @@ static inline void fstate_restore(struct task_struct *task,
 				  struct pt_regs *regs)
 {
 	preempt_disable();
-	fstate_restore_preempt_off(task, regs);
+	if (riscv_current_cpu_has_usable_fpu())
+		fstate_restore_preempt_off(task, regs);
 	preempt_enable();
 }
 
@@ -77,13 +86,11 @@ static inline void __switch_to_fpu(struct task_struct *prev,
 	fstate_restore_preempt_off(next, task_pt_regs(next));
 }
 
-static __always_inline bool has_fpu(void)
+#else
+static __always_inline bool riscv_current_cpu_has_usable_fpu(void)
 {
-	/* D extension depends on F, so checking D alone is sufficient. */
-	return riscv_has_extension_likely(RISCV_ISA_EXT_D);
+	return false;
 }
-#else
-static __always_inline bool has_fpu(void) { return false; }
 #define fstate_save(task, regs) do { } while (0)
 #define fstate_restore(task, regs) do { } while (0)
 #define __switch_to_fpu(__prev, __next) do { } while (0)
@@ -134,7 +141,7 @@ do {							\
 	struct task_struct *__prev = (prev);		\
 	struct task_struct *__next = (next);		\
 	__set_prev_cpu(__prev->thread);			\
-	if (has_fpu())					\
+	if (riscv_current_cpu_has_usable_fpu())					\
 		__switch_to_fpu(__prev, __next);	\
 	if (has_vector() || has_xtheadvector())		\
 		__switch_to_vector(__prev, __next);	\
diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
index f54c336bf547..098565c0eaa3 100644
--- a/arch/riscv/kernel/Makefile
+++ b/arch/riscv/kernel/Makefile
@@ -81,6 +81,7 @@ obj-$(CONFIG_RISCV_PROBE_UNALIGNED_ACCESS)		+= copy-unaligned.o
 obj-$(CONFIG_RISCV_PROBE_VECTOR_UNALIGNED_ACCESS)	+= vec-copy-unaligned.o
 
 obj-$(CONFIG_FPU)		+= fpu.o
+obj-$(CONFIG_FPU)		+= fpu_asymmetric.o
 obj-$(CONFIG_FPU)		+= kernel_mode_fpu.o
 obj-$(CONFIG_RISCV_ISA_V)	+= vector.o
 obj-$(CONFIG_RISCV_ISA_V)	+= kernel_mode_vector.o
diff --git a/arch/riscv/kernel/compat_signal.c b/arch/riscv/kernel/compat_signal.c
index cf3eb33a11e4..b85468ed79cf 100644
--- a/arch/riscv/kernel/compat_signal.c
+++ b/arch/riscv/kernel/compat_signal.c
@@ -113,7 +113,7 @@ static long compat_restore_sigcontext(struct pt_regs *regs,
 	cregs_to_regs(&cregs, regs);
 
 	/* Restore the floating-point state. */
-	if (has_fpu())
+	if (riscv_userspace_has_fpu())
 		err |= compat_restore_fp_state(regs, &sc->sc_fpregs);
 	return err;
 }
@@ -170,7 +170,7 @@ static long compat_setup_sigcontext(struct compat_rt_sigframe __user *frame,
 	/* sc_regs is structured the same as the start of pt_regs */
 	err = __copy_to_user(&sc->sc_regs, &cregs, sizeof(sc->sc_regs));
 	/* Save the floating-point state. */
-	if (has_fpu())
+	if (riscv_userspace_has_fpu())
 		err |= compat_save_fp_state(regs, &sc->sc_fpregs);
 	return err;
 }
diff --git a/arch/riscv/kernel/fpu_asymmetric.c b/arch/riscv/kernel/fpu_asymmetric.c
new file mode 100644
index 000000000000..c97e0238000b
--- /dev/null
+++ b/arch/riscv/kernel/fpu_asymmetric.c
@@ -0,0 +1,23 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Userspace FPU support for systems with asymmetric F and D extensions.
+ */
+
+#include <asm/cpufeature.h>
+#include <asm/fpu.h>
+
+DEFINE_STATIC_KEY_FALSE(riscv_mismatched_fpu);
+
+bool riscv_cpu_has_fpu(unsigned int cpu)
+{
+	return __riscv_isa_extension_available(hart_isa[cpu].isa,
+					       RISCV_ISA_EXT_F) &&
+	       __riscv_isa_extension_available(hart_isa[cpu].isa,
+					       RISCV_ISA_EXT_D);
+}
+
+bool riscv_userspace_has_fpu(void)
+{
+	return has_fpu() ||
+	       static_branch_unlikely(&riscv_mismatched_fpu);
+}
diff --git a/arch/riscv/kernel/process.c b/arch/riscv/kernel/process.c
index 34c1d498d1ca..c2eecc3de872 100644
--- a/arch/riscv/kernel/process.c
+++ b/arch/riscv/kernel/process.c
@@ -31,6 +31,7 @@
 #include <asm/vector.h>
 #include <asm/cpufeature.h>
 #include <asm/exec.h>
+#include <asm/fpu.h>
 #include <asm/usercfi.h>
 
 #if defined(CONFIG_STACKPROTECTOR) && !defined(CONFIG_STACKPROTECTOR_PER_TASK)
@@ -145,7 +146,7 @@ void start_thread(struct pt_regs *regs, unsigned long pc,
 	unsigned long sp)
 {
 	regs->status = SR_PIE;
-	if (has_fpu()) {
+	if (riscv_userspace_has_fpu()) {
 		regs->status |= SR_FS_INITIAL;
 		/*
 		 * Restore the initial value to the FP register
diff --git a/arch/riscv/kernel/signal.c b/arch/riscv/kernel/signal.c
index 6f6f3315bc09..09a14cae0d0b 100644
--- a/arch/riscv/kernel/signal.c
+++ b/arch/riscv/kernel/signal.c
@@ -230,7 +230,7 @@ static long restore_sigcontext(struct pt_regs *regs,
 		return err;
 
 	/* Restore the floating-point state. */
-	if (has_fpu()) {
+	if (riscv_userspace_has_fpu()) {
 		err = restore_fp_state(regs, &sc->sc_fpregs);
 		if (unlikely(err))
 			return err;
@@ -363,7 +363,7 @@ static long setup_sigcontext(struct rt_sigframe __user *frame,
 	/* sc_regs is structured the same as the start of pt_regs */
 	err = __copy_to_user(&sc->sc_regs, regs, sizeof(sc->sc_regs));
 	/* Save the floating-point state. */
-	if (has_fpu())
+	if (riscv_userspace_has_fpu())
 		err |= save_fp_state(regs, &sc->sc_fpregs);
 	/* Save the vector state. */
 	for (i = 0; i < nr_arch_exts; i++) {
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
