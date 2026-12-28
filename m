Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91436606A683
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 02:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oTBbT4bc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=i0ClCR+a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TzuExivuQUHE+9pWufptk1kxQE3ShITg29rioGRdDgE=; b=oTBbT4bcORbvoculYnybeYMaU+
	tGH/d3cFd4LiACm+8XYNqpNchj/kve7j9DLaKRKn2VLYwaZ6tcKBQuO/TRjQuIinOnQFns/Q4J0vQ
	9+GL+Bo1tC6487Mc7NIz21MtjyocRUbYKd2kv4BavZw0nqNWY0n5ClOfwr1fbReDs5SLW5Rwbwpsx
	/BRvjURffEa8wl2m4RQcOB2r1n/8Km8pHHj/FpocqBKHNYFhsu2soEiC3dtMbZQHXVHrRpZlvPGDj
	lXcJ7ApHByA49iIzQN12ywnKSLKa/OWSx5jyGLnqxDUU3fOq4JtoXRL/noD/W/schx2mTcWH5psRB
	RrKrus2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0lW-00000001U0h-2THl;
	Mon, 28 Dec 2026 02:47:14 +0000
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0lS-00000001Ty3-3x5T
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 02:47:13 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso33378865ad.1
        for <linux-riscv@lists.infradead.org>; Sun, 27 Dec 2026 18:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798426030; x=1799030830; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=230d5xYYDV2SxvXjUgsBRSZ16BDLowyGJ6qI9S1Zn5I=;
        b=i0ClCR+aHqoYrZfIqJDSenv3G2cjDTVYV4xdTBFI/cxRZZL3KpTK3RDaPyjGMvX+Py
         ObNydj0tY0TvlAnKAVRMclEWuNmZoAArGlPBY0Ctn0lXBChdx947XZbt97SnP4J/zU+G
         fmKYCXGxSYwIjxjkyqWRGO0i/ezj1UjSJMcBc/egmQWR7bXahdq/HIpPbKpIDxOAdz2a
         PKG6mKaScZUu/N7LQmdGt0CnUZvbWGWppvxZltZaKGQ8888i1rrdoG4Briz+vDpvOdK0
         30RY57wiJ0TfX4rAnantgNyN+lA3K13+ItDTWqqsCTPJwj16/eoS9okJK1ZsRzj8OQKI
         Ad9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426030; x=1799030830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=230d5xYYDV2SxvXjUgsBRSZ16BDLowyGJ6qI9S1Zn5I=;
        b=BFEItskB5xrs+OBi3+8GPGFJyXxI+3+I8yWPNf9Ruj3x3aql8sQKGwIOyiJUyeYlkk
         0+uylwf4LIltXApxACIixApYbHdzFTSTU0kZtXbSF5SLZoSjv8gE5NtCqxrwJ74mbb7s
         mk/f9Hy/CWTE24ludaViAhjGgUy/cTgU+SYu2LfBMhcFVoNCnDCPY5zINHhpJN6c5wcr
         14guBIeAzWMU+vMNqQ+ms360wPMY8LDXxSLT+YhLYAZq69KmI1eMe6qfcNZYXtW2OO9L
         I8o94EmK2wgGw1qnnwfXgrP8DfV6S59kPJOBWc5r/K73jPvCvk5/Qxzg6Wo8MCdM9L6O
         I/WQ==
X-Forwarded-Encrypted: i=1; AL+hErEAQ2DEEhrTCjOwmf7L55ddmBBKnwmUtVYlXTLEal30HojSFcU8+v7R9u6vGedrcfzjGHig0UxzpQgzIg==@lists.infradead.org
X-Gm-Message-State: AB4q+uE/wy8kP1Epw5l0dpxiU1vnDEiHRWGBJd++y+ab3t4uuU1EVVaW
	TZ7yJ+nMa9pPYbXHk/Nfu2uyCWTlSbCEsVjQOn9weNtnaQBF5d4VEuz4ijAc9vP3lLU=
X-Gm-Gg: AZFdTZeNeDzZ8rbqH0AHhiy1U7D62WRm4HeSnGp8VPb/ToBYEko3Yo88mg0CGPY0R24
	VIaHALMJKe2aPeq8JVai9gvSFTfTxlm9TpmhyDa29CTB06dpHj2DYe4VK61jTwqwb3h/aE6x6Qx
	Fr+tF0wFkfB5mwChAPUH0wJj9kWavl5tTekbuU5YpHwmPu4x38sq62BOLRmAhvyn1fJ8hMW7e0W
	eC6Vq5c99hKRdw365Ksdv24jg8KjLAXrVEJu/PhcFRk1H5HtR0OV7Se+qJsekT/FaDuWsdkWubU
	N1ARyXzTJyRGez3mOs3j2v2oJRF6J08h0xoXTxuH1zM/oPKK/YwKhgjhr0q9u+nDlLDLEqapfwI
	wW0/NzW2exZ17DT4r7P35zyvNMtVa8wbfrR2Q40x3UvHgZir9te6IoXuWuekIrJLhfPuhvWVOax
	CIGhwPoxF3G6x4w0YS3pP3+D5o4Chdza3zrgOreLQYgLLPaQajeo3M/zxr+ohFc4d5/Kz6hZc2H
	2lYwL8I/PVQa2LB1nLidiKlXOoxofsiHO16L6pHPCZnDF1N2RhITOtiCNt7GQcjXt4MNWgKjcJu
	0NhAOl3xtF56py+/pZN77P1uGIDStjgxi3wfcbL2jZlieVCKAiPTmwy0tdYzMoQ6q0H34iNrZtJ
	bZ5rg+dkPpSd9sQ==
X-Received: by 2002:a17:902:cec3:b0:2f5:3a4b:e059 with SMTP id d9443c01a7336-2f7722e8adamr161099135ad.19.1798426030125;
        Sun, 27 Dec 2026 18:47:10 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm99686275ad.33.2026.12.27.18.47.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 18:47:09 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	anup@brainfault.org,
	atish.patra@linux.dev,
	oleg@redhat.com,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 4/5] riscv: fpu: Record and invalidate the FP register owner
Date: Mon, 28 Dec 2026 10:46:32 +0800
Message-Id: <20261228024633.96310-5-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261228024633.96310-1-cuiyunhui@bytedance.com>
References: <20261228024633.96310-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_184711_005521_C6BFB30C 
X-CRM114-Status: GOOD (  15.60  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an FP-enabled task switches to one with FS off, its FP state stays
in the registers. Record the outgoing task on that CPU so a later
switch can tell whether the registers still hold its state.

The kernel drops the record on ptrace FP writes, exec, kernel or guest
FP use, CPU hotplug, and resume.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/fpu.h        |  4 ++
 arch/riscv/include/asm/switch_to.h  | 21 +++++++++--
 arch/riscv/kernel/cpu-hotplug.c     |  2 +
 arch/riscv/kernel/kernel_mode_fpu.c | 57 +++++++++++++++++++++++++++++
 arch/riscv/kernel/ptrace.c          |  1 +
 arch/riscv/kernel/smpboot.c         |  2 +
 arch/riscv/kernel/suspend.c         |  2 +
 arch/riscv/kvm/vcpu_fp.c            |  2 +
 8 files changed, 87 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/include/asm/fpu.h b/arch/riscv/include/asm/fpu.h
index 91c04c244e12d..ab99ed7bb33cb 100644
--- a/arch/riscv/include/asm/fpu.h
+++ b/arch/riscv/include/asm/fpu.h
@@ -13,4 +13,8 @@
 void kernel_fpu_begin(void);
 void kernel_fpu_end(void);
 
+#ifdef CONFIG_FPU
+void riscv_fpu_prepare_guest(void);
+#endif
+
 #endif /* ! _ASM_RISCV_FPU_H */
diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/switch_to.h
index 9130dd02956f0..5161d23b96292 100644
--- a/arch/riscv/include/asm/switch_to.h
+++ b/arch/riscv/include/asm/switch_to.h
@@ -25,6 +25,10 @@ void __fstate_restore_fs_on(struct task_struct *restore_from);
 void __fstate_save_restore(struct task_struct *prev,
 			   struct task_struct *next);
 
+void riscv_fpu_invalidate_cpu(void);
+void riscv_fpu_save_and_record(struct task_struct *task, struct pt_regs *regs);
+void riscv_fpu_invalidate_task(struct task_struct *task);
+
 static inline void __fstate_clean(struct pt_regs *regs)
 {
 	regs->status = (regs->status & ~SR_FS) | SR_FS_CLEAN;
@@ -35,6 +39,7 @@ static inline void fstate_off(struct task_struct *task,
 {
 	preempt_disable();
 	regs->status = (regs->status & ~SR_FS) | SR_FS_OFF;
+	riscv_fpu_invalidate_cpu();
 	preempt_enable();
 }
 
@@ -77,17 +82,24 @@ static inline void __switch_to_fpu(struct task_struct *prev,
 {
 	struct pt_regs *prev_regs = task_pt_regs(prev);
 	struct pt_regs *next_regs = task_pt_regs(next);
+	unsigned long prev_fs = prev_regs->status & SR_FS;
+	unsigned long next_fs = next_regs->status & SR_FS;
+
+	if (unlikely(next_fs == SR_FS_OFF)) {
+		if (prev_fs != SR_FS_OFF)
+			riscv_fpu_save_and_record(prev, prev_regs);
+		return;
+	}
 
-	if ((prev_regs->status & SR_FS) == SR_FS_DIRTY &&
-	    (next_regs->status & SR_FS) != SR_FS_OFF) {
+	if (prev_fs == SR_FS_DIRTY) {
 		__fstate_save_restore(prev, next);
 		__fstate_clean(prev_regs);
 		__fstate_clean(next_regs);
 		return;
 	}
 
-	fstate_save_preempt_off(prev, prev_regs);
-	fstate_restore_preempt_off(next, next_regs);
+	__fstate_restore(next);
+	__fstate_clean(next_regs);
 }
 
 static __always_inline bool has_fpu(void)
@@ -96,6 +108,7 @@ static __always_inline bool has_fpu(void)
 	return riscv_has_extension_likely(RISCV_ISA_EXT_D);
 }
 #else
+static inline void riscv_fpu_invalidate_cpu(void) { }
 static __always_inline bool has_fpu(void) { return false; }
 #define fstate_save(task, regs) do { } while (0)
 #define fstate_restore(task, regs) do { } while (0)
diff --git a/arch/riscv/kernel/cpu-hotplug.c b/arch/riscv/kernel/cpu-hotplug.c
index 3480431225936..d8d5b20e8aa9a 100644
--- a/arch/riscv/kernel/cpu-hotplug.c
+++ b/arch/riscv/kernel/cpu-hotplug.c
@@ -13,6 +13,7 @@
 #include <linux/sched/hotplug.h>
 #include <asm/irq.h>
 #include <asm/cpu_ops.h>
+#include <asm/fpu.h>
 #include <asm/numa.h>
 #include <asm/smp.h>
 
@@ -34,6 +35,7 @@ int __cpu_disable(void)
 	if (!cpu_ops->cpu_stop)
 		return -EOPNOTSUPP;
 
+	riscv_fpu_invalidate_cpu();
 	remove_cpu_topology(cpu);
 	numa_remove_cpu(cpu);
 	set_cpu_online(cpu, false);
diff --git a/arch/riscv/kernel/kernel_mode_fpu.c b/arch/riscv/kernel/kernel_mode_fpu.c
index e47ed72677b3e..c172d0344ec22 100644
--- a/arch/riscv/kernel/kernel_mode_fpu.c
+++ b/arch/riscv/kernel/kernel_mode_fpu.c
@@ -4,18 +4,75 @@
  */
 
 #include <linux/export.h>
+#include <linux/kvm_types.h>
+#include <linux/percpu.h>
 #include <linux/preempt.h>
+#include <linux/sched/task.h>
 
 #include <asm/csr.h>
 #include <asm/fpu.h>
 #include <asm/processor.h>
 #include <asm/switch_to.h>
 
+static DEFINE_PER_CPU(struct task_struct *, riscv_fstate_owner);
+
+static unsigned int fstate_task_cpu(struct task_struct *task)
+{
+#ifdef CONFIG_SMP
+	return READ_ONCE(task->thread.prev_cpu);
+#else
+	return 0;
+#endif
+}
+
+static void fstate_set_owner(struct task_struct *task)
+{
+	struct task_struct **owner = this_cpu_ptr(&riscv_fstate_owner);
+	struct task_struct *old;
+
+	if (READ_ONCE(*owner) == task)
+		return;
+
+	if (task)
+		get_task_struct(task);
+	old = xchg(owner, task);
+	if (old)
+		put_task_struct(old);
+}
+
+void riscv_fpu_invalidate_cpu(void)
+{
+	fstate_set_owner(NULL);
+}
+
+void riscv_fpu_invalidate_task(struct task_struct *task)
+{
+	unsigned int cpu = fstate_task_cpu(task);
+
+	if (cpu < nr_cpu_ids &&
+	    cmpxchg(&per_cpu(riscv_fstate_owner, cpu), task, NULL) == task)
+		put_task_struct(task);
+}
+
+void riscv_fpu_prepare_guest(void)
+{
+	riscv_fpu_invalidate_cpu();
+}
+EXPORT_SYMBOL_FOR_KVM(riscv_fpu_prepare_guest);
+
+noinline void riscv_fpu_save_and_record(struct task_struct *task,
+				       struct pt_regs *regs)
+{
+	fstate_save_preempt_off(task, regs);
+	fstate_set_owner(task->flags & PF_EXITING ? NULL : task);
+}
+
 void kernel_fpu_begin(void)
 {
 	struct pt_regs *regs = task_pt_regs(current);
 
 	preempt_disable();
+	riscv_fpu_invalidate_cpu();
 	csr_set(CSR_STATUS, SR_FS);
 	if ((regs->status & SR_FS) == SR_FS_DIRTY) {
 		__fstate_save_fs_on(current);
diff --git a/arch/riscv/kernel/ptrace.c b/arch/riscv/kernel/ptrace.c
index a0055743d3ba5..2ec5a735f57bb 100644
--- a/arch/riscv/kernel/ptrace.c
+++ b/arch/riscv/kernel/ptrace.c
@@ -79,6 +79,7 @@ static int riscv_fpr_set(struct task_struct *target,
 	int ret;
 	struct __riscv_d_ext_state *fstate = &target->thread.fstate;
 
+	riscv_fpu_invalidate_task(target);
 	ret = user_regset_copyin(&pos, &count, &kbuf, &ubuf, fstate, 0,
 				 offsetof(struct __riscv_d_ext_state, fcsr));
 	if (!ret) {
diff --git a/arch/riscv/kernel/smpboot.c b/arch/riscv/kernel/smpboot.c
index 6436cf1fac067..a7f5df4cc7951 100644
--- a/arch/riscv/kernel/smpboot.c
+++ b/arch/riscv/kernel/smpboot.c
@@ -33,6 +33,7 @@
 #include <asm/numa.h>
 #include <asm/tlbflush.h>
 #include <asm/sections.h>
+#include <asm/fpu.h>
 #include <asm/smp.h>
 #include <uapi/asm/hwcap.h>
 #include <asm/vector.h>
@@ -251,6 +252,7 @@ asmlinkage __visible void smp_callin(void)
 	pr_debug("CPU%u: Booted secondary hartid %lu\n", curr_cpuid,
 		cpuid_to_hartid_map(curr_cpuid));
 
+	riscv_fpu_invalidate_cpu();
 	set_cpu_online(curr_cpuid, true);
 
 	/*
diff --git a/arch/riscv/kernel/suspend.c b/arch/riscv/kernel/suspend.c
index 3d74ac6440491..ca7670ed086bb 100644
--- a/arch/riscv/kernel/suspend.c
+++ b/arch/riscv/kernel/suspend.c
@@ -9,6 +9,7 @@
 #include <linux/ftrace.h>
 #include <linux/suspend.h>
 #include <asm/csr.h>
+#include <asm/fpu.h>
 #include <asm/sbi.h>
 #include <asm/suspend.h>
 
@@ -43,6 +44,7 @@ void suspend_save_csrs(struct suspend_context *context)
 
 void suspend_restore_csrs(struct suspend_context *context)
 {
+	riscv_fpu_invalidate_cpu();
 	riscv_clear_hypervisor_csr();
 
 	csr_write(CSR_SCRATCH, 0);
diff --git a/arch/riscv/kvm/vcpu_fp.c b/arch/riscv/kvm/vcpu_fp.c
index bb11e6757d349..bc57a83d5e2ef 100644
--- a/arch/riscv/kvm/vcpu_fp.c
+++ b/arch/riscv/kvm/vcpu_fp.c
@@ -13,6 +13,7 @@
 #include <linux/nospec.h>
 #include <linux/uaccess.h>
 #include <asm/cpufeature.h>
+#include <asm/fpu.h>
 #include <asm/kvm_isa.h>
 
 #ifdef CONFIG_FPU
@@ -60,6 +61,7 @@ void kvm_riscv_vcpu_guest_fp_restore(struct kvm_cpu_context *cntx,
 
 void kvm_riscv_vcpu_host_fp_save(struct kvm_cpu_context *cntx)
 {
+	riscv_fpu_prepare_guest();
 	/* No need to check host sstatus as it can be modified outside */
 	if (!kvm_riscv_isa_check_host(D))
 		__kvm_riscv_fp_d_save(cntx);
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
