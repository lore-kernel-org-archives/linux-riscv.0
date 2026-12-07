Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD7D606A683
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 23:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YUsw7TJm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EeIH7Uw0;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=XTznIuBm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IPQi1y+JsFRELXpNfIUUl4Zl/QPf0J+wtBshplPi6EI=; b=YUsw7TJmlxEb+2OzuKkgSR4WSa
	S8oCXP9W3p0TqFVarRxKCN2cfuKlF/hH0WfULeDP4Hx/W+qowHvAi6Q6g5hkwMGTFn8xcalUxTVmg
	VUH9v7EQmDbIyLDWl/yzJgtkQXhsAQMoRjF0OPeIq/wiwYxEmY/cbs4db1NiKLah8cfactoVR7Khu
	EPbjr/VsxUaRlHOwhsG5FAd6iLg2EwAtcTKanrbridDYrmDGPRUyiQmzrwJodYOkVMK4Pha5s2VTR
	HtPqzt5B009OsECi53Sy509wTnMdytQM5buQMbGv04PsEF5sR+ttk4/ueRCMn2pfaXKNKSrVRfsiV
	eBt7MNxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xigjI-00000004mLc-0AkV;
	Tue, 29 Dec 2026 23:35:44 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVWz-00000005B4e-130L;
	Mon, 07 Dec 2026 10:01:15 +0000
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796637671;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oHmbiDBZbi4pfmciNUHQ0Cl3lf+KDQfwcoeBvcnPy34=;
	b=EeIH7Uw08ont/CdPqoCX+2mYldPLyJmH5tVA2nwibXkeZMQjW8u6uDujK60pFvuiIX0Yt+
	odlV4XgImyU5DLbLq1tkHVoN4Tga0ssp5JEtan3Od5K8xoe49CLuFo3fkKECit8demP8wh
	nXhyeuoQ4Ltn7tazI+DkdSY+cNvPJjuscuDhHiFM44FAIzcEYTvzHY75pmbXNXCvM5vPqN
	mBx/kscDz/w0Klub+crtIn0FozdraEZGPX7f2oQkmzm0pWrYosiO+1IOjdYWMQx+vctSFS
	XzSWeTPdXziAeYDHXGr/rWlS0bsjdpYGpjJzFCR5/ApuyEiP90oWIantDQA0yw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796637671;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oHmbiDBZbi4pfmciNUHQ0Cl3lf+KDQfwcoeBvcnPy34=;
	b=XTznIuBmYaTpEBou5ZFGeKj1HptgDstpfvx761U1+8GwsG2Mx8hwiQqYnhcG/2DL5A3TnA
	L7dBClsaUYZHwEAA==
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Balbir Singh <balbirs@nvidia.com>,
	Justinien Bouron <jbouron@amazon.com>,
	Nam Cao <namcao@linutronix.de>,
	Peter Xu <peterx@redhat.com>
Subject: [PATCH 1/2] mm: Generalize PERF_COUNT_SW_PAGE_FAULTS
Date: Mon,  7 Dec 2026 11:00:59 +0100
Message-ID: <0d47a1d6d9954299803b3a2f2a60cd4cbc0c94d2.1796634200.git.namcao@linutronix.de>
In-Reply-To: <cover.1796634200.git.namcao@linutronix.de>
References: <cover.1796634200.git.namcao@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_020113_601749_D709695C 
X-CRM114-Status: GOOD (  17.16  )
X-Spam-Score: -4.4 (----)
X-Mailman-Approved-At: Tue, 29 Dec 2026 15:35:42 -0800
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PERF_COUNT_SW_PAGE_FAULTS is implemented by every architectures. This
complication is not necessary, as it can simply be done centrally in
mm_account_fault().

This slightly changes the event's semantic. Before, it also accounts for
erroneous faults; now it only accounts successfully-resolved faults. But it
is unlikely that anyone cares about that. Before Peter Xu's series [1]
which made this event consistent across different architectures, each arch
implements this event slightly differently, and there was no complaint.

Furthermore, it is confusing that PERF_COUNT_SW_PAGE_FAULTS_MAJ and
PERF_COUNT_SW_PAGE_FAULTS_MIN do not add up to PERF_COUNT_SW_PAGE_FAULTS.

Therefore, simplify by moving this event to mm_account_fault().

Link: https://lore.kernel.org/lkml/20200707225021.200906-1-peterx@redhat.com/ [1]
Signed-off-by: Nam Cao <namcao@linutronix.de>
---
Cc: Peter Xu <peterx@redhat.com>
---
 arch/alpha/mm/fault.c      | 2 --
 arch/arc/mm/fault.c        | 2 --
 arch/arm/mm/fault.c        | 3 ---
 arch/arm64/mm/fault.c      | 3 ---
 arch/csky/mm/fault.c       | 3 ---
 arch/hexagon/mm/vm_fault.c | 2 --
 arch/loongarch/mm/fault.c  | 3 ---
 arch/m68k/mm/fault.c       | 2 --
 arch/microblaze/mm/fault.c | 3 ---
 arch/mips/mm/fault.c       | 2 --
 arch/nios2/mm/fault.c      | 3 ---
 arch/openrisc/mm/fault.c   | 3 ---
 arch/parisc/mm/fault.c     | 2 --
 arch/powerpc/mm/fault.c    | 3 ---
 arch/riscv/mm/fault.c      | 3 ---
 arch/s390/mm/fault.c       | 2 --
 arch/sh/mm/fault.c         | 3 ---
 arch/sparc/mm/fault_32.c   | 3 ---
 arch/sparc/mm/fault_64.c   | 3 ---
 arch/x86/mm/fault.c        | 3 ---
 arch/xtensa/mm/fault.c     | 3 ---
 mm/memory.c                | 5 +++--
 22 files changed, 3 insertions(+), 58 deletions(-)

diff --git a/arch/alpha/mm/fault.c b/arch/alpha/mm/fault.c
index 3dfeb854f196..c3a6798d527f 100644
--- a/arch/alpha/mm/fault.c
+++ b/arch/alpha/mm/fault.c
@@ -26,7 +26,6 @@
 #include <linux/interrupt.h>
 #include <linux/extable.h>
 #include <linux/uaccess.h>
-#include <linux/perf_event.h>
 
 #include <asm/pal.h>
 
@@ -158,7 +157,6 @@ do_page_fault(unsigned long address, unsigned long mmcsr,
 #endif
 	if (user_mode(regs))
 		flags |= FAULT_FLAG_USER;
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
 retry:
 	vma = lock_mm_and_find_vma(mm, address, regs);
 	if (!vma)
diff --git a/arch/arc/mm/fault.c b/arch/arc/mm/fault.c
index 95119a5e7761..b92053b069e5 100644
--- a/arch/arc/mm/fault.c
+++ b/arch/arc/mm/fault.c
@@ -11,7 +11,6 @@
 #include <linux/ptrace.h>
 #include <linux/uaccess.h>
 #include <linux/kdebug.h>
-#include <linux/perf_event.h>
 #include <linux/mm_types.h>
 #include <asm/entry.h>
 #include <asm/mmu.h>
@@ -112,7 +111,6 @@ void do_page_fault(unsigned long address, struct pt_regs *regs)
 	if (write)
 		flags |= FAULT_FLAG_WRITE;
 
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
 retry:
 	vma = lock_mm_and_find_vma(mm, address, regs);
 	if (!vma)
diff --git a/arch/arm/mm/fault.c b/arch/arm/mm/fault.c
index 0a09d4ff7718..a177aff4d0d5 100644
--- a/arch/arm/mm/fault.c
+++ b/arch/arm/mm/fault.c
@@ -16,7 +16,6 @@
 #include <linux/sched/signal.h>
 #include <linux/sched/debug.h>
 #include <linux/highmem.h>
-#include <linux/perf_event.h>
 #include <linux/kfence.h>
 
 #include <asm/system_misc.h>
@@ -382,8 +381,6 @@ do_page_fault(unsigned long addr, unsigned int fsr, struct pt_regs *regs)
 					 mm, addr, fsr, regs);
 	}
 
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, addr);
-
 	/*
 	 * Privileged access aborts with CONFIG_CPU_TTBR0_PAN enabled are
 	 * routed via the translation fault mechanism. Check whether uaccess
diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index b22736853fcd..56b0976d552d 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -24,7 +24,6 @@
 #include <linux/sched/signal.h>
 #include <linux/sched/debug.h>
 #include <linux/highmem.h>
-#include <linux/perf_event.h>
 #include <linux/pkeys.h>
 #include <linux/preempt.h>
 #include <linux/hugetlb.h>
@@ -684,8 +683,6 @@ static int __kprobes do_page_fault(unsigned long far, unsigned long esr,
 		return 0;
 	}
 
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, addr);
-
 	if (!(mm_flags & FAULT_FLAG_USER))
 		goto lock_mmap;
 
diff --git a/arch/csky/mm/fault.c b/arch/csky/mm/fault.c
index 7ff401108985..9eaa64be1734 100644
--- a/arch/csky/mm/fault.c
+++ b/arch/csky/mm/fault.c
@@ -4,7 +4,6 @@
 #include <linux/extable.h>
 #include <linux/kprobes.h>
 #include <linux/mmu_context.h>
-#include <linux/perf_event.h>
 
 int fixup_exception(struct pt_regs *regs)
 {
@@ -232,8 +231,6 @@ asmlinkage void do_page_fault(struct pt_regs *regs)
 	if (user_mode(regs))
 		flags |= FAULT_FLAG_USER;
 
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, addr);
-
 	if (is_write(regs))
 		flags |= FAULT_FLAG_WRITE;
 retry:
diff --git a/arch/hexagon/mm/vm_fault.c b/arch/hexagon/mm/vm_fault.c
index 3771fb453898..a62a00dc6240 100644
--- a/arch/hexagon/mm/vm_fault.c
+++ b/arch/hexagon/mm/vm_fault.c
@@ -19,7 +19,6 @@
 #include <linux/signal.h>
 #include <linux/extable.h>
 #include <linux/hardirq.h>
-#include <linux/perf_event.h>
 
 /*
  * Decode of hardware exception sends us to one of several
@@ -56,7 +55,6 @@ static void do_page_fault(unsigned long address, long cause, struct pt_regs *reg
 	if (user_mode(regs))
 		flags |= FAULT_FLAG_USER;
 
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
 retry:
 	vma = lock_mm_and_find_vma(mm, address, regs);
 	if (unlikely(!vma))
diff --git a/arch/loongarch/mm/fault.c b/arch/loongarch/mm/fault.c
index 2c93d33356e5..8a30179051c8 100644
--- a/arch/loongarch/mm/fault.c
+++ b/arch/loongarch/mm/fault.c
@@ -20,7 +20,6 @@
 #include <linux/mm.h>
 #include <linux/smp.h>
 #include <linux/kdebug.h>
-#include <linux/perf_event.h>
 #include <linux/uaccess.h>
 #include <linux/kfence.h>
 
@@ -214,8 +213,6 @@ static void __kprobes __do_page_fault(struct pt_regs *regs,
 	if (user_mode(regs))
 		flags |= FAULT_FLAG_USER;
 
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
-
 	if (!(flags & FAULT_FLAG_USER))
 		goto lock_mmap;
 
diff --git a/arch/m68k/mm/fault.c b/arch/m68k/mm/fault.c
index fa3c5f38d989..1a76085371dc 100644
--- a/arch/m68k/mm/fault.c
+++ b/arch/m68k/mm/fault.c
@@ -12,7 +12,6 @@
 #include <linux/interrupt.h>
 #include <linux/module.h>
 #include <linux/uaccess.h>
-#include <linux/perf_event.h>
 
 #include <asm/setup.h>
 #include <asm/traps.h>
@@ -88,7 +87,6 @@ int do_page_fault(struct pt_regs *regs, unsigned long address,
 	if (user_mode(regs))
 		flags |= FAULT_FLAG_USER;
 
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
 retry:
 	mmap_read_lock(mm);
 
diff --git a/arch/microblaze/mm/fault.c b/arch/microblaze/mm/fault.c
index d3c3c33b73a6..8da8e2cf0bcd 100644
--- a/arch/microblaze/mm/fault.c
+++ b/arch/microblaze/mm/fault.c
@@ -28,7 +28,6 @@
 #include <linux/mman.h>
 #include <linux/mm.h>
 #include <linux/interrupt.h>
-#include <linux/perf_event.h>
 
 #include <asm/page.h>
 #include <asm/mmu.h>
@@ -122,8 +121,6 @@ void do_page_fault(struct pt_regs *regs, unsigned long address,
 	if (user_mode(regs))
 		flags |= FAULT_FLAG_USER;
 
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
-
 	/* When running in the kernel we expect faults to occur only to
 	 * addresses in user space.  All other faults represent errors in the
 	 * kernel and should generate an OOPS.  Unfortunately, in the case of an
diff --git a/arch/mips/mm/fault.c b/arch/mips/mm/fault.c
index 37fedeaca2e9..9bee15a8d22e 100644
--- a/arch/mips/mm/fault.c
+++ b/arch/mips/mm/fault.c
@@ -19,7 +19,6 @@
 #include <linux/mm.h>
 #include <linux/smp.h>
 #include <linux/kprobes.h>
-#include <linux/perf_event.h>
 #include <linux/uaccess.h>
 
 #include <asm/branch.h>
@@ -98,7 +97,6 @@ static void __do_page_fault(struct pt_regs *regs, unsigned long write,
 	if (user_mode(regs))
 		flags |= FAULT_FLAG_USER;
 
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
 retry:
 	vma = lock_mm_and_find_vma(mm, address, regs);
 	if (!vma)
diff --git a/arch/nios2/mm/fault.c b/arch/nios2/mm/fault.c
index e3fa9c15181d..64f2e7191155 100644
--- a/arch/nios2/mm/fault.c
+++ b/arch/nios2/mm/fault.c
@@ -24,7 +24,6 @@
 #include <linux/mm.h>
 #include <linux/extable.h>
 #include <linux/uaccess.h>
-#include <linux/perf_event.h>
 
 #include <asm/mmu_context.h>
 #include <asm/traps.h>
@@ -84,8 +83,6 @@ asmlinkage void do_page_fault(struct pt_regs *regs, unsigned long cause,
 	if (user_mode(regs))
 		flags |= FAULT_FLAG_USER;
 
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
-
 retry:
 	vma = lock_mm_and_find_vma(mm, address, regs);
 	if (!vma)
diff --git a/arch/openrisc/mm/fault.c b/arch/openrisc/mm/fault.c
index 29e232d78d82..c701819f6f70 100644
--- a/arch/openrisc/mm/fault.c
+++ b/arch/openrisc/mm/fault.c
@@ -15,7 +15,6 @@
 #include <linux/interrupt.h>
 #include <linux/extable.h>
 #include <linux/sched/signal.h>
-#include <linux/perf_event.h>
 
 #include <linux/uaccess.h>
 #include <asm/bug.h>
@@ -104,8 +103,6 @@ asmlinkage void do_page_fault(struct pt_regs *regs, unsigned long address,
 	if (in_interrupt() || !mm)
 		goto no_context;
 
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
-
 retry:
 	mmap_read_lock(mm);
 	vma = find_vma(mm, address);
diff --git a/arch/parisc/mm/fault.c b/arch/parisc/mm/fault.c
index f1785640b049..dac364e58e0e 100644
--- a/arch/parisc/mm/fault.c
+++ b/arch/parisc/mm/fault.c
@@ -18,7 +18,6 @@
 #include <linux/extable.h>
 #include <linux/uaccess.h>
 #include <linux/hugetlb.h>
-#include <linux/perf_event.h>
 
 #include <asm/traps.h>
 
@@ -289,7 +288,6 @@ void do_page_fault(struct pt_regs *regs, unsigned long code,
 	acc_type = parisc_acctyp(code, regs->iir);
 	if (acc_type & VM_WRITE)
 		flags |= FAULT_FLAG_WRITE;
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
 retry:
 	mmap_read_lock(mm);
 	vma = find_vma_prev(mm, address, &prev_vma);
diff --git a/arch/powerpc/mm/fault.c b/arch/powerpc/mm/fault.c
index 806c74e0d5ab..df659d958df7 100644
--- a/arch/powerpc/mm/fault.c
+++ b/arch/powerpc/mm/fault.c
@@ -28,7 +28,6 @@
 #include <linux/extable.h>
 #include <linux/kprobes.h>
 #include <linux/kdebug.h>
-#include <linux/perf_event.h>
 #include <linux/ratelimit.h>
 #include <linux/context_tracking.h>
 #include <linux/hugetlb.h>
@@ -470,8 +469,6 @@ static int ___do_page_fault(struct pt_regs *regs, unsigned long address,
 
 	interrupt_cond_local_irq_enable(regs);
 
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
-
 	/*
 	 * We want to do this outside mmap_lock, because reading code around nip
 	 * can result in fault, which will cause a deadlock when called with
diff --git a/arch/riscv/mm/fault.c b/arch/riscv/mm/fault.c
index 04ed6f8acae4..83fc2e93ca48 100644
--- a/arch/riscv/mm/fault.c
+++ b/arch/riscv/mm/fault.c
@@ -10,7 +10,6 @@
 #include <linux/mm.h>
 #include <linux/kernel.h>
 #include <linux/interrupt.h>
-#include <linux/perf_event.h>
 #include <linux/signal.h>
 #include <linux/uaccess.h>
 #include <linux/kprobes.h>
@@ -338,8 +337,6 @@ void handle_page_fault(struct pt_regs *regs)
 		die_kernel_fault("access to user memory without uaccess routines", addr, regs);
 	}
 
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, addr);
-
 	if (cause == EXC_STORE_PAGE_FAULT)
 		flags |= FAULT_FLAG_WRITE;
 	else if (cause == EXC_INST_PAGE_FAULT)
diff --git a/arch/s390/mm/fault.c b/arch/s390/mm/fault.c
index 46d828926009..522c54f33165 100644
--- a/arch/s390/mm/fault.c
+++ b/arch/s390/mm/fault.c
@@ -12,7 +12,6 @@
 #include <linux/kernel_stat.h>
 #include <linux/mmu_context.h>
 #include <linux/cpufeature.h>
-#include <linux/perf_event.h>
 #include <linux/signal.h>
 #include <linux/sched.h>
 #include <linux/sched/debug.h>
@@ -284,7 +283,6 @@ static void do_exception(struct pt_regs *regs, int access)
 	is_write = fault_is_write(regs);
 	if (is_kernel_fault(regs) || faulthandler_disabled() || !mm)
 		return handle_fault_error_nolock(regs, 0);
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
 	flags = FAULT_FLAG_DEFAULT;
 	if (user_mode(regs))
 		flags |= FAULT_FLAG_USER;
diff --git a/arch/sh/mm/fault.c b/arch/sh/mm/fault.c
index 06e6b4952924..0bc39089fa87 100644
--- a/arch/sh/mm/fault.c
+++ b/arch/sh/mm/fault.c
@@ -16,7 +16,6 @@
 #include <linux/sched/signal.h>
 #include <linux/hardirq.h>
 #include <linux/kprobes.h>
-#include <linux/perf_event.h>
 #include <linux/kdebug.h>
 #include <linux/uaccess.h>
 #include <asm/io_trapped.h>
@@ -427,8 +426,6 @@ asmlinkage void __kprobes do_page_fault(struct pt_regs *regs,
 	if ((regs->sr & SR_IMASK) != SR_IMASK)
 		local_irq_enable();
 
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
-
 	/*
 	 * If we're in an interrupt, have no user context or are running
 	 * with pagefaults disabled then we must not take the fault:
diff --git a/arch/sparc/mm/fault_32.c b/arch/sparc/mm/fault_32.c
index 86a831ebd8c8..137c3b401323 100644
--- a/arch/sparc/mm/fault_32.c
+++ b/arch/sparc/mm/fault_32.c
@@ -19,7 +19,6 @@
 #include <linux/signal.h>
 #include <linux/mm.h>
 #include <linux/smp.h>
-#include <linux/perf_event.h>
 #include <linux/interrupt.h>
 #include <linux/kdebug.h>
 #include <linux/uaccess.h>
@@ -146,8 +145,6 @@ asmlinkage void do_sparc_fault(struct pt_regs *regs, int text_fault, int write,
 	if (!from_user && address >= PAGE_OFFSET)
 		goto no_context;
 
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
-
 retry:
 	vma = lock_mm_and_find_vma(mm, address, regs);
 	if (!vma)
diff --git a/arch/sparc/mm/fault_64.c b/arch/sparc/mm/fault_64.c
index e326caf708c6..3825daa98a98 100644
--- a/arch/sparc/mm/fault_64.c
+++ b/arch/sparc/mm/fault_64.c
@@ -18,7 +18,6 @@
 #include <linux/mm.h>
 #include <linux/extable.h>
 #include <linux/init.h>
-#include <linux/perf_event.h>
 #include <linux/interrupt.h>
 #include <linux/kprobes.h>
 #include <linux/kdebug.h>
@@ -319,8 +318,6 @@ asmlinkage void __kprobes do_sparc64_fault(struct pt_regs *regs)
 	if (faulthandler_disabled() || !mm)
 		goto intr_or_no_mm;
 
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
-
 	if (!mmap_read_trylock(mm)) {
 		if ((regs->tstate & TSTATE_PRIV) &&
 		    !search_exception_tables(regs->tpc)) {
diff --git a/arch/x86/mm/fault.c b/arch/x86/mm/fault.c
index aa88370ce739..6e769477bf4d 100644
--- a/arch/x86/mm/fault.c
+++ b/arch/x86/mm/fault.c
@@ -12,7 +12,6 @@
 #include <linux/kfence.h>		/* kfence_handle_page_fault	*/
 #include <linux/kprobes.h>		/* NOKPROBE_SYMBOL, ...		*/
 #include <linux/mmiotrace.h>		/* kmmio_handler, ...		*/
-#include <linux/perf_event.h>		/* perf_sw_event		*/
 #include <linux/hugetlb.h>		/* hstate_index_to_shift	*/
 #include <linux/context_tracking.h>	/* exception_enter(), ...	*/
 #include <linux/uaccess.h>		/* faulthandler_disabled()	*/
@@ -1287,8 +1286,6 @@ void do_user_addr_fault(struct pt_regs *regs,
 
 	local_irq_enable();
 
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
-
 	/*
 	 * Read-only permissions can not be expressed in shadow stack PTEs.
 	 * Treat all shadow stack accesses as WRITE faults. This ensures
diff --git a/arch/xtensa/mm/fault.c b/arch/xtensa/mm/fault.c
index 16e11b6f6f78..9cce8611e120 100644
--- a/arch/xtensa/mm/fault.c
+++ b/arch/xtensa/mm/fault.c
@@ -15,7 +15,6 @@
 #include <linux/mm.h>
 #include <linux/extable.h>
 #include <linux/hardirq.h>
-#include <linux/perf_event.h>
 #include <linux/uaccess.h>
 #include <asm/mmu_context.h>
 #include <asm/cacheflush.h>
@@ -128,8 +127,6 @@ void do_page_fault(struct pt_regs *regs)
 	if (user_mode(regs))
 		flags |= FAULT_FLAG_USER;
 
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
-
 retry:
 	vma = lock_mm_and_find_vma(mm, address, regs);
 	if (!vma)
diff --git a/mm/memory.c b/mm/memory.c
index 7f019afc35ca..2ea57d557f06 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -6853,8 +6853,7 @@ static vm_fault_t __handle_mm_fault(struct vm_area_struct *vma,
  *
  * This will take care of most of the page fault accounting.  Meanwhile, it
  * will also include the PERF_COUNT_SW_PAGE_FAULTS_[MAJ|MIN] perf counter
- * updates.  However, note that the handling of PERF_COUNT_SW_PAGE_FAULTS should
- * still be in per-arch page fault handlers at the entry of page fault.
+ * updates.
  */
 static inline void mm_account_fault(struct mm_struct *mm, struct pt_regs *regs,
 				    unsigned long address, unsigned int flags,
@@ -6903,6 +6902,8 @@ static inline void mm_account_fault(struct mm_struct *mm, struct pt_regs *regs,
 	if (!regs)
 		return;
 
+	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
+
 	if (major)
 		perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS_MAJ, 1, regs, address);
 	else
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
