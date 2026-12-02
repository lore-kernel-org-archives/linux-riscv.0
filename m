Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D2A606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 07:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=evDc/alD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=g9Upipm5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gd3osmKO2O2bmpDFgorT/Ok4bfzejXPJZ5A2LxnAc1M=; b=evDc/alD2v7VWzBOcEAtbhes3W
	MDL6Exy/6sQ1/vLVw3j7kQJSTq6Q73Af8xBYgBLp35hCJ0nkIpn7uKc1v/yLG2C9rZxV4F8dAa9zk
	kCVgI5F64XO7WLiYhpwuA+Cw3Lcx/7KwM6QZ9uS9BmDgURpqnG6UIp0we4qjaZA3YyukttDUZvkM5
	DPZln7jw0jDTkTRbigbA52gSdO0rI7MNe0C029hylSWIJ6R4pvwaEbRs49RwCWcFUTaT2hjSVaYxC
	+cjm54YeAMsy1SDJsyJ5Iab1GzkJ3l/sEo0JoFwG6/UcLHJBotYr96BZaNEWbirBJJOm1WMbPDpQU
	uVRp33mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeMf-0000000ATH2-2tjy;
	Wed, 02 Dec 2026 07:02:53 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeMd-0000000ATG3-31TU
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 07:02:53 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-3869f03af6aso12046317eec.1
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 23:02:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796194971; x=1796799771; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Kg0sScZWdTSrajvaOaMgiiOjNAen5aMe8kPkmTe5SU=;
        b=g9Upipm5YmOC/djq/0okNraF/lW3qUDGb3NWxCist7305btteaq5AJiOWRaRih4k6c
         bv5L/rkDQ+Ixco6Z0QjOslSbxQrF0lZnVpi1442NauFsKKgtWBkBZUeWpeL0Yl//LyMj
         Dcp9t7dQzjwSULlAKhO2l3H8gTnQSTt7idXs8lWgVIGybkHZpJGfv0HBP2fp9XbiJqAu
         gb5bNau+8+uQude96xplqU5qxN9NqXHgB5gnyggKaKH5iLw3FO46Mb6QpoV0uR2QcXsH
         Oj+r0g7hmHzfXcdk7w+qYNDTOWJbT5uSm/2rrE+WqYNaG0/YiEguVriEEtFPX3tx1kol
         Ajfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194971; x=1796799771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Kg0sScZWdTSrajvaOaMgiiOjNAen5aMe8kPkmTe5SU=;
        b=aNbL+U55fAQa2+4vuQp76xJXKR/nOaMYtiEo/SRJafW1C14bqjWItz8/o8dt+/LvTw
         LA5HySNANJHHBPtwR4W1YdJy7x2y2dQLsJxT7gyhfKdsVPE4TpkhVDYtE4yOVYJhT0Bu
         Rb6A8veEhprQYbV5cKe850LT6HiClTtcAcw5QD/2+Zf3ZwhAnbC0BfESHZG/LDLKixCL
         jqtcQT70scgYx2XCljLqOglQUN8Ci9UCMulQHa9Hg5X+eDSBUa/XehlSS25uGcwdR+bm
         V0aiy8PKpnMR6dXlDlKI1BQCfg8vn2i236SCh8JGbdK+uBmh/0oBk7GwWpbTYSmJqPlU
         sLAQ==
X-Forwarded-Encrypted: i=1; AL+hErFKI+FeTj6m9Pyc3mIl5WTrCeUG21AsW8wCggfXY0QfyALBodLQig85HhY7RxaB5H52s1xwd0VzgavQXA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9DWoE3kt04EB20AtMiUbNoyenvfV4Ym8Y09aRxomZVtTxU6NoU
	Ngkohr2+gOUFstSgKZ/aNl1KK7jFm8viIzqBeF0ReewyXudNXxM/BPNawbZCiZRtauA=
X-Gm-Gg: AZFdTZc0bShUE37dSiwkdo61Ndd7kU++9y4ZvrpJdfiEF5lJIO023XWLovkwe43CK/k
	d0ADcIDnKGNeJSeKv9B04A5o5xvaxVMARSKBtLENTZO63st+P7uoPth1ot4ecLQcxfkRwq1eTl/
	elI9nJ4SazVK9GHjVpWtqGcPNiQiIOIJYLyCH95hmm7m1D/ftEDFRZ9929BPUSWnN0YGmJem3hh
	rr2NtBb5lR0DCa+Xjku9UsKV/tHZkSsJeQVk7acYoazmZv4HC2y5kDmbggWPtwdjYSbJAhqvdF7
	o+6cbA8PtEsyYGfuwFbF0EHB03mkSqV/Zt1263Q8yLtWkR3cpgYkGdGSaWOxjJmVkOKNkvJgc8A
	w11n8D7dHLWUq5rovLCZs/UtvQQNVBuxv7NRTTyy+PRtz6XIr90nCBXA6zZME5I5/T0lrVheSMQ
	JngFOBoHkc73zA9atlb+M9Dydn2S6TPPIXnQBIP6gfYOsTSFBFD5rCKN8wIqjHbklq0eHvGAqTm
	9TVp/zIUXo86h2u2XDJ7GssWplY5CiUHgrLojH6oL69+TWAq+VVxkj99rJrEAg+WdlbiU7vmQvy
	6XZdBo009KTX/O+4UD5wGWmQSBIOw2nxkG89Z+FYh/8Fs4u+BAYtVFEb5rCHiTxaQJFTLeN1kGw
	dnxEXdKJEQ91+hE6K6z8zApALb7U=
X-Received: by 2002:a05:7300:e908:b0:386:f332:951a with SMTP id 5a478bee46e88-386f33296e3mr15469239eec.13.1796194970663;
        Tue, 01 Dec 2026 23:02:50 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([122.224.103.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm122961153eec.14.2026.12.01.23.02.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:02:50 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	himanshu.chauhan@oss.qualcomm.com,
	conor@kernel.org,
	anup.patel@oss.qualcomm.com
Cc: clement.leger@linux.dev,
	cuiyunhui@bytedance.com,
	atish.patra@linux.dev,
	peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	will@kernel.org,
	tglx@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	shuah@kernel.org,
	yuanzhu@bytedance.com,
	yang.susheng@zte.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangzhanpeng.jasper@bytedance.com
Subject: [PATCH v14 06/10] perf: RISC-V: support callchains with SSE delivery
Date: Wed,  2 Dec 2026 15:00:10 +0800
Message-ID: <20261202070003.42491-18-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_230251_773634_3F103BB5 
X-CRM114-Status: GOOD (  23.50  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PMU overflow delivery through SSE enters Linux with a synthetic supervisor
context on a dedicated event stack. The perf unwinder must use the context
interrupted by the overflow rather than treating the SSE handler frame as
the sampled frame.

Use the interrupted pt_regs published by the RISC-V SSE entry path.
Walk a kernel callchain only when the interrupted PC, SP and frame
pointer describe a frame on the current task stack below the saved
user registers. In exception entry or return code the frame pointer
can be transiently invalid, even if it lies on the task stack. Keep
only the interrupted PC in these windows and on unverified IRQ stacks.
Pass current to the walker for function graph return-address recovery.

DWARF callchains additionally copy a raw user stack. Provide an
SSE-aware riscv_perf_out_copy_user() following x86's copy_from_user_nmi().
Disable page faults so an unmapped source is handled by the exception
table instead of the normal fault handler, and return the uncopied
length so perf truncates the stack dump. The SSE entry saves and
restores the interrupted task's stack metadata across that nested trap.

Require a user mm before either form of user stack access: on systems
with pointer masking, untagging a user address already needs that mm.
For both frame-pointer unwinding and DWARF copying in SSE context,
reject an interrupted guest and require the active page-table root
to match current->mm. A matching root does not exclude stale TLB
translations during switch_mm(). Also check access_ok() before an SSE
raw stack copy.

Susheng Yang reported this failure with perf callchain workloads.

Link: https://lore.kernel.org/r/as79MHtNYd-VbUug@hu-himchau-blr.qualcomm.com/
Link: https://sashiko.dev/#/patchset/20261119120824.13969-13-zhangzhanpeng.jasper%40bytedance.com?part=7
Reported-by: Susheng Yang <yang.susheng@zte.com.cn>
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 arch/riscv/include/asm/perf_event.h |  10 ++
 arch/riscv/include/asm/stacktrace.h |   9 ++
 arch/riscv/kernel/perf_callchain.c  | 142 +++++++++++++++++++++++++++-
 arch/riscv/kernel/stacktrace.c      |   6 +-
 4 files changed, 161 insertions(+), 6 deletions(-)

diff --git a/arch/riscv/include/asm/perf_event.h b/arch/riscv/include/asm/perf_event.h
index bcc928fd3785..ddc404794751 100644
--- a/arch/riscv/include/asm/perf_event.h
+++ b/arch/riscv/include/asm/perf_event.h
@@ -18,6 +18,16 @@
 	(regs)->sp = current_stack_pointer; \
 	(regs)->status = SR_PP; \
 }
+
+#ifdef CONFIG_RISCV_SBI_SSE
+/*
+ * Raw user-stack sampling can run in the NMI-like SSE context. Route it
+ * through an implementation that does not fault on a non-resident page.
+ */
+unsigned long riscv_perf_out_copy_user(void *dst, const void *src,
+				       unsigned long n);
+#define arch_perf_out_copy_user riscv_perf_out_copy_user
+#endif
 #endif
 
 #endif /* _ASM_RISCV_PERF_EVENT_H */
diff --git a/arch/riscv/include/asm/stacktrace.h b/arch/riscv/include/asm/stacktrace.h
index b1495a7e06ce..ceb506f97b42 100644
--- a/arch/riscv/include/asm/stacktrace.h
+++ b/arch/riscv/include/asm/stacktrace.h
@@ -11,6 +11,15 @@ struct stackframe {
 	unsigned long ra;
 };
 
+extern asmlinkage void handle_exception(void);
+extern unsigned long ret_from_exception_end;
+
+static inline bool riscv_pc_in_exception_entry(unsigned long pc)
+{
+	return pc >= (unsigned long)handle_exception &&
+	       pc < (unsigned long)&ret_from_exception_end;
+}
+
 extern void notrace walk_stackframe(struct task_struct *task, struct pt_regs *regs,
 				    bool (*fn)(void *, unsigned long), void *arg);
 extern void dump_backtrace(struct pt_regs *regs, struct task_struct *task,
diff --git a/arch/riscv/kernel/perf_callchain.c b/arch/riscv/kernel/perf_callchain.c
index b465bc9eb870..30ec3a15e009 100644
--- a/arch/riscv/kernel/perf_callchain.c
+++ b/arch/riscv/kernel/perf_callchain.c
@@ -1,9 +1,15 @@
 // SPDX-License-Identifier: GPL-2.0
 /* Copyright (C) 2019 Hangzhou C-SKY Microsystems co.,ltd. */
 
+#include <linux/kallsyms.h>
+#include <linux/mm.h>
 #include <linux/perf_event.h>
+#include <linux/sched/task_stack.h>
+#include <linux/thread_info.h>
 #include <linux/uaccess.h>
 
+#include <asm/csr.h>
+#include <asm/sse.h>
 #include <asm/stacktrace.h>
 
 static bool fill_callchain(void *entry, unsigned long pc)
@@ -11,6 +17,126 @@ static bool fill_callchain(void *entry, unsigned long pc)
 	return perf_callchain_store(entry, pc) == 0;
 }
 
+#ifdef CONFIG_RISCV_SBI_SSE
+static bool sse_addr_on_task_stack(unsigned long addr, unsigned long size)
+{
+	unsigned long end = addr + size;
+	unsigned long stack;
+
+	if (end < addr)
+		return false;
+
+	stack = (unsigned long)task_stack_page(current);
+	if (addr >= stack && end <= stack + THREAD_SIZE)
+		return true;
+
+	return false;
+}
+
+static bool sse_kernel_regs_safe(struct pt_regs *regs)
+{
+	unsigned long fp = frame_pointer(regs);
+	unsigned long pc = instruction_pointer(regs);
+	unsigned long sp = user_stack_pointer(regs);
+
+	if (!__kernel_text_address(pc) || riscv_pc_in_exception_entry(pc))
+		return false;
+	if (!sse_addr_on_task_stack(sp, sizeof(unsigned long)))
+		return false;
+	/* The saved user registers at the top of the stack are not frames. */
+	if (fp < sizeof(struct stackframe) || fp > (unsigned long)task_pt_regs(current))
+		return false;
+
+	return sse_addr_on_task_stack(fp - sizeof(struct stackframe),
+				      sizeof(struct stackframe));
+}
+
+static bool sse_callchain_is_guest(const struct riscv_sse_interrupted_context *context)
+{
+	return context && (context->hstatus & HSTATUS_SPV);
+}
+
+static bool sse_can_access_user_stack(const struct riscv_sse_interrupted_context *context,
+				      const struct mm_struct *mm)
+{
+	if (!context)
+		return true;
+	if (sse_callchain_is_guest(context))
+		return false;
+
+	/* The page-table root cannot detect stale TLB entries in switch_mm(). */
+	return (csr_read(CSR_SATP) & SATP_PPN) == virt_to_pfn(mm->pgd);
+}
+
+static bool sse_callchain_kernel(struct perf_callchain_entry_ctx *entry,
+				 struct pt_regs *regs)
+{
+	const struct riscv_sse_interrupted_context *context;
+	unsigned long pc;
+
+	context = riscv_sse_get_interrupted_context();
+	if (!context || context->regs != regs)
+		return false;
+
+	/* A guest stack cannot be walked using the host kernel address space. */
+	if (sse_callchain_is_guest(context))
+		return true;
+
+	if (user_mode(regs))
+		return true;
+
+	if (sse_kernel_regs_safe(regs)) {
+		walk_stackframe(current, regs, fill_callchain, entry);
+		return true;
+	}
+
+	/*
+	 * Keep the sample useful for sensitive entry paths and IRQ stacks. The
+	 * generic walker does not take explicit IRQ stack bounds, and its
+	 * THREAD_SIZE alignment assumption fails for non-vmapped IRQ stacks.
+	 * Conservatively avoid walking IRQ stacks in every configuration.
+	 */
+	pc = instruction_pointer(regs);
+	if (__kernel_text_address(pc))
+		perf_callchain_store(entry, pc);
+
+	return true;
+}
+
+unsigned long riscv_perf_out_copy_user(void *dst, const void *src,
+				       unsigned long n)
+{
+	const struct riscv_sse_interrupted_context *context;
+	struct mm_struct *mm = current->mm;
+	unsigned long ret;
+
+	/* With SUPM, untagging even an empty access can dereference current->mm. */
+	if (!n || !mm)
+		return n;
+
+	context = riscv_sse_get_interrupted_context();
+	if (!sse_can_access_user_stack(context, mm) ||
+	    (context && !access_ok(src, n)))
+		return n;
+
+	/*
+	 * Raw user-stack sampling can run in the NMI-like SSE context. Mirror
+	 * x86's copy_from_user_nmi(): the copy may take a page fault, but it
+	 * must not fault a non-resident page in. pagefault_disable() keeps the
+	 * RISC-V fault handler on the nofault exception-table fixup (no
+	 * handle_mm_fault(), no interrupt window), and the SSE entry saves and
+	 * restores the interrupted task's stack metadata across that nested
+	 * trap. A fault therefore returns the number of bytes not copied, and
+	 * perf truncates the user-stack dump accordingly.
+	 */
+	pagefault_disable();
+	ret = __copy_from_user_inatomic(dst, src, n);
+	pagefault_enable();
+
+	return ret;
+}
+#endif
+
 /*
  * This will be called when the target is in user mode
  * This function will only be called when we use
@@ -28,6 +154,15 @@ static bool fill_callchain(void *entry, unsigned long pc)
 void perf_callchain_user(struct perf_callchain_entry_ctx *entry,
 			 struct pt_regs *regs)
 {
+	struct mm_struct *mm = current->mm;
+
+	if (!mm)
+		return;
+#ifdef CONFIG_RISCV_SBI_SSE
+	if (!sse_can_access_user_stack(riscv_sse_get_interrupted_context(), mm))
+		return;
+#endif
+
 	if (perf_guest_state()) {
 		/* TODO: We don't support guest os callchain now */
 		return;
@@ -39,10 +174,15 @@ void perf_callchain_user(struct perf_callchain_entry_ctx *entry,
 void perf_callchain_kernel(struct perf_callchain_entry_ctx *entry,
 			   struct pt_regs *regs)
 {
+#ifdef CONFIG_RISCV_SBI_SSE
+	if (sse_callchain_kernel(entry, regs))
+		return;
+#endif
+
 	if (perf_guest_state()) {
 		/* TODO: We don't support guest os callchain now */
 		return;
 	}
 
-	walk_stackframe(NULL, regs, fill_callchain, entry);
+	walk_stackframe(current, regs, fill_callchain, entry);
 }
diff --git a/arch/riscv/kernel/stacktrace.c b/arch/riscv/kernel/stacktrace.c
index c7555447149b..b928d910549a 100644
--- a/arch/riscv/kernel/stacktrace.c
+++ b/arch/riscv/kernel/stacktrace.c
@@ -32,9 +32,6 @@
 	val;						\
 })
 
-extern asmlinkage void handle_exception(void);
-extern unsigned long ret_from_exception_end;
-
 static inline int fp_is_valid(unsigned long fp, unsigned long sp)
 {
 	unsigned long low, high;
@@ -89,8 +86,7 @@ void notrace walk_stackframe(struct task_struct *task, struct pt_regs *regs,
 			pc = READ_ONCE_TASK_STACK(task, frame->ra);
 			pc = ftrace_graph_ret_addr(task, &graph_idx, pc,
 						   &frame->ra);
-			if (pc >= (unsigned long)handle_exception &&
-			    pc < (unsigned long)&ret_from_exception_end) {
+			if (riscv_pc_in_exception_entry(pc)) {
 				if (unlikely(!fn(arg, pc)))
 					break;
 
-- 
2.50.1 (Apple Git-155)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
