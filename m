Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26DCE606A323
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 11:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RggVhJX/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=openrv64.org header.i=@openrv64.org header.a=rsa-sha256 header.s=mail header.b=chrlX9bZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/FOfUDMUg6Em85VGCG37Ek0tDYiO0BaM+yIQW3wkYJM=; b=RggVhJX/r4FklEX68vWpgeqkBZ
	xKr5m1w87XcQ6W6S27zMwS0B2vldJcGUv1EHersXJsC1ACbwGxdnCnTqxhGxg5CvtK7K90OipLtXO
	cuiM1IdYtFODLb53LspHx6A+Wn97BbtSbYGGg4EQVwA2wmHcI6oKbCEy6b18tgmukfGfLcJbn1dZd
	5zAxqqRYehfjAGBjcZRSWdf4nY4Cdt7uztNtN2ToR1xa6yV+6Z6aLdwM2cWbv4ZeLceTbvBWHuzix
	rQ4W8ZkGzbPtdTnbcslKunQOeQAy2ifmXae6kDo01H45EvHqelp1xsYZBtCfoA7r5TOdhvFBJpRT5
	cCDivN0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiAI-0000000BGWW-2koq;
	Wed, 02 Dec 2026 11:06:22 +0000
Received: from ec2-50-18-237-193.us-west-1.compute.amazonaws.com ([50.18.237.193] helo=mail.321.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiAG-0000000BGVD-0tFQ
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 11:06:21 +0000
Received: from xev.wo.x3ns.net (78-73-21-30-no600.tbcn.telia.com [78.73.21.30])
	by mail.321.com (Postfix) with ESMTPSA id F0E029D87BF;
	Wed,  2 Dec 2026 11:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=openrv64.org;
	s=mail; t=1796209580;
	bh=Ad5TyWcAg2dj1nOOOkZdepR1w1hhq3WO1Z07RoAo7GI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=chrlX9bZ15F2XeV7m3r44P7u1jLATKUYpySBfUpWSfrGEkAhbus2APpmP0Pu0Bvp6
	 fA/x7f3tCOf7mRgVL6/YomIkgs8/F+GQtfvQgjf2XxHC0R93JJR5UTNM3uLlWcGYMk
	 h71jjiKKjY5zurpBA54xY3XyHyRyL0OhgcQ9HV6iH3BhjTnROhEtjIOhgVFvfouXe6
	 k2qI9VJQpryF3qM0swdzvByJxVubVRtDevX7jXBRqbPfNtPQvYkwPetyadTkn4/8V3
	 6iH/O4fhYDWmWQKv8pHS0OMqAwZia5GIwJN3+EnWGXlNKZ/rHGc2F6ZPVmUTQbOBZY
	 EP0d32ZvHJD2w==
From: Ananth Jasty <ananth@openrv64.org>
To: linux-riscv@lists.infradead.org
Cc: Ananth Jasty <ananth@openrv64.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Andy Chiu <tchiu@tenstorrent.com>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Subject: [RFC PATCH 2/4] riscv: constrain ELF tasks with ISA-compatible CPU masks
Date: Wed,  2 Dec 2026 11:06:08 +0000
Message-ID: <20261201-asymmetric-fpu-rfc-2-af15b40d06de@openrv64.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-asymmetric-fpu-rfc-0-af15b40d06de@openrv64.org>
References: <20261201-asymmetric-fpu-rfc-0-af15b40d06de@openrv64.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_030620_272641_FF920795 
X-CRM114-Status: GOOD (  22.72  )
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

Represent a task's ISA affinity as a pointer to a shared, immutable CPU
mask. NULL means no ISA restriction. The ELF loader selects the mask,
fork inherits it and exec replaces it. Reuse the scheduler's compatible-CPU
hooks to enforce the restriction and restore saved user affinity when it
is removed by exec.

Keep ELF classification in elf.c and CPU enforcement independent of the
specific extension. Single- or double-float executables or interpreters
select the F+D mask; reject quad-float ABI and incompatible deadline
admission only when asymmetric FP policy is active.

The mask interface leaves room for later ISA policies without adding
speculative extension bits, per-task cpumask allocations or vector ABI.
Future policies must supply a mask satisfying all active requirements and
provide its lifetime, isolation and hotplug guarantees.

Both affinity and FP policy keys remain disabled until discovery and CPU
protection are installed in the next patch. The disabled scheduler path
stays inline behind a static key.

Assisted-by: LLM
Signed-off-by: Ananth Jasty <ananth@openrv64.org>
---
Please review ELF admission, saved affinity, deadline constraints and
cpuset fallback. The policy questions and runtime limits are in 0/4.
OpenAI Codex assistance includes code, tests and message preparation.

 arch/riscv/Kconfig                    |  1 +
 arch/riscv/include/asm/elf.h          | 26 +++++++++++++++++
 arch/riscv/include/asm/fpu.h          |  6 ++++
 arch/riscv/include/asm/isa_affinity.h | 24 ++++++++++++++++
 arch/riscv/include/asm/mmu_context.h  | 31 ++++++++++++++++++++
 arch/riscv/include/asm/processor.h    |  3 ++
 arch/riscv/include/asm/thread_info.h  |  2 ++
 arch/riscv/include/uapi/asm/elf.h     |  6 ++++
 arch/riscv/kernel/Makefile            |  1 +
 arch/riscv/kernel/elf.c               | 41 +++++++++++++++++++++++++++
 arch/riscv/kernel/fpu_asymmetric.c    |  7 +++++
 arch/riscv/kernel/process.c           | 19 +++++++++++++
 12 files changed, 167 insertions(+)
 create mode 100644 arch/riscv/include/asm/isa_affinity.h
 create mode 100644 arch/riscv/kernel/elf.c

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index d2db8f40c616..3b60b1bd5c3c 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -18,6 +18,7 @@ config RISCV
 	select ACPI_REDUCED_HARDWARE_ONLY if ACPI
 	select ACPI_RIMT if ACPI
 	select ACPI_SPCR_TABLE if ACPI
+	select ARCH_BINFMT_ELF_STATE
 	select ARCH_DMA_DEFAULT_COHERENT
 	select ARCH_ENABLE_HUGEPAGE_MIGRATION if HUGETLB_PAGE && MIGRATION
 	select ARCH_ENABLE_MEMORY_HOTPLUG if SPARSEMEM_VMEMMAP
diff --git a/arch/riscv/include/asm/elf.h b/arch/riscv/include/asm/elf.h
index aa4961b0e208..43e4328271ae 100644
--- a/arch/riscv/include/asm/elf.h
+++ b/arch/riscv/include/asm/elf.h
@@ -15,6 +15,7 @@
 #include <asm/byteorder.h>
 #include <asm/cacheinfo.h>
 #include <asm/cpufeature.h>
+#include <asm/isa_affinity.h>
 
 /*
  * These are used to set parameters in the core dumps.
@@ -37,6 +38,24 @@
 #define elf_check_arch(x) (((x)->e_machine == EM_RISCV) && \
 			   ((x)->e_ident[EI_CLASS] == ELF_CLASS))
 
+struct arch_elf_state {
+	const struct cpumask *isa_cpus;
+};
+
+#define INIT_ARCH_ELF_STATE {			\
+	.isa_cpus = NULL,			\
+}
+
+static inline int arch_elf_pt_proc(void *ehdr, void *phdr,
+				   struct file *file, bool is_interp,
+				   struct arch_elf_state *state)
+{
+	return 0;
+}
+
+int arch_check_elf(void *ehdr, bool has_interp, void *interp_ehdr,
+		   struct arch_elf_state *state);
+
 extern bool compat_elf_check_arch(Elf32_Ehdr *hdr);
 #define compat_elf_check_arch	compat_elf_check_arch
 
@@ -153,4 +172,11 @@ extern int compat_arch_setup_additional_pages(struct linux_binprm *bprm,
 				compat_arch_setup_additional_pages
 
 #endif /* CONFIG_COMPAT */
+
+#define SET_PERSONALITY2(ex, state)				\
+do {								\
+	SET_PERSONALITY(ex);					\
+	riscv_set_isa_cpus((state)->isa_cpus);		\
+} while (0)
+
 #endif /* _ASM_RISCV_ELF_H */
diff --git a/arch/riscv/include/asm/fpu.h b/arch/riscv/include/asm/fpu.h
index 555b918ecd1c..525c60f1c688 100644
--- a/arch/riscv/include/asm/fpu.h
+++ b/arch/riscv/include/asm/fpu.h
@@ -6,6 +6,7 @@
 #ifndef _ASM_RISCV_FPU_H
 #define _ASM_RISCV_FPU_H
 
+#include <linux/cpumask.h>
 #include <linux/jump_label.h>
 #include <asm/cpufeature-macros.h>
 
@@ -22,6 +23,7 @@ DECLARE_STATIC_KEY_FALSE(riscv_mismatched_fpu);
 
 bool riscv_cpu_has_fpu(unsigned int cpu);
 bool riscv_userspace_has_fpu(void);
+const struct cpumask *riscv_fpu_cpu_mask(void);
 
 static inline bool riscv_cpu_has_usable_fpu(unsigned int cpu)
 {
@@ -56,6 +58,10 @@ static inline bool riscv_userspace_has_fpu(void)
 	return false;
 }
 
+static inline const struct cpumask *riscv_fpu_cpu_mask(void)
+{
+	return NULL;
+}
 #endif
 
 void kernel_fpu_begin(void);
diff --git a/arch/riscv/include/asm/isa_affinity.h b/arch/riscv/include/asm/isa_affinity.h
new file mode 100644
index 000000000000..fc7cd967586a
--- /dev/null
+++ b/arch/riscv/include/asm/isa_affinity.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#ifndef _ASM_RISCV_ISA_AFFINITY_H
+#define _ASM_RISCV_ISA_AFFINITY_H
+
+#include <linux/jump_label.h>
+
+struct cpumask;
+
+DECLARE_STATIC_KEY_FALSE(riscv_isa_affinity);
+
+static inline bool riscv_isa_affinity_enabled(void)
+{
+	return static_branch_unlikely(&riscv_isa_affinity);
+}
+
+/*
+ * ISA masks are immutable and must outlive every task using them. NULL means
+ * unrestricted. A policy must exclude domain-isolated CPUs and keep at least
+ * one eligible CPU online before enabling affinity enforcement.
+ */
+void riscv_set_isa_cpus(const struct cpumask *cpus);
+
+#endif /* _ASM_RISCV_ISA_AFFINITY_H */
diff --git a/arch/riscv/include/asm/mmu_context.h b/arch/riscv/include/asm/mmu_context.h
index dbf27a78df6c..475a2950cc44 100644
--- a/arch/riscv/include/asm/mmu_context.h
+++ b/arch/riscv/include/asm/mmu_context.h
@@ -12,6 +12,8 @@
 
 #include <linux/mm.h>
 #include <linux/sched.h>
+#include <linux/sched/isolation.h>
+#include <asm/isa_affinity.h>
 
 void switch_mm(struct mm_struct *prev, struct mm_struct *next,
 	struct task_struct *task);
@@ -40,6 +42,35 @@ static inline int init_new_context(struct task_struct *tsk,
 
 DECLARE_STATIC_KEY_FALSE(use_asid_allocator);
 
+static inline const struct cpumask *
+riscv_task_cpu_possible_mask(const struct task_struct *task,
+			     const struct cpumask *default_mask)
+{
+	const struct cpumask *mask;
+
+	if (!riscv_isa_affinity_enabled())
+		return default_mask;
+
+	mask = READ_ONCE(task->thread.isa_cpus);
+	return mask ? mask : default_mask;
+}
+
+#define task_cpu_possible_mask task_cpu_possible_mask
+static inline const struct cpumask *
+task_cpu_possible_mask(struct task_struct *task)
+{
+	return riscv_task_cpu_possible_mask(task, cpu_possible_mask);
+}
+
+#define task_cpu_fallback_mask task_cpu_fallback_mask
+static inline const struct cpumask *
+task_cpu_fallback_mask(struct task_struct *task)
+{
+	const struct cpumask *mask = housekeeping_cpumask(HK_TYPE_DOMAIN);
+
+	return riscv_task_cpu_possible_mask(task, mask);
+}
+
 #ifdef CONFIG_RISCV_ISA_SUPM
 #define mm_untag_mask mm_untag_mask
 static inline unsigned long mm_untag_mask(struct mm_struct *mm)
diff --git a/arch/riscv/include/asm/processor.h b/arch/riscv/include/asm/processor.h
index e9d339bcb7e9..75e7dfb68f4b 100644
--- a/arch/riscv/include/asm/processor.h
+++ b/arch/riscv/include/asm/processor.h
@@ -60,6 +60,7 @@
 
 struct task_struct;
 struct pt_regs;
+struct cpumask;
 
 /*
  * We use a flag to track in-kernel Vector context. Currently the flag has the
@@ -123,6 +124,8 @@ struct thread_struct {
 	unsigned long sum;
 	u32 riscv_v_flags;
 	u32 vstate_ctrl;
+	/* Shared, immutable ISA-compatible CPU mask; NULL if unrestricted. */
+	const struct cpumask *isa_cpus;
 	struct __riscv_v_ext_state vstate;
 	unsigned long align_ctl;
 	struct __riscv_v_ext_state kernel_vstate;
diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/asm/thread_info.h
index 55019fdfa9ec..35f49c686ce8 100644
--- a/arch/riscv/include/asm/thread_info.h
+++ b/arch/riscv/include/asm/thread_info.h
@@ -100,6 +100,8 @@ struct thread_info {
 
 void arch_release_task_struct(struct task_struct *tsk);
 int arch_dup_task_struct(struct task_struct *dst, struct task_struct *src);
+void arch_setup_new_exec(void);
+#define arch_setup_new_exec arch_setup_new_exec
 
 #endif /* !__ASSEMBLER__ */
 
diff --git a/arch/riscv/include/uapi/asm/elf.h b/arch/riscv/include/uapi/asm/elf.h
index 11a71b8533d5..836c4e42ffd4 100644
--- a/arch/riscv/include/uapi/asm/elf.h
+++ b/arch/riscv/include/uapi/asm/elf.h
@@ -24,6 +24,12 @@ typedef __u64 elf_fpreg_t;
 typedef union __riscv_fp_state elf_fpregset_t;
 #define ELF_NFPREG (sizeof(struct __riscv_d_ext_state) / sizeof(elf_fpreg_t))
 
+#define EF_RISCV_FLOAT_ABI		0x0006
+#define EF_RISCV_FLOAT_ABI_SOFT		0x0000
+#define EF_RISCV_FLOAT_ABI_SINGLE	0x0002
+#define EF_RISCV_FLOAT_ABI_DOUBLE	0x0004
+#define EF_RISCV_FLOAT_ABI_QUAD		0x0006
+
 #if __riscv_xlen == 64
 #define ELF_RISCV_R_SYM(r_info)		ELF64_R_SYM(r_info)
 #define ELF_RISCV_R_TYPE(r_info)	ELF64_R_TYPE(r_info)
diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
index 098565c0eaa3..bf4cb1655311 100644
--- a/arch/riscv/kernel/Makefile
+++ b/arch/riscv/kernel/Makefile
@@ -52,6 +52,7 @@ obj-y	+= alternative.o
 obj-y	+= cpu.o
 obj-y	+= cpufeature.o
 obj-y	+= entry.o
+obj-y	+= elf.o
 obj-y	+= irq.o
 obj-y	+= process.o
 obj-y	+= ptrace.o
diff --git a/arch/riscv/kernel/elf.c b/arch/riscv/kernel/elf.c
new file mode 100644
index 000000000000..6a45e68fb401
--- /dev/null
+++ b/arch/riscv/kernel/elf.c
@@ -0,0 +1,41 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* ELF ISA requirements and admission to compatible CPUs. */
+
+#include <linux/sched.h>
+
+#include <asm/elf.h>
+#include <asm/fpu.h>
+
+static u32 riscv_elf_flags(const void *ehdr)
+{
+	const unsigned char *ident = ehdr;
+
+	if (ident[EI_CLASS] == ELFCLASS32)
+		return ((const struct elf32_hdr *)ehdr)->e_flags;
+
+	return ((const struct elf64_hdr *)ehdr)->e_flags;
+}
+
+int arch_check_elf(void *ehdr, bool has_interp, void *interp_ehdr,
+		   struct arch_elf_state *state)
+{
+	if (riscv_fpu_is_asymmetric()) {
+		u32 abi = riscv_elf_flags(ehdr) & EF_RISCV_FLOAT_ABI;
+		u32 interp_abi = EF_RISCV_FLOAT_ABI_SOFT;
+
+		if (has_interp)
+			interp_abi = riscv_elf_flags(interp_ehdr) & EF_RISCV_FLOAT_ABI;
+
+		/* The kernel saves and restores only F and D register state. */
+		if (abi == EF_RISCV_FLOAT_ABI_QUAD || interp_abi == EF_RISCV_FLOAT_ABI_QUAD)
+			return -ENOEXEC;
+
+		if (abi != EF_RISCV_FLOAT_ABI_SOFT || interp_abi != EF_RISCV_FLOAT_ABI_SOFT)
+			state->isa_cpus = riscv_fpu_cpu_mask();
+	}
+
+	if (state->isa_cpus && dl_task_check_affinity(current, state->isa_cpus))
+		return -ENOEXEC;
+
+	return 0;
+}
diff --git a/arch/riscv/kernel/fpu_asymmetric.c b/arch/riscv/kernel/fpu_asymmetric.c
index c97e0238000b..737231956659 100644
--- a/arch/riscv/kernel/fpu_asymmetric.c
+++ b/arch/riscv/kernel/fpu_asymmetric.c
@@ -8,6 +8,8 @@
 
 DEFINE_STATIC_KEY_FALSE(riscv_mismatched_fpu);
 
+static cpumask_t riscv_fpu_cpus __read_mostly;
+
 bool riscv_cpu_has_fpu(unsigned int cpu)
 {
 	return __riscv_isa_extension_available(hart_isa[cpu].isa,
@@ -21,3 +23,8 @@ bool riscv_userspace_has_fpu(void)
 	return has_fpu() ||
 	       static_branch_unlikely(&riscv_mismatched_fpu);
 }
+
+const struct cpumask *riscv_fpu_cpu_mask(void)
+{
+	return &riscv_fpu_cpus;
+}
diff --git a/arch/riscv/kernel/process.c b/arch/riscv/kernel/process.c
index c2eecc3de872..90b85a6f2caa 100644
--- a/arch/riscv/kernel/process.c
+++ b/arch/riscv/kernel/process.c
@@ -32,6 +32,7 @@
 #include <asm/cpufeature.h>
 #include <asm/exec.h>
 #include <asm/fpu.h>
+#include <asm/isa_affinity.h>
 #include <asm/usercfi.h>
 
 #if defined(CONFIG_STACKPROTECTOR) && !defined(CONFIG_STACKPROTECTOR_PER_TASK)
@@ -43,6 +44,8 @@ EXPORT_SYMBOL(__stack_chk_guard);
 extern asmlinkage void ret_from_fork_kernel_asm(void);
 extern asmlinkage void ret_from_fork_user_asm(void);
 
+DEFINE_STATIC_KEY_FALSE(riscv_isa_affinity);
+
 void noinstr arch_cpu_idle(void)
 {
 	cpu_do_idle();
@@ -182,6 +185,22 @@ void start_thread(struct pt_regs *regs, unsigned long pc,
 #endif
 }
 
+void riscv_set_isa_cpus(const struct cpumask *cpus)
+{
+	WRITE_ONCE(current->thread.isa_cpus, cpus);
+}
+
+void arch_setup_new_exec(void)
+{
+	if (!riscv_isa_affinity_enabled())
+		return;
+
+	if (current->thread.isa_cpus)
+		force_compatible_cpus_allowed_ptr(current);
+	else
+		relax_compatible_cpus_allowed_ptr(current);
+}
+
 void flush_thread(void)
 {
 #ifdef CONFIG_FPU
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
