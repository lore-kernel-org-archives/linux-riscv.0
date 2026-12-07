Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0951606A32D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 21:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zpoz86I6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cBH12m6M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=T71dQTvE6xW9e7jD49g/bmLDRmrZml7d+6ZFbXmJrPM=; b=Zpoz86I6UoIYZs7FB+L1FplSvJ
	uq4S33e7UtE/B9rBvhR4Pcjbenrt4gxkFRj/u5MRt3N5vrzuFTo1urdyzn7/tWUV8OtSNjr21h4G7
	2SjoJEP23byqX7bmPPJpEDOHp6bq368XMfr+V0tSRINJ6KwZyEs0+wRlzuVxyvIXw8Am4j/76Z1Fn
	4+wbcghkl9zHbKS2c4IfgV21nbQ6gi5TngZf9TgFCn5OYhPFuQdaLDpCxAnju6fg9BU75Sqk/ZQwr
	m7IvNARuGqcglqx56CMY1VH06xLKYZwopM8S5eZk8WfPcY33XGsdEbsRvaGxaAsiIcT7QOd0AUeoQ
	WhQ6EcZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagGf-00000007Rqn-3dcI;
	Mon, 07 Dec 2026 21:29:05 +0000
Received: from mail-pg1-x548.google.com ([2607:f8b0:4864:20::548])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagGP-00000007Rbl-1385
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 21:29:04 +0000
Received: by mail-pg1-x548.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso2623929a12.1
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 13:28:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678927; x=1797283727; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TO0mc9/JpZtLG0nzqYPF+0ns7L0We5E25izyiBPR3RE=;
        b=cBH12m6MBfJsrGkAs7lemAYvtOrMXE1grZofxQFZ/7NLux7aynKLA9QNtRFSn42efd
         18LAl8mi6DNhShVFTRlifSoiWnG03gR4K4eO/FpInRPR82GYJcclq65f9QH80/U6cTux
         6n3EaZrZaJMdPP2tQ79GTeWa0NmmhM1U3QzYLT+9AjAeK5lZItKuu0YRoCwjBK+1J3xP
         w4M5b/Avv2O5RdFt1MOMVAmqB1eqR+KoQqcZq5MqlHhv4evjlChoLqSK/OmGloeymHkz
         PJZ5fI5m0fYMyU4bWMZeU5Bw+SxtsEUN3VpA1J8yxFCnfwPf0s4D5YxW6RlImInvnP2p
         4Y2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678927; x=1797283727;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TO0mc9/JpZtLG0nzqYPF+0ns7L0We5E25izyiBPR3RE=;
        b=j0Tw9+Z0D5eSd0vZKMcr272Fk/f8YsdHZJMulB2HxbYeF9fNPFaXTPn++849WfeDqP
         nM3GJr5MO2LtZKU8hLwQHVuuhOioF59Mny85uXNBs+u53U659d7I6MlOYjHcc4+F+eT7
         8D8nli6KJSd7XmKT+Na4925Yo3QnFlxyhAxPd7pqzRIK3JtDXOAWAGiKr0uFgp229sOu
         Z8QowRO4VsNCrK/J9BSGH1C3cU4tC3Ek01IXIQbS97MOtg7wlVyPLIWH6wcikmK5amTx
         u5PFJgHU2jwNgcXez0R4krTh26zU2Xl8wbJEGEDM3X6DcN/n5TyO9AX/oC3UmP/7YPHZ
         90Sg==
X-Forwarded-Encrypted: i=1; AL+hErGsaXRrOHB/ydxrFot7XTNitiJJwQtjsMlQ+OFqXhQMVBk4xTu+GHi3++JV269UFXxUxqr52uT2IGUSTg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/6/yQxxiAm0mqigujr65n1ypRW0gMAtiiLIm5jh9yjJ7bcjlGJ
	YMthi1YSgkxaxvhFzjmptirWpM1EHkHqMwNV/f5j95CFv+V55/002UcAPDGwOP8ox/tBBl48PYf
	UNf+9/IhbxQ==
X-Received: from pgea7.prod.google.com ([2002:a05:6a02:5387:b0:ce1:63f7:a1c3])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:ad90:b0:3e1:180b:402b
 with SMTP id adf61e73a8af0-41561f31885mr12566430637.39.1796678927158; Mon, 07
 Dec 2026 13:28:47 -0800 (PST)
Date: Mon,  7 Dec 2026 13:28:14 -0800
In-Reply-To: <20261207212817.1541814-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207212817.1541814-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212817.1541814-8-irogers@google.com>
Subject: [RFC PATCH 7/9] tools/unwind: Add CFG instruction abstract execution
 oracle to verify_unwind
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
X-CRM114-CacheID: sfid-20261207_132849_414159_909C129E 
X-CRM114-Status: GOOD (  18.59  )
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

Add UnwindTableView and verifyOracle2Instructions() in
tools/unwind/verify_insn.cpp (reusing tools/objtool/noreturns.h for
kernel noreturn callees) and wire EhFrameTableView into
verify_unwind.cpp, propagating symbolic register and stack state over
per-function basic-block CFGs across x86_64, arm64, and riscv64 and
verifying at every reachable instruction that the unwind table recovers
the caller's exact CFA, RA (including AArch64 PAC sign state), and FP.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/unwind/Makefile          |   7 +-
 tools/unwind/verify_insn.cpp   | 394 +++++++++++++++++++++++++++++++++
 tools/unwind/verify_unwind.cpp | 211 ++++++++++++++++--
 tools/unwind/verify_unwind.hpp |  44 ++++
 4 files changed, 634 insertions(+), 22 deletions(-)
 create mode 100644 tools/unwind/verify_insn.cpp

diff --git a/tools/unwind/Makefile b/tools/unwind/Makefile
index 7b40174bfdea..b1e3b61b681f 100644
--- a/tools/unwind/Makefile
+++ b/tools/unwind/Makefile
@@ -89,7 +89,7 @@ SHIM_CFLAGS := -O2 -g -Wall -Wextra -Wno-unused-parameter -Wno-maybe-uninitializ
 	$(TOOLS_INCLUDES)
 
 VERIFY_CXXFLAGS := -O2 -g -Wall -Wextra -std=gnu++20 $(LLVM_CXXFLAGS) \
-	-I$(CURDIR) $(TOOLS_INCLUDES) $(CXXFLAGS)
+	-I$(CURDIR) -I$(srctree)/tools/objtool $(TOOLS_INCLUDES) $(CXXFLAGS)
 VERIFY_LDFLAGS  := $(LLVM_LDFLAGS) $(LDFLAGS)
 
 KERNEL_CFI_DEPS := $(srctree)/kernel/unwind/dwarf_cfi.c \
@@ -101,7 +101,8 @@ endif
 
 VERIFY_OBJS := $(OUTPUT)dwarf_cfi_host.o \
 		 $(OUTPUT)verify_unwind.o \
-		 $(OUTPUT)verify_insn_arch.o
+		 $(OUTPUT)verify_insn_arch.o \
+		 $(OUTPUT)verify_insn.o
 
 ifeq ($(HAS_LIBLLVM),1)
 all: $(OUTPUT)verify_unwind
@@ -117,7 +118,7 @@ endif
 $(OUTPUT)dwarf_cfi_host.o: dwarf_cfi_host.c dwarf_cfi_host.h $(KERNEL_CFI_DEPS)
 	$(QUIET_CC)$(HOSTCC) $(SHIM_CFLAGS) -c $< -o $@
 
-$(OUTPUT)%.o: %.cpp $(wildcard *.hpp) dwarf_cfi_host.h $(KERNEL_CFI_DEPS)
+$(OUTPUT)%.o: %.cpp $(wildcard *.hpp) dwarf_cfi_host.h $(KERNEL_CFI_DEPS) $(srctree)/tools/objtool/noreturns.h
 	$(QUIET_CXX)$(HOSTCXX) $(VERIFY_CXXFLAGS) -c $< -o $@
 
 $(OUTPUT)verify_unwind: $(VERIFY_OBJS)
diff --git a/tools/unwind/verify_insn.cpp b/tools/unwind/verify_insn.cpp
new file mode 100644
index 000000000000..86107367dfd7
--- /dev/null
+++ b/tools/unwind/verify_insn.cpp
@@ -0,0 +1,394 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Oracle 2: Multi-architecture basic-block CFG abstract execution & soundness
+ * verification against any UnwindTableView (Minimal DWARF CFI or x86-64 ORC).
+ */
+
+#include "verify_insn.hpp"
+
+#include <algorithm>
+#include <cinttypes>
+#include <cstdio>
+#include <queue>
+#include <unordered_map>
+
+using namespace llvm;
+
+/**
+ * isKnownNoreturnName() - Check if a symbol name is a non-returning callee
+ * @Name: ELF symbol name of a direct call target.
+ *
+ * Return: true if calls to @Name never return to the fallthrough instruction.
+ */
+bool isKnownNoreturnName(StringRef Name)
+{
+	static const char *const Exact[] = {
+#define NORETURN(fn) #fn,
+#include "noreturns.h"
+#undef NORETURN
+		"__stack_chk_fail_local",
+		"__bug",
+		"abort",
+		"_exit",
+		"_Exit",
+		"exit",
+		"__assert_fail",
+		"__assert_perror_fail",
+		"__cxa_throw",
+		"__cxa_rethrow",
+		"__cxa_bad_cast",
+		"__cxa_bad_typeid",
+		"_Unwind_Resume",
+		"_ZSt9terminatev",
+		"__libc_fatal",
+		"__chk_fail",
+		"pthread_exit",
+		"__longjmp_chk",
+		"longjmp",
+		"_longjmp",
+		"siglongjmp",
+		"verr",
+		"verrx",
+		"err",
+		"errx",
+	};
+	for (const char *s : Exact) {
+		if (Name == s)
+			return true;
+	}
+	if (Name.starts_with("__throw_"))
+		return true;
+	if (Name.starts_with("_ZSt")) {
+		StringRef rest = Name.drop_front(4);
+		size_t digits = 0;
+
+		while (digits < rest.size() && rest[digits] >= '0' &&
+		       rest[digits] <= '9')
+			digits++;
+		if (digits > 0 && rest.drop_front(digits).starts_with("__throw"))
+			return true;
+	}
+	if (Name.starts_with("_ZN4core9panicking") ||
+	    Name.starts_with("rust_begin_unwind"))
+		return true;
+	return false;
+}
+
+/**
+ * evalRowAgainstAbs() - Check unwind row against abstract machine state
+ * @st: Symbolic register/stack state reaching the current instruction PC.
+ * @row: Unwind row returned by @table at the same PC.
+ * @AS: Target architecture parameters.
+ * @table: Unwind table provider (supplies format name and SP-indirect mode).
+ * @err_kind: Populated with a short category tag on mismatch.
+ * @err_detail: Populated with diagnostic state details on mismatch.
+ *
+ * Return: true if CFA, RA (including AArch64 PAC sign state), and FP all
+ * recover the exact caller entry state; false on any discrepancy.
+ */
+static bool evalRowAgainstAbs(const AbsState &st, const dwarf_cfi_row &row,
+			      const ArchSpec &AS, const UnwindTableView &table,
+			      std::string &err_kind, std::string &err_detail)
+{
+	SymVal cfa{VK_UNKNOWN, 0};
+	if (row.cfa_rule == DWARF_CFI_CFA_SP) {
+		cfa = addSymImm(st.regs[AS.karch.sp_reg], row.cfa_off);
+	} else if (row.cfa_rule == DWARF_CFI_CFA_FP) {
+		cfa = addSymImm(st.regs[AS.karch.fp_reg], row.cfa_off);
+	} else if (row.cfa_rule == DWARF_CFI_CFA_REGISTER && row.cfa_reg < 32) {
+		cfa = addSymImm(st.regs[row.cfa_reg], row.cfa_off);
+	} else if (row.cfa_rule == DWARF_CFI_CFA_FP_INDIRECT) {
+		cfa = st.load(addSymImm(st.regs[AS.karch.fp_reg], row.cfa_off));
+	} else if (row.cfa_rule == DWARF_CFI_CFA_SP_INDIRECT) {
+		if (table.sp_indirect_post_add)
+			cfa = addSymImm(st.load(st.regs[AS.karch.sp_reg]),
+					row.cfa_off);
+		else
+			cfa = st.load(addSymImm(st.regs[AS.karch.sp_reg],
+						row.cfa_off));
+	}
+
+	SymVal expected_cfa{VK_ENTRY_SP, AS.entry_cfa_off};
+	if (cfa != expected_cfa) {
+		err_kind = (cfa.kind == VK_UNKNOWN) ? "cfa_clobbered_or_opaque"
+						    : "cfa_offset_mismatch";
+		char buf[192];
+		snprintf(buf, sizeof(buf),
+			 "%s cfa_rule=%u off=%d evaluated to kind=%u off=%" PRId64
+			 ", expected ENTRY_SP+%d",
+			 table.name, row.cfa_rule, row.cfa_off, cfa.kind,
+			 cfa.off, AS.entry_cfa_off);
+		err_detail = buf;
+		return false;
+	}
+
+	if (row.ra_rule != DWARF_CFI_RULE_UNDEFINED) {
+		SymVal ra{VK_UNKNOWN, 0};
+		if (row.ra_rule == DWARF_CFI_RULE_SAME) {
+			if (AS.karch.ra_reg < 32)
+				ra = st.regs[AS.karch.ra_reg];
+		} else if (row.ra_rule == DWARF_CFI_RULE_OFFSET) {
+			ra = st.load(addSymImm(cfa, row.ra_off));
+		} else if (row.ra_rule == DWARF_CFI_RULE_SP_OFFSET) {
+			ra = st.load(addSymImm(st.regs[AS.karch.sp_reg],
+					       row.ra_off));
+		} else if (row.ra_rule == DWARF_CFI_RULE_REGISTER) {
+			if (row.ra_reg < 32)
+				ra = st.regs[row.ra_reg];
+		}
+		int64_t exp_signed =
+			(AS.llvm_arch == Triple::aarch64 && row.ra_signed) ? 1 : 0;
+		if (ra.kind != VK_CALLER_RA ||
+		    (AS.llvm_arch == Triple::aarch64 && ra.off != exp_signed)) {
+			err_kind = "ra_recovery_mismatch";
+			char buf[192];
+			snprintf(buf, sizeof(buf),
+				 "%s ra_rule=%u reg=%u off=%d signed=%d evaluated to kind=%u off=%" PRId64,
+				 table.name, row.ra_rule, row.ra_reg,
+				 row.ra_off, (int)row.ra_signed, ra.kind,
+				 ra.off);
+			err_detail = buf;
+			return false;
+		}
+	}
+
+	if (row.fp_rule != DWARF_CFI_RULE_UNDEFINED) {
+		SymVal fp{VK_UNKNOWN, 0};
+		if (row.fp_rule == DWARF_CFI_RULE_SAME)
+			fp = st.regs[AS.karch.fp_reg];
+		else if (row.fp_rule == DWARF_CFI_RULE_OFFSET)
+			fp = st.load(addSymImm(cfa, row.fp_off));
+		else if (row.fp_rule == DWARF_CFI_RULE_FP_OFFSET)
+			fp = st.load(addSymImm(st.regs[AS.karch.fp_reg],
+					       row.fp_off));
+		else if (row.fp_rule == DWARF_CFI_RULE_SP_OFFSET)
+			fp = st.load(addSymImm(st.regs[AS.karch.sp_reg],
+					       row.fp_off));
+		else if (row.fp_rule == DWARF_CFI_RULE_REGISTER &&
+			 row.fp_reg < 32)
+			fp = st.regs[row.fp_reg];
+		if (fp.kind != VK_CALLER_FP) {
+			err_kind = "fp_recovery_mismatch";
+			char buf[192];
+			snprintf(buf, sizeof(buf),
+				 "%s fp_rule=%u reg=%u off=%d evaluated to kind=%u off=%" PRId64,
+				 table.name, row.fp_rule, row.fp_reg,
+				 row.fp_off, fp.kind, fp.off);
+			err_detail = buf;
+			return false;
+		}
+	}
+
+	return true;
+}
+
+/**
+ * verifyOracle2Instructions() - Verify unwind rows via CFG symbolic execution
+ */
+void verifyOracle2Instructions(
+	const ArchSpec &AS, const UnwindTableView &table,
+	const std::vector<ExecSec> &exec_secs,
+	const std::vector<FuncSym> &func_syms,
+	const std::unordered_set<uint64_t> &noreturn_addrs,
+	const MCDisassembler &Disasm, const MCInstrInfo &MCII,
+	const MCRegisterInfo &MCRI, const MCInstrAnalysis *MIA,
+	const VerifyOptions &opts, VerifyStats &st)
+{
+	st.has_insn_oracle = true;
+	st.insn_table_name = table.name;
+
+	for (const FuncSym &fn : func_syms) {
+		st.funcs_total++;
+		uint64_t range_end = 0;
+		bool is_signal = false;
+		bool is_mid_frame = false;
+		if (!table.findFuncRange(fn.addr, fn.size, range_end,
+					 is_signal, is_mid_frame)) {
+			if (is_signal)
+				continue;
+			if (is_mid_frame)
+				st.funcs_mid_frame_split++;
+			else
+				st.funcs_no_unwind++;
+			continue;
+		}
+
+		dwarf_cfi_row entry_row{};
+		if (!table.lookupRow(fn.addr, entry_row)) {
+			st.funcs_no_unwind++;
+			continue;
+		}
+		if (entry_row.cfa_rule != DWARF_CFI_CFA_SP ||
+		    entry_row.cfa_off != AS.entry_cfa_off ||
+		    entry_row.fp_rule != DWARF_CFI_RULE_SAME ||
+		    (AS.ra_on_entry_stack
+			 ? (entry_row.ra_rule != DWARF_CFI_RULE_OFFSET ||
+			    entry_row.ra_off != -8)
+			 : (entry_row.ra_rule != DWARF_CFI_RULE_SAME))) {
+			st.funcs_mid_frame_split++;
+			continue;
+		}
+
+		if (range_end <= fn.addr)
+			continue;
+		ArrayRef<uint8_t> code =
+			findExecBytes(exec_secs, fn.addr, range_end - fn.addr);
+		if (code.empty())
+			continue;
+
+		st.funcs_verified++;
+
+		AbsState init_st;
+		init_st.regs[AS.karch.sp_reg] = {VK_ENTRY_SP, 0};
+		init_st.regs[AS.karch.fp_reg] = {VK_CALLER_FP, 0};
+		if (AS.ra_on_entry_stack)
+			init_st.store({VK_ENTRY_SP, 0}, {VK_CALLER_RA, 0});
+		else
+			init_st.regs[AS.karch.ra_reg] = {VK_CALLER_RA, 0};
+
+		std::unordered_map<uint64_t, AbsState> visited;
+		std::queue<uint64_t> worklist;
+		visited[fn.addr] = init_st;
+		worklist.push(fn.addr);
+
+		bool func_ok = true;
+		unsigned steps = 0;
+		const unsigned max_steps = 32768;
+		while (!worklist.empty() && steps < max_steps) {
+			uint64_t pc = worklist.front();
+			worklist.pop();
+			steps++;
+
+			if (pc < fn.addr || pc >= range_end)
+				continue;
+
+			const AbsState cur = visited[pc];
+
+			dwarf_cfi_row row{};
+			if (!table.lookupRow(pc, row)) {
+				func_ok = false;
+				char loc_buf[160];
+				snprintf(loc_buf, sizeof(loc_buf),
+					 "%s+0x%" PRIx64 " (0x%" PRIx64 ")",
+					 fn.name.c_str(), pc - fn.addr, pc);
+				recordIssue(st, opts, "unwind_eval_error",
+					    loc_buf);
+				break;
+			}
+
+			st.insns_verified++;
+			std::string ekind, edetail;
+			if (!evalRowAgainstAbs(cur, row, AS, table, ekind,
+					       edetail)) {
+				func_ok = false;
+				if (ekind.starts_with("cfa"))
+					st.insns_cfa_mismatch++;
+				else if (ekind.starts_with("ra"))
+					st.insns_ra_mismatch++;
+				else
+					st.insns_fp_mismatch++;
+
+				char loc_buf[128];
+				snprintf(loc_buf, sizeof(loc_buf),
+					 "%s+0x%" PRIx64 " (0x%" PRIx64 "): ",
+					 fn.name.c_str(), pc - fn.addr, pc);
+				recordIssue(st, opts, ekind,
+					    std::string(loc_buf) + edetail);
+				break;
+			}
+
+			MCInst MI;
+			uint64_t InsnSize = 0;
+			ArrayRef<uint8_t> slice = code.slice(pc - fn.addr);
+			auto DStat = Disasm.getInstruction(MI, InsnSize, slice,
+							   pc, nulls());
+			if (DStat == MCDisassembler::Fail || InsnSize == 0) {
+				func_ok = false;
+				char loc_buf[160];
+				snprintf(loc_buf, sizeof(loc_buf),
+					 "%s+0x%" PRIx64 " (0x%" PRIx64 "): failed to decode instruction",
+					 fn.name.c_str(), pc - fn.addr, pc);
+				recordIssue(st, opts, "decode_error", loc_buf);
+				break;
+			}
+
+			const MCInstrDesc &Desc = MCII.get(MI.getOpcode());
+			StringRef OpName = MCII.getName(MI.getOpcode());
+
+			bool is_ret_or_ind_jump =
+				Desc.isReturn() || Desc.isIndirectBranch();
+			bool is_uncond_branch = Desc.isUnconditionalBranch();
+			bool is_cond_branch = Desc.isConditionalBranch();
+			bool is_call = Desc.isCall();
+			if (AS.llvm_arch == Triple::riscv64)
+				normalizeRiscvControlFlow(MI, OpName, MCRI,
+							  is_ret_or_ind_jump,
+							  is_uncond_branch,
+							  is_call);
+
+			if (is_ret_or_ind_jump || Desc.isTrap() ||
+			    OpName == "UD2" || OpName == "BRK" ||
+			    OpName == "EBREAK" || OpName == "C_EBREAK" ||
+			    OpName == "IRET64" || OpName == "SYSRET64" ||
+			    OpName == "ERET" || OpName == "SRET" ||
+			    OpName == "MRET")
+				continue;
+
+			uint64_t next_pc = pc + InsnSize;
+
+			if (is_call) {
+				uint64_t CallTarget = 0;
+				bool has_target = MIA &&
+						  MIA->evaluateBranch(MI, pc,
+								      InsnSize,
+								      CallTarget);
+				if (has_target &&
+				    noreturn_addrs.count(CallTarget))
+					continue;
+				if (next_pc < range_end &&
+				    (!has_target || CallTarget != next_pc)) {
+					dwarf_cfi_row next_row{};
+					if (table.lookupRow(next_pc, next_row) &&
+					    !rowsEqual(row, next_row))
+						continue;
+				}
+			}
+
+			AbsState next_st = cur;
+			stepInstruction(next_st, MI, OpName, Desc, MCRI, AS,
+					is_call, next_pc, MIA, pc, InsnSize);
+
+			auto enqueue = [&](uint64_t target) {
+				if (target < fn.addr || target >= range_end)
+					return;
+				if (!visited.count(target)) {
+					visited[target] = next_st;
+					worklist.push(target);
+				}
+			};
+
+			if (is_uncond_branch || is_cond_branch) {
+				uint64_t BranchTarget = 0;
+				if (MIA && MIA->evaluateBranch(MI, pc, InsnSize,
+							       BranchTarget))
+					enqueue(BranchTarget);
+				if (is_cond_branch)
+					enqueue(next_pc);
+			} else if (!Desc.isBarrier()) {
+				enqueue(next_pc);
+			}
+		}
+
+		if (func_ok && !worklist.empty()) {
+			func_ok = false;
+			char buf[160];
+			snprintf(buf, sizeof(buf),
+				 "%s (0x%" PRIx64 "): reached %u-instruction CFG limit",
+				 fn.name.c_str(), fn.addr, max_steps);
+			recordIssue(st, opts, "step_limit", buf);
+		}
+
+		if (func_ok)
+			st.funcs_clean++;
+	}
+}
diff --git a/tools/unwind/verify_unwind.cpp b/tools/unwind/verify_unwind.cpp
index 0776e60d8014..15badb978514 100644
--- a/tools/unwind/verify_unwind.cpp
+++ b/tools/unwind/verify_unwind.cpp
@@ -15,6 +15,11 @@
 #include "llvm/DebugInfo/DWARF/DWARFDebugFrame.h"
 #include "llvm/DebugInfo/DWARF/LowLevel/DWARFExpression.h"
 #include "llvm/DebugInfo/DWARF/LowLevel/DWARFUnwindTable.h"
+#include "llvm/MC/MCAsmInfo.h"
+#include "llvm/MC/MCContext.h"
+#include "llvm/MC/MCObjectFileInfo.h"
+#include "llvm/MC/MCTargetOptions.h"
+#include "llvm/MC/TargetRegistry.h"
 #include "llvm/Object/ELFObjectFile.h"
 #include "llvm/Object/ObjectFile.h"
 #include "llvm/Support/InitLLVM.h"
@@ -467,6 +472,60 @@ static int verifyOracle1Dwarf(const ObjectFile &Obj, const ArchSpec &AS,
 	return 0;
 }
 
+/**
+ * struct EhFrameTableView - UnwindTableView backed by kernel/unwind/dwarf_cfi.c
+ */
+struct EhFrameTableView : UnwindTableView {
+	const ArchSpec &AS;
+	uint64_t eh_hdr_vma;
+	StringRef eh_hdr_bytes;
+	const std::vector<FDERange> &fde_ranges;
+
+	EhFrameTableView(const ArchSpec &as, uint64_t hdr_vma,
+			 StringRef hdr_bytes,
+			 const std::vector<FDERange> &ranges)
+		: AS(as), eh_hdr_vma(hdr_vma), eh_hdr_bytes(hdr_bytes),
+		  fde_ranges(ranges)
+	{
+		name = "DWARF CFI";
+		sp_indirect_post_add = false;
+	}
+
+	bool findFuncRange(uint64_t fn_addr, uint64_t fn_size,
+			   uint64_t &range_end_out, bool &is_signal_out,
+			   bool &is_mid_frame_out) const override
+	{
+		auto it = std::upper_bound(
+			fde_ranges.begin(), fde_ranges.end(), fn_addr,
+			[](uint64_t val, const FDERange &r) {
+				return val < r.start;
+			});
+		if (it == fde_ranges.begin())
+			return false;
+		--it;
+		if (fn_addr < it->start || fn_addr >= it->end || !it->supported)
+			return false;
+		if (it->signal) {
+			is_signal_out = true;
+			return false;
+		}
+		if (fn_addr != it->start) {
+			is_mid_frame_out = true;
+			return false;
+		}
+		range_end_out =
+			fn_size ? std::min(it->end, fn_addr + fn_size) : it->end;
+		return true;
+	}
+
+	bool lookupRow(uint64_t pc, dwarf_cfi_row &out_row) const override
+	{
+		return dwarf_cfi_unwind_user_eh_frame_hdr(
+			       (unsigned long)eh_hdr_vma, eh_hdr_bytes.size(),
+			       (unsigned long)pc, &AS.karch, &out_row) == 0;
+	}
+};
+
 static int verifyFile(const char *path, const VerifyOptions &opts)
 {
 	auto BufOrErr = MemoryBuffer::getFile(path);
@@ -497,6 +556,7 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 
 	StringRef eh_bytes, eh_hdr_bytes;
 	uint64_t eh_vma = 0, eh_hdr_vma = 0;
+	std::vector<ExecSec> exec_secs;
 
 	for (const SectionRef &Sec : Obj.sections()) {
 		Expected<StringRef> NameOrErr = Sec.getName();
@@ -520,6 +580,8 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 			eh_hdr_bytes = Data;
 			eh_hdr_vma = Addr;
 		}
+		if (Sec.isText() && !Data.empty())
+			exec_secs.push_back({Name.str(), Addr, Data});
 	}
 
 	if (eh_bytes.empty() || eh_hdr_bytes.empty() ||
@@ -577,31 +639,142 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 		return 1;
 	}
 
+	std::string TargetErr;
+	const Target *TheTarget =
+		TargetRegistry::lookupTarget(AS.triple_str, TargetErr);
+	if (!TheTarget) {
+		errs() << "lookupTarget failed: " << TargetErr << "\n";
+		return 1;
+	}
+
+	MCTargetOptions MCOpts;
+	std::unique_ptr<MCRegisterInfo> MCRI(
+		TheTarget->createMCRegInfo(AS.triple_str));
+	std::unique_ptr<MCAsmInfo> MAI(
+		TheTarget->createMCAsmInfo(*MCRI, AS.triple_str, MCOpts));
+	std::unique_ptr<MCSubtargetInfo> STI(
+		TheTarget->createMCSubtargetInfo(AS.triple_str, "",
+						 AS.features));
+	std::unique_ptr<MCInstrInfo> MCII(TheTarget->createMCInstrInfo());
+	std::unique_ptr<MCInstrAnalysis> MIA(
+		TheTarget->createMCInstrAnalysis(MCII.get()));
+	MCContext Ctx(Triple(AS.triple_str), MAI.get(), MCRI.get(), STI.get());
+	std::unique_ptr<MCObjectFileInfo> MOFI(
+		TheTarget->createMCObjectFileInfo(Ctx, /*PIC=*/false));
+	Ctx.setObjectFileInfo(MOFI.get());
+	std::unique_ptr<MCDisassembler> Disasm(
+		TheTarget->createMCDisassembler(*STI, Ctx));
+
+	std::vector<FuncSym> func_syms;
+	std::unordered_set<uint64_t> noreturn_addrs;
+
+	auto collectSyms = [&](symbol_iterator begin, symbol_iterator end) {
+		for (auto it = begin; it != end; ++it) {
+			SymbolRef Sym = *it;
+			auto TypeOrErr = Sym.getType();
+			auto AddrOrErr = Sym.getAddress();
+			auto NameOrErr = Sym.getName();
+			if (!TypeOrErr || !AddrOrErr || !NameOrErr) {
+				if (!TypeOrErr)
+					consumeError(TypeOrErr.takeError());
+				if (!AddrOrErr)
+					consumeError(AddrOrErr.takeError());
+				if (!NameOrErr)
+					consumeError(NameOrErr.takeError());
+				continue;
+			}
+			uint64_t addr = *AddrOrErr;
+			StringRef name = *NameOrErr;
+			if ((AS.llvm_arch == Triple::aarch64 ||
+			     AS.llvm_arch == Triple::riscv64) &&
+			    (name.starts_with("$x") || name.starts_with("$d")))
+				continue;
+			if (!name.empty() && isKnownNoreturnName(name))
+				noreturn_addrs.insert(addr);
+			if (*TypeOrErr == SymbolRef::ST_Function) {
+				uint64_t sz = ELFSymbolRef(Sym).getSize();
+				func_syms.push_back({addr, sz, name.str()});
+			}
+		}
+	};
+	collectSyms(Obj.symbol_begin(), Obj.symbol_end());
+	if (const auto *EObj = dyn_cast<ELFObjectFileBase>(&Obj)) {
+		auto DynSyms = EObj->getDynamicSymbolIterators();
+		collectSyms(DynSyms.begin(), DynSyms.end());
+	}
+
+	std::sort(func_syms.begin(), func_syms.end(),
+		  [](const FuncSym &a, const FuncSym &b) {
+			  return a.addr != b.addr ? a.addr < b.addr
+						  : a.size > b.size;
+		  });
+	func_syms.erase(std::unique(func_syms.begin(), func_syms.end(),
+				    [](const FuncSym &a, const FuncSym &b) {
+					    return a.addr == b.addr;
+				    }),
+			func_syms.end());
+
+	EhFrameTableView eh_view(AS, eh_hdr_vma, eh_hdr_bytes, fde_ranges);
+	verifyOracle2Instructions(AS, eh_view, exec_secs, func_syms,
+				  noreturn_addrs, *Disasm, *MCII, *MCRI,
+				  MIA.get(), opts, st);
+
 	bool oracle1_fail = (st.llvm_vs_kernel_mismatches > 0 ||
 			     st.kmem_vs_user_mismatches > 0);
-
-	if (opts.quiet && !oracle1_fail) {
-		printf("%s: OK (FDEs: %" PRIu64 "/%" PRIu64 ")\n",
-		       path, st.fdes_minimal_supported, st.fdes_total);
+	bool strict_fail = opts.strict &&
+			   (st.funcs_clean < st.funcs_verified ||
+			    st.insns_cfa_mismatch > 0 ||
+			    st.insns_ra_mismatch > 0 ||
+			    st.insns_fp_mismatch > 0);
+
+	if (opts.quiet && !oracle1_fail && !strict_fail) {
+		printf("%s: OK (FDEs: %" PRIu64 "/%" PRIu64
+		       ", %s funcs clean: %" PRIu64 "/%" PRIu64 ")\n",
+		       path, st.fdes_minimal_supported, st.fdes_total,
+		       st.insn_table_name, st.funcs_clean, st.funcs_verified);
 		fflush(stdout);
 		return 0;
 	}
 
 	printf("=== %s (%s) ===\n", path, AS.triple_str);
-	printf("  [Oracle 1: LLVM Reference DWARF vs Kernel Minimal DWARF]\n");
-	printf("    FDEs total / Minimal-supported : %" PRIu64 " / %" PRIu64
-	       " (%.2f%%)\n",
-	       st.fdes_total, st.fdes_minimal_supported,
-	       st.fdes_total ? 100.0 * st.fdes_minimal_supported / st.fdes_total
-			     : 0.0);
-	printf("    Transition PCs evaluated       : %" PRIu64 "\n",
-	       st.fde_pc_checks);
-	printf("    LLVM vs Kernel mismatches      : %" PRIu64 "\n",
-	       st.llvm_vs_kernel_mismatches);
-	if (st.kmem_pc_checks > 0)
-		printf("    kmem vs user stream mismatches : %" PRIu64
-		       " (%" PRIu64 " PCs)\n",
-		       st.kmem_vs_user_mismatches, st.kmem_pc_checks);
+	if (st.has_eh) {
+		printf("  [Oracle 1: LLVM Reference DWARF vs Kernel Minimal DWARF]\n");
+		printf("    FDEs total / Minimal-supported : %" PRIu64 " / %" PRIu64
+		       " (%.2f%%)\n",
+		       st.fdes_total, st.fdes_minimal_supported,
+		       st.fdes_total
+			   ? 100.0 * st.fdes_minimal_supported / st.fdes_total
+			   : 0.0);
+		printf("    Transition PCs evaluated       : %" PRIu64 "\n",
+		       st.fde_pc_checks);
+		printf("    LLVM vs Kernel mismatches      : %" PRIu64 "\n",
+		       st.llvm_vs_kernel_mismatches);
+		if (st.kmem_pc_checks > 0)
+			printf("    kmem vs user stream mismatches : %" PRIu64
+			       " (%" PRIu64 " PCs)\n",
+			       st.kmem_vs_user_mismatches, st.kmem_pc_checks);
+	}
+
+	if (st.has_insn_oracle) {
+		printf("  [Oracle 2: Machine-Instruction Abstract Execution (%s)]\n",
+		       st.insn_table_name);
+		printf("    STT_FUNC total / verified      : %" PRIu64
+		       " / %" PRIu64 " (no-unwind: %" PRIu64
+		       ", split/custom-entry: %" PRIu64 ")\n",
+		       st.funcs_total, st.funcs_verified, st.funcs_no_unwind,
+		       st.funcs_mid_frame_split);
+		printf("    Functions 100%% instruction-clean: %" PRIu64
+		       " / %" PRIu64 " (%.2f%%)\n",
+		       st.funcs_clean, st.funcs_verified,
+		       st.funcs_verified
+			   ? 100.0 * st.funcs_clean / st.funcs_verified
+			   : 0.0);
+		printf("    Reachable instructions checked : %" PRIu64
+		       " (CFA diff: %" PRIu64 ", RA diff: %" PRIu64
+		       ", FP diff: %" PRIu64 ")\n",
+		       st.insns_verified, st.insns_cfa_mismatch,
+		       st.insns_ra_mismatch, st.insns_fp_mismatch);
+	}
 	for (const auto &kv : st.mismatch_reasons)
 		printf("      - %-28s : %" PRIu64 "\n", kv.first.c_str(),
 		       kv.second);
@@ -610,7 +783,7 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 
 	printf("\n");
 	fflush(stdout);
-	return oracle1_fail ? 1 : 0;
+	return (oracle1_fail || strict_fail) ? 1 : 0;
 }
 
 static void printUsage(const char *prog)
diff --git a/tools/unwind/verify_unwind.hpp b/tools/unwind/verify_unwind.hpp
index 04bf8e914f17..96b4a134de76 100644
--- a/tools/unwind/verify_unwind.hpp
+++ b/tools/unwind/verify_unwind.hpp
@@ -19,6 +19,7 @@
 #include <cstdint>
 #include <map>
 #include <string>
+#include <unordered_set>
 #include <vector>
 
 #include "dwarf_cfi_host.h"
@@ -71,10 +72,42 @@ struct VerifyStats {
 	uint64_t kmem_vs_user_mismatches = 0;
 	uint64_t llvm_vs_kernel_mismatches = 0;
 
+	// Oracle 2: Instruction Abstract Execution & Clobber Check
+	bool has_insn_oracle = false;
+	const char *insn_table_name = "DWARF CFI";
+	uint64_t funcs_total = 0;
+	uint64_t funcs_no_unwind = 0;
+	uint64_t funcs_mid_frame_split = 0;
+	uint64_t funcs_verified = 0;
+	uint64_t funcs_clean = 0;
+	uint64_t insns_verified = 0;
+	uint64_t insns_cfa_mismatch = 0;
+	uint64_t insns_ra_mismatch = 0;
+	uint64_t insns_fp_mismatch = 0;
+
 	std::map<std::string, uint64_t> mismatch_reasons;
 	std::vector<std::string> sample_issues;
 };
 
+/**
+ * struct UnwindTableView - Format-neutral unwind table interface for Oracle 2
+ * @name: Human-readable table format name (e.g. "DWARF CFI" or "ORC").
+ * @sp_indirect_post_add: True if %DWARF_CFI_CFA_SP_INDIRECT adds @cfa_off after
+ *                        dereferencing *(SP) (x86 ORC semantics) rather than
+ *                        before dereferencing *(SP + cfa_off) (DWARF semantics).
+ */
+struct UnwindTableView {
+	const char *name = "";
+	bool sp_indirect_post_add = false;
+
+	virtual ~UnwindTableView() = default;
+	virtual bool findFuncRange(uint64_t fn_addr, uint64_t fn_size,
+				   uint64_t &range_end_out,
+				   bool &is_signal_out,
+				   bool &is_mid_frame_out) const = 0;
+	virtual bool lookupRow(uint64_t pc, dwarf_cfi_row &out_row) const = 0;
+};
+
 struct FDERange {
 	uint64_t start;
 	uint64_t end;
@@ -102,4 +135,15 @@ void recordIssue(VerifyStats &st, const VerifyOptions &opts,
 llvm::ArrayRef<uint8_t> findExecBytes(const std::vector<ExecSec> &exec_secs,
 				      uint64_t addr, uint64_t len);
 
+bool isKnownNoreturnName(llvm::StringRef Name);
+
+void verifyOracle2Instructions(
+	const ArchSpec &AS, const UnwindTableView &table,
+	const std::vector<ExecSec> &exec_secs,
+	const std::vector<FuncSym> &func_syms,
+	const std::unordered_set<uint64_t> &noreturn_addrs,
+	const llvm::MCDisassembler &Disasm, const llvm::MCInstrInfo &MCII,
+	const llvm::MCRegisterInfo &MCRI, const llvm::MCInstrAnalysis *MIA,
+	const VerifyOptions &opts, VerifyStats &st);
+
 #endif /* _TOOLS_UNWIND_VERIFY_UNWIND_H */
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
