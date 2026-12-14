Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E46C606A68A
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 23:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cF1J+zgv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YWz+WYns
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=VbcLmkjGddSCgHA9SoogEBUvSJm/Xw835VQHLhGslH8=; b=cF1J+zgvtsCMmlQu3+WEmRcUjj
	K95MuD8sulJPNpwWdQCDH1jO3nV/jYUjzicLE8wEdqt5+zeAyavVHxjAPV2yZ4Mj4KyPR0LXz+Kcm
	ADQSdzJlEpQU8ohetyVRnkqjcQJXGZzqcYOjdERj59rkUrsJV9P7ODVx/romm4InHIwLu56h4DrlH
	U6QshRxonit1Vq6KQ8dwt62v4wxp2q6jIoFGvo4dI1TwnbuuA5sbt74aEEwXAGO5RLpWZxX8u7NcO
	hGhLykl2pvDEMb/9vXz0kf2NkFoqx/K/tW8PiDrcxsp8VNzLkvxYpbVC/2PxQE5FO3FovBvrF8ZfW
	Gq5Eu45Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFe9-00000009DfQ-1JBd;
	Mon, 14 Dec 2026 23:39:57 +0000
Received: from mail-oo1-xc48.google.com ([2607:f8b0:4864:20::c48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFe2-00000009DUR-2uzc
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 23:39:55 +0000
Received: by mail-oo1-xc48.google.com with SMTP id 006d021491bc7-71d1eef25easo223734eaf.2
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 15:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291589; x=1797896389; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ALbXLAevKAyCCSzVzkiMDPyNpytaZoIjd8Cm9ru+c0=;
        b=YWz+WYnsOPtEjT6+ib+XO7ff93hQao2h5XgSz6gri3CPukNHoHm4n8yX+3fn5LZ0/D
         wV1gbPmYQgs5AO4vGU0rsjnmwftspWW44+lIHlGaBKRgqO2RysSmWdaKzisTtr0Zopx3
         3j8QY8IGyDxYvLS/wrOLD1RnwfrcHi+hEClMMEgquBIEpI9S+diP8GUVXtM47Dlrib7a
         dUcaA+mWjTEfPAJCd9M/YV1EGzuofFnBoKjfEYrgRpzoUrvJHon7zZicwu1U38p9cpuf
         MPcGXilVVQcrHSBaVFsEBwMuovNjwETonS+Yi5IxtLyWhoZMUEmSyoHzS6PYw6fUzHiP
         /wpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291589; x=1797896389;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ALbXLAevKAyCCSzVzkiMDPyNpytaZoIjd8Cm9ru+c0=;
        b=Oc0i6Z6A4aDY1ey0cdmJZfcmPNCwpazroL+D+zOFoY5kQQjsl6rwSHFMiPhOGjFpLi
         le1pXWhFYfSlYIiO9J7CJUq3T4HjLX2OVXw9QQmC7fEY52Prc2SK148VtNZ3d9VNmjAd
         7Y8ZnaGiX8MEM6zo9sOk1H9GKpOLat2t2S20Jkiwy6oPYp2LyVK9NtYoJz/29K6R1my2
         c42Z2buMHCJKqBYiGkLmUBMeoBF6vbaNZYRjqgNNZvLZZg8m/Pn9f9zDW2/jGWrWo7a6
         IV0dJWtuqT9nbYRB1+6R+y0KeFGAtPAXkyQrLnUMVo2ihZnwtV7z00uxjmPTiwDcHtWp
         2s4w==
X-Forwarded-Encrypted: i=1; AL+hErEuALA5RJ9qoURCzSHethj+mq35GNYYHm17FRqAYUM365NzR/Ktvya5sSoJzSa8iFHgMqhBYI87BhvFrQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/P4DwbE/+lVA8aKYE43zxfxBhTHfmpAkSSJf9nQATrWqtPW6uK
	YJYicPAe3+7HneMDGYSyGgMrPRG1DPXYMhj2dWi0lBee/McAZVxMUW1oSvyxLpKXYf/NbtCFW6G
	qfJzXklCH3g==
X-Received: from otmm23-n2.prod.google.com ([2002:a05:6830:60d7:20b0:865:81a4:64d8])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c2ce:20b0:703:8835:5fd6
 with SMTP id 006d021491bc7-71df09e949bmr324648eaf.13.1797291588849; Mon, 14
 Dec 2026 15:39:48 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:24 -0800
In-Reply-To: <20261214233929.2816999-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214233929.2816999-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233929.2816999-7-irogers@google.com>
Subject: [RFC PATCH v2 06/11] tools/unwind: Add multi-arch symbolic
 instruction lifters for verify_unwind
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, dylanbhatch@google.com
Cc: linux-perf-users@vger.kernel.org, peterz@infradead.org, 
	jpoimboe@kernel.org, rostedt@goodmis.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, mark.rutland@arm.com, alexander.shishkin@linux.intel.com, 
	jolsa@kernel.org, adrian.hunter@intel.com, james.clark@linaro.org, 
	nathan@kernel.org, ndesaulniers@google.com, morbo@google.com, 
	justinstitt@google.com, llvm@lists.linux.dev, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, wnliu@google.com, Ian Rogers <irogers@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_153950_953709_10F271F6 
X-CRM114-Status: GOOD (  20.13  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the symbolic stack/register abstract domain (verify_insn.hpp),
per-architecture Tier-2 instruction lifters (stepInstructionX86(),
stepInstructionArm64(), stepInstructionRiscv(), and
normalizeRiscvControlFlow()), and the conservative Tier-1 MCInstrDesc /
MCRegisterInfo register-def clobber fallback (clobberGenericDefs()) in
verify_insn_arch.cpp.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/unwind/Makefile             |   3 +-
 tools/unwind/verify_insn.hpp      | 104 ++++
 tools/unwind/verify_insn_arch.cpp | 895 ++++++++++++++++++++++++++++++
 3 files changed, 1001 insertions(+), 1 deletion(-)
 create mode 100644 tools/unwind/verify_insn.hpp
 create mode 100644 tools/unwind/verify_insn_arch.cpp

diff --git a/tools/unwind/Makefile b/tools/unwind/Makefile
index 923bb31f358b..5b099444f1d0 100644
--- a/tools/unwind/Makefile
+++ b/tools/unwind/Makefile
@@ -83,7 +83,8 @@ ifneq ($(silent),1)
 endif
 
 VERIFY_OBJS := $(OUTPUT)dwarf_cfi_host.o \
-		 $(OUTPUT)verify_unwind.o
+		 $(OUTPUT)verify_unwind.o \
+		 $(OUTPUT)verify_insn_arch.o
 
 ifeq ($(HAS_LIBLLVM),1)
 all: $(OUTPUT)verify_unwind
diff --git a/tools/unwind/verify_insn.hpp b/tools/unwind/verify_insn.hpp
new file mode 100644
index 000000000000..c5ce31d46535
--- /dev/null
+++ b/tools/unwind/verify_insn.hpp
@@ -0,0 +1,104 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
+#ifndef _TOOLS_UNWIND_VERIFY_INSN_H
+#define _TOOLS_UNWIND_VERIFY_INSN_H
+
+#include "verify_unwind.hpp"
+
+/**
+ * enum ValKind - Symbolic lattice value kinds tracked in registers and stack
+ * @VK_UNKNOWN: Clobbered, runtime-dependent, or unmodeled value.
+ * @VK_ENTRY_SP: Value equal to function-entry SP + @off.
+ * @VK_ALIGNED_SP: Post-realignment SP + @off (after `and $-align, sp` DRAP).
+ * @VK_CALLER_FP: Preserved caller frame pointer value at function entry.
+ * @VK_CALLER_RA: Preserved caller return address (@off == 1 when PAC-signed).
+ * @VK_CONST: Known 64-bit integer constant (e.g. >4KB frame size setup).
+ */
+enum ValKind : uint8_t {
+	VK_UNKNOWN = 0,
+	VK_ENTRY_SP,
+	VK_ALIGNED_SP,
+	VK_CALLER_FP,
+	VK_CALLER_RA,
+	VK_CONST,
+};
+
+struct SymVal {
+	ValKind kind = VK_UNKNOWN;
+	int64_t off = 0;
+
+	bool operator==(const SymVal &o) const
+	{
+		return kind == o.kind && (kind == VK_UNKNOWN || off == o.off);
+	}
+	bool operator!=(const SymVal &o) const { return !(*this == o); }
+};
+
+struct StackKey {
+	uint8_t base; // VK_ENTRY_SP or VK_ALIGNED_SP
+	int64_t off;
+	bool operator<(const StackKey &o) const
+	{
+		return base != o.base ? base < o.base : off < o.off;
+	}
+	bool operator==(const StackKey &o) const
+	{
+		return base == o.base && off == o.off;
+	}
+};
+
+/**
+ * struct AbsState - Per-PC abstract machine state during CFG symbolic execution
+ * @regs: Symbolic values of DWARF registers 0..31.
+ * @stack: Sparse symbolic stack slots keyed by (ENTRY_SP | ALIGNED_SP) + offset.
+ */
+struct AbsState {
+	SymVal regs[32];
+	std::map<StackKey, SymVal> stack;
+
+	SymVal load(const SymVal &addr) const
+	{
+		if (addr.kind != VK_ENTRY_SP && addr.kind != VK_ALIGNED_SP)
+			return {VK_UNKNOWN, 0};
+		auto it = stack.find({(uint8_t)addr.kind, addr.off});
+		if (it == stack.end())
+			return {VK_UNKNOWN, 0};
+		return it->second;
+	}
+
+	void store(const SymVal &addr, const SymVal &val)
+	{
+		if (addr.kind != VK_ENTRY_SP && addr.kind != VK_ALIGNED_SP)
+			return;
+		StackKey k{(uint8_t)addr.kind, addr.off};
+		if (val.kind == VK_UNKNOWN)
+			stack.erase(k);
+		else
+			stack[k] = val;
+	}
+};
+
+int mcRegToDwarf32(const llvm::MCRegisterInfo &MCRI, llvm::MCRegister Reg,
+		   llvm::Triple::ArchType Arch);
+
+SymVal addSymImm(SymVal base, int64_t delta);
+SymVal addSymVals(SymVal a, SymVal b);
+SymVal subSymVals(SymVal a, SymVal b);
+
+void clobberGenericDefs(AbsState &st, const llvm::MCInst &MI,
+			const llvm::MCInstrDesc &Desc,
+			const llvm::MCRegisterInfo &MCRI,
+			const ArchSpec &AS, bool is_call);
+
+bool stepInstruction(AbsState &st, const llvm::MCInst &MI,
+		     llvm::StringRef OpName, const llvm::MCInstrDesc &Desc,
+		     const llvm::MCRegisterInfo &MCRI, const ArchSpec &AS,
+		     bool is_call, uint64_t NextPC,
+		     const llvm::MCInstrAnalysis *MIA, uint64_t CurPC,
+		     uint64_t InsnSize);
+
+void normalizeRiscvControlFlow(const llvm::MCInst &MI, llvm::StringRef OpName,
+			       const llvm::MCRegisterInfo &MCRI,
+			       bool &is_ret_or_ind_jump, bool &is_uncond_branch,
+			       bool &is_call);
+
+#endif /* _TOOLS_UNWIND_VERIFY_INSN_H */
diff --git a/tools/unwind/verify_insn_arch.cpp b/tools/unwind/verify_insn_arch.cpp
new file mode 100644
index 000000000000..21046148879a
--- /dev/null
+++ b/tools/unwind/verify_insn_arch.cpp
@@ -0,0 +1,895 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Per-architecture Tier-2 symbolic instruction lifters (x86_64, arm64, riscv64)
+ * and Tier-1 generic MCInstrDesc register-def clobber fallback for verify_unwind.
+ */
+
+#include "verify_insn.hpp"
+
+using namespace llvm;
+
+/**
+ * mcRegToDwarf32() - Map an LLVM physical MCRegister to DWARF reg 0..31
+ * @MCRI: Target MCRegisterInfo table.
+ * @Reg: Physical register operand from an MCInst.
+ * @Arch: Target architecture type.
+ *
+ * Resolves both full-width registers and sub-registers (e.g. %eax -> %rax on
+ * x86_64, w29 -> x29 on AArch64) via super-register traversal. On AArch64,
+ * LLVM's getDwarfRegNum() maps both XZR/WZR (zero sink) and SP/WSP to DWARF
+ * number 31 because they share architectural 5-bit encoding 31 in different
+ * instruction classes; XZR and WZR are explicitly filtered out so flag-setting
+ * compares (`cmp` -> `SUBS XZR, ...`) never clobber the stack pointer.
+ *
+ * Return: DWARF register number in [0, 31], or -1 if unmapped / zero sink.
+ */
+int mcRegToDwarf32(const MCRegisterInfo &MCRI, MCRegister Reg,
+		   Triple::ArchType Arch)
+{
+	if (!Reg.isValid() || Reg.id() == 0)
+		return -1;
+	if (Arch == Triple::aarch64) {
+		StringRef N = MCRI.getName(Reg);
+		if (N == "XZR" || N == "WZR")
+			return -1;
+	}
+	int64_t d = MCRI.getDwarfRegNum(Reg, /*isEH=*/true);
+	if (d >= 0 && d < 32)
+		return (int)d;
+	for (MCPhysReg Super : MCRI.superregs(Reg)) {
+		if (Arch == Triple::aarch64) {
+			StringRef SN = MCRI.getName(Super);
+			if (SN == "XZR" || SN == "WZR")
+				continue;
+		}
+		int64_t sd = MCRI.getDwarfRegNum(Super, /*isEH=*/true);
+		if (sd >= 0 && sd < 32)
+			return (int)sd;
+	}
+	return -1;
+}
+
+SymVal addSymImm(SymVal base, int64_t delta)
+{
+	if (base.kind == VK_ENTRY_SP || base.kind == VK_ALIGNED_SP ||
+	    base.kind == VK_CONST)
+		return {base.kind, (int64_t)((uint64_t)base.off + (uint64_t)delta)};
+	return {VK_UNKNOWN, 0};
+}
+
+SymVal addSymVals(SymVal a, SymVal b)
+{
+	if (a.kind == VK_CONST && b.kind == VK_CONST)
+		return {VK_CONST, (int64_t)((uint64_t)a.off + (uint64_t)b.off)};
+	if ((a.kind == VK_ENTRY_SP || a.kind == VK_ALIGNED_SP) &&
+	    b.kind == VK_CONST)
+		return {a.kind, (int64_t)((uint64_t)a.off + (uint64_t)b.off)};
+	if (a.kind == VK_CONST &&
+	    (b.kind == VK_ENTRY_SP || b.kind == VK_ALIGNED_SP))
+		return {b.kind, (int64_t)((uint64_t)b.off + (uint64_t)a.off)};
+	return {VK_UNKNOWN, 0};
+}
+
+SymVal subSymVals(SymVal a, SymVal b)
+{
+	if (b.kind == VK_CONST)
+		return addSymVals(a, {VK_CONST, (int64_t)(-(uint64_t)b.off)});
+	return {VK_UNKNOWN, 0};
+}
+
+/**
+ * clobberGenericDefs() - Tier-1 conservative register-def clobber fallback
+ * @st: Abstract state updated in place.
+ * @MI: Decoded LLVM MCInst.
+ * @Desc: Instruction descriptor providing explicit/implicit register defs.
+ * @MCRI: Target register alias hierarchy.
+ * @AS: Target architecture specification.
+ * @is_call: Normalized call classification (after RISC-V JAL/JALR fixups).
+ *
+ * Marks every architectural DWARF register (0..31) modified by @MI (explicit
+ * def operands, implicit defs, and sub-/super-register aliases) as VK_UNKNOWN,
+ * and clobbers ABI caller-saved registers across call instructions.
+ */
+void clobberGenericDefs(AbsState &st, const MCInst &MI, const MCInstrDesc &Desc,
+			const MCRegisterInfo &MCRI, const ArchSpec &AS,
+			bool is_call)
+{
+	auto clobberPhys = [&](MCRegister R) {
+		if (!R.isValid() || R.id() == 0)
+			return;
+		if (AS.llvm_arch == Triple::aarch64) {
+			StringRef RN = MCRI.getName(R);
+			if (RN == "XZR" || RN == "WZR")
+				return;
+		}
+		for (MCPhysReg Alias : MCRI.sub_and_superregs_inclusive(R)) {
+			if (AS.llvm_arch == Triple::aarch64) {
+				StringRef AN = MCRI.getName(Alias);
+				if (AN == "XZR" || AN == "WZR")
+					continue;
+			}
+			int64_t d = MCRI.getDwarfRegNum(Alias, /*isEH=*/true);
+			if (d >= 0 && d < 32) {
+				if (AS.llvm_arch == Triple::riscv64 && d == 0)
+					continue;
+				st.regs[d] = {VK_UNKNOWN, 0};
+			}
+		}
+	};
+
+	unsigned numDefs = Desc.getNumDefs();
+	for (unsigned i = 0; i < numDefs && i < MI.getNumOperands(); i++) {
+		if (MI.getOperand(i).isReg())
+			clobberPhys(MI.getOperand(i).getReg());
+	}
+	for (MCPhysReg Imp : Desc.implicit_defs())
+		clobberPhys(Imp);
+
+	if (is_call) {
+		for (int d = 0; d < 32; d++) {
+			if (AS.llvm_arch == Triple::x86_64) {
+				if (d == 3 || d == 6 || d == 7 ||
+				    (d >= 12 && d <= 15))
+					continue;
+				st.regs[d] = {VK_UNKNOWN, 0};
+			} else if (AS.llvm_arch == Triple::aarch64) {
+				if ((d >= 19 && d <= 29) || d == 31)
+					continue;
+				st.regs[d] = {VK_UNKNOWN, 0};
+			} else if (AS.llvm_arch == Triple::riscv64) {
+				if (d == 0 || d == 2 || d == 3 || d == 4 ||
+				    d == 8 || d == 9 || (d >= 18 && d <= 27))
+					continue;
+				st.regs[d] = {VK_UNKNOWN, 0};
+			}
+		}
+	}
+}
+
+struct InsnStepCtx {
+	const MCInst &MI;
+	const MCRegisterInfo &MCRI;
+	const ArchSpec &AS;
+	const MCInstrAnalysis *MIA;
+	uint64_t CurPC;
+	uint64_t NextPC;
+	uint64_t InsnSize;
+	bool is_call;
+
+	int regD(unsigned idx) const
+	{
+		if (idx >= MI.getNumOperands() || !MI.getOperand(idx).isReg())
+			return -1;
+		return mcRegToDwarf32(MCRI, MI.getOperand(idx).getReg(),
+				      AS.llvm_arch);
+	}
+
+	SymVal getRegVal(const AbsState &st, int d) const
+	{
+		if (d < 0 || d >= 32)
+			return {VK_UNKNOWN, 0};
+		if (AS.llvm_arch == Triple::riscv64 && d == 0)
+			return {VK_CONST, 0};
+		return st.regs[d];
+	}
+
+	void setRegVal(AbsState &st, int d, SymVal v) const
+	{
+		if (d < 0 || d >= 32)
+			return;
+		if (AS.llvm_arch == Triple::riscv64 && d == 0)
+			return;
+		st.regs[d] = v;
+	}
+};
+
+static void alignStackPointer(AbsState &st, int dst_reg, const SymVal &src_val)
+{
+	if (src_val.kind != VK_ENTRY_SP) {
+		st.regs[dst_reg] = {VK_UNKNOWN, 0};
+		return;
+	}
+	/*
+	 * AbsState tracks a single VK_ALIGNED_SP base; invalidate any prior
+	 * VK_ALIGNED_SP entries before establishing a new aligned base.
+	 */
+	for (int r = 0; r < 32; r++) {
+		if (st.regs[r].kind == VK_ALIGNED_SP)
+			st.regs[r] = {VK_UNKNOWN, 0};
+	}
+	for (auto it = st.stack.begin(); it != st.stack.end(); ) {
+		if (it->first.base == VK_ALIGNED_SP ||
+		    it->second.kind == VK_ALIGNED_SP)
+			it = st.stack.erase(it);
+		else
+			++it;
+	}
+	st.regs[dst_reg] = {VK_ALIGNED_SP, 0};
+}
+
+static void clobberStackRange(AbsState &st, const SymVal &addr, int64_t nbytes)
+{
+	if ((addr.kind != VK_ENTRY_SP && addr.kind != VK_ALIGNED_SP) ||
+	    nbytes <= 0)
+		return;
+	int64_t end = (addr.off <= INT64_MAX - nbytes) ? addr.off + nbytes
+						       : INT64_MAX;
+	for (auto it = st.stack.begin(); it != st.stack.end(); ) {
+		int64_t slot_end = (it->first.off <= INT64_MAX - 8)
+					   ? it->first.off + 8
+					   : INT64_MAX;
+		if (it->first.base == (uint8_t)addr.kind &&
+		    it->first.off < end && slot_end > addr.off)
+			it = st.stack.erase(it);
+		else
+			++it;
+	}
+}
+
+/**
+ * stepInstructionX86() - Tier-2 symbolic lifter for x86-64 frame instructions
+ * @st: Abstract register/stack state updated in place.
+ * @OpName: LLVM MC opcode name (e.g. "PUSH64r", "SUB64ri8", "LEA64r").
+ * @Desc: Instruction descriptor.
+ * @ctx: Disassembled instruction context.
+ *
+ * Models x86-64 prologue, epilogue, DRAP (`lea 8(%rsp), %r10; and $-64, %rsp;
+ * pushq -8(%r10)`), frame-pointer (`push %rbp; mov %rsp, %rbp; leave`), and
+ * PIC `call next_pc` stack effects.
+ *
+ * Return: true if @OpName was modeled; false to trigger generic clobbering.
+ */
+static bool stepInstructionX86(AbsState &st, StringRef OpName,
+			       const MCInstrDesc &Desc, const InsnStepCtx &ctx)
+{
+	const MCInst &MI = ctx.MI;
+
+	auto noSeg = [&](unsigned seg_idx) -> bool {
+		return seg_idx < MI.getNumOperands() &&
+		       MI.getOperand(seg_idx).isReg() &&
+		       MI.getOperand(seg_idx).getReg() == 0;
+	};
+
+	if (ctx.is_call) {
+		uint64_t Target = 0;
+		if (ctx.MIA &&
+		    ctx.MIA->evaluateBranch(MI, ctx.CurPC, ctx.InsnSize,
+					    Target) &&
+		    Target == ctx.NextPC) {
+			st.regs[7] = addSymImm(st.regs[7], -8);
+			st.store(st.regs[7], {VK_UNKNOWN, 0});
+			return true;
+		}
+		clobberGenericDefs(st, MI, Desc, ctx.MCRI, ctx.AS, true);
+		return true;
+	}
+	if (OpName == "PUSH64r" || OpName == "PUSH64rmr") {
+		int src = ctx.regD(0);
+		SymVal v = ctx.getRegVal(st, src);
+		st.regs[7] = addSymImm(st.regs[7], -8);
+		st.store(st.regs[7], v);
+		return true;
+	}
+	if (OpName == "PUSH64rmm") {
+		SymVal v{VK_UNKNOWN, 0};
+		if (MI.getNumOperands() >= 5 && MI.getOperand(1).isImm() &&
+		    MI.getOperand(1).getImm() == 1 && ctx.regD(2) < 0 &&
+		    MI.getOperand(3).isImm() && noSeg(4)) {
+			int base = ctx.regD(0);
+			if (base >= 0)
+				v = st.load(addSymImm(ctx.getRegVal(st, base),
+						      MI.getOperand(3).getImm()));
+		}
+		st.regs[7] = addSymImm(st.regs[7], -8);
+		st.store(st.regs[7], v);
+		return true;
+	}
+	if (OpName == "PUSHF64" || OpName.starts_with("PUSH64i")) {
+		st.regs[7] = addSymImm(st.regs[7], -8);
+		st.store(st.regs[7], {VK_UNKNOWN, 0});
+		return true;
+	}
+	if (OpName == "POP64r" || OpName == "POP64rmr") {
+		int dst = ctx.regD(0);
+		SymVal loaded = st.load(st.regs[7]);
+		st.regs[7] = addSymImm(st.regs[7], 8);
+		ctx.setRegVal(st, dst, loaded);
+		return true;
+	}
+	if (OpName == "POP64rmm") {
+		SymVal loaded = st.load(st.regs[7]);
+		st.regs[7] = addSymImm(st.regs[7], 8);
+		if (MI.getNumOperands() >= 5 && MI.getOperand(1).isImm() &&
+		    MI.getOperand(1).getImm() == 1 && ctx.regD(2) < 0 &&
+		    MI.getOperand(3).isImm() && noSeg(4)) {
+			int base = ctx.regD(0);
+			if (base >= 0)
+				st.store(addSymImm(ctx.getRegVal(st, base),
+						   MI.getOperand(3).getImm()),
+					 loaded);
+		}
+		return true;
+	}
+	if (OpName == "POPF64") {
+		st.regs[7] = addSymImm(st.regs[7], 8);
+		return true;
+	}
+	if (OpName == "LEAVE64") {
+		st.regs[7] = st.regs[6];
+		st.regs[6] = st.load(st.regs[7]);
+		st.regs[7] = addSymImm(st.regs[7], 8);
+		return true;
+	}
+	if (OpName == "MOV64rr" || OpName == "MOV64rr_REV") {
+		ctx.setRegVal(st, ctx.regD(0), ctx.getRegVal(st, ctx.regD(1)));
+		return true;
+	}
+	if (OpName == "MOV32ri" || OpName == "MOV64ri" ||
+	    OpName == "MOV64ri32") {
+		int dst = ctx.regD(0);
+		if (MI.getNumOperands() >= 2 && MI.getOperand(1).isImm()) {
+			int64_t imm = MI.getOperand(1).getImm();
+			if (OpName == "MOV32ri")
+				imm = (uint32_t)imm;
+			ctx.setRegVal(st, dst, {VK_CONST, imm});
+			return true;
+		}
+	}
+	if (OpName == "XOR32rr" || OpName == "XOR64rr") {
+		int dst = ctx.regD(0), s1 = ctx.regD(1), s2 = ctx.regD(2);
+		if (s1 >= 0 && s1 == s2) {
+			ctx.setRegVal(st, dst, {VK_CONST, 0});
+			return true;
+		}
+	}
+	if ((OpName == "ADD64ri8" || OpName == "ADD64ri32" ||
+	     OpName == "SUB64ri8" || OpName == "SUB64ri32") &&
+	    MI.getNumOperands() >= 3 && MI.getOperand(2).isImm()) {
+		int dst = ctx.regD(0), src = ctx.regD(1);
+		int64_t imm = MI.getOperand(2).getImm();
+		if (OpName.starts_with("SUB"))
+			imm = (int64_t)(-(uint64_t)imm);
+		ctx.setRegVal(st, dst, addSymImm(ctx.getRegVal(st, src), imm));
+		return true;
+	}
+	if (OpName == "ADD64rr" || OpName == "SUB64rr") {
+		int dst = ctx.regD(0), s1 = ctx.regD(1), s2 = ctx.regD(2);
+		ctx.setRegVal(st, dst,
+			      OpName == "ADD64rr"
+				  ? addSymVals(ctx.getRegVal(st, s1),
+					       ctx.getRegVal(st, s2))
+				  : subSymVals(ctx.getRegVal(st, s1),
+					       ctx.getRegVal(st, s2)));
+		return true;
+	}
+	if ((OpName == "AND64ri8" || OpName == "AND64ri32") &&
+	    MI.getNumOperands() >= 3 && MI.getOperand(2).isImm()) {
+		int dst = ctx.regD(0), src = ctx.regD(1);
+		int64_t mask = MI.getOperand(2).getImm();
+		if (dst == 7 && src == 7 && mask < 0 && (mask & 0x7) == 0) {
+			alignStackPointer(st, 7, st.regs[7]);
+			return true;
+		}
+	}
+	if (OpName == "LEA64r" && MI.getNumOperands() >= 6) {
+		int dst = ctx.regD(0), base = ctx.regD(1), idx = ctx.regD(3);
+		if (base >= 0 && MI.getOperand(2).isImm() &&
+		    MI.getOperand(2).getImm() == 1 && idx < 0 &&
+		    MI.getOperand(4).isImm()) {
+			ctx.setRegVal(st, dst,
+				      addSymImm(ctx.getRegVal(st, base),
+						MI.getOperand(4).getImm()));
+			return true;
+		}
+	}
+	if (OpName == "MOV64mr" && MI.getNumOperands() >= 6) {
+		int base = ctx.regD(0), idx = ctx.regD(2), src = ctx.regD(5);
+		if (base >= 0 && MI.getOperand(1).isImm() &&
+		    MI.getOperand(1).getImm() == 1 && idx < 0 &&
+		    MI.getOperand(3).isImm() && noSeg(4)) {
+			st.store(addSymImm(ctx.getRegVal(st, base),
+					   MI.getOperand(3).getImm()),
+				 ctx.getRegVal(st, src));
+			return true;
+		}
+	}
+	if (OpName == "MOV64rm" && MI.getNumOperands() >= 6) {
+		int dst = ctx.regD(0), base = ctx.regD(1), idx = ctx.regD(3);
+		if (base >= 0 && MI.getOperand(2).isImm() &&
+		    MI.getOperand(2).getImm() == 1 && idx < 0 &&
+		    MI.getOperand(4).isImm() && noSeg(5)) {
+			ctx.setRegVal(st, dst,
+				      st.load(addSymImm(ctx.getRegVal(st, base),
+							MI.getOperand(4).getImm())));
+			return true;
+		}
+	}
+	return false;
+}
+
+/**
+ * stepInstructionArm64() - Tier-2 symbolic lifter for AArch64 instructions
+ * @st: Abstract register/stack state updated in place.
+ * @OpName: LLVM MC opcode name (e.g. "STPXpre", "LDPXi", "PACIASP").
+ * @ctx: Disassembled instruction context.
+ *
+ * Models AAPCS64 frame setup and teardown including Pointer Authentication
+ * (`paciasp`/`autiasp`), >4KB stack-frame constant materialization, and paired
+ * or single stack spills/reloads.
+ *
+ * Return: true if @OpName was modeled; false to trigger generic clobbering.
+ */
+static bool stepInstructionArm64(AbsState &st, StringRef OpName,
+				 const InsnStepCtx &ctx)
+{
+	const MCInst &MI = ctx.MI;
+
+	auto applyPac = [&](bool is_sign) {
+		if (st.regs[30].kind == VK_CALLER_RA &&
+		    st.regs[30].off == (is_sign ? 0 : 1))
+			st.regs[30].off = is_sign ? 1 : 0;
+		else
+			st.regs[30] = {VK_UNKNOWN, 0};
+	};
+
+	if (OpName == "PACIASP" || OpName == "PACIBSP") {
+		applyPac(true);
+		return true;
+	}
+	if (OpName == "AUTIASP" || OpName == "AUTIBSP") {
+		applyPac(false);
+		return true;
+	}
+	if (OpName == "HINT" && MI.getNumOperands() >= 1 &&
+	    MI.getOperand(0).isImm()) {
+		int64_t h = MI.getOperand(0).getImm();
+		if (h == 25 || h == 27) {
+			applyPac(true);
+			return true;
+		}
+		if (h == 29 || h == 31) {
+			applyPac(false);
+			return true;
+		}
+	}
+	if ((OpName == "ADDXri" || OpName == "SUBXri") &&
+	    MI.getNumOperands() >= 4 && MI.getOperand(2).isImm() &&
+	    MI.getOperand(3).isImm()) {
+		int dst = ctx.regD(0), src = ctx.regD(1);
+		unsigned sh = (unsigned)MI.getOperand(3).getImm() & 0x3f;
+		int64_t imm = (int64_t)((uint64_t)MI.getOperand(2).getImm() << sh);
+		if (OpName == "SUBXri")
+			imm = (int64_t)(-(uint64_t)imm);
+		ctx.setRegVal(st, dst, addSymImm(ctx.getRegVal(st, src), imm));
+		return true;
+	}
+	if (OpName == "ORRXrs" && MI.getNumOperands() >= 4 &&
+	    MI.getOperand(3).isImm() && MI.getOperand(3).getImm() == 0) {
+		if (MI.getOperand(1).isReg() &&
+		    StringRef(ctx.MCRI.getName(MI.getOperand(1).getReg())) == "XZR") {
+			ctx.setRegVal(st, ctx.regD(0),
+				      ctx.getRegVal(st, ctx.regD(2)));
+			return true;
+		}
+	}
+	if (OpName == "MOVZXi" && MI.getNumOperands() >= 3 &&
+	    MI.getOperand(1).isImm() && MI.getOperand(2).isImm()) {
+		unsigned sh = (unsigned)MI.getOperand(2).getImm() & 0x3f;
+		uint64_t v = ((uint64_t)MI.getOperand(1).getImm()) << sh;
+		ctx.setRegVal(st, ctx.regD(0), {VK_CONST, (int64_t)v});
+		return true;
+	}
+	if (OpName == "MOVNXi" && MI.getNumOperands() >= 3 &&
+	    MI.getOperand(1).isImm() && MI.getOperand(2).isImm()) {
+		unsigned sh = (unsigned)MI.getOperand(2).getImm() & 0x3f;
+		uint64_t v = ~(((uint64_t)MI.getOperand(1).getImm()) << sh);
+		ctx.setRegVal(st, ctx.regD(0), {VK_CONST, (int64_t)v});
+		return true;
+	}
+	if (OpName == "MOVKXi" && MI.getNumOperands() >= 4 &&
+	    MI.getOperand(2).isImm() && MI.getOperand(3).isImm()) {
+		SymVal cur = ctx.getRegVal(st, ctx.regD(1));
+		if (cur.kind == VK_CONST) {
+			unsigned sh = (unsigned)MI.getOperand(3).getImm() & 0x3f;
+			uint64_t u = ((uint64_t)cur.off & ~(0xffffULL << sh)) |
+				     (((uint64_t)MI.getOperand(2).getImm() &
+				       0xffffULL) << sh);
+			ctx.setRegVal(st, ctx.regD(0), {VK_CONST, (int64_t)u});
+			return true;
+		}
+	}
+	if ((OpName == "ADDXrs" || OpName == "SUBXrs" ||
+	     OpName == "ADDXrx" || OpName == "SUBXrx" ||
+	     OpName == "ADDXrx64" || OpName == "SUBXrx64") &&
+	    MI.getNumOperands() >= 4 && MI.getOperand(3).isImm()) {
+		int dst = ctx.regD(0), s1 = ctx.regD(1), s2 = ctx.regD(2);
+		SymVal v2 = ctx.getRegVal(st, s2);
+		int64_t imm_arg = MI.getOperand(3).getImm();
+		bool ok_shift = false;
+		if (OpName.ends_with("rs") && (imm_arg & ~0x3f) == 0) {
+			if (v2.kind == VK_CONST)
+				v2.off = (int64_t)((uint64_t)v2.off << imm_arg);
+			ok_shift = (imm_arg == 0 || v2.kind == VK_CONST);
+		} else if (OpName.ends_with("rx64") &&
+			   ((imm_arg >> 3) == 3 || (imm_arg >> 3) == 7)) {
+			unsigned sh = (unsigned)(imm_arg & 7);
+			if (sh <= 4) {
+				if (v2.kind == VK_CONST)
+					v2.off = (int64_t)((uint64_t)v2.off << sh);
+				ok_shift = (sh == 0 || v2.kind == VK_CONST);
+			}
+		} else if (OpName.ends_with("rx") &&
+			   ((imm_arg >> 3) == 2 || (imm_arg >> 3) == 6)) {
+			unsigned sh = (unsigned)(imm_arg & 7);
+			if (sh <= 4 && v2.kind == VK_CONST) {
+				uint64_t ext = ((imm_arg >> 3) == 6)
+						   ? (uint64_t)(int64_t)(int32_t)v2.off
+						   : (uint64_t)(uint32_t)v2.off;
+				v2.off = (int64_t)(ext << sh);
+				ok_shift = true;
+			}
+		}
+		if (ok_shift) {
+			ctx.setRegVal(st, dst,
+				      OpName.starts_with("ADD")
+					  ? addSymVals(ctx.getRegVal(st, s1), v2)
+					  : subSymVals(ctx.getRegVal(st, s1), v2));
+			return true;
+		}
+	}
+	if (OpName == "ANDXri" && MI.getNumOperands() >= 3 &&
+	    ctx.regD(0) == 31 && MI.getOperand(2).isImm()) {
+		uint64_t enc = (uint64_t)MI.getOperand(2).getImm();
+		unsigned immr = (unsigned)((enc >> 6) & 0x3f);
+		unsigned imms = (unsigned)(enc & 0x3f);
+		/* 64-bit alignment mask ~((1ULL << k) - 1) for k in [3..63]. */
+		if (((enc >> 12) & 1) == 1 && immr == imms + 1 &&
+		    immr >= 1 && immr <= 61) {
+			alignStackPointer(st, 31,
+					  ctx.getRegVal(st, ctx.regD(1)));
+			return true;
+		}
+	}
+
+	auto scaleOf = [](StringRef N) -> int64_t {
+		if (N.size() <= 3)
+			return 1;
+		switch (N[3]) {
+		case 'Q':
+			return 16;
+		case 'X':
+		case 'D':
+			return 8;
+		case 'W':
+		case 'S':
+			return 4;
+		case 'H':
+			return 2;
+		default:
+			return 1;
+		}
+	};
+
+	if ((OpName == "STPXpre" || OpName == "STPWpre" ||
+	     OpName == "STPDpre" || OpName == "STPQpre") &&
+	    MI.getNumOperands() >= 5 && MI.getOperand(4).isImm()) {
+		int wb = ctx.regD(0), r1 = ctx.regD(1), r2 = ctx.regD(2);
+		int base = ctx.regD(3);
+		int64_t sc = scaleOf(OpName);
+		SymVal addr = addSymImm(ctx.getRegVal(st, base),
+					MI.getOperand(4).getImm() * sc);
+		ctx.setRegVal(st, wb, addr);
+		clobberStackRange(st, addr, sc * 2);
+		if (OpName == "STPXpre") {
+			st.store(addr, ctx.getRegVal(st, r1));
+			st.store(addSymImm(addr, 8), ctx.getRegVal(st, r2));
+		}
+		return true;
+	}
+	if ((OpName == "STPXpost" || OpName == "STPWpost" ||
+	     OpName == "STPDpost" || OpName == "STPQpost") &&
+	    MI.getNumOperands() >= 5 && MI.getOperand(4).isImm()) {
+		int wb = ctx.regD(0), r1 = ctx.regD(1), r2 = ctx.regD(2);
+		int base = ctx.regD(3);
+		int64_t sc = scaleOf(OpName);
+		SymVal addr = ctx.getRegVal(st, base);
+		clobberStackRange(st, addr, sc * 2);
+		if (OpName == "STPXpost") {
+			st.store(addr, ctx.getRegVal(st, r1));
+			st.store(addSymImm(addr, 8), ctx.getRegVal(st, r2));
+		}
+		ctx.setRegVal(st, wb,
+			      addSymImm(addr, MI.getOperand(4).getImm() * sc));
+		return true;
+	}
+	if (OpName == "STPXi" && MI.getNumOperands() >= 4 &&
+	    MI.getOperand(3).isImm()) {
+		int r1 = ctx.regD(0), r2 = ctx.regD(1), base = ctx.regD(2);
+		SymVal addr = addSymImm(ctx.getRegVal(st, base),
+					MI.getOperand(3).getImm() * 8);
+		st.store(addr, ctx.getRegVal(st, r1));
+		st.store(addSymImm(addr, 8), ctx.getRegVal(st, r2));
+		return true;
+	}
+	if ((OpName == "LDPXpost" || OpName == "LDPWpost" ||
+	     OpName == "LDPDpost" || OpName == "LDPQpost") &&
+	    MI.getNumOperands() >= 5 && MI.getOperand(4).isImm()) {
+		int wb = ctx.regD(0), r1 = ctx.regD(1), r2 = ctx.regD(2);
+		int base = ctx.regD(3);
+		SymVal addr = ctx.getRegVal(st, base);
+		SymVal v1 = st.load(addr), v2 = st.load(addSymImm(addr, 8));
+		ctx.setRegVal(st, wb,
+			      addSymImm(addr,
+					MI.getOperand(4).getImm() * scaleOf(OpName)));
+		if (OpName == "LDPXpost") {
+			ctx.setRegVal(st, r1, v1);
+			ctx.setRegVal(st, r2, v2);
+		} else {
+			if (r1 >= 0)
+				ctx.setRegVal(st, r1, {VK_UNKNOWN, 0});
+			if (r2 >= 0)
+				ctx.setRegVal(st, r2, {VK_UNKNOWN, 0});
+		}
+		return true;
+	}
+	if ((OpName == "LDPXpre" || OpName == "LDPWpre" ||
+	     OpName == "LDPDpre" || OpName == "LDPQpre") &&
+	    MI.getNumOperands() >= 5 && MI.getOperand(4).isImm()) {
+		int wb = ctx.regD(0), r1 = ctx.regD(1), r2 = ctx.regD(2);
+		int base = ctx.regD(3);
+		SymVal addr = addSymImm(ctx.getRegVal(st, base),
+					MI.getOperand(4).getImm() * scaleOf(OpName));
+		ctx.setRegVal(st, wb, addr);
+		if (OpName == "LDPXpre") {
+			ctx.setRegVal(st, r1, st.load(addr));
+			ctx.setRegVal(st, r2, st.load(addSymImm(addr, 8)));
+		} else {
+			if (r1 >= 0)
+				ctx.setRegVal(st, r1, {VK_UNKNOWN, 0});
+			if (r2 >= 0)
+				ctx.setRegVal(st, r2, {VK_UNKNOWN, 0});
+		}
+		return true;
+	}
+	if (OpName == "LDPXi" && MI.getNumOperands() >= 4 &&
+	    MI.getOperand(3).isImm()) {
+		int r1 = ctx.regD(0), r2 = ctx.regD(1), base = ctx.regD(2);
+		SymVal addr = addSymImm(ctx.getRegVal(st, base),
+					MI.getOperand(3).getImm() * 8);
+		SymVal v1 = st.load(addr), v2 = st.load(addSymImm(addr, 8));
+		ctx.setRegVal(st, r1, v1);
+		ctx.setRegVal(st, r2, v2);
+		return true;
+	}
+	if ((OpName == "STRXpre" || OpName == "STRWpre" ||
+	     OpName == "STRQpre" || OpName == "STRDpre" ||
+	     OpName == "STRBpre" || OpName == "STRHpre") &&
+	    MI.getNumOperands() >= 4 && MI.getOperand(3).isImm()) {
+		int wb = ctx.regD(0), rt = ctx.regD(1), base = ctx.regD(2);
+		SymVal addr = addSymImm(ctx.getRegVal(st, base),
+					MI.getOperand(3).getImm());
+		ctx.setRegVal(st, wb, addr);
+		clobberStackRange(st, addr, scaleOf(OpName));
+		if (OpName == "STRXpre")
+			st.store(addr, ctx.getRegVal(st, rt));
+		return true;
+	}
+	if ((OpName == "STRXpost" || OpName == "STRWpost" ||
+	     OpName == "STRQpost" || OpName == "STRDpost" ||
+	     OpName == "STRBpost" || OpName == "STRHpost") &&
+	    MI.getNumOperands() >= 4 && MI.getOperand(3).isImm()) {
+		int wb = ctx.regD(0), rt = ctx.regD(1), base = ctx.regD(2);
+		SymVal addr = ctx.getRegVal(st, base);
+		clobberStackRange(st, addr, scaleOf(OpName));
+		if (OpName == "STRXpost")
+			st.store(addr, ctx.getRegVal(st, rt));
+		ctx.setRegVal(st, wb,
+			      addSymImm(addr, MI.getOperand(3).getImm()));
+		return true;
+	}
+	if ((OpName == "LDRXpost" || OpName == "LDRWpost" ||
+	     OpName == "LDRQpost" || OpName == "LDRDpost" ||
+	     OpName == "LDRBpost" || OpName == "LDRHpost") &&
+	    MI.getNumOperands() >= 4 && MI.getOperand(3).isImm()) {
+		int wb = ctx.regD(0), rt = ctx.regD(1), base = ctx.regD(2);
+		SymVal addr = ctx.getRegVal(st, base);
+		SymVal v = (OpName == "LDRXpost") ? st.load(addr)
+						  : SymVal{VK_UNKNOWN, 0};
+		ctx.setRegVal(st, wb,
+			      addSymImm(addr, MI.getOperand(3).getImm()));
+		if (rt >= 0)
+			ctx.setRegVal(st, rt, v);
+		return true;
+	}
+	if ((OpName == "LDRXpre" || OpName == "LDRWpre" ||
+	     OpName == "LDRQpre" || OpName == "LDRDpre") &&
+	    MI.getNumOperands() >= 4 && MI.getOperand(3).isImm()) {
+		int wb = ctx.regD(0), rt = ctx.regD(1), base = ctx.regD(2);
+		SymVal addr = addSymImm(ctx.getRegVal(st, base),
+					MI.getOperand(3).getImm());
+		ctx.setRegVal(st, wb, addr);
+		if (rt >= 0)
+			ctx.setRegVal(st, rt,
+				      OpName == "LDRXpre"
+					  ? st.load(addr)
+					  : SymVal{VK_UNKNOWN, 0});
+		return true;
+	}
+	if (OpName == "STRXui" && MI.getNumOperands() >= 3 &&
+	    MI.getOperand(2).isImm()) {
+		st.store(addSymImm(ctx.getRegVal(st, ctx.regD(1)),
+				   MI.getOperand(2).getImm() * 8),
+			 ctx.getRegVal(st, ctx.regD(0)));
+		return true;
+	}
+	if (OpName == "STURXi" && MI.getNumOperands() >= 3 &&
+	    MI.getOperand(2).isImm()) {
+		st.store(addSymImm(ctx.getRegVal(st, ctx.regD(1)),
+				   MI.getOperand(2).getImm()),
+			 ctx.getRegVal(st, ctx.regD(0)));
+		return true;
+	}
+	if (OpName == "LDRXui" && MI.getNumOperands() >= 3 &&
+	    MI.getOperand(2).isImm()) {
+		ctx.setRegVal(st, ctx.regD(0),
+			      st.load(addSymImm(ctx.getRegVal(st, ctx.regD(1)),
+						MI.getOperand(2).getImm() * 8)));
+		return true;
+	}
+	if (OpName == "LDURXi" && MI.getNumOperands() >= 3 &&
+	    MI.getOperand(2).isImm()) {
+		ctx.setRegVal(st, ctx.regD(0),
+			      st.load(addSymImm(ctx.getRegVal(st, ctx.regD(1)),
+						MI.getOperand(2).getImm())));
+		return true;
+	}
+	return false;
+}
+
+/**
+ * stepInstructionRiscv() - Tier-2 symbolic lifter for RISC-V (RV64GC)
+ * @st: Abstract register/stack state updated in place.
+ * @OpName: LLVM MC opcode name (e.g. "C_ADDI16SP", "C_SDSP", "LUI").
+ * @ctx: Disassembled instruction context.
+ *
+ * Models standard and RVC compressed RISC-V prologue/epilogue sequences.
+ *
+ * Return: true if @OpName was modeled; false to trigger generic clobbering.
+ */
+static bool stepInstructionRiscv(AbsState &st, StringRef OpName,
+				 const InsnStepCtx &ctx)
+{
+	const MCInst &MI = ctx.MI;
+
+	if ((OpName == "JAL" || OpName == "C_J") && !ctx.is_call)
+		return true;
+	if ((OpName == "ADDI" || OpName == "C_ADDI" || OpName == "C_ADDI16SP" ||
+	     OpName == "C_ADDI4SPN" || OpName == "ADDIW" ||
+	     OpName == "C_ADDIW") &&
+	    MI.getNumOperands() >= 3 && MI.getOperand(2).isImm()) {
+		int dst = ctx.regD(0), src = ctx.regD(1);
+		SymVal v = addSymImm(ctx.getRegVal(st, src),
+				     MI.getOperand(2).getImm());
+		if (OpName == "ADDIW" || OpName == "C_ADDIW") {
+			if (v.kind == VK_CONST)
+				v.off = (int32_t)v.off;
+			else
+				v = {VK_UNKNOWN, 0};
+		}
+		ctx.setRegVal(st, dst, v);
+		return true;
+	}
+	if ((OpName == "LUI" || OpName == "C_LUI") &&
+	    MI.getNumOperands() >= 2 && MI.getOperand(1).isImm()) {
+		int dst = ctx.regD(0);
+		int32_t s32 = (int32_t)((uint32_t)MI.getOperand(1).getImm() << 12);
+		ctx.setRegVal(st, dst, {VK_CONST, (int64_t)s32});
+		return true;
+	}
+	if (OpName == "C_LI" && MI.getNumOperands() >= 2 &&
+	    MI.getOperand(1).isImm()) {
+		ctx.setRegVal(st, ctx.regD(0),
+			      {VK_CONST, MI.getOperand(1).getImm()});
+		return true;
+	}
+	if (OpName == "C_MV" && MI.getNumOperands() >= 2) {
+		ctx.setRegVal(st, ctx.regD(0), ctx.getRegVal(st, ctx.regD(1)));
+		return true;
+	}
+	if ((OpName == "ADD" || OpName == "C_ADD" || OpName == "SUB" ||
+	     OpName == "C_SUB") &&
+	    MI.getNumOperands() >= 3) {
+		int dst = ctx.regD(0), s1 = ctx.regD(1), s2 = ctx.regD(2);
+		ctx.setRegVal(st, dst,
+			      OpName.contains("ADD")
+				  ? addSymVals(ctx.getRegVal(st, s1),
+					       ctx.getRegVal(st, s2))
+				  : subSymVals(ctx.getRegVal(st, s1),
+					       ctx.getRegVal(st, s2)));
+		return true;
+	}
+	if (OpName == "ANDI" && MI.getNumOperands() >= 3 &&
+	    ctx.regD(0) == 2 && MI.getOperand(2).isImm()) {
+		int64_t mask = MI.getOperand(2).getImm();
+		if (mask < 0 && (mask & 0x7) == 0) {
+			alignStackPointer(st, 2,
+					  ctx.getRegVal(st, ctx.regD(1)));
+			return true;
+		}
+	}
+	if ((OpName == "SD" || OpName == "C_SDSP") &&
+	    MI.getNumOperands() >= 3 && MI.getOperand(2).isImm()) {
+		int src = ctx.regD(0), base = ctx.regD(1);
+		st.store(addSymImm(ctx.getRegVal(st, base),
+				   MI.getOperand(2).getImm()),
+			 ctx.getRegVal(st, src));
+		return true;
+	}
+	if ((OpName == "LD" || OpName == "C_LDSP") &&
+	    MI.getNumOperands() >= 3 && MI.getOperand(2).isImm()) {
+		int dst = ctx.regD(0), base = ctx.regD(1);
+		ctx.setRegVal(st, dst,
+			      st.load(addSymImm(ctx.getRegVal(st, base),
+						MI.getOperand(2).getImm())));
+		return true;
+	}
+	return false;
+}
+
+bool stepInstruction(AbsState &st, const MCInst &MI, StringRef OpName,
+		     const MCInstrDesc &Desc, const MCRegisterInfo &MCRI,
+		     const ArchSpec &AS, bool is_call, uint64_t NextPC,
+		     const MCInstrAnalysis *MIA, uint64_t CurPC,
+		     uint64_t InsnSize)
+{
+	InsnStepCtx ctx{MI, MCRI, AS, MIA, CurPC, NextPC, InsnSize, is_call};
+	bool handled = false;
+
+	if (AS.llvm_arch == Triple::x86_64)
+		handled = stepInstructionX86(st, OpName, Desc, ctx);
+	else if (AS.llvm_arch == Triple::aarch64)
+		handled = stepInstructionArm64(st, OpName, ctx);
+	else if (AS.llvm_arch == Triple::riscv64)
+		handled = stepInstructionRiscv(st, OpName, ctx);
+
+	if (!handled)
+		clobberGenericDefs(st, MI, Desc, MCRI, AS, is_call);
+	return handled;
+}
+
+/**
+ * normalizeRiscvControlFlow() - Classify RISC-V JAL/JALR control-flow roles
+ */
+void normalizeRiscvControlFlow(const MCInst &MI, StringRef OpName,
+			       const MCRegisterInfo &MCRI,
+			       bool &is_ret_or_ind_jump, bool &is_uncond_branch,
+			       bool &is_call)
+{
+	int rd = (MI.getNumOperands() >= 1 && MI.getOperand(0).isReg())
+		     ? mcRegToDwarf32(MCRI, MI.getOperand(0).getReg(),
+				      Triple::riscv64)
+		     : -1;
+	if (OpName == "JAL") {
+		if (rd == 0) {
+			is_uncond_branch = true;
+			is_call = false;
+		} else {
+			is_call = true;
+		}
+	} else if (OpName == "C_J") {
+		is_uncond_branch = true;
+		is_call = false;
+	} else if (OpName == "JALR") {
+		if (rd == 0) {
+			is_ret_or_ind_jump = true;
+			is_call = false;
+		} else {
+			is_call = true;
+		}
+	} else if (OpName == "C_JR") {
+		is_ret_or_ind_jump = true;
+		is_call = false;
+	} else if (OpName == "C_JALR") {
+		is_call = true;
+	}
+}
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
