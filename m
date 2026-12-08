Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F342606A31D
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 21:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gE2EMu8a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YfKaHITD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q1znMMIq9xa7XJe0Ql8rFlLYzyqrISXSMnvOznqxGeg=; b=gE2EMu8a6pApKwxDpTJxREHRk/
	66uZH4lkIeSuEj1nNhKG/q/5C2Uv1zh2vJHY4r0eEFxqGDftfsheY8TQomP5xcYddMJjePnpUZbX7
	ZXeJH3fDP9dIS9D2VzR6q9hFRDCttOGMjaw8qvgz1asaDedKhhpPJEDU2NbKE9+KDPVOwVjjr4M2d
	lFVisspE6j+oS6EZf6eUDB10lN/9IHbNtR0ZVDJ37gDdGN3S5ph8+oFwDn5cirMCq9mFKSUI9UoCG
	+IMxrWiv5NcdbJgxL7eWm6vfXTZroA70/Hr8RdOakgarOSI7XnkRQhrUaZxBVAScBralrtAyHpI9r
	hxTgo9/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2eo-0000000APEN-1SPV;
	Tue, 08 Dec 2026 21:23:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2ei-0000000AP8P-2kL4
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 21:23:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1DD0E62790;
	Tue,  8 Dec 2026 21:23:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 006C21F00A1B;
	Tue,  8 Dec 2026 21:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765003;
	bh=GK5Bv/gjWRQB3anaywiu2tcSsRZ287S09EOMI8Eb1x4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YfKaHITDehE0VMRTeKQkZIWWkCEmOO7JgP8oFDhiTORRGyyzbtAZuSLo+PpfBvc+F
	 zrK1+iDg7T1CWRp4OrLKY6SkBpxjqgGYogJLgoe/yZogJZ+KSmugCTAHrqq4bwwxnv
	 pSf3OLKnoFr86Fz9b/CT1TiVtCrXqBgXAd2NW9O4FDr0OTPbxngw9xEhFdclhZgqS7
	 m08TSJcbyFBh1rRfGFe2cT9CUI2AePc+ou5alQ0ryK0l81eB+FyMEO10ttEisUnIxe
	 C6w88wL1ei8NyFgwEw5SLxgZ48331Xv9CnlZ5ezmsCOpxXOHt1FhSoxjrxTfeZyHbm
	 5BTooZk8zA5rA==
From: Song Liu <song@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org,
	live-patching@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	peterz@infradead.org,
	ojeda@kernel.org,
	david.laight.linux@gmail.com,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	Anup Patel <anup@brainfault.org>,
	linux-pm@vger.kernel.org
Subject: [PATCH v4 30/31] riscv: Make helpers called from noinstr code __always_inline
Date: Tue,  8 Dec 2026 13:20:22 -0800
Message-ID: <20261208212023.2149318-31-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208212023.2149318-1-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some noinstr code calls plain inline riscv helpers at points where
tracing is not safe:

 - cpu_idle_poll() calls cpu_relax() between ct_cpuidle_enter() and
   ct_cpuidle_exit(), while RCU is not watching.

 - arch_cpu_idle() calls cpu_do_idle() while RCU is not watching.

 - __sbi_enter_domain_idle_state() calls
   sbi_is_domain_state_available() and sbi_get_domain_state() between
   ct_cpuidle_enter() and ct_cpuidle_exit().

 - do_trap_ecall_u() calls riscv_v_vstate_discard() before
   syscall_enter_from_user_mode_randomize_stack(), while RCU is not
   watching.

With clang, a riscv defconfig build has out-of-line copies of
cpu_do_idle() and riscv_v_vstate_discard(), called from these
functions. The copies are untraced only because inline implies notrace.

Make these helpers __always_inline, which implies notrace, together
with wait_for_interrupt(), which cpu_do_idle() calls, and the helpers
that riscv_v_vstate_discard() calls. The riscv irqflags helpers, which
ct_idle_exit() and cpu_idle_poll() also use while RCU is not watching,
are made __always_inline by an earlier patch in this series. No
functional change.

Cc: Paul Walmsley <pjw@kernel.org>
Cc: Palmer Dabbelt <palmer@dabbelt.com>
Cc: Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-riscv@lists.infradead.org
Cc: Anup Patel <anup@brainfault.org>
Cc: linux-pm@vger.kernel.org
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/riscv/include/asm/cpuidle.h        | 2 +-
 arch/riscv/include/asm/processor.h      | 2 +-
 arch/riscv/include/asm/vdso/processor.h | 2 +-
 arch/riscv/include/asm/vector.h         | 8 ++++----
 drivers/cpuidle/cpuidle-riscv-sbi.c     | 4 ++--
 5 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/arch/riscv/include/asm/cpuidle.h b/arch/riscv/include/asm/cpuidle.h
index 71fdc607d4bc..edb064a8d2e5 100644
--- a/arch/riscv/include/asm/cpuidle.h
+++ b/arch/riscv/include/asm/cpuidle.h
@@ -10,7 +10,7 @@
 #include <asm/barrier.h>
 #include <asm/processor.h>
 
-static inline void cpu_do_idle(void)
+static __always_inline void cpu_do_idle(void)
 {
 	/*
 	 * Add mb() here to ensure that all
diff --git a/arch/riscv/include/asm/processor.h b/arch/riscv/include/asm/processor.h
index e9d339bcb7e9..a921c6f2675a 100644
--- a/arch/riscv/include/asm/processor.h
+++ b/arch/riscv/include/asm/processor.h
@@ -186,7 +186,7 @@ extern void start_thread(struct pt_regs *regs,
 extern unsigned long __get_wchan(struct task_struct *p);
 
 
-static inline void wait_for_interrupt(void)
+static __always_inline void wait_for_interrupt(void)
 {
 	ALT_RISCV_WFI();
 }
diff --git a/arch/riscv/include/asm/vdso/processor.h b/arch/riscv/include/asm/vdso/processor.h
index c42f95dc8811..1752eccc8dd5 100644
--- a/arch/riscv/include/asm/vdso/processor.h
+++ b/arch/riscv/include/asm/vdso/processor.h
@@ -8,7 +8,7 @@
 #include <asm/errata_list.h>
 #include <asm/insn-def.h>
 
-static inline void cpu_relax(void)
+static __always_inline void cpu_relax(void)
 {
 #ifdef __riscv_muldiv
 	int dummy;
diff --git a/arch/riscv/include/asm/vector.h b/arch/riscv/include/asm/vector.h
index 3381a535abb4..4132deed8954 100644
--- a/arch/riscv/include/asm/vector.h
+++ b/arch/riscv/include/asm/vector.h
@@ -90,7 +90,7 @@ static inline void __riscv_v_vstate_clean(struct pt_regs *regs)
 	regs->status = __riscv_v_vstate_or(regs->status, CLEAN);
 }
 
-static inline void __riscv_v_vstate_dirty(struct pt_regs *regs)
+static __always_inline void __riscv_v_vstate_dirty(struct pt_regs *regs)
 {
 	regs->status = __riscv_v_vstate_or(regs->status, DIRTY);
 }
@@ -105,7 +105,7 @@ static inline void riscv_v_vstate_on(struct pt_regs *regs)
 	regs->status = __riscv_v_vstate_or(regs->status, INITIAL);
 }
 
-static inline bool riscv_v_vstate_query(struct pt_regs *regs)
+static __always_inline bool riscv_v_vstate_query(struct pt_regs *regs)
 {
 	return !__riscv_v_vstate_check(regs->status, OFF);
 }
@@ -272,7 +272,7 @@ static inline void __riscv_v_vstate_restore(struct __riscv_v_ext_state *restore_
 	riscv_v_disable();
 }
 
-static inline void __riscv_v_vstate_discard(void)
+static __always_inline void __riscv_v_vstate_discard(void)
 {
 	unsigned long vl, vtype_inval = 1UL << (BITS_PER_LONG - 1);
 
@@ -300,7 +300,7 @@ static inline void __riscv_v_vstate_discard(void)
 	riscv_v_disable();
 }
 
-static inline void riscv_v_vstate_discard(struct pt_regs *regs)
+static __always_inline void riscv_v_vstate_discard(struct pt_regs *regs)
 {
 	if (riscv_v_vstate_query(regs)) {
 		__riscv_v_vstate_discard();
diff --git a/drivers/cpuidle/cpuidle-riscv-sbi.c b/drivers/cpuidle/cpuidle-riscv-sbi.c
index eacffd4c02fe..36f088556a3d 100644
--- a/drivers/cpuidle/cpuidle-riscv-sbi.c
+++ b/drivers/cpuidle/cpuidle-riscv-sbi.c
@@ -54,7 +54,7 @@ static inline void sbi_set_domain_state(u32 state)
 	data->state = state;
 }
 
-static inline u32 sbi_get_domain_state(void)
+static __always_inline u32 sbi_get_domain_state(void)
 {
 	struct sbi_domain_state *data = this_cpu_ptr(&domain_state);
 
@@ -68,7 +68,7 @@ static inline void sbi_clear_domain_state(void)
 	data->available = false;
 }
 
-static inline bool sbi_is_domain_state_available(void)
+static __always_inline bool sbi_is_domain_state_available(void)
 {
 	struct sbi_domain_state *data = this_cpu_ptr(&domain_state);
 
-- 
2.53.1-Meta


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
