Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFC7606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 23:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HYWyHGzA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Ff/cVnPL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aRar8Z3Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=Vxl/+1V1aTCQVCM1ulfTTwxfq72oPEo+8MZUXSersoE=; b=HYWyHGzAB7yNVh109UsThV91lp
	C1GUbqxmRj5hJTLlTF/4KPtxQ34NTmm1nyRRQcVIKXVZd+dmY8865gQ5cdOSu3FZTc0dBctUREzoy
	pXF2ZW86LwU956sAyV6i1roNxCy20dQQEjqLOt8QM+G2USufqYDhfILgeBEErHKQNjax/B1SyaudV
	0k531KtMdiVMmjN0vcfqCzsoVaMTbAnAds0mMaTveHNH1GSN2qQI/ThoYVnen+P3bLkqV24g8spND
	S/hMR9e24bJzsWP9ICeKJr3rj+o3P/qCuHdhGsPSVaaxc/SIxnCypH7ys8Awq5t43T+lu3knuOpMM
	qPUBz5Kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFeS-00000009E8e-1nPf;
	Mon, 14 Dec 2026 23:40:16 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFeQ-00000009E4w-2OyC
	for linux-riscv@bombadil.infradead.org;
	Mon, 14 Dec 2026 23:40:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=/3c4rd4En0kdZYOPqqUEazwgS609f5LOoyjezWe28XU=; b=Ff/cVnPL8jPZ9Cb/e0ixMknOrC
	H9oLb+KMp6n6jsQBpJY3cmiuCnSfj89uX3ZPnqsAmltL+y7tGxnn/zQyijUEggEwz+SMLnk4I1OAk
	Vg/V6lN/Os8yMGPvLzcZ7xhzRKno0r9fdMGUXsfAKZRkEj62kB6Ly+TeMkT1jfYa2skR4uDQB+6jt
	j1YO0Vr42gbRPCJ93CD1yDOfC01t6psdymCbOQu7w3VMDK5KTjvXl70z/DZKXKla+bCnY2wKinQac
	Ok8mVuGcbSEar7RgrED6/vTpiBSbqE4v6YmlHf+QBiko9CHEK/Ux29Enc1HiysbAIKwJ8oEHTS4q5
	H4pJ8Jqw==;
Received: from mail-ot1-x348.google.com ([2607:f8b0:4864:20::348])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFeF-000000059IM-37WN
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 23:40:07 +0000
Received: by mail-ot1-x348.google.com with SMTP id 46e09a7af769-8643c5315b3so83602a34.1
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 15:40:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291601; x=1797896401; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/3c4rd4En0kdZYOPqqUEazwgS609f5LOoyjezWe28XU=;
        b=aRar8Z3YmYF/y1JAw1BtxFcXRy+rWkbBWh7oyJbkCpMvD47HjzDD/qksjgfeNlTg2f
         voQUINhhq6Xy0J6/fJFVe0vuccydOCkQzGYbFWukOU3GWRcgj4ZIh/c8Wjv3gRbH8keQ
         hltNyuq9D9WilyHfB5k3NNemey+p94EkcOwSKKBTPR+cxT1+sEPwif+rP7xbINgCT6TX
         B62lMlfrbFepuiy+OvKRZzFyWlF1bC4sfcQ/Z18yFDGd+M4/JNHzV6tHwVYoW2zq72kZ
         1duUnui8aMVQEJjv0P9qhH3iI+F1dMycNuuEjyy5oeebyM3Ufv+VCNa9ajZ3cZD8ym7V
         PJOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291601; x=1797896401;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/3c4rd4En0kdZYOPqqUEazwgS609f5LOoyjezWe28XU=;
        b=D5yJrNMk6DRB3s7rWQF/cLyYwJtZPkKy+wX8U/fx16GyHuOIESTyVVYKDr2i2iNDjI
         PSA7WnhPr8ki4eOmQnj8KE2sosyUjSJYW0FyNnJihC4gb9WvEJ5nTV6UquXP3SbFBFKF
         TnFZzb4j0nx1sjSf7zd561+P7sCXBE6/SrE+HQ4vXF379ZkZcpki5BKvCBlZZGuUF24Y
         V9uWzr9du3Y6Nl+bYQC2fFNGb1oIrGlp2nbNmHwCAMTkxATa0Y4SvKy1nj/V3ISjNG2U
         TrFmVFOyIbkXbU3BLnHRSX1uSx5EDgso+SPCkTU45rnNGEXk831v1WHbXinQFRbyeUmW
         EYZA==
X-Forwarded-Encrypted: i=1; AL+hErH7lQpCKGd9N6wnckua42S92zlOJLh2InJMzmzcvsA3kQsEj35RoJEQmQeuv66r0awzXZK8skcSKfWx6A==@lists.infradead.org
X-Gm-Message-State: APuU4Z9b1nXR+2PE6TJFCkvkE6ofmQUHc9fYvV7SxOERkRkly0eRdsgL
	4nolYk3KpVjhBOenMUYFzCs2tN2iZ+HEpqYYBkOQsTdx1Wsg0lnWzLdPmq6FZ6PrP9dsYZVCrQ8
	x6I/i+j4Ygw==
X-Received: from otjp24-n1.prod.google.com ([2002:a05:6830:a198:10b0:863:e498:e0cf])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:411a:b0:863:fba4:2e89
 with SMTP id 46e09a7af769-865799247d4mr407311a34.19.1797291601043; Mon, 14
 Dec 2026 15:40:01 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:29 -0800
In-Reply-To: <20261214233929.2816999-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214233929.2816999-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233929.2816999-12-irogers@google.com>
Subject: [RFC PATCH v2 11/11] tools/unwind: Add SystemZ target and symbolic
 lifter to verify_unwind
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
X-CRM114-CacheID: sfid-20261214_234003_934876_ACAA43D3 
X-CRM114-Status: GOOD (  22.53  )
X-Spam-Score: -7.6 (-------)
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

From: Jens Remus <jremus@linux.ibm.com>

Teach verify_unwind about s390 64-bit (s390x / SystemZ).

getArchSpec() now recognizes Triple::systemz and maps the s390 64-bit
(s390x) ELF ABI: r15 is the stack pointer, r11 the preferred frame
pointer, and r14 the return address.  The CFA is defined as the stack
pointer at the call site plus 160, the size of the caller-provided
register save area.  Consequently the CFA offset at function entry is
160 and the caller's stack pointer is recovered as SP = CFA - 160.

LLVM only decodes SystemZ instructions that the selected CPU supports,
and its default "generic" CPU cannot handle instructions that are
common in s390 64-bit (s390x) userspace.  Examples are the IBM z196
distinct-operand (e.g. ARK) and load-on-condition instructions
(e.g. LOCGR) and the IBM z13 vector instructions (e.g. VL).  To cope
with this, struct ArchSpec gains a "cpu" member that is passed to
createMCSubtargetInfo() instead of an empty string, and SystemZ uses
"z17", the newest CPU level supported by both LLVM 21 and 22.
Binaries that use instructions of a newer CPU level are reported as
decode errors.  The other targets (x86-64, arm64 and riscv64) set "cpu"
to "" and behave as before.

For the symbolic lifter, clobberGenericDefs() now keeps the callee-saved
registers of the s390 64-bit (s390x) ELF ABI (r6..r13, r15 and f8..f15)
intact across calls.  A new stepInstructionSystemZ() in
verify_insn_arch.cpp models stack frame allocation and deallocation
(AGHI, AGFI, LAY, LA), register moves (LGR, LDGR, LGDR) and register
spills and restores (STMG, LMG, STG, LG).  Everything else is handled
by the generic register-def clobbering.

Two special cases need care.  The first is SVC.  LLVM flags it as a
call, which would clobber all call-saved registers, for instance f0,
which GCC may use to save the entry stack pointer across a syscall.  The
Linux s390 syscall ABI preserves everything except the return value in
r2.  SVC is therefore no longer treated as a call in verify_insn.cpp and
is modeled in stepInstructionSystemZ() as clobbering only r2.

The second is the undecodable opcode 0x0000.  It is architecturally
illegal and used on purpose as a trap after a syscall that must not
return, such as in the vDSO __kernel_sigreturn() and in glibc abort().
On SystemZ it is no longer reported as a decode error and simply ends
the path.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
[irogers: require Obj.is64Bit() for Triple::systemz so 32-bit s390 ELFs
 are rejected, and add normalizeSystemZControlFlow() so conditional
 indirect branches/returns (BRAsm*/BAsm*), bcr 15,%r0 NOPs, and
 mask-encoded BCR/BRC/BRCL branches preserve CFG fallthrough properly]

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/unwind/verify_insn.cpp      |  19 ++-
 tools/unwind/verify_insn.hpp      |   6 +
 tools/unwind/verify_insn_arch.cpp | 204 +++++++++++++++++++++++++++++-
 tools/unwind/verify_unwind.cpp    |  17 ++-
 tools/unwind/verify_unwind.hpp    |  10 +-
 5 files changed, 245 insertions(+), 11 deletions(-)

diff --git a/tools/unwind/verify_insn.cpp b/tools/unwind/verify_insn.cpp
index 141ac8eb4ee3..bca170163940 100644
--- a/tools/unwind/verify_insn.cpp
+++ b/tools/unwind/verify_insn.cpp
@@ -329,6 +329,15 @@ void verifyOracle2Instructions(
 			auto DStat = Disasm.getInstruction(MI, InsnSize, slice,
 							   pc, nulls());
 			if (DStat == MCDisassembler::Fail || InsnSize == 0) {
+				/*
+				 * s390: Opcode 0x0000 is architecturally
+				 * illegal and used as deliberate trap, e.g.
+				 * after a syscall that must not return.
+				 */
+				if (AS.llvm_arch == Triple::systemz &&
+				    slice.size() >= 2 && slice[0] == 0 &&
+				    slice[1] == 0)
+					continue;
 				func_ok = false;
 				char loc_buf[160];
 				snprintf(loc_buf, sizeof(loc_buf),
@@ -345,12 +354,20 @@ void verifyOracle2Instructions(
 				Desc.isReturn() || Desc.isIndirectBranch();
 			bool is_uncond_branch = Desc.isUnconditionalBranch();
 			bool is_cond_branch = Desc.isConditionalBranch();
+			bool is_barrier = Desc.isBarrier();
 			bool is_call = Desc.isCall();
 			if (AS.llvm_arch == Triple::riscv64)
 				normalizeRiscvControlFlow(MI, OpName, MCRI,
 							  is_ret_or_ind_jump,
 							  is_uncond_branch,
 							  is_call);
+			else if (AS.llvm_arch == Triple::systemz)
+				normalizeSystemZControlFlow(MI, OpName, Desc,
+							    is_ret_or_ind_jump,
+							    is_uncond_branch,
+							    is_cond_branch,
+							    is_barrier,
+							    is_call);
 
 			if (is_ret_or_ind_jump || Desc.isTrap() ||
 			    OpName == "UD2" || OpName == "BRK" ||
@@ -398,7 +415,7 @@ void verifyOracle2Instructions(
 					enqueue(BranchTarget);
 				if (is_cond_branch)
 					enqueue(next_pc);
-			} else if (!Desc.isBarrier()) {
+			} else if (!is_barrier) {
 				enqueue(next_pc);
 			}
 		}
diff --git a/tools/unwind/verify_insn.hpp b/tools/unwind/verify_insn.hpp
index c5ce31d46535..393e0505d782 100644
--- a/tools/unwind/verify_insn.hpp
+++ b/tools/unwind/verify_insn.hpp
@@ -101,4 +101,10 @@ void normalizeRiscvControlFlow(const llvm::MCInst &MI, llvm::StringRef OpName,
 			       bool &is_ret_or_ind_jump, bool &is_uncond_branch,
 			       bool &is_call);
 
+void normalizeSystemZControlFlow(const llvm::MCInst &MI, llvm::StringRef OpName,
+				 const llvm::MCInstrDesc &Desc,
+				 bool &is_ret_or_ind_jump,
+				 bool &is_uncond_branch, bool &is_cond_branch,
+				 bool &is_barrier, bool &is_call);
+
 #endif /* _TOOLS_UNWIND_VERIFY_INSN_H */
diff --git a/tools/unwind/verify_insn_arch.cpp b/tools/unwind/verify_insn_arch.cpp
index 21046148879a..30cb0f627b62 100644
--- a/tools/unwind/verify_insn_arch.cpp
+++ b/tools/unwind/verify_insn_arch.cpp
@@ -1,7 +1,8 @@
 // SPDX-License-Identifier: GPL-2.0-only OR MIT
 /*
- * Per-architecture Tier-2 symbolic instruction lifters (x86_64, arm64, riscv64)
- * and Tier-1 generic MCInstrDesc register-def clobber fallback for verify_unwind.
+ * Per-architecture Tier-2 symbolic instruction lifters (x86_64, arm64, riscv64,
+ * s390x) and Tier-1 generic MCInstrDesc register-def clobber fallback for
+ * verify_unwind.
  */
 
 #include "verify_insn.hpp"
@@ -141,6 +142,11 @@ void clobberGenericDefs(AbsState &st, const MCInst &MI, const MCInstrDesc &Desc,
 				    d == 8 || d == 9 || (d >= 18 && d <= 27))
 					continue;
 				st.regs[d] = {VK_UNKNOWN, 0};
+			} else if (AS.llvm_arch == Triple::systemz) {
+				if ((d >= 6 && d <= 13) || d == 15 ||
+				    (d >= 24 && d <= 31))
+					continue;
+				st.regs[d] = {VK_UNKNOWN, 0};
 			}
 		}
 	}
@@ -836,6 +842,140 @@ static bool stepInstructionRiscv(AbsState &st, StringRef OpName,
 	return false;
 }
 
+/**
+ * stepInstructionSystemZ() - Tier-2 symbolic lifter for s390 64-bit (s390x / SystemZ)
+ * @st: Abstract register/stack state updated in place.
+ * @OpName: LLVM MC opcode name (e.g. "AGHI", "LAY", "STMG", "LMG", "LDGR").
+ * @ctx: Disassembled instruction context.
+ *
+ * Models s390 64-bit (s390x / SystemZ) prologue, epilogue, register saves
+ * (STG/STMG), restores (LG/LMG), frame-pointer setups, GPR<->FPR leaf register
+ * spills (LDGR/LGDR), and stack clash probe loops (LAY r14/r15 / LGR r15, r14).
+ *
+ * Return: true if @OpName was modeled; false to trigger generic clobbering.
+ */
+static bool stepInstructionSystemZ(AbsState &st, StringRef OpName,
+				   const InsnStepCtx &ctx)
+{
+	const MCInst &MI = ctx.MI;
+
+	auto evalBDX = [&](unsigned base_idx, unsigned disp_idx,
+			   unsigned index_idx) -> SymVal {
+		int base = ctx.regD(base_idx);
+		int index = ctx.regD(index_idx);
+		int64_t disp = (disp_idx < MI.getNumOperands() &&
+				MI.getOperand(disp_idx).isImm())
+				   ? MI.getOperand(disp_idx).getImm()
+				   : 0;
+
+		if (base >= 0 && index >= 0)
+			return addSymImm(addSymVals(ctx.getRegVal(st, base),
+						    ctx.getRegVal(st, index)),
+					 disp);
+		if (base >= 0)
+			return addSymImm(ctx.getRegVal(st, base), disp);
+		if (index >= 0)
+			return addSymImm(ctx.getRegVal(st, index), disp);
+		return {VK_CONST, disp};
+	};
+
+	if (OpName == "AGHI" || OpName == "AGFI") {
+		int dst = ctx.regD(0);
+		if (MI.getNumOperands() >= 3 && MI.getOperand(2).isImm()) {
+			int src = ctx.regD(1);
+			ctx.setRegVal(st, dst,
+				      addSymImm(ctx.getRegVal(st, src),
+						MI.getOperand(2).getImm()));
+			return true;
+		}
+		if (MI.getNumOperands() >= 2 && MI.getOperand(1).isImm()) {
+			ctx.setRegVal(st, dst,
+				      addSymImm(ctx.getRegVal(st, dst),
+						MI.getOperand(1).getImm()));
+			return true;
+		}
+	}
+	if (OpName == "LAY" || OpName == "LA") {
+		if (MI.getNumOperands() >= 4) {
+			int dst = ctx.regD(0);
+			ctx.setRegVal(st, dst, evalBDX(1, 2, 3));
+			return true;
+		}
+	}
+	if (OpName == "LGR" || OpName == "LDGR" || OpName == "LGDR") {
+		if (MI.getNumOperands() >= 2) {
+			int dst = ctx.regD(0), src = ctx.regD(1);
+			ctx.setRegVal(st, dst, ctx.getRegVal(st, src));
+			return true;
+		}
+	}
+	if (OpName == "STG") {
+		if (MI.getNumOperands() >= 4) {
+			int src = ctx.regD(0);
+			SymVal addr = evalBDX(1, 2, 3);
+			st.store(addr, ctx.getRegVal(st, src));
+			return true;
+		}
+	}
+	if (OpName == "LG") {
+		if (MI.getNumOperands() >= 4) {
+			int dst = ctx.regD(0);
+			SymVal addr = evalBDX(1, 2, 3);
+			ctx.setRegVal(st, dst, st.load(addr));
+			return true;
+		}
+	}
+	if (OpName == "STMG") {
+		if (MI.getNumOperands() >= 4 && MI.getOperand(3).isImm()) {
+			int rL = ctx.regD(0), rH = ctx.regD(1);
+			int base = ctx.regD(2);
+			int64_t disp = MI.getOperand(3).getImm();
+			SymVal base_val = ctx.getRegVal(st, base);
+			if (rL >= 0 && rH >= 0 && rL < 16 && rH < 16) {
+				int cur = rL;
+				int64_t off = disp;
+				while (true) {
+					st.store(addSymImm(base_val, off),
+						 ctx.getRegVal(st, cur));
+					off += 8;
+					if (cur == rH)
+						break;
+					cur = (cur + 1) % 16;
+				}
+				return true;
+			}
+		}
+	}
+	if (OpName == "LMG") {
+		if (MI.getNumOperands() >= 4 && MI.getOperand(3).isImm()) {
+			int rL = ctx.regD(0), rH = ctx.regD(1);
+			int base = ctx.regD(2);
+			int64_t disp = MI.getOperand(3).getImm();
+			SymVal base_val = ctx.getRegVal(st, base);
+			if (rL >= 0 && rH >= 0 && rL < 16 && rH < 16) {
+				int cur = rL;
+				int64_t off = disp;
+				while (true) {
+					ctx.setRegVal(st, cur,
+						      st.load(addSymImm(base_val, off)));
+					off += 8;
+					if (cur == rH)
+						break;
+					cur = (cur + 1) % 16;
+				}
+				return true;
+			}
+		}
+	}
+	/* The Linux syscall ABI only modifies the return value in %r2. */
+	if (OpName == "SVC") {
+		st.regs[2] = {VK_UNKNOWN, 0};
+		return true;
+	}
+
+	return false;
+}
+
 bool stepInstruction(AbsState &st, const MCInst &MI, StringRef OpName,
 		     const MCInstrDesc &Desc, const MCRegisterInfo &MCRI,
 		     const ArchSpec &AS, bool is_call, uint64_t NextPC,
@@ -851,6 +991,8 @@ bool stepInstruction(AbsState &st, const MCInst &MI, StringRef OpName,
 		handled = stepInstructionArm64(st, OpName, ctx);
 	else if (AS.llvm_arch == Triple::riscv64)
 		handled = stepInstructionRiscv(st, OpName, ctx);
+	else if (AS.llvm_arch == Triple::systemz)
+		handled = stepInstructionSystemZ(st, OpName, ctx);
 
 	if (!handled)
 		clobberGenericDefs(st, MI, Desc, MCRI, AS, is_call);
@@ -893,3 +1035,61 @@ void normalizeRiscvControlFlow(const MCInst &MI, StringRef OpName,
 		is_call = true;
 	}
 }
+
+/**
+ * normalizeSystemZControlFlow() - Classify SystemZ SVC and mask-based branches
+ */
+void normalizeSystemZControlFlow(const MCInst &MI, StringRef OpName,
+				 const MCInstrDesc &Desc,
+				 bool &is_ret_or_ind_jump,
+				 bool &is_uncond_branch, bool &is_cond_branch,
+				 bool &is_barrier, bool &is_call)
+{
+	/*
+	 * LLVM flags SVC as call, but the Linux syscall ABI preserves all
+	 * registers except the return value in %r2 (see stepInstructionSystemZ).
+	 */
+	if (OpName == "SVC") {
+		is_call = false;
+		return;
+	}
+
+	/*
+	 * Conditional indirect branches/returns (e.g. BRAsmE/ber %r14, BAsmE)
+	 * set isIndirectBranch() without isBarrier(); they fall through when
+	 * not taken, so do not terminate the CFG walk.
+	 */
+	if (Desc.isIndirectBranch() && !Desc.isBarrier())
+		is_ret_or_ind_jump = false;
+
+	/*
+	 * bcr 15, %r0 (0x07 0xf0) decodes as BR with Reg == 0 and is a NOP.
+	 */
+	if (OpName == "BR" && MI.getNumOperands() >= 1 &&
+	    MI.getOperand(0).isReg() && MI.getOperand(0).getReg() == 0) {
+		is_ret_or_ind_jump = false;
+		is_barrier = false;
+		return;
+	}
+
+	/*
+	 * Handle mask-encoded BCR / BRC / BRCL opcodes directly if decoded.
+	 */
+	if ((OpName == "BCR" || OpName == "BCRAsm") &&
+	    MI.getNumOperands() >= 2 && MI.getOperand(0).isImm() &&
+	    MI.getOperand(1).isReg()) {
+		int64_t m1 = MI.getOperand(0).getImm();
+		bool r2_zero = MI.getOperand(1).getReg() == 0;
+
+		is_ret_or_ind_jump = (m1 == 15 && !r2_zero);
+		is_barrier = is_ret_or_ind_jump;
+	} else if ((OpName == "BRC" || OpName == "BRCAsm" ||
+		    OpName == "BRCL" || OpName == "BRCLAsm") &&
+		   MI.getNumOperands() >= 1 && MI.getOperand(0).isImm()) {
+		int64_t m1 = MI.getOperand(0).getImm();
+
+		is_uncond_branch = (m1 == 15);
+		is_cond_branch = (m1 > 0 && m1 < 15);
+		is_barrier = (m1 == 15);
+	}
+}
diff --git a/tools/unwind/verify_unwind.cpp b/tools/unwind/verify_unwind.cpp
index 0cc8d364e5b7..0a7c869eb641 100644
--- a/tools/unwind/verify_unwind.cpp
+++ b/tools/unwind/verify_unwind.cpp
@@ -47,28 +47,33 @@ using namespace llvm::object;
  * @Obj: Parsed LLVM ObjectFile under inspection.
  * @Out: Output &struct ArchSpec populated on success.
  *
- * Return: true if @Obj targets a supported architecture (x86_64, aarch64, or
- * riscv64); false otherwise.
+ * Return: true if @Obj targets a supported architecture (x86_64, aarch64,
+ * riscv64, or systemz); false otherwise.
  */
 static bool getArchSpec(const ObjectFile &Obj, ArchSpec &Out)
 {
 	auto A = Obj.getArch();
 	if (A == Triple::x86_64) {
-		Out = {Triple::x86_64, "x86_64-unknown-linux-gnu", "",
+		Out = {Triple::x86_64, "x86_64-unknown-linux-gnu", "", "",
 		       {0, 8, 7, 6, 16}, 8, true};
 		return true;
 	}
 	if (A == Triple::aarch64) {
-		Out = {Triple::aarch64, "aarch64-unknown-linux-gnu",
+		Out = {Triple::aarch64, "aarch64-unknown-linux-gnu", "",
 		       "+all", {0, 8, 31, 29, 30}, 0, false};
 		return true;
 	}
 	if (A == Triple::riscv64) {
-		Out = {Triple::riscv64, "riscv64-unknown-linux-gnu",
+		Out = {Triple::riscv64, "riscv64-unknown-linux-gnu", "",
 		       "+m,+a,+f,+d,+c,+zicsr,+zifencei",
 		       {0, 8, 2, 8, 1}, 0, false};
 		return true;
 	}
+	if (A == Triple::systemz && Obj.is64Bit()) {
+		Out = {Triple::systemz, "s390x-unknown-linux-gnu", "z17", "",
+		       {-160, 8, 15, 11, 14}, 160, false};
+		return true;
+	}
 	return false;
 }
 
@@ -726,7 +731,7 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 	std::unique_ptr<MCAsmInfo> MAI(
 		TheTarget->createMCAsmInfo(*MCRI, AS.triple_str, MCOpts));
 	std::unique_ptr<MCSubtargetInfo> STI(
-		TheTarget->createMCSubtargetInfo(AS.triple_str, "",
+		TheTarget->createMCSubtargetInfo(AS.triple_str, AS.cpu,
 						 AS.features));
 	std::unique_ptr<MCInstrInfo> MCII(TheTarget->createMCInstrInfo());
 	if (!MAI || !STI || !MCII) {
diff --git a/tools/unwind/verify_unwind.hpp b/tools/unwind/verify_unwind.hpp
index 192d5487a28f..1927cb36ea6a 100644
--- a/tools/unwind/verify_unwind.hpp
+++ b/tools/unwind/verify_unwind.hpp
@@ -45,17 +45,23 @@ struct VerifyOptions {
  * struct ArchSpec - Target architecture parameters for LLVM MC and kernel CFI
  * @llvm_arch: LLVM Triple::ArchType identifier.
  * @triple_str: Target triple passed to LLVM TargetRegistry / MCDisassembler.
+ * @cpu: Subtarget CPU name passed to LLVM MC (e.g. "z17" on s390x, which
+ *       decodes only instructions supported by the selected CPU level); empty
+ *       for the generic CPU.
  * @features: Subtarget feature string enabling ISA extensions in disassembly
  *            (e.g. PAC/BTI on AArch64, compressed RVC on RISC-V).
  * @karch: Kernel DWARF register mapping passed to kernel/unwind/dwarf_cfi.c.
- * @entry_cfa_off: Byte offset from entry SP to caller's SP (8 on x86_64 where
- *                 CALL pushes the 8-byte return address; 0 on arm64/riscv64).
+ * @entry_cfa_off: Byte offset from entry SP to the CFA (8 on x86_64 where
+ *                 CALL pushes the 8-byte return address; 160 on s390x, the
+ *                 size of the caller-provided register save area; 0 on
+ *                 arm64/riscv64).
  * @ra_on_entry_stack: True if the return address starts at *(entry_SP + 0)
  *                     rather than in @karch.ra_reg.
  */
 struct ArchSpec {
 	llvm::Triple::ArchType llvm_arch;
 	const char *triple_str;
+	const char *cpu;
 	const char *features;
 	dwarf_cfi_arch karch;
 	int32_t entry_cfa_off;
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
