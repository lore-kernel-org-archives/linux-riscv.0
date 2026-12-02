Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DED606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 11:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d3N1Gf82;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=openrv64.org header.i=@openrv64.org header.a=rsa-sha256 header.s=mail header.b=o6xiFhdt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PHiusANtqoG4zvR5JO0awvLz7egCN9QLhGmi/ZydiGM=; b=d3N1Gf82qMOdNpQ0nB27/bAuag
	dEeqzGk6bUL/+ZS+9GMuKzuxmtBqwb/V7XLCOLS8d7NwpnBEFSHEqZ3dVEFky/c6TR2NjBC8bIYBN
	lTGbpg0wLbCYQeMA8f0054onAX/4sfUNuhMQDjiVGo/yPNkiHdmaSnAkwyIjWbSCBk4HpAhFU/hcp
	ccNqPL1vL8q90HyINCcsIDeqqlmAf/BYX5WJvtwDbRIp4gvfoK8b9sBcSm4/X67ryEWQS6zlHnYm7
	sIinahwslqTvSjalgQngzc41KswAShkkKNtozRzNbXuWNbwGGd7S/fvS7N3zpxPrNIrYfPjpjt2Tb
	YSIEJDog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiAJ-0000000BGYE-3xlH;
	Wed, 02 Dec 2026 11:06:23 +0000
Received: from ec2-50-18-237-193.us-west-1.compute.amazonaws.com ([50.18.237.193] helo=mail.321.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiAH-0000000BGVz-46pI
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 11:06:23 +0000
Received: from xev.wo.x3ns.net (78-73-21-30-no600.tbcn.telia.com [78.73.21.30])
	by mail.321.com (Postfix) with ESMTPSA id 6ACBA97F145;
	Wed,  2 Dec 2026 11:06:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=openrv64.org;
	s=mail; t=1796209581;
	bh=fCKSGiD3pmMrEj6o9ITMQonmwYGW0HFbdsvFO6NPdK8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=o6xiFhdtFqu4yyGvdfn/qZaufCZaKeptjzqKDHCDH5/jeyzLIUsHb6p6DZ98l9cPw
	 QSfliKgVrE9mlUZSseX+3Su9CmuLTduKJBOgXL2lNiUOIfBPD5by57wjnTnSJXzOSy
	 oRGJ6JH2IYY2jg9iMXhaobikQxXW0h9DTXWLM9qnv1WsouW3NjyVDemiqrcF7DHtDv
	 BdNvQM3EM9aG1bouZvzBgjojNZbbsqcdb2BqcR8VUwyVrNN+Zuzc4jBqa1VwT2UqOe
	 4eIX4p1Ab/UOlbWb2umLMg7A9RvkY8E7QROP0Ualttfd3cYy3TTrXhLOSWMwkJPx6i
	 eF2IF9lIH7A4g==
From: Ananth Jasty <ananth@openrv64.org>
To: linux-riscv@lists.infradead.org
Cc: Ananth Jasty <ananth@openrv64.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	=?utf-8?b?UmFkaW0gS3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>,
	Guodong Xu <guodong.xu@oss.qualcomm.com>,
	Andy Chiu <tchiu@tenstorrent.com>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Subject: [RFC PATCH 3/4] riscv: enable opt-in asymmetric FPU execution and discovery
Date: Wed,  2 Dec 2026 11:06:09 +0000
Message-ID: <20261201-asymmetric-fpu-rfc-3-af15b40d06de@openrv64.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-asymmetric-fpu-rfc-0-af15b40d06de@openrv64.org>
References: <20261201-asymmetric-fpu-rfc-0-af15b40d06de@openrv64.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_030622_031703_3E4E9149 
X-CRM114-Status: GOOD (  31.64  )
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

Add allow_mismatched_fpu for MMU systems with the normal ELF loader. Build
the usable F+D mask, exclude domain-isolated CPUs and prevent userspace
from offlining one eligible active CPU before running hard-float tasks.

Report F+D according to the selected CPU set. When ISA affinity is active,
route vDSO hwprobe queries through the syscall so all-online answers remain
correct across CPU hotplug. Initialize the policy before hwprobe caches
are prepared.

Document the ELF/interpreter contract, fork and exec behavior, and the
mask interface for later ISA policies. The boot option, FPU state handling
and CPU discovery remain specific to F+D. Asymmetric vector support and
instruction-triggered migration are outside this series.

Assisted-by: LLM
Signed-off-by: Ananth Jasty <ananth@openrv64.org>
---
Please review system HWCAP versus selected-CPU hwprobe and fixed CPU
hotplug protection. See 0/4 for Radim/Guodong integration details.
OpenAI Codex assistance includes code, tests and message preparation.

 .../admin-guide/kernel-parameters.txt         |   6 +
 Documentation/arch/riscv/asymmetric-fpu.rst   | 114 ++++++++++++++++++
 Documentation/arch/riscv/index.rst            |   1 +
 arch/riscv/include/asm/fpu.h                  |   6 +
 arch/riscv/include/asm/vdso/arch_data.h       |   3 +
 arch/riscv/kernel/fpu_asymmetric.c            |  61 ++++++++++
 arch/riscv/kernel/sys_hwprobe.c               |  10 +-
 arch/riscv/kernel/vdso/hwprobe.c              |   5 +
 8 files changed, 205 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/arch/riscv/asymmetric-fpu.rst

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 176648941aec..f548b7c6fe32 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -435,6 +435,12 @@ Kernel parameters
 			See Documentation/arch/arm64/asymmetric-32bit.rst for more
 			information.
 
+	allow_mismatched_fpu [RISCV,EARLY]
+			Allow hard-float applications to run on systems where
+			only a subset of the CPUs implement both the F and D ISA
+			extensions. Hard-float tasks are restricted to capable
+			CPUs, and at least one capable CPU cannot be offlined.
+
 	amd_iommu=	[HW,X86-64]
 			Pass parameters to the AMD IOMMU driver in the system.
 			Possible values are:
diff --git a/Documentation/arch/riscv/asymmetric-fpu.rst b/Documentation/arch/riscv/asymmetric-fpu.rst
new file mode 100644
index 000000000000..b6da6f545cc4
--- /dev/null
+++ b/Documentation/arch/riscv/asymmetric-fpu.rst
@@ -0,0 +1,114 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+=================================
+Asymmetric floating-point support
+=================================
+
+This document describes support for RISC-V systems where only a subset of
+CPUs implement both the ``F`` and ``D`` ISA extensions.
+
+Enabling support
+================
+
+Linux normally exposes only ISA extensions present on every CPU.  Support for
+hard-float tasks on an asymmetric system must be enabled explicitly with the
+``allow_mismatched_fpu`` kernel command-line parameter.
+
+Build with ``CONFIG_SMP=y``, ``CONFIG_FPU=y``, ``CONFIG_MMU=y``,
+``CONFIG_BINFMT_ELF=y``, and ``CONFIG_NR_CPUS`` at least as large as the number
+of CPUs.  Describe each CPU's ISA extensions accurately in the firmware
+tables or device tree.  If ``CONFIG_CMDLINE_FORCE=y``, include
+``allow_mismatched_fpu`` in ``CONFIG_CMDLINE``.  NOMMU and FDPIC executables
+are not supported by this facility.
+
+The kernel does not support ``F`` without ``D``.  A CPU must implement both
+extensions to be included in the usable FPU CPU mask.
+
+ELF execution
+=============
+
+The RISC-V ELF floating-point ABI flags identify programs which require
+floating-point support as part of their ABI.  With asymmetric FPU support
+enabled, ``execve(2)`` restricts a task to the usable FPU CPUs if either its
+executable or its ELF interpreter uses the single- or double-float ABI.
+The restriction takes effect before entering userspace, is inherited across
+``fork(2)``, and cannot be removed with ``sched_setaffinity(2)``.
+
+The restriction remains until a new ``execve(2)`` selects both a soft-float
+executable and, if present, a soft-float ELF interpreter.  That exec discards
+the old FP state and attempts to restore the saved user affinity, subject to
+the current cpuset hierarchy and scheduling policy.
+
+On a two-CPU system with only one FPU-capable CPU, all hard-float programs
+share that CPU, even if they do not execute floating-point instructions.
+Soft-float programs receive no FPU affinity restriction and can use both CPUs.
+
+The ELF flags describe the calling convention, not every instruction used by
+the program.  This facility does not establish an FP-state or affinity
+contract for soft-float ABI programs that execute F or D instructions.  It
+does not detect first use of FP instructions or automatically migrate a task
+in response to an illegal-instruction trap.  The normal ``SIGILL`` handling
+is unchanged.
+
+While asymmetric FPU support is enabled, ``execve(2)`` rejects an executable
+or interpreter using the quad-float ABI with ``-ENOEXEC`` because the kernel
+does not preserve Q register state.  It also rejects a hard-float program
+for a ``SCHED_DEADLINE`` task when the restricted affinity would violate
+deadline admission constraints.  When asymmetric support is disabled, the
+existing ELF loading behavior is unchanged.
+
+Calls to ``sched_setaffinity(2)`` for a hard-float task cannot add CPUs without
+``F`` and ``D``.  Forced migration follows the cpuset hierarchy in the same way
+as other architecture compatibility restrictions.  If the current cpuset has
+no eligible CPU, exec widens the affinity to an ancestor containing an
+eligible CPU, even though the task remains a member of its original cpuset.
+This preserves execution compatibility at the cost of the leaf CPU placement
+constraint; it does not change memory placement.
+
+Hardware probing
+================
+
+``riscv_hwprobe(2)`` reports ``RISCV_HWPROBE_IMA_FD`` for a CPU set only when
+all selected CPUs can execute FPU userspace under the active kernel policy.
+``RISCV_HWPROBE_WHICH_CPUS`` can be used to obtain the usable CPU mask.
+
+The ELF auxiliary-vector HWCAP remains the intersection of all CPUs and
+therefore does not advertise ``F`` or ``D`` on an asymmetric system.
+
+CPU hotplug and isolation
+=========================
+
+The kernel prevents one active, usable FPU CPU from being offlined by
+userspace so that a hard-float task always has a possible destination.
+
+CPUs isolated with ``isolcpus=[domain]`` are excluded from the usable FPU CPU
+mask, including for explicit hard-float affinity requests.  This prevents
+forced migration from perturbing those CPUs.  At least one non-isolated FPU
+CPU must be active when the policy is initialized; otherwise asymmetric FPU
+support remains disabled.  Runtime domain isolation through cpuset isolated
+partitions is not supported by this facility.
+
+Vector extensions
+=================
+
+This facility does not enable asymmetric Vector support.  Vector state, differing VLEN values
+and userspace requirements need a separate ABI and scheduling contract.
+
+Extending ISA affinity
+=====================
+
+The scheduler and exec hooks operate on an ISA-compatible CPU mask rather
+than an FP-specific task flag.  ELF classification selects the mask; fork
+inherits it and exec replaces it.  A NULL mask leaves the task unrestricted
+by this mechanism.  The shared masks are immutable after initialization and
+must outlive every task using them, so fork needs no mask allocation or
+reference counting.
+
+F+D is the only policy supplied here.  A future policy for another ISA
+extension can reuse these hooks, but must select CPUs satisfying all of a
+task's requirements, including compatible state formats.  It must reject an
+empty intersection before exec commits, exclude domain-isolated CPUs, and
+keep an eligible CPU online for every supported combination of requirements.
+The FPU mask and its protected CPU alone cannot guarantee these properties
+for a combination involving another extension.  Such policy and state-handling
+changes belong with the extension that introduces them.
diff --git a/Documentation/arch/riscv/index.rst b/Documentation/arch/riscv/index.rst
index ac535c52d509..77a9d1131722 100644
--- a/Documentation/arch/riscv/index.rst
+++ b/Documentation/arch/riscv/index.rst
@@ -6,6 +6,7 @@ RISC-V architecture
     :maxdepth: 1
 
     acpi
+    asymmetric-fpu
     boot
     boot-image-header
     vm-layout
diff --git a/arch/riscv/include/asm/fpu.h b/arch/riscv/include/asm/fpu.h
index 525c60f1c688..3963e710a444 100644
--- a/arch/riscv/include/asm/fpu.h
+++ b/arch/riscv/include/asm/fpu.h
@@ -22,6 +22,7 @@ static __always_inline bool has_fpu(void)
 DECLARE_STATIC_KEY_FALSE(riscv_mismatched_fpu);
 
 bool riscv_cpu_has_fpu(unsigned int cpu);
+bool riscv_fpu_cpus_supported(const struct cpumask *cpus);
 bool riscv_userspace_has_fpu(void);
 const struct cpumask *riscv_fpu_cpu_mask(void);
 
@@ -53,6 +54,11 @@ static inline bool riscv_fpu_is_asymmetric(void)
 	return false;
 }
 
+static inline bool riscv_fpu_cpus_supported(const struct cpumask *cpus)
+{
+	return false;
+}
+
 static inline bool riscv_userspace_has_fpu(void)
 {
 	return false;
diff --git a/arch/riscv/include/asm/vdso/arch_data.h b/arch/riscv/include/asm/vdso/arch_data.h
index da57a3786f7a..e53a8704f36b 100644
--- a/arch/riscv/include/asm/vdso/arch_data.h
+++ b/arch/riscv/include/asm/vdso/arch_data.h
@@ -12,6 +12,9 @@ struct vdso_arch_data {
 
 	/* Boolean indicating all CPUs have the same static hwprobe values. */
 	__u8 homogeneous_cpus;
+
+	/* Online-mask-dependent capabilities require syscall-based hwprobe. */
+	__u8 hwprobe_syscall;
 };
 
 #endif /* __RISCV_ASM_VDSO_ARCH_DATA_H */
diff --git a/arch/riscv/kernel/fpu_asymmetric.c b/arch/riscv/kernel/fpu_asymmetric.c
index 737231956659..2ba3aa090890 100644
--- a/arch/riscv/kernel/fpu_asymmetric.c
+++ b/arch/riscv/kernel/fpu_asymmetric.c
@@ -3,12 +3,26 @@
  * Userspace FPU support for systems with asymmetric F and D extensions.
  */
 
+#include <linux/cpu.h>
+#include <linux/device.h>
+#include <linux/init.h>
+#include <linux/sched/isolation.h>
+
 #include <asm/cpufeature.h>
 #include <asm/fpu.h>
+#include <asm/isa_affinity.h>
 
 DEFINE_STATIC_KEY_FALSE(riscv_mismatched_fpu);
 
 static cpumask_t riscv_fpu_cpus __read_mostly;
+static bool allow_mismatched_fpu __initdata;
+
+static int __init early_mismatched_fpu(char *unused)
+{
+	allow_mismatched_fpu = true;
+	return 0;
+}
+early_param("allow_mismatched_fpu", early_mismatched_fpu);
 
 bool riscv_cpu_has_fpu(unsigned int cpu)
 {
@@ -18,6 +32,15 @@ bool riscv_cpu_has_fpu(unsigned int cpu)
 					       RISCV_ISA_EXT_D);
 }
 
+bool riscv_fpu_cpus_supported(const struct cpumask *cpus)
+{
+	if (has_fpu())
+		return true;
+
+	return static_branch_unlikely(&riscv_mismatched_fpu) &&
+	       cpumask_subset(cpus, &riscv_fpu_cpus);
+}
+
 bool riscv_userspace_has_fpu(void)
 {
 	return has_fpu() ||
@@ -28,3 +51,41 @@ const struct cpumask *riscv_fpu_cpu_mask(void)
 {
 	return &riscv_fpu_cpus;
 }
+
+static int __init riscv_mismatched_fpu_init(void)
+{
+	unsigned int cpu, pinned_cpu;
+
+	if (!IS_ENABLED(CONFIG_MMU) || !IS_ENABLED(CONFIG_BINFMT_ELF) || has_fpu())
+		return 0;
+
+	cpumask_clear(&riscv_fpu_cpus);
+	for_each_possible_cpu(cpu)
+		if (riscv_cpu_has_fpu(cpu) && housekeeping_cpu(cpu, HK_TYPE_DOMAIN))
+			cpumask_set_cpu(cpu, &riscv_fpu_cpus);
+
+	if (cpumask_empty(&riscv_fpu_cpus))
+		return 0;
+
+	if (!allow_mismatched_fpu) {
+		pr_info("riscv: asymmetric FPU support detected; disabled by default\n");
+		return 0;
+	}
+
+	pinned_cpu = cpumask_any_and(&riscv_fpu_cpus, cpu_active_mask);
+	if (pinned_cpu >= nr_cpu_ids) {
+		pr_warn("riscv: asymmetric FPU support disabled; no capable CPU is active\n");
+		return 0;
+	}
+
+	static_branch_enable(&riscv_mismatched_fpu);
+	static_branch_enable(&riscv_isa_affinity);
+	dev_set_offline_disabled(get_cpu_device(pinned_cpu));
+	pr_info("riscv: asymmetric FPU support enabled on CPUs %*pbl; CPU %u cannot be offlined\n",
+		cpumask_pr_args(&riscv_fpu_cpus), pinned_cpu);
+
+	return 0;
+}
+
+/* Establish the FPU policy before arch_initcall_sync initializes hwprobe. */
+arch_initcall(riscv_mismatched_fpu_init);
diff --git a/arch/riscv/kernel/sys_hwprobe.c b/arch/riscv/kernel/sys_hwprobe.c
index cd7cf272e6e1..c77b7cabc380 100644
--- a/arch/riscv/kernel/sys_hwprobe.c
+++ b/arch/riscv/kernel/sys_hwprobe.c
@@ -10,6 +10,8 @@
 #include <asm/hwprobe.h>
 #include <asm/processor.h>
 #include <asm/delay.h>
+#include <asm/fpu.h>
+#include <asm/isa_affinity.h>
 #include <asm/sbi.h>
 #include <asm/switch_to.h>
 #include <asm/uaccess.h>
@@ -82,7 +84,7 @@ static void hwprobe_isa_ext0(struct riscv_hwprobe *pair,
 	u64 missing = 0;
 
 	pair->value = 0;
-	if (has_fpu())
+	if (riscv_fpu_cpus_supported(cpus))
 		pair->value |= RISCV_HWPROBE_IMA_FD;
 
 	if (riscv_isa_extension_available(NULL, C))
@@ -530,6 +532,12 @@ static int __init init_hwprobe_vdso_data(void)
 	struct riscv_hwprobe pair;
 	int key;
 
+	/*
+	 * With ISA affinity enabled, capabilities can depend on the online
+	 * CPU mask. Cached values cannot track hotplug, so use the syscall.
+	 */
+	avd->hwprobe_syscall = riscv_isa_affinity_enabled();
+
 	/*
 	 * Initialize vDSO data with the answers for the "all CPUs" case, to
 	 * save a syscall in the common case.
diff --git a/arch/riscv/kernel/vdso/hwprobe.c b/arch/riscv/kernel/vdso/hwprobe.c
index 2ddeba6c68dd..171b3f0eac74 100644
--- a/arch/riscv/kernel/vdso/hwprobe.c
+++ b/arch/riscv/kernel/vdso/hwprobe.c
@@ -105,6 +105,11 @@ int __vdso_riscv_hwprobe(struct riscv_hwprobe *pairs, size_t pair_count,
 			 size_t cpusetsize, unsigned long *cpus,
 			 unsigned int flags)
 {
+	const struct vdso_arch_data *avd = &vdso_u_arch_data;
+
+	if (avd->hwprobe_syscall)
+		return riscv_hwprobe(pairs, pair_count, cpusetsize, cpus, flags);
+
 	if (flags & RISCV_HWPROBE_WHICH_CPUS)
 		return riscv_vdso_get_cpus(pairs, pair_count, cpusetsize,
 					   cpus, flags);
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
