Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80224606A690
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 06:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P8CEG9Mh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Jl2wYRut
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2UpmhXuIOZLHtkjl5yCGdYv781PALpy1+RZSOIjUi50=; b=P8CEG9MhWiTNaq4b/rL5D+AFif
	zR0AOyXlTSQFbpLB7kukveoSeNqj4XKeCaCSlHDXvVDVfwYut9nffsNTGNZJPp5szY9qtQbCdhyJ0
	uqDDVlzGMw3HD17rZ88/za3kSKdIuu2flXAHd3L0ReY/JxhG2bdRij6EGx0d+kNVaFupnq/VG10AR
	e2ktm250Gv5RT/IO6xQvwXMGs3EpMzh2dFalO7odxRGzTT6rvx4JNOJGHunenDDyXWKKOSe9VAStn
	tPCJO0zNc39sawyZERfMpFT66oDpEnfHf4pJOMhyDz+kEByoVXiW6clBxAN2OjcD1YNZtYBAg8yPv
	OjIrPEaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xap5U-00000008Kfs-2awi;
	Tue, 08 Dec 2026 06:54:08 +0000
Received: from out30-110.freemail.mail.aliyun.com ([115.124.30.110])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xap5M-00000008KY9-2egr
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 06:54:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796712838; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=2A9V2exbnBgPswvDOvyTu8fZ+pzZT9SXFXdNepbTpHk=;
	b=Jl2wYRutf3kXAo32aSuaP3Dyg8fE3MGyn2xPkXm8Ss+2eGY82Jbxs3USXsy/OFnvUEvP8/t1m35uDnFsP8c9k8DRQaFdTocrXIoI3AZJZPiOp/djM1NlT5++VTCHN7Jy22Bx529ZL0aHQJbhg3sSMlXHfqdsdI2MJIDQwWPRXzg=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R211e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=xueshuai@linux.alibaba.com;NM=1;PH=DS;RN=27;SR=0;TI=SMTPD_---0XGgbJSv_1796712835;
Received: from localhost.localdomain(mailfrom:xueshuai@linux.alibaba.com fp:SMTPD_---0XGgbJSv_1796712835 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 14:53:56 +0800
From: Shuai Xue <xueshuai@linux.alibaba.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Miroslav Benes <mbenes@suse.cz>,
	Petr Mladek <pmladek@suse.com>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Song Liu <song@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@rivosinc.com>,
	Song Shuai <suagrfillet@gmail.com>,
	Marcos Paulo de Souza <mpdesouza@suse.com>,
	Martin Kaiser <martin@kaiser.cx>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Wang Han <wanghan@linux.alibaba.com>,
	linux-riscv@lists.infradead.org,
	live-patching@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 07/13] riscv: ftrace: maintain valid frame records in ftrace_caller and return_to_handler
Date: Tue,  8 Dec 2026 14:53:17 +0800
Message-ID: <20261208065323.35358-8-xueshuai@linux.alibaba.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208065323.35358-1-xueshuai@linux.alibaba.com>
References: <20261208065323.35358-1-xueshuai@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_225400_889904_E336BDE4 
X-CRM114-Status: GOOD (  10.54  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Frame-pointer unwinding across RISC-V ftrace trampolines currently loses
frames or reads uninitialized stack memory:

  * In ftrace_caller() (mcount-dyn.S), SAVE_ABI_REGS saves the traced
    function PC (t0), return address (ra), and caller frame pointer (s0)
    into struct __arch_ftrace_regs without creating stack frame records
    or updating s0.  Any ftrace callback called from ftrace_caller()
    therefore links directly to the traced function's caller fp, causing
    stack unwinders (including reliable unwinding for livepatch) to
    silently skip both the traced function and its immediate caller.

  * In return_to_handler() (mcount.S), SAVE_RET_ABI_STATE allocates
    FREGS_SIZE_ON_STACK bytes, writes only ra, s0, a0, and a1 at low
    offsets, and sets s0 = sp + FREGS_SIZE_ON_STACK.  The 16 bytes at
    s0 - 16 are never initialized, so unwinding from inside
    ftrace_return_to_handler() reads uninitialized stack memory as a
    struct frame_record.

Fix both trampolines:

  1. Modelled on arm64's ftrace_caller(), reserve space for two frame
     records above struct __arch_ftrace_regs in SAVE_ABI_REGS: one for
     the traced callsite ({s0, ra}) and one for ftrace_caller ({fp, t0}),
     and point s0 at ftrace_caller's frame record.  Keep FREGS_S0(sp)
     holding the original caller s0 and restore both s0 and sp in
     RESTORE_ABI_REGS.

  2. Drop the bogus s0 adjustment in SAVE_RET_ABI_STATE so s0 continues
     to point at the caller's valid frame record (matching arm64's
     return_to_handler()), and export return_to_handler_end so the
     reliable unwinder can identify tasks currently executing inside
     return_to_handler().

Signed-off-by: Shuai Xue <xueshuai@linux.alibaba.com>
---
 arch/riscv/include/asm/ftrace.h |  4 ++++
 arch/riscv/kernel/mcount-dyn.S  | 24 ++++++++++++++++++++----
 arch/riscv/kernel/mcount.S      |  2 +-
 3 files changed, 25 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/include/asm/ftrace.h b/arch/riscv/include/asm/ftrace.h
index e5026cd8f022f..7a6f3bcc4bec3 100644
--- a/arch/riscv/include/asm/ftrace.h
+++ b/arch/riscv/include/asm/ftrace.h
@@ -239,4 +239,8 @@ static inline void arch_ftrace_set_direct_caller(struct ftrace_regs *fregs, unsi
 
 #endif /* CONFIG_DYNAMIC_FTRACE */
 
+#if !defined(__ASSEMBLER__) && defined(CONFIG_FUNCTION_GRAPH_TRACER)
+extern void return_to_handler_end(void);
+#endif
+
 #endif /* _ASM_RISCV_FTRACE_H */
diff --git a/arch/riscv/kernel/mcount-dyn.S b/arch/riscv/kernel/mcount-dyn.S
index 26c55fba8fec7..e39d6e0145c91 100644
--- a/arch/riscv/kernel/mcount-dyn.S
+++ b/arch/riscv/kernel/mcount-dyn.S
@@ -71,7 +71,13 @@
 *
 * Here is the layout of stack for your reference.
 *
-* PT_SIZE_ON_STACK  ->  +++++++++
+* orig sp           ->  +++++++++
+*                       +  ra   + --+ // callsite frame record (caller ra)
+*                       +  s0   + --+ // callsite frame record (caller fp)
+*  s0 (new fp)      ->  +++++++++
+*                       +  t0   + --+ // ftrace_caller frame record (traced pc)
+*                       +  fp   + --+ // ftrace_caller frame record (callsite fp)
+*                       +++++++++
 *                       + ..... +
 *                       + a0-a7 + --++++-> ftrace_caller saved
 *                       + t1    + --++++-> direct tramp address
@@ -82,7 +88,7 @@
 *                       +++++++++
 **/
 	.macro SAVE_ABI_REGS
-	addi	sp, sp, -FREGS_SIZE_ON_STACK
+	addi	sp, sp, -(FREGS_SIZE_ON_STACK + 4 * SZREG)
 	REG_S	t0,  FREGS_EPC(sp)
 	REG_S	x1,  FREGS_RA(sp)
 	REG_S	x8,  FREGS_S0(sp)
@@ -104,8 +110,18 @@
 	REG_S	x16, FREGS_A6(sp)
 	REG_S	x17, FREGS_A7(sp)
 	mv	a0, sp
-	addi	a0, a0, FREGS_SIZE_ON_STACK
+	addi	a0, a0, FREGS_SIZE_ON_STACK + 4 * SZREG
 	REG_S	a0, FREGS_SP(sp)	// Put original SP on stack
+	/*
+	 * Create frame records for the traced function callsite and
+	 * ftrace_caller so stack unwinding from ftrace callbacks sees
+	 * both the traced function (t0) and its caller (ra, s0).
+	 */
+	REG_S	x8, (FREGS_SIZE_ON_STACK + 2 * SZREG)(sp)
+	REG_S	x1, (FREGS_SIZE_ON_STACK + 3 * SZREG)(sp)
+	REG_S	a0, (FREGS_SIZE_ON_STACK + 0 * SZREG)(sp)
+	REG_S	t0, (FREGS_SIZE_ON_STACK + 1 * SZREG)(sp)
+	addi	s0, sp, FREGS_SIZE_ON_STACK + 2 * SZREG
 	.endm
 
 	.macro RESTORE_ABI_REGS
@@ -130,7 +146,7 @@
 	REG_L	x16, FREGS_A6(sp)
 	REG_L	x17, FREGS_A7(sp)
 
-	addi	sp, sp, FREGS_SIZE_ON_STACK
+	addi	sp, sp, FREGS_SIZE_ON_STACK + 4 * SZREG
 	.endm
 
 	.macro PREPARE_ARGS
diff --git a/arch/riscv/kernel/mcount.S b/arch/riscv/kernel/mcount.S
index da4a4000e57ea..779f16772dc41 100644
--- a/arch/riscv/kernel/mcount.S
+++ b/arch/riscv/kernel/mcount.S
@@ -31,7 +31,6 @@
 	REG_S	s0, FREGS_S0(sp)
 	REG_S	a0, FREGS_A0(sp)
 	REG_S	a1, FREGS_A1(sp)
-	addi	s0, sp, FREGS_SIZE_ON_STACK
 	.endm
 
 	.macro RESTORE_ABI_STATE
@@ -76,6 +75,7 @@ SYM_FUNC_START(return_to_handler)
 	mv	a2, a0
 	RESTORE_RET_ABI_STATE
 	jalr	a2
+SYM_INNER_LABEL(return_to_handler_end, SYM_L_GLOBAL)
 SYM_FUNC_END(return_to_handler)
 #endif
 
-- 
2.39.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
