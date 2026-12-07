Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39840606A335
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 23:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rl87yaq+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=uyPmrFBK;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=u3bNx2K1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rbIDUZl9F7sTVNoSWSNLoXouG9cmaU8a+rPJ59otGJg=; b=rl87yaq+v9+zIEOJiO917C9aZh
	MeG0ikmG+tAE5EhQzMjjMAEByS3Di+4lhlvm7jh66/51olNREtjgQkrAYcivChbfbiR6DSrdRjClg
	nh07V/VdDmd2iSEpVMosfaOB4qFDLL/7sdfqjBmvo/WG10hh23+yORQ2RagxTuJv641FeMyit2xzM
	i6uu2xoWaITPghH4u3tkVg0T9BaUtvzOGnGtghc+7tl7YMvwaLgEEEGs7FWACB6PZW7XmOSoWKnDP
	LR9zoCQmrn+nwHmnzq6TP8534OqaZfOUFFz3jYCjZFzy1l4LzpLt/BOUvDBcP20arier9rQzecnYZ
	PLjn3gfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xigjI-00000004mLh-0Z80;
	Tue, 29 Dec 2026 23:35:44 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVX1-00000005B5Y-2WFC;
	Mon, 07 Dec 2026 10:01:17 +0000
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796637673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3XYr71ZoCKwPFC7LbbTUxRZcIHeb06YcRA7GjG0wEqM=;
	b=uyPmrFBKoOIaApve7Ys4gpwrjnsirEWyNUeIBoWQl5l2+681mGkQKQzjq1moebmrlq1rT8
	obAOpFCYpFI5fuxiIdtSbtRz2Yuhomcz3Bg6AuPDWS2o79jWDBTjGC1IqpRpuOzvX2GtI9
	Va66sWrboFsKwbr7iwDrEfB/seZ/T+ZL+dSw8wIV83QeAnx6LroYQKMsRSZoFJ1IK+/jgN
	Gw0ig8u6N/3dae5CiC+nxcNH1n2M2gFAQnRJfuW4fWMAPmb7Y2s1a9yX5cvmKeCli7Dhk1
	p6u8ZA1bhegUPvTLu65LtS1WrqBoVDodsKfd0UICwz9949L9TRBaj6IYebvDAA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796637673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3XYr71ZoCKwPFC7LbbTUxRZcIHeb06YcRA7GjG0wEqM=;
	b=u3bNx2K13BXDrXwA+WF/40gx6pO/27r/YIer97QSlbZoTkHyDuRGp7tDPBD2PqZj3GGG6M
	8A42Jem3kG+PXPCw==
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
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH 2/2] mm: Generalize page fault trace points
Date: Mon,  7 Dec 2026 11:01:00 +0100
Message-ID: <456802cc128c99acf6520de7c445e32bebbb6377.1796634200.git.namcao@linutronix.de>
In-Reply-To: <cover.1796634200.git.namcao@linutronix.de>
References: <cover.1796634200.git.namcao@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_020115_786767_AB98E8C7 
X-CRM114-Status: GOOD (  13.22  )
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

The page fault trace points are only implemented for x86 and riscv.
However, there is some interest in adding this for arm64 as well.

Instead of repeating the same code for each architectures, move these trace
points into mm_account_fault() and make them available for all
architectures.

Link: https://lore.kernel.org/lkml/20251013035532.1793181-1-balbirs@nvidia.com/
Link: https://lore.kernel.org/lkml/20260902115216.49158-1-jbouron@amazon.com/
Signed-off-by: Nam Cao <namcao@linutronix.de>
---
 arch/riscv/mm/fault.c |  8 --------
 arch/x86/mm/fault.c   | 15 ---------------
 mm/memory.c           |  9 +++++++++
 3 files changed, 9 insertions(+), 23 deletions(-)

diff --git a/arch/riscv/mm/fault.c b/arch/riscv/mm/fault.c
index 83fc2e93ca48..aac99d23e86e 100644
--- a/arch/riscv/mm/fault.c
+++ b/arch/riscv/mm/fault.c
@@ -19,9 +19,6 @@
 #include <asm/ptrace.h>
 #include <asm/tlbflush.h>
 
-#define CREATE_TRACE_POINTS
-#include <trace/events/exceptions.h>
-
 #include "../kernel/head.h"
 
 static void show_pte(unsigned long addr)
@@ -293,11 +290,6 @@ void handle_page_fault(struct pt_regs *regs)
 	if (kprobe_page_fault(regs, cause))
 		return;
 
-	if (user_mode(regs))
-		trace_page_fault_user(addr, regs, cause);
-	else
-		trace_page_fault_kernel(addr, regs, cause);
-
 	/*
 	 * Fault-in kernel-space virtual memory on-demand.
 	 * The 'reference' page table is init_mm.pgd.
diff --git a/arch/x86/mm/fault.c b/arch/x86/mm/fault.c
index 6e769477bf4d..a6cda486ee15 100644
--- a/arch/x86/mm/fault.c
+++ b/arch/x86/mm/fault.c
@@ -36,9 +36,6 @@
 #include <asm/fred.h>
 #include <asm/sev.h>			/* snp_dump_hva_rmpentry()	*/
 
-#define CREATE_TRACE_POINTS
-#include <trace/events/exceptions.h>
-
 /*
  * Returns 0 if mmiotrace is disabled, or if the fault is not
  * handled by mmiotrace:
@@ -1454,22 +1451,10 @@ void do_user_addr_fault(struct pt_regs *regs,
 }
 NOKPROBE_SYMBOL(do_user_addr_fault);
 
-static __always_inline void
-trace_page_fault_entries(struct pt_regs *regs, unsigned long error_code,
-			 unsigned long address)
-{
-	if (user_mode(regs))
-		trace_page_fault_user(address, regs, error_code);
-	else
-		trace_page_fault_kernel(address, regs, error_code);
-}
-
 static __always_inline void
 handle_page_fault(struct pt_regs *regs, unsigned long error_code,
 			      unsigned long address)
 {
-	trace_page_fault_entries(regs, error_code, address);
-
 	if (unlikely(kmmio_fault(regs, address)))
 		return;
 
diff --git a/mm/memory.c b/mm/memory.c
index 2ea57d557f06..1afb5a1f87d1 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -81,6 +81,10 @@
 
 #include <trace/events/kmem.h>
 
+#define CREATE_TRACE_POINTS
+#include <trace/events/exceptions.h>
+#undef CREATE_TRACE_POINTS
+
 #include <asm/io.h>
 #include <asm/mmu_context.h>
 #include <asm/tlb.h>
@@ -6902,6 +6906,11 @@ static inline void mm_account_fault(struct mm_struct *mm, struct pt_regs *regs,
 	if (!regs)
 		return;
 
+	if (user_mode(regs))
+		trace_page_fault_user(address, regs, flags);
+	else
+		trace_page_fault_kernel(address, regs, flags);
+
 	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
 
 	if (major)
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
