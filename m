Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C518E606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 21:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o6iyTTlS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VeYv8kuC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=OLq+ZdmgXGfg66K6AncxIyKuAM2eUNkdyCRq9hw4aaY=; b=o6iyTTlSFVtZzeUirhGI6hbBtP
	M7lJbP11zplzhyE9SSAu+5sVlOfR0Rl3gBOaYzgNCxklsJdotlv4Y249kblEBuWuPMFLgv232pwIX
	vrtiX7iwKwxxK+jMPaIBLF8XntOnjbl87eNdj9SLq1BbL1DWev712H10ocvqCG6I0VoYKXl6rsLJy
	VKEsJsxMX0Rf/Lt83FeU9jpE/orOETWpG65zqdwGxXHOLGnBrz+bf/uutJRVAu5zGOlqXOGUcWKL+
	0DlXicNYdBg+yPMprZTMnqivJtNkSWNzrJXCMTZWKEAz0xX35XeSWLDfTv+N9ue94+abDPQhjIPXE
	UWkdPYDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagGj-00000007Rue-1K4h;
	Mon, 07 Dec 2026 21:29:09 +0000
Received: from mail-dl1-x1247.google.com ([2607:f8b0:4864:20::1247])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagGR-00000007ReT-07ar
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 21:29:05 +0000
Received: by mail-dl1-x1247.google.com with SMTP id a92af1059eb24-139b62317d0so12489090c88.0
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 13:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678930; x=1797283730; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GLvE4zkq6o/dhbLQ7tJHxeWiPO8iL0gSmIqLNdO+IaM=;
        b=VeYv8kuCKQZm7FId+CfugijvEXXlQcDpFr9fNYp+kKyJZxsxFca5k/n2Ha0rJ9DhZw
         RhBNJLJFb0cOakdWsu6gz/oYttSDf/8G9yr+6ZKMAURmI7oQgUGdHkKQFyXBHmBgAii7
         eU9yvfhjJzqq9Bs/WZ2KK4ca3uxbrXmKQ5p3IQPsjwKS6RNgnp07wAnQ4ThJ0QOaEl8y
         X+DOC+kABCoWxJ74GZyjVzIeA+rgBQ8XmBrXqdC0GXQAdIMhQ+1/E74LbN3lgHtZbY8/
         BvkpP77AKEUwXIkWCjfY8SZVBV7zXi1u1wi8b8ZW1+ZQ/TeIeCoPWRxe1XFMWyqAsV2h
         NIeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678930; x=1797283730;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLvE4zkq6o/dhbLQ7tJHxeWiPO8iL0gSmIqLNdO+IaM=;
        b=ZS1yx5dUJMmaC0Ty63HUQa9m/H7wmddAub15eqXhGu/qTB3iRtXfpJqha8NLS2cuxR
         KyCbXWXT2p9CPOFzrmKbj/V68uvgGG72iir9Hj/sMvedF2H2TtpKVY/Oj+PKiO+RnOMY
         ddHnwO9NkOl1ypCypQRMc6IvPMZZDL+SjUhMVCy8cu4fls8PqpF//6YGjnLmuGby9GWe
         99LHpGzyaWV7Tiak7pjrmupFoH3J/3FdvAfdKiaS49i1OqqvqJnSfvePRXLhNyf0Pbt2
         /9u4aM29ejdLXBib3oAISfphpE1o99xHrIh+rhxjvoBQFw9I3lkCkfXtMivEQ3he7vo5
         Ixxw==
X-Forwarded-Encrypted: i=1; AL+hErFlx+EWezMoQbqM5ImPCTxPU79jI9CYLDznoNhAgBbPjSAnz8qhXJquOPs378O4/LpNFD09ogr9e/CqpA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+RwGS397w5SIGDHGSMeeciz2QWuVOTrHboT9rVzX8WquvaJY1c
	ijrKZlRZPAwonUM6nR8sE1in+3HLse1ie9qLJ85VaUvxacyn4rotuSFDjv+IC4//qUbXdXYnm7P
	Y21M8m/wVdQ==
X-Received: from dlgx29-n1.prod.google.com ([2002:a05:701a:ccdd:10b0:1a2:e6ba:5856])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4192:20b0:1b5:4f6d:8277
 with SMTP id a92af1059eb24-1b5d71057edmr12961093c88.26.1796678929354; Mon, 07
 Dec 2026 13:28:49 -0800 (PST)
Date: Mon,  7 Dec 2026 13:28:15 -0800
In-Reply-To: <20261207212817.1541814-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207212817.1541814-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212817.1541814-9-irogers@google.com>
Subject: [RFC PATCH 8/9] tools/unwind: Add x86-64 ORC standalone verification
 and cross-check to verify_unwind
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
X-CRM114-CacheID: sfid-20261207_132851_177995_A0767AEB 
X-CRM114-Status: GOOD (  20.09  )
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

Add tools/unwind/verify_orc.cpp using
tools/arch/x86/include/asm/orc_types.h to support x86-64 .orc_unwind /
.orc_unwind_ip tables in two modes:

1. Standalone ORC verification (OrcTable implementing UnwindTableView):
   automatically selected for Oracle 2 CFG machine-instruction abstract
   execution when an x86-64 ELF binary has .orc_unwind / .orc_unwind_ip
   without .eh_frame (such as a stock CONFIG_UNWINDER_ORC=y vmlinux), or
   explicitly forced via --orc when both unwind tables are present.
   Matches kernel unwind_orc.c semantics including ORC_REG_SP_INDIRECT
   post-dereference offset addition and orc_sort_cmp() tie-breaking for
   weak ORC_TYPE_UNDEFINED section terminators.

2. Oracle 3 ORC-vs-CFI cross-check (verifyOracle3Orc()):
   when both .orc_unwind and .eh_frame are present in the same binary,
   cross-checks every ORC_TYPE_CALL instruction against
   kernel/unwind/dwarf_cfi.c.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/unwind/Makefile          |   3 +-
 tools/unwind/verify_orc.cpp    | 365 +++++++++++++++++++++++++++++++++
 tools/unwind/verify_unwind.cpp | 185 +++++++++++------
 tools/unwind/verify_unwind.hpp |  27 +++
 4 files changed, 521 insertions(+), 59 deletions(-)
 create mode 100644 tools/unwind/verify_orc.cpp

diff --git a/tools/unwind/Makefile b/tools/unwind/Makefile
index b1e3b61b681f..48da59adf88f 100644
--- a/tools/unwind/Makefile
+++ b/tools/unwind/Makefile
@@ -102,7 +102,8 @@ endif
 VERIFY_OBJS := $(OUTPUT)dwarf_cfi_host.o \
 		 $(OUTPUT)verify_unwind.o \
 		 $(OUTPUT)verify_insn_arch.o \
-		 $(OUTPUT)verify_insn.o
+		 $(OUTPUT)verify_insn.o \
+		 $(OUTPUT)verify_orc.o
 
 ifeq ($(HAS_LIBLLVM),1)
 all: $(OUTPUT)verify_unwind
diff --git a/tools/unwind/verify_orc.cpp b/tools/unwind/verify_orc.cpp
new file mode 100644
index 000000000000..47aba1fc9bd7
--- /dev/null
+++ b/tools/unwind/verify_orc.cpp
@@ -0,0 +1,365 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * x86-64 .orc_unwind / .orc_unwind_ip support:
+ *  - Standalone OrcTable UnwindTableView for Oracle 2 CFG instruction
+ *    verification on stock CONFIG_UNWINDER_ORC=y vmlinux binaries (no
+ *    .eh_frame required).
+ *  - Oracle 3 direct ORC vs. kernel/unwind/dwarf_cfi.c cross-check when both
+ *    tables are present in the same binary.
+ */
+
+#pragma GCC diagnostic push
+#pragma GCC diagnostic ignored "-Wunused-parameter"
+#include "llvm/MC/MCInst.h"
+#include "llvm/Support/Endian.h"
+#include "llvm/Support/raw_ostream.h"
+#pragma GCC diagnostic pop
+
+#include "verify_unwind.hpp"
+
+#include <algorithm>
+#include <cinttypes>
+#include <cstdio>
+#include <cstring>
+
+extern "C" {
+#include "../arch/x86/include/asm/orc_types.h"
+}
+
+using namespace llvm;
+
+namespace {
+
+struct OrcDecoded {
+	int16_t sp_offset;
+	int16_t bp_offset;
+	unsigned sp_reg;
+	unsigned bp_reg;
+	unsigned type;
+	bool signal;
+};
+
+static int orcRegToDwarf(unsigned sp_reg)
+{
+	switch (sp_reg) {
+	case ORC_REG_AX:
+		return 0;
+	case ORC_REG_DX:
+		return 1;
+	case ORC_REG_DI:
+		return 5;
+	case ORC_REG_R10:
+		return 10;
+	case ORC_REG_R13:
+		return 13;
+	default:
+		return -1;
+	}
+}
+
+static bool orcToMinimalRow(const OrcDecoded &o, dwarf_cfi_row &row)
+{
+	if (o.type != ORC_TYPE_CALL || o.sp_reg == ORC_REG_UNDEFINED)
+		return false;
+
+	memset(&row, 0, sizeof(row));
+	row.signal = o.signal;
+	row.sp_rule = DWARF_CFI_RULE_SAME;
+	row.ra_rule = DWARF_CFI_RULE_OFFSET;
+	row.ra_off = -8;
+
+	switch (o.sp_reg) {
+	case ORC_REG_SP:
+		row.cfa_rule = DWARF_CFI_CFA_SP;
+		row.cfa_off = o.sp_offset;
+		break;
+	case ORC_REG_BP:
+		row.cfa_rule = DWARF_CFI_CFA_FP;
+		row.cfa_off = o.sp_offset;
+		break;
+	case ORC_REG_BP_INDIRECT:
+		row.cfa_rule = DWARF_CFI_CFA_FP_INDIRECT;
+		row.cfa_off = o.sp_offset;
+		break;
+	case ORC_REG_SP_INDIRECT:
+		row.cfa_rule = DWARF_CFI_CFA_SP_INDIRECT;
+		row.cfa_off = o.sp_offset;
+		break;
+	default: {
+		int dreg = orcRegToDwarf(o.sp_reg);
+		if (dreg < 0)
+			return false;
+		row.cfa_rule = DWARF_CFI_CFA_REGISTER;
+		row.cfa_reg = (uint8_t)dreg;
+		row.cfa_off = o.sp_offset;
+		break;
+	}
+	}
+
+	switch (o.bp_reg) {
+	case ORC_REG_UNDEFINED:
+		row.fp_rule = DWARF_CFI_RULE_SAME;
+		break;
+	case ORC_REG_PREV_SP:
+		row.fp_rule = DWARF_CFI_RULE_OFFSET;
+		row.fp_off = o.bp_offset;
+		break;
+	case ORC_REG_BP:
+		row.fp_rule = DWARF_CFI_RULE_FP_OFFSET;
+		row.fp_off = o.bp_offset;
+		break;
+	default:
+		return false;
+	}
+
+	return true;
+}
+
+/**
+ * struct OrcTable - Indexed x86-64 ORC unwind table view
+ */
+struct OrcTable : UnwindTableView {
+	static constexpr size_t kOrcEntSz = 6;
+	const uint8_t *orc_raw = nullptr;
+	std::vector<std::pair<uint64_t, size_t>> sorted_orc;
+
+	OrcTable(StringRef orc_bytes, StringRef orc_ip_bytes,
+		 uint64_t orc_ip_vma)
+	{
+		name = "ORC";
+		sp_indirect_post_add = true;
+
+		size_t n_orc = orc_bytes.size() / kOrcEntSz;
+		size_t n_ip = orc_ip_bytes.size() / 4;
+		size_t n = std::min(n_orc, n_ip);
+		orc_raw = reinterpret_cast<const uint8_t *>(orc_bytes.data());
+		const uint8_t *ip_raw =
+			reinterpret_cast<const uint8_t *>(orc_ip_bytes.data());
+
+		sorted_orc.reserve(n);
+		for (size_t i = 0; i < n; i++) {
+			int32_t rel =
+				(int32_t)support::endian::read32le(ip_raw +
+								   i * 4);
+			uint64_t epc =
+				orc_ip_vma + i * 4 + (uint64_t)(int64_t)rel;
+			sorted_orc.push_back({epc, i});
+		}
+		auto orcTypeAt = [&](size_t idx) -> unsigned {
+			uint16_t flags = support::endian::read16le(
+				orc_raw + idx * kOrcEntSz + 4);
+			return (flags >> 8) & 0x7;
+		};
+		/*
+		 * Match kernel orc_sort_cmp(): place weak ORC_TYPE_UNDEFINED
+		 * section terminators before real entries at identical PCs so
+		 * rightmost binary search ignores the terminator.
+		 */
+		std::stable_sort(sorted_orc.begin(), sorted_orc.end(),
+				 [&](const auto &a, const auto &b) {
+					 if (a.first != b.first)
+						 return a.first < b.first;
+					 bool a_undef = orcTypeAt(a.second) ==
+							ORC_TYPE_UNDEFINED;
+					 bool b_undef = orcTypeAt(b.second) ==
+							ORC_TYPE_UNDEFINED;
+					 return a_undef && !b_undef;
+				 });
+	}
+
+	bool lookupRaw(uint64_t pc, OrcDecoded &out) const
+	{
+		auto it = std::upper_bound(
+			sorted_orc.begin(), sorted_orc.end(), pc,
+			[](uint64_t val, const std::pair<uint64_t, size_t> &e) {
+				return val < e.first;
+			});
+		if (it == sorted_orc.begin())
+			return false;
+		--it;
+		const uint8_t *ep = orc_raw + it->second * kOrcEntSz;
+		out.sp_offset = (int16_t)support::endian::read16le(ep + 0);
+		out.bp_offset = (int16_t)support::endian::read16le(ep + 2);
+		uint16_t flags = support::endian::read16le(ep + 4);
+		out.sp_reg = flags & 0xf;
+		out.bp_reg = (flags >> 4) & 0xf;
+		out.type = (flags >> 8) & 0x7;
+		out.signal = ((flags >> 11) & 0x1) != 0;
+		return true;
+	}
+
+	bool findFuncRange(uint64_t fn_addr, uint64_t fn_size,
+			   uint64_t &range_end_out, bool &is_signal_out,
+			   bool &is_mid_frame_out) const override
+	{
+		(void)is_mid_frame_out;
+		OrcDecoded o{};
+		if (!lookupRaw(fn_addr, o) || o.type == ORC_TYPE_UNDEFINED)
+			return false;
+		if (o.signal || o.type == ORC_TYPE_REGS ||
+		    o.type == ORC_TYPE_REGS_PARTIAL ||
+		    o.type == ORC_TYPE_END_OF_STACK) {
+			is_signal_out = true;
+			return false;
+		}
+		if (o.type != ORC_TYPE_CALL || o.sp_reg == ORC_REG_UNDEFINED)
+			return false;
+		if (fn_size == 0)
+			return false;
+		range_end_out = fn_addr + fn_size;
+		return true;
+	}
+
+	bool lookupRow(uint64_t pc, dwarf_cfi_row &out_row) const override
+	{
+		OrcDecoded o{};
+		if (!lookupRaw(pc, o))
+			return false;
+		return orcToMinimalRow(o, out_row);
+	}
+};
+
+} // namespace
+
+std::unique_ptr<UnwindTableView> createOrcTableView(StringRef orc_bytes,
+						    StringRef orc_ip_bytes,
+						    uint64_t orc_ip_vma)
+{
+	return std::make_unique<OrcTable>(orc_bytes, orc_ip_bytes, orc_ip_vma);
+}
+
+/**
+ * verifyOracle3Orc() - Cross-check x86-64 .orc_unwind against Minimal DWARF CFI
+ * @AS: Target architecture specification (x86_64).
+ * @eh_hdr_vma: Virtual address of .eh_frame_hdr.
+ * @eh_hdr_bytes: Raw contents of .eh_frame_hdr.
+ * @orc_bytes: Raw contents of .orc_unwind (6-byte &struct orc_entry records).
+ * @orc_ip_bytes: Raw contents of .orc_unwind_ip (PC-relative s32 offsets).
+ * @orc_ip_vma: Virtual address of .orc_unwind_ip.
+ * @exec_secs: Executable ELF sections.
+ * @func_syms: Deduplicated STT_FUNC symbol list.
+ * @Disasm: x86-64 LLVM MCDisassembler.
+ * @STI: Target subtarget info for instruction printing.
+ * @InstPrinter: Disassembly formatter for mismatch diagnostics.
+ * @opts: CLI verification options.
+ * @st: Aggregated verification counters and diagnostic samples.
+ *
+ * Evaluates every instruction inside STT_FUNC symbols whose active ORC record
+ * has type %ORC_TYPE_CALL and a defined SP base register, mapping `<asm/
+ * orc_types.h>` `ORC_REG_*` encodings directly to `DWARF_CFI_CFA_*` and
+ * `DWARF_CFI_RULE_*` fields.
+ */
+void verifyOracle3Orc(const ArchSpec &AS, uint64_t eh_hdr_vma,
+		      StringRef eh_hdr_bytes, StringRef orc_bytes,
+		      StringRef orc_ip_bytes, uint64_t orc_ip_vma,
+		      const std::vector<ExecSec> &exec_secs,
+		      const std::vector<FuncSym> &func_syms,
+		      const MCDisassembler &Disasm, const MCSubtargetInfo &STI,
+		      MCInstPrinter &InstPrinter, const VerifyOptions &opts,
+		      VerifyStats &st)
+{
+	st.has_orc_crosscheck = true;
+	OrcTable orc(orc_bytes, orc_ip_bytes, orc_ip_vma);
+
+	for (const FuncSym &fn : func_syms) {
+		if (!fn.size)
+			continue;
+		ArrayRef<uint8_t> code =
+			findExecBytes(exec_secs, fn.addr, fn.size);
+		if (code.empty())
+			continue;
+
+		uint64_t off = 0;
+		while (off < code.size()) {
+			uint64_t pc = fn.addr + off;
+			MCInst MI;
+			uint64_t InsnSize = 0;
+			auto DStat = Disasm.getInstruction(
+				MI, InsnSize, code.slice(off), pc, nulls());
+			if (DStat == MCDisassembler::Fail || InsnSize == 0) {
+				off++;
+				continue;
+			}
+			off += InsnSize;
+
+			OrcDecoded o{};
+			if (!orc.lookupRaw(pc, o) ||
+			    o.type != ORC_TYPE_CALL ||
+			    o.sp_reg == ORC_REG_UNDEFINED)
+				continue;
+
+			st.orc_call_insns++;
+			dwarf_cfi_row row{};
+			if (dwarf_cfi_unwind_user_eh_frame_hdr(
+				    (unsigned long)eh_hdr_vma,
+				    eh_hdr_bytes.size(), (unsigned long)pc,
+				    &AS.karch, &row) != 0) {
+				st.orc_no_fde++;
+				continue;
+			}
+
+			bool cfa_ok = false;
+			if (o.sp_reg == ORC_REG_SP) {
+				cfa_ok = (row.cfa_rule == DWARF_CFI_CFA_SP &&
+					  row.cfa_off == o.sp_offset);
+			} else if (o.sp_reg == ORC_REG_BP) {
+				cfa_ok = (row.cfa_rule == DWARF_CFI_CFA_FP &&
+					  row.cfa_off == o.sp_offset);
+			} else if (o.sp_reg == ORC_REG_BP_INDIRECT) {
+				cfa_ok = (row.cfa_rule ==
+						  DWARF_CFI_CFA_FP_INDIRECT &&
+					  row.cfa_off == o.sp_offset);
+			} else if (o.sp_reg == ORC_REG_SP_INDIRECT) {
+				cfa_ok = (o.sp_offset == 0 &&
+					  row.cfa_rule ==
+						  DWARF_CFI_CFA_SP_INDIRECT &&
+					  row.cfa_off == 0);
+			} else if (row.cfa_rule == DWARF_CFI_CFA_REGISTER) {
+				int exp_dreg = orcRegToDwarf(o.sp_reg);
+				cfa_ok = (exp_dreg >= 0 &&
+					  row.cfa_reg == exp_dreg &&
+					  row.cfa_off == o.sp_offset);
+			}
+
+			bool bp_ok = false;
+			if (o.bp_reg == ORC_REG_UNDEFINED) {
+				bp_ok = (row.fp_rule == DWARF_CFI_RULE_SAME);
+			} else if (o.bp_reg == ORC_REG_PREV_SP) {
+				bp_ok = (row.fp_rule == DWARF_CFI_RULE_OFFSET &&
+					 row.fp_off == o.bp_offset);
+			} else if (o.bp_reg == ORC_REG_BP) {
+				bp_ok = (row.fp_rule ==
+						 DWARF_CFI_RULE_FP_OFFSET &&
+					 row.fp_off == o.bp_offset);
+			}
+
+			if (cfa_ok && bp_ok) {
+				st.orc_matched++;
+			} else {
+				if (!cfa_ok)
+					st.orc_cfa_mismatch++;
+				if (!bp_ok)
+					st.orc_bp_mismatch++;
+				if (st.sample_orc_diffs.size() <
+				    opts.max_samples * 3) {
+					std::string dis_str;
+					raw_string_ostream rso(dis_str);
+					InstPrinter.printInst(&MI, pc, "", STI,
+							      rso);
+					char b[256];
+					snprintf(b, sizeof(b),
+						 "%s+0x%" PRIx64 " (0x%" PRIx64
+						 ")%s | ORC(sp=%u:%+d bp=%u:%+d)"
+						 " vs CFI(cfa=%u:%+d fp=%u:%+d)",
+						 fn.name.c_str(), pc - fn.addr,
+						 pc, rso.str().c_str(),
+						 o.sp_reg, o.sp_offset,
+						 o.bp_reg, o.bp_offset,
+						 row.cfa_rule, row.cfa_off,
+						 row.fp_rule, row.fp_off);
+					st.sample_orc_diffs.push_back(b);
+				}
+			}
+		}
+	}
+}
diff --git a/tools/unwind/verify_unwind.cpp b/tools/unwind/verify_unwind.cpp
index 15badb978514..6376182d4c1b 100644
--- a/tools/unwind/verify_unwind.cpp
+++ b/tools/unwind/verify_unwind.cpp
@@ -554,8 +554,8 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 		return 1;
 	}
 
-	StringRef eh_bytes, eh_hdr_bytes;
-	uint64_t eh_vma = 0, eh_hdr_vma = 0;
+	StringRef eh_bytes, eh_hdr_bytes, orc_bytes, orc_ip_bytes;
+	uint64_t eh_vma = 0, eh_hdr_vma = 0, orc_ip_vma = 0;
 	std::vector<ExecSec> exec_secs;
 
 	for (const SectionRef &Sec : Obj.sections()) {
@@ -579,64 +579,85 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 		} else if (Name == ".eh_frame_hdr") {
 			eh_hdr_bytes = Data;
 			eh_hdr_vma = Addr;
+		} else if (Name == ".orc_unwind") {
+			orc_bytes = Data;
+		} else if (Name == ".orc_unwind_ip") {
+			orc_ip_bytes = Data;
+			orc_ip_vma = Addr;
 		}
 		if (Sec.isText() && !Data.empty())
 			exec_secs.push_back({Name.str(), Addr, Data});
 	}
 
-	if (eh_bytes.empty() || eh_hdr_bytes.empty() ||
-	    eh_hdr_bytes.size() < 12) {
-		errs() << path << ": missing .eh_frame or .eh_frame_hdr\n";
+	bool has_eh = !eh_bytes.empty() && !eh_hdr_bytes.empty() &&
+		      eh_hdr_bytes.size() >= 12;
+	bool has_orc = AS.llvm_arch == Triple::x86_64 && !orc_bytes.empty() &&
+		       !orc_ip_bytes.empty();
+
+	if (opts.force_orc && !has_orc) {
+		errs() << path
+		       << ": --orc specified but missing x86-64 .orc_unwind or .orc_unwind_ip\n";
 		return 1;
 	}
-
-	host_vma_seg segs[2] = {
-		{(unsigned long)eh_hdr_vma, eh_hdr_bytes.size(),
-		 reinterpret_cast<const uint8_t *>(eh_hdr_bytes.data())},
-		{(unsigned long)eh_vma, eh_bytes.size(),
-		 reinterpret_cast<const uint8_t *>(eh_bytes.data())},
-	};
-	host_set_vma_segs(segs, 2);
-
-	bool eh_bounds_ok = eh_hdr_vma <= UINT64_MAX - eh_hdr_bytes.size() &&
-			    eh_vma <= UINT64_MAX - eh_bytes.size();
-	uint64_t min_eh_vma = std::min(eh_hdr_vma, eh_vma);
-	uint64_t max_eh_end = eh_bounds_ok
-				  ? std::max(eh_hdr_vma + eh_hdr_bytes.size(),
-					     eh_vma + eh_bytes.size())
-				  : 0;
-	std::vector<uint8_t> kmem_arena;
-	bool can_test_kmem =
-		eh_bounds_ok && (max_eh_end >= min_eh_vma) &&
-		(max_eh_end - min_eh_vma) <= (64ULL * 1024 * 1024) &&
-		isRelativeEhEncoding((uint8_t)eh_hdr_bytes[1]) &&
-		isRelativeEhEncoding((uint8_t)eh_hdr_bytes[3]);
-	const uint8_t *kmem_hdr = nullptr;
-	const uint8_t *kmem_eh_start = nullptr;
-	const uint8_t *kmem_eh_end = nullptr;
-	if (can_test_kmem) {
-		kmem_arena.assign(max_eh_end - min_eh_vma, 0);
-		memcpy(kmem_arena.data() + (eh_hdr_vma - min_eh_vma),
-		       eh_hdr_bytes.data(), eh_hdr_bytes.size());
-		memcpy(kmem_arena.data() + (eh_vma - min_eh_vma),
-		       eh_bytes.data(), eh_bytes.size());
-		kmem_hdr = kmem_arena.data() + (eh_hdr_vma - min_eh_vma);
-		kmem_eh_start = kmem_arena.data() + (eh_vma - min_eh_vma);
-		kmem_eh_end = kmem_eh_start + eh_bytes.size();
-		uintptr_t h_addr = reinterpret_cast<uintptr_t>(kmem_hdr);
-		if (h_addr < 0x80000000ULL ||
-		    h_addr > UINTPTR_MAX - 0x80000000ULL)
-			can_test_kmem = false;
+	if (!has_eh && !has_orc) {
+		errs() << path
+		       << ": missing both .eh_frame/.eh_frame_hdr and .orc_unwind/.orc_unwind_ip\n";
+		return 1;
 	}
 
 	VerifyStats st;
 	std::vector<FDERange> fde_ranges;
-	if (verifyOracle1Dwarf(Obj, AS, eh_hdr_vma, eh_hdr_bytes, min_eh_vma,
-			       can_test_kmem, kmem_arena, kmem_hdr,
-			       kmem_eh_start, kmem_eh_end, opts, st,
-			       fde_ranges) != 0) {
-		errs() << path << ": LLVM getEHFrame() failed\n";
-		return 1;
+	host_vma_seg segs[2] = {};
+	std::vector<uint8_t> kmem_arena;
+
+	if (has_eh) {
+		segs[0] = {(unsigned long)eh_hdr_vma, eh_hdr_bytes.size(),
+			   reinterpret_cast<const uint8_t *>(eh_hdr_bytes.data())};
+		segs[1] = {(unsigned long)eh_vma, eh_bytes.size(),
+			   reinterpret_cast<const uint8_t *>(eh_bytes.data())};
+		host_set_vma_segs(segs, 2);
+
+		bool eh_bounds_ok =
+			eh_hdr_vma <= UINT64_MAX - eh_hdr_bytes.size() &&
+			eh_vma <= UINT64_MAX - eh_bytes.size();
+		uint64_t min_eh_vma = std::min(eh_hdr_vma, eh_vma);
+		uint64_t max_eh_end =
+			eh_bounds_ok
+				? std::max(eh_hdr_vma + eh_hdr_bytes.size(),
+					   eh_vma + eh_bytes.size())
+				: 0;
+		bool can_test_kmem =
+			eh_bounds_ok && (max_eh_end >= min_eh_vma) &&
+			(max_eh_end - min_eh_vma) <= (64ULL * 1024 * 1024) &&
+			isRelativeEhEncoding((uint8_t)eh_hdr_bytes[1]) &&
+			isRelativeEhEncoding((uint8_t)eh_hdr_bytes[3]);
+		const uint8_t *kmem_hdr = nullptr;
+		const uint8_t *kmem_eh_start = nullptr;
+		const uint8_t *kmem_eh_end = nullptr;
+		if (can_test_kmem) {
+			kmem_arena.assign(max_eh_end - min_eh_vma, 0);
+			memcpy(kmem_arena.data() + (eh_hdr_vma - min_eh_vma),
+			       eh_hdr_bytes.data(), eh_hdr_bytes.size());
+			memcpy(kmem_arena.data() + (eh_vma - min_eh_vma),
+			       eh_bytes.data(), eh_bytes.size());
+			kmem_hdr = kmem_arena.data() + (eh_hdr_vma - min_eh_vma);
+			kmem_eh_start =
+				kmem_arena.data() + (eh_vma - min_eh_vma);
+			kmem_eh_end = kmem_eh_start + eh_bytes.size();
+			uintptr_t h_addr =
+				reinterpret_cast<uintptr_t>(kmem_hdr);
+			if (h_addr < 0x80000000ULL ||
+			    h_addr > UINTPTR_MAX - 0x80000000ULL)
+				can_test_kmem = false;
+		}
+
+		if (verifyOracle1Dwarf(Obj, AS, eh_hdr_vma, eh_hdr_bytes,
+				       min_eh_vma, can_test_kmem, kmem_arena,
+				       kmem_hdr, kmem_eh_start, kmem_eh_end,
+				       opts, st, fde_ranges) != 0) {
+			errs() << path << ": LLVM getEHFrame() failed\n";
+			return 1;
+		}
 	}
 
 	std::string TargetErr;
@@ -664,6 +685,9 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 	Ctx.setObjectFileInfo(MOFI.get());
 	std::unique_ptr<MCDisassembler> Disasm(
 		TheTarget->createMCDisassembler(*STI, Ctx));
+	std::unique_ptr<MCInstPrinter> InstPrinter(
+		TheTarget->createMCInstPrinter(Triple(AS.triple_str), 0, *MAI,
+					       *MCII, *MCRI));
 
 	std::vector<FuncSym> func_syms;
 	std::unordered_set<uint64_t> noreturn_addrs;
@@ -714,10 +738,25 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 				    }),
 			func_syms.end());
 
-	EhFrameTableView eh_view(AS, eh_hdr_vma, eh_hdr_bytes, fde_ranges);
-	verifyOracle2Instructions(AS, eh_view, exec_secs, func_syms,
-				  noreturn_addrs, *Disasm, *MCII, *MCRI,
-				  MIA.get(), opts, st);
+	if (opts.force_orc || !has_eh) {
+		auto orc_view =
+			createOrcTableView(orc_bytes, orc_ip_bytes, orc_ip_vma);
+		verifyOracle2Instructions(AS, *orc_view, exec_secs, func_syms,
+					  noreturn_addrs, *Disasm, *MCII, *MCRI,
+					  MIA.get(), opts, st);
+	} else {
+		EhFrameTableView eh_view(AS, eh_hdr_vma, eh_hdr_bytes,
+					 fde_ranges);
+		verifyOracle2Instructions(AS, eh_view, exec_secs, func_syms,
+					  noreturn_addrs, *Disasm, *MCII, *MCRI,
+					  MIA.get(), opts, st);
+	}
+
+	if (has_eh && has_orc) {
+		verifyOracle3Orc(AS, eh_hdr_vma, eh_hdr_bytes, orc_bytes,
+				 orc_ip_bytes, orc_ip_vma, exec_secs, func_syms,
+				 *Disasm, *STI, *InstPrinter, opts, st);
+	}
 
 	bool oracle1_fail = (st.llvm_vs_kernel_mismatches > 0 ||
 			     st.kmem_vs_user_mismatches > 0);
@@ -725,13 +764,22 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 			   (st.funcs_clean < st.funcs_verified ||
 			    st.insns_cfa_mismatch > 0 ||
 			    st.insns_ra_mismatch > 0 ||
-			    st.insns_fp_mismatch > 0);
+			    st.insns_fp_mismatch > 0 ||
+			    st.orc_cfa_mismatch > 0 ||
+			    st.orc_bp_mismatch > 0);
 
 	if (opts.quiet && !oracle1_fail && !strict_fail) {
-		printf("%s: OK (FDEs: %" PRIu64 "/%" PRIu64
-		       ", %s funcs clean: %" PRIu64 "/%" PRIu64 ")\n",
-		       path, st.fdes_minimal_supported, st.fdes_total,
-		       st.insn_table_name, st.funcs_clean, st.funcs_verified);
+		if (st.has_eh) {
+			printf("%s: OK (FDEs: %" PRIu64 "/%" PRIu64
+			       ", %s funcs clean: %" PRIu64 "/%" PRIu64 ")\n",
+			       path, st.fdes_minimal_supported, st.fdes_total,
+			       st.insn_table_name, st.funcs_clean,
+			       st.funcs_verified);
+		} else {
+			printf("%s: OK (%s funcs clean: %" PRIu64 "/%" PRIu64 ")\n",
+			       path, st.insn_table_name, st.funcs_clean,
+			       st.funcs_verified);
+		}
 		fflush(stdout);
 		return 0;
 	}
@@ -781,6 +829,23 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 	for (const auto &s : st.sample_issues)
 		printf("      sample: %s\n", s.c_str());
 
+	if (st.has_orc_crosscheck) {
+		uint64_t denom = st.orc_call_insns - st.orc_no_fde;
+		printf("  [Oracle 3: Direct x86-64 ORC (.orc_unwind) vs Kernel Minimal DWARF]\n");
+		printf("    ORC_TYPE_CALL insns (with FDE) : %" PRIu64
+		       " (no-FDE asm: %" PRIu64 ")\n",
+		       denom, st.orc_no_fde);
+		printf("    Exact ORC == CFI matches       : %" PRIu64
+		       " / %" PRIu64 " (%.4f%%)\n",
+		       st.orc_matched, denom,
+		       denom ? 100.0 * st.orc_matched / denom : 0.0);
+		printf("    ORC diffs (CFA / BP)           : %" PRIu64
+		       " / %" PRIu64 "\n",
+		       st.orc_cfa_mismatch, st.orc_bp_mismatch);
+		for (const auto &s : st.sample_orc_diffs)
+			printf("      orc_diff: %s\n", s.c_str());
+	}
+
 	printf("\n");
 	fflush(stdout);
 	return (oracle1_fail || strict_fail) ? 1 : 0;
@@ -791,6 +856,8 @@ static void printUsage(const char *prog)
 	printf("Usage: %s [options] <elf_file> [elf_file...]\n"
 	       "\n"
 	       "Options:\n"
+	       "  --orc              Verify x86-64 .orc_unwind with Oracle 2 even when\n"
+	       "                     .eh_frame is also present (automatic when absent)\n"
 	       "  --strict           Fail (exit 1) on any instruction or ORC diff\n"
 	       "                     (Oracle 1 DWARF interpreter mismatches always fail)\n"
 	       "  --max-samples <N>  Maximum sample diagnostics per category (default: 6)\n"
@@ -814,6 +881,8 @@ int main(int argc, char **argv)
 		if (arg == "-h" || arg == "--help") {
 			printUsage(argv[0]);
 			return 0;
+		} else if (arg == "--orc") {
+			opts.force_orc = true;
 		} else if (arg == "--strict") {
 			opts.strict = true;
 		} else if (arg == "-q" || arg == "--quiet") {
diff --git a/tools/unwind/verify_unwind.hpp b/tools/unwind/verify_unwind.hpp
index 96b4a134de76..192d5487a28f 100644
--- a/tools/unwind/verify_unwind.hpp
+++ b/tools/unwind/verify_unwind.hpp
@@ -18,6 +18,7 @@
 #include <cstddef>
 #include <cstdint>
 #include <map>
+#include <memory>
 #include <string>
 #include <unordered_set>
 #include <vector>
@@ -29,11 +30,14 @@
  * @strict: Return exit status 1 if Oracle 2 or Oracle 3 finds any instruction
  *          or ORC discrepancy (Oracle 1 mismatches always return exit status 1).
  * @quiet: Emit a single-line summary per verified file when no failure occurs.
+ * @force_orc: Verify x86-64 .orc_unwind directly with Oracle 2 even when
+ *             .eh_frame is also present.
  * @max_samples: Maximum number of diagnostic mismatch samples printed per kind.
  */
 struct VerifyOptions {
 	bool strict = false;
 	bool quiet = false;
+	bool force_orc = false;
 	size_t max_samples = 6;
 };
 
@@ -85,6 +89,15 @@ struct VerifyStats {
 	uint64_t insns_ra_mismatch = 0;
 	uint64_t insns_fp_mismatch = 0;
 
+	// Oracle 3: ORC vs Kernel Minimal DWARF
+	bool has_orc_crosscheck = false;
+	uint64_t orc_call_insns = 0;
+	uint64_t orc_matched = 0;
+	uint64_t orc_no_fde = 0;
+	uint64_t orc_cfa_mismatch = 0;
+	uint64_t orc_bp_mismatch = 0;
+	std::vector<std::string> sample_orc_diffs;
+
 	std::map<std::string, uint64_t> mismatch_reasons;
 	std::vector<std::string> sample_issues;
 };
@@ -146,4 +159,18 @@ void verifyOracle2Instructions(
 	const llvm::MCRegisterInfo &MCRI, const llvm::MCInstrAnalysis *MIA,
 	const VerifyOptions &opts, VerifyStats &st);
 
+std::unique_ptr<UnwindTableView> createOrcTableView(
+	llvm::StringRef orc_bytes, llvm::StringRef orc_ip_bytes,
+	uint64_t orc_ip_vma);
+
+void verifyOracle3Orc(const ArchSpec &AS, uint64_t eh_hdr_vma,
+		      llvm::StringRef eh_hdr_bytes, llvm::StringRef orc_bytes,
+		      llvm::StringRef orc_ip_bytes, uint64_t orc_ip_vma,
+		      const std::vector<ExecSec> &exec_secs,
+		      const std::vector<FuncSym> &func_syms,
+		      const llvm::MCDisassembler &Disasm,
+		      const llvm::MCSubtargetInfo &STI,
+		      llvm::MCInstPrinter &InstPrinter,
+		      const VerifyOptions &opts, VerifyStats &st);
+
 #endif /* _TOOLS_UNWIND_VERIFY_UNWIND_H */
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
