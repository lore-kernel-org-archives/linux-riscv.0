Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36686606A689
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 21:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hFEaZmgk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TSpKrdOp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=TC/ADjqGzREkr/Ib+5bWTKwO/8iuQXNyqQuCI6bl6Sw=; b=hFEaZmgkcYERrsPkahOCt5bqL/
	ljy0V/4INxkGv3fVjex97t+DsKO18VH2IbrA2+lJEwwwR8pems1JaqTq7R9vLtCu9vGTYLgqJ3VeT
	OLFs0udGpTPe5pUTNKDlXFUxwhQ3V9IgDd2AKJRxyW8pSGqxzB5cir/G1QEBrZ1zfZSeR38N7r8OO
	4VM1Fi88drb+GlWm38KJJhvbVh4qmiG29ztV0WmXSlfg2b9OMUsRkZdHfJJ2F0rq2kg52wfVLIYGN
	K3Yh1YoXnSH5P09q5Wr2DgsLxOQ34xG6Urz5J081tOM7rOYImQIr7d3zbA/gM5lDKFze3RRIddcTl
	QsS9R4uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagGJ-00000007RXI-2Puv;
	Mon, 07 Dec 2026 21:28:43 +0000
Received: from mail-oa1-x48.google.com ([2001:4860:4864:20::48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagGC-00000007RR0-3gt7
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 21:28:42 +0000
Received: by mail-oa1-x48.google.com with SMTP id 586e51a60fabf-466d41a1d9aso3780106fac.0
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 13:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678914; x=1797283714; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1U6dIY5QybDjlNTX4D2ll29S3HOu+mkpkjmB7iKRv1Q=;
        b=TSpKrdOpm4n0TRt3jRuzWOkhkGvfgSS3flPCsbL/qvOqFDWYIBzYrTiiGEwhlvj7Bw
         BqC1TT1nx6Xgu9vFWQk7H1XfpjdQNijb8cEJ8ti1OIhEITgFZ8gsv6hUdThB4WEWA8/W
         AD21pLTIt7ZDlXWjlMA8u1ddiGy8oAGVlEB34hGab5kZOvEyBbtL+BIGyQwY8iPixLIl
         QuTN/z3UcJ73iyvh64DhoSLUHQ/Jm+sMQ+/KYB4G9JPRYaepJN6R/y46YSseQXUT3ZBy
         c0vhTcjN4zXfO/M8EewmPDXUyoS4NyS8C4pWa9uWc/ttWyoHV3ONrl7Eb7l10vjO/qvM
         opyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678914; x=1797283714;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1U6dIY5QybDjlNTX4D2ll29S3HOu+mkpkjmB7iKRv1Q=;
        b=Q8fDzd1IQYXy4aVScLSmkY0bGGmOABcFDYIY7ED0acj/USG/tMGOGcwRK8l7kzU1rR
         kwCdxiVpbO4IbFjoikhPyPIYSGzfpGpwGD7x4oQ0RkJe5vDt/0UFFfMqPgmBlpWTLNu/
         PdHOWR8eBCx71eutWP+90zc8tbOBmZ/hF/nkZvCZypXpDPPovJeuzmSp+7BS5qcnZsdZ
         NrvjtRc8mw+DZLOG/xPp4Rgpgpe6tu4d9Grde/gxkTa+H+gKT+7b2YP0kTPmaHF+veXJ
         bBmsMj3In7EjXoID8/Pn86YW302E/ainmaZNXT6rvJ9w6cd0lsqifpdLFI0U29p8Umt6
         BcPw==
X-Forwarded-Encrypted: i=1; AL+hErFKvBgxWcohAjEAjPUhs3hDlR92SRFcxmqX9JR4b7W86DS1Y3vC+vyt3itBr0XfvJgXZeA1CXjsguBUYg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFJX4bIMa/41LoEAutLUrzqRJ6mbmzUZQ0xZftmd8biB2KI75aa
	N7HxBFEBuZ+OWP7Edp9MIe8xRIRpfoKFrY6FG9eTpxQ90MGTs7F6V7PiDgHBGbQA/7fWaDDjCbg
	92EwZL0hnfw==
X-Received: from oarc22-n2.prod.google.com ([2002:a05:6871:596:20b0:4a6:f641:b2fd])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:4192:b0:4ad:8124:9234
 with SMTP id 586e51a60fabf-4e3d80b4ff5mr9259173fac.52.1796678914223; Mon, 07
 Dec 2026 13:28:34 -0800 (PST)
Date: Mon,  7 Dec 2026 13:28:10 -0800
In-Reply-To: <20261207212817.1541814-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207212817.1541814-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212817.1541814-4-irogers@google.com>
Subject: [RFC PATCH 3/9] tools headers: Add linux/unwind_dwarf_cfi.h copy from
 the kernel sources
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org
Cc: peterz@infradead.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, jolsa@kernel.org, adrian.hunter@intel.com, 
	james.clark@linaro.org, nathan@kernel.org, ndesaulniers@google.com, 
	morbo@google.com, justinstitt@google.com, llvm@lists.linux.dev, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, jremus@linux.ibm.com, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_132836_998052_5772C35C 
X-CRM114-Status: GOOD (  20.23  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Copy include/linux/unwind_dwarf_cfi.h to
tools/include/linux/unwind_dwarf_cfi.h for host unwinding verification
tools under tools/, and add it to tools/perf/check-headers.sh.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/unwind_dwarf_cfi.h | 160 +++++++++++++++++++++++++
 tools/perf/check-headers.sh            |   1 +
 2 files changed, 161 insertions(+)
 create mode 100644 tools/include/linux/unwind_dwarf_cfi.h

diff --git a/tools/include/linux/unwind_dwarf_cfi.h b/tools/include/linux/unwind_dwarf_cfi.h
new file mode 100644
index 000000000000..1572c4bd34dd
--- /dev/null
+++ b/tools/include/linux/unwind_dwarf_cfi.h
@@ -0,0 +1,160 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
+#ifndef _LINUX_UNWIND_DWARF_CFI_H
+#define _LINUX_UNWIND_DWARF_CFI_H
+
+#include <linux/types.h>
+
+/*
+ * Minimal DWARF Call Frame Information (CFI) unwinder subset.
+ *
+ * Evaluates a strictly bounded, non-Turing-complete subset of .eh_frame and
+ * .eh_frame_hdr tables matching SFrame's stack-unwinding state model (plus
+ * fixed-pattern DRAP stack-realignment and signal-frame expressions):
+ *  - Advances PC monotonically through a single FDE (no backward jumps)
+ *  - Tracks CFA = (SP | FP | scratch) + cfa_off or *(FP/SP + cfa_off)
+ *  - Tracks stack save offsets, CFA-relative SP value offsets, and register
+ *    moves for SP, FP, and RA (ignoring callee-saved GPR spills)
+ *  - Rejects general DWARF expressions and DW_EH_PE_indirect FDE/table pointer
+ *    encodings (skipping CIE personality and LSDA fields without dereferencing).
+ */
+
+/* Hard safety bounds enforced on CIE/FDE lengths, offsets, and state stack */
+#define DWARF_CFI_MAX_CIE_LEN		128U
+#define DWARF_CFI_MAX_FDE_LEN		4096U
+#define DWARF_CFI_MAX_CIE_DELTA		(64U * 1024U * 1024U)
+#define DWARF_CFI_MAX_FDE_COUNT		(4U * 1024U * 1024U)
+#define DWARF_CFI_MAX_STATE_STACK	4U
+
+/**
+ * enum dwarf_cfi_cfa_rule - Addressing mode for computing the CFA
+ * @DWARF_CFI_CFA_UNDEFINED: CFA rule has not been established yet.
+ * @DWARF_CFI_CFA_SP: CFA = stack pointer + cfa_off.
+ * @DWARF_CFI_CFA_FP: CFA = frame pointer + cfa_off.
+ * @DWARF_CFI_CFA_FP_INDIRECT: DRAP stack realignment: CFA = *(FP + cfa_off).
+ * @DWARF_CFI_CFA_SP_INDIRECT: Signal trampoline frame: CFA = *(SP + cfa_off).
+ * @DWARF_CFI_CFA_REGISTER: Transient prologue/epilogue scratch register:
+ *                          CFA = reg(cfa_reg) + cfa_off.
+ */
+enum dwarf_cfi_cfa_rule {
+	DWARF_CFI_CFA_UNDEFINED = 0,
+	DWARF_CFI_CFA_SP,
+	DWARF_CFI_CFA_FP,
+	DWARF_CFI_CFA_FP_INDIRECT,
+	DWARF_CFI_CFA_SP_INDIRECT,
+	DWARF_CFI_CFA_REGISTER,
+};
+
+/**
+ * enum dwarf_cfi_rule - Recovery rule for caller's SP, FP, or return address
+ * @DWARF_CFI_RULE_SAME: Register retains its value from the current frame
+ *                       (or defaults to CFA for SP).
+ * @DWARF_CFI_RULE_OFFSET: Saved on the stack at *(CFA + off).
+ * @DWARF_CFI_RULE_FP_OFFSET: Saved relative to FP at *(FP + off) (DRAP frame).
+ * @DWARF_CFI_RULE_SP_OFFSET: Saved relative to SP at *(SP + off) (sigframe).
+ * @DWARF_CFI_RULE_VAL_OFFSET: Value is CFA + off; only used for SP.
+ * @DWARF_CFI_RULE_REGISTER: Saved in another register (DW_CFA_register).
+ * @DWARF_CFI_RULE_UNDEFINED: Explicitly undefined (DW_CFA_undefined); marks
+ *                            the bottom of a stack (e.g. _start or clone).
+ */
+enum dwarf_cfi_rule {
+	DWARF_CFI_RULE_SAME = 0,
+	DWARF_CFI_RULE_OFFSET,
+	DWARF_CFI_RULE_FP_OFFSET,
+	DWARF_CFI_RULE_SP_OFFSET,
+	DWARF_CFI_RULE_VAL_OFFSET,
+	DWARF_CFI_RULE_REGISTER,
+	DWARF_CFI_RULE_UNDEFINED,
+};
+
+/**
+ * struct dwarf_cfi_arch - Architecture DWARF register numbers and word size
+ * @sp_off: Initial SP offset from the CFA unless a CIE instruction says
+ *          otherwise, caller SP = CFA + @sp_off.
+ *          0 on most ABIs; -160 on s390, where CFA = caller SP + 160.
+ * @ws: Target address/word size in bytes (4 or 8).
+ * @sp_reg: DWARF register number for the stack pointer.
+ * @fp_reg: DWARF register number for the frame pointer.
+ * @ra_reg: Default DWARF return-address column number.
+ */
+struct dwarf_cfi_arch {
+	s32 sp_off;
+	u8 ws;
+	u8 sp_reg;
+	u8 fp_reg;
+	u8 ra_reg;
+};
+
+/**
+ * struct dwarf_cfi_row - Evaluated Minimal DWARF unwind state at a target PC
+ * @cfa_off: Byte offset added to the CFA base register.
+ * @sp_off: Byte offset used to recover SP when @sp_rule is an offset rule.
+ * @fp_off: Byte offset used to load the saved FP when @fp_rule is an offset.
+ * @ra_off: Byte offset used to load the saved RA when @ra_rule is an offset.
+ * @cfa_rule: CFA computation mode (&enum dwarf_cfi_cfa_rule).
+ * @cfa_reg: DWARF register number when @cfa_rule is %DWARF_CFI_CFA_REGISTER.
+ * @sp_rule: Recovery rule for the stack pointer (&enum dwarf_cfi_rule;
+ *           %DWARF_CFI_RULE_SAME indicates caller SP equals CFA).
+ * @sp_reg: DWARF register number holding saved SP when @sp_rule is
+ *          %DWARF_CFI_RULE_REGISTER.
+ * @fp_rule: Recovery rule for the frame pointer (&enum dwarf_cfi_rule).
+ * @fp_reg: DWARF register number holding saved FP when @fp_rule is
+ *          %DWARF_CFI_RULE_REGISTER.
+ * @ra_rule: Recovery rule for the return address (&enum dwarf_cfi_rule).
+ * @ra_reg: DWARF register number holding saved RA when @ra_rule is
+ *          %DWARF_CFI_RULE_REGISTER.
+ * @signal: True if the CIE carries the 'S' signal/interrupt frame augmentation,
+ *          indicating that the saved PC points directly to the interrupted
+ *          instruction rather than after a call instruction.
+ * @ra_signed: True on AArch64 when DW_CFA_AARCH64_negate_ra_state indicates
+ *             that the saved return address carries a PAC signature.
+ */
+struct dwarf_cfi_row {
+	s32 cfa_off;
+	s32 sp_off;
+	s32 fp_off;
+	s32 ra_off;
+	u8 cfa_rule;
+	u8 cfa_reg;
+	u8 sp_rule;
+	u8 sp_reg;
+	u8 fp_rule;
+	u8 fp_reg;
+	u8 ra_rule;
+	u8 ra_reg;
+	bool signal;
+	bool ra_signed;
+};
+
+/**
+ * struct eh_frame_hdr_entry - Binary-search index entry for an FDE
+ * @start_off: Signed 32-bit offset from the table base (or entry field) to the
+ *             FDE's initial PC location.
+ * @fde_off: Signed 32-bit offset from the table base (or entry field) to the
+ *           start of the FDE record in .eh_frame.
+ */
+struct eh_frame_hdr_entry {
+	s32 start_off;
+	s32 fde_off;
+};
+
+#ifdef CONFIG_UNWIND_DWARF_CFI
+
+int dwarf_cfi_eval_fde_kmem(const u8 *fde, const u8 *eh_start,
+			    const u8 *eh_end, unsigned long pc,
+			    const struct dwarf_cfi_arch *arch,
+			    struct dwarf_cfi_row *out_row);
+
+int dwarf_cfi_unwind_eh_frame_hdr(const u8 *hdr, size_t hdr_size,
+				  const u8 *eh_start, const u8 *eh_end,
+				  unsigned long pc,
+				  const struct dwarf_cfi_arch *arch,
+				  struct dwarf_cfi_row *out_row);
+
+int dwarf_cfi_unwind_user_eh_frame_hdr(unsigned long hdr_uaddr,
+				       size_t hdr_size, unsigned long pc,
+				       const struct dwarf_cfi_arch *arch,
+				       struct dwarf_cfi_row *out_row);
+
+#endif /* CONFIG_UNWIND_DWARF_CFI */
+
+#endif /* _LINUX_UNWIND_DWARF_CFI_H */
diff --git a/tools/perf/check-headers.sh b/tools/perf/check-headers.sh
index 3e684c851a86..1b1bd04a6690 100755
--- a/tools/perf/check-headers.sh
+++ b/tools/perf/check-headers.sh
@@ -30,6 +30,7 @@ declare -a FILES=(
   "include/linux/hash.h"
   "include/linux/kmsan-checks.h"
   "include/linux/list-sort.h"
+  "include/linux/unwind_dwarf_cfi.h"
   "include/uapi/linux/hw_breakpoint.h"
   "arch/x86/include/asm/cpufeatures.h"
   "arch/x86/include/asm/inat_types.h"
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
