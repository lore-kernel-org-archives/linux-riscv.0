Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E937B606A334
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 04:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DA6PE+FR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3n9X4PO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z/p7RfWYHTVVaEul3Pv1/hugiMIZWKD9ETHidSSJrxM=; b=DA6PE+FRsDkDka8xFqMMgwWVl0
	xjoQgfzMnaQQdaGedbZL0wrui+CbRRxk9b/grQToGQ+S3lhm66Blxk3+o5e7jm0NQN71h/ugRj7ge
	M6I8736MDhaUy125Mu7+Co6xfj4vsIoXEstz/j/b+PUClfKOA7SFCr6f0OXR2N33LtVYJ4lGYVwBQ
	AfRHHLoMEHuJ9EuexgkI6Moi4s0Uoi2S6QpfC5k3fQoKWxVRCV6tq3No/llq0Dl7XU8X0t37Z33UD
	sWJnfXfInR6aFBblkpiizw7gfz87uAk4uLiSDHQ4IkPh5wz3Ku8DE+5IsxXKDWdkrV3EbJ5zui+dF
	2mSVqpRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFUB-00000006b75-3XpM;
	Tue, 01 Dec 2026 04:28:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFU3-00000006ayU-10zv;
	Tue, 01 Dec 2026 04:28:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DC7CB41879;
	Tue,  1 Dec 2026 04:28:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA1221F00927;
	Tue,  1 Dec 2026 04:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796099330;
	bh=y92XPTRyMOgcrKQ5+Bm4vgl3irJIFo1nwoVYOyPgSTc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O3n9X4PO5GfPnL7wAZArM327uwre/LAy0ejoqyTF6YK+mVSLi0afcyVG3SCcSxQwB
	 sJnv+s4U/IZp6Jljv/ht5zB2jmQNRipuwiuzwSWYoasQrDhR0NaY3lpojn06bl8qIE
	 uXxGI26fS+9aPDB2tEnISeYbxU7BbYQriKII46KkG/Q8+aS1jyzMKzSwvavOmdC02Q
	 c0yDIn3pSzh0QiPJvuyd2xPX0J2Q7DNtfrD07VTNg3t3cgYG/z83htQCTBBG6rnX4K
	 HrgoTJxMSWyFGbKOTJkczmD4F9IIO9tAoQtJMRbH+xbf9SYK1kHpEIiNSpvtDtN3bO
	 hSLmBBIGugiNA==
From: Song Liu <song@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	bpf@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	peterz@infradead.org,
	tglx@kernel.org,
	frederic@kernel.org,
	paulmck@kernel.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	ojeda@kernel.org,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>
Subject: [PATCH v3 21/22] riscv: Mark helpers called from noinstr code notrace
Date: Mon, 30 Nov 2026 20:22:00 -0800
Message-ID: <20261201042201.3199928-22-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261201042201.3199928-1-song@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some noinstr code calls plain inline riscv helpers at points where
tracing is not safe:

 - ct_idle_exit() calls raw_local_irq_save() and
   raw_local_irq_restore() around ct_kernel_enter(), and cpu_idle_poll()
   calls raw_local_irq_enable() and cpu_relax() between
   ct_cpuidle_enter() and ct_cpuidle_exit(), while RCU is not watching.
   On riscv, the arch_local_irq_*() helpers behind these are plain
   inline functions. On x86 and arm64 they are __always_inline.

 - arch_cpu_idle() calls cpu_do_idle() while RCU is not watching.

 - do_trap_ecall_u() calls riscv_v_vstate_discard() before
   syscall_enter_from_user_mode(), while RCU is not watching.

With clang, a riscv defconfig build has out-of-line copies of
cpu_do_idle(), riscv_v_vstate_discard() and several of the irqflags
helpers, called from these functions and from other noinstr code. The
copies are untraced only because inline implies notrace.

Mark these helpers notrace explicitly, together with the rest of the
irqflags helpers and the helpers that riscv_v_vstate_discard() calls.
No functional change.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/riscv/include/asm/cpuidle.h        |  2 +-
 arch/riscv/include/asm/irqflags.h       | 14 +++++++-------
 arch/riscv/include/asm/vdso/processor.h |  2 +-
 arch/riscv/include/asm/vector.h         |  8 ++++----
 4 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/arch/riscv/include/asm/cpuidle.h b/arch/riscv/include/asm/cpuidle.h
index 71fdc607d4bc..20b34b344451 100644
--- a/arch/riscv/include/asm/cpuidle.h
+++ b/arch/riscv/include/asm/cpuidle.h
@@ -10,7 +10,7 @@
 #include <asm/barrier.h>
 #include <asm/processor.h>
 
-static inline void cpu_do_idle(void)
+static inline void notrace cpu_do_idle(void)
 {
 	/*
 	 * Add mb() here to ensure that all
diff --git a/arch/riscv/include/asm/irqflags.h b/arch/riscv/include/asm/irqflags.h
index 6fd8cbfcfcc7..905ea914521f 100644
--- a/arch/riscv/include/asm/irqflags.h
+++ b/arch/riscv/include/asm/irqflags.h
@@ -10,43 +10,43 @@
 #include <asm/csr.h>
 
 /* read interrupt enabled status */
-static inline unsigned long arch_local_save_flags(void)
+static inline unsigned long notrace arch_local_save_flags(void)
 {
 	return csr_read(CSR_STATUS);
 }
 
 /* unconditionally enable interrupts */
-static inline void arch_local_irq_enable(void)
+static inline void notrace arch_local_irq_enable(void)
 {
 	csr_set(CSR_STATUS, SR_IE);
 }
 
 /* unconditionally disable interrupts */
-static inline void arch_local_irq_disable(void)
+static inline void notrace arch_local_irq_disable(void)
 {
 	csr_clear(CSR_STATUS, SR_IE);
 }
 
 /* get status and disable interrupts */
-static inline unsigned long arch_local_irq_save(void)
+static inline unsigned long notrace arch_local_irq_save(void)
 {
 	return csr_read_clear(CSR_STATUS, SR_IE);
 }
 
 /* test flags */
-static inline int arch_irqs_disabled_flags(unsigned long flags)
+static inline int notrace arch_irqs_disabled_flags(unsigned long flags)
 {
 	return !(flags & SR_IE);
 }
 
 /* test hardware interrupt enable bit */
-static inline int arch_irqs_disabled(void)
+static inline int notrace arch_irqs_disabled(void)
 {
 	return arch_irqs_disabled_flags(arch_local_save_flags());
 }
 
 /* set interrupt enabled status */
-static inline void arch_local_irq_restore(unsigned long flags)
+static inline void notrace arch_local_irq_restore(unsigned long flags)
 {
 	csr_set(CSR_STATUS, flags & SR_IE);
 }
diff --git a/arch/riscv/include/asm/vdso/processor.h b/arch/riscv/include/asm/vdso/processor.h
index c42f95dc8811..a0636bbda765 100644
--- a/arch/riscv/include/asm/vdso/processor.h
+++ b/arch/riscv/include/asm/vdso/processor.h
@@ -8,7 +8,7 @@
 #include <asm/errata_list.h>
 #include <asm/insn-def.h>
 
-static inline void cpu_relax(void)
+static inline void notrace cpu_relax(void)
 {
 #ifdef __riscv_muldiv
 	int dummy;
diff --git a/arch/riscv/include/asm/vector.h b/arch/riscv/include/asm/vector.h
index 3381a535abb4..735841258fe3 100644
--- a/arch/riscv/include/asm/vector.h
+++ b/arch/riscv/include/asm/vector.h
@@ -90,7 +90,7 @@ static inline void __riscv_v_vstate_clean(struct pt_regs *regs)
 	regs->status = __riscv_v_vstate_or(regs->status, CLEAN);
 }
 
-static inline void __riscv_v_vstate_dirty(struct pt_regs *regs)
+static inline void notrace __riscv_v_vstate_dirty(struct pt_regs *regs)
 {
 	regs->status = __riscv_v_vstate_or(regs->status, DIRTY);
 }
@@ -105,7 +105,7 @@ static inline void riscv_v_vstate_on(struct pt_regs *regs)
 	regs->status = __riscv_v_vstate_or(regs->status, INITIAL);
 }
 
-static inline bool riscv_v_vstate_query(struct pt_regs *regs)
+static inline bool notrace riscv_v_vstate_query(struct pt_regs *regs)
 {
 	return !__riscv_v_vstate_check(regs->status, OFF);
 }
@@ -272,7 +272,7 @@ static inline void __riscv_v_vstate_restore(struct __riscv_v_ext_state *restore_
 	riscv_v_disable();
 }
 
-static inline void __riscv_v_vstate_discard(void)
+static inline void notrace __riscv_v_vstate_discard(void)
 {
 	unsigned long vl, vtype_inval = 1UL << (BITS_PER_LONG - 1);
 
@@ -300,7 +300,7 @@ static inline void __riscv_v_vstate_discard(void)
 	riscv_v_disable();
 }
 
-static inline void riscv_v_vstate_discard(struct pt_regs *regs)
+static inline void notrace riscv_v_vstate_discard(struct pt_regs *regs)
 {
 	if (riscv_v_vstate_query(regs)) {
 		__riscv_v_vstate_discard();
-- 
2.53.1-Meta


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
