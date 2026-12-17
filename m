Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34740606A320
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 05:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2PQNABVV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ChUwF3Yn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=e+I5kRdpq57Nc3JhFg3oq6AW6e3jtqv1zVAHwPbKtjw=; b=2PQNABVViBiwyorNMU+xOWRPgI
	lmPEs8I7Mn09dloTCpJtFtiPKx094oW3IKc5A7hzrfNn7/fXgcq6xveVCZFfVtWP0XBeqTWi0RPX8
	6FL1AkyehX19sfGBG8N8sCL30EuH+TTEHJSK/Xac9mBGumlZc9WKifrjoW1IRCz/+AzcgIfUj8dlx
	pmrdeKfbFT1/yyTQYM160tSmUuz/q52OXlYU651X3gDGgBOpPKj1L0OewUT3Xkn0WPW97tIjdsqn7
	4hbPdJtC6CsTUXBuptmlOU+D5G+RmDn9abNk7g2QvmtKQ+KJNglRBhvaD3OH2OdPkmgXRHUrwt5Jc
	q11WK+rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4L3-0000000FmiZ-3V0G;
	Thu, 17 Dec 2026 05:47:37 +0000
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4Kz-0000000FmYQ-0SPZ
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 05:47:34 +0000
Received: by mail-dy1-x1346.google.com with SMTP id 5a478bee46e88-38355b03cb8so344681eec.0
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 21:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486451; x=1798091251; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jClTi09UYo5bauo5G716G4Rj1zbWlurn/9zEFcB18XQ=;
        b=ChUwF3YnoYstEEMP6+kQ8L8zzaVlLSzmSrd3rtjnGpmOovE48CQklAqgeW5cvcVGIH
         NR+/YeAE7YwmfgIRY+iioEHm9PQ2DhVlf4mN8IDF/O7J/B28qyB3RwrZ015KfdjNy+SR
         XVYT3tpzOLe5C+rMV831ydiMdeCRRNGi1y78KF4pfQEqjnEeEp4+N7yl9Mq4m1JOTpc5
         bATsFwWokDF6bjRLnaXNF/yjvXPbp3Dx9zMDaQ7/7iCm7rld+fSOW81Ee9B8bKcawz8F
         0azGdxEXlCI6t7o+5og1f2C7MJVHnAsTXR5FPwEqeGi6UgPscTYJrQDJ63zuR1WHmx/H
         eebw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486451; x=1798091251;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jClTi09UYo5bauo5G716G4Rj1zbWlurn/9zEFcB18XQ=;
        b=r1kJaaeILXV/7LtK2Vrrf1pYeR9YkYtnUx1O9OfSUr/8bNB5R3NijXqjjC9Kcv32K9
         lH9V3fEwLbMgND1rsRhFcVXf2pDKW/PrvzJhomqtWYXSSh3YGsDyQPRei7BWZ3k+pdTL
         ErGTwdaWAOp2x4JDFrtPl0FE3FBJjxvHTur2qP65/VAC2dc5BZvdyoCFUvkkSe7i8CE7
         KubNfDECFoQObGkRXlDTrKTTOHAs/HRvhQTZ2QYjwV+02zyqGw+dhyaqNnsSV4WTFDZS
         kcSCMHiEf/Nu2qr0hvNlG0evtkLm9UNGvt4HiUACA8/YreTkXgLJieR4H+KMhba+bciC
         cazA==
X-Forwarded-Encrypted: i=1; AL+hErFO/keRKJttU7kjxYQdnYZ/bO3XK6D/20PcpEzU6+V7nHDlGVuttPKjLufVQcbEJmJ14aW+NNlpqszY7g==@lists.infradead.org
X-Gm-Message-State: AB4q+uEdLS6QOMPHTQslRj4p2ZtKTO9wGeYSV6+upiHCjTrrJi0PHvPF
	dxCUZnFl7rzESmLuklr1wdwx15KwUR6FsjgVKaGlkNtIz1cAf9SAvC+d984LKzltONSGA6ThFiG
	0kTcfJ8X/QQ==
X-Received: from dycrm18.prod.google.com ([2002:a05:693c:2a12:b0:38a:6edf:5fc7])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:2d97:b0:386:a8a1:9855
 with SMTP id 5a478bee46e88-38a7221518emr952988eec.1.1797486451018; Wed, 16
 Dec 2026 21:47:31 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:27 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-13-irogers@google.com>
Subject: [RFC PATCH v6 12/15] s390: unwind_user: Add lazy FPU save and Spectre
 v1 guard
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_214733_171675_A11288A5 
X-CRM114-Status: GOOD (  19.46  )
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

Refine the s390 Minimal DWARF CFI user unwinder in two ways:

1. Defer saving user FPU registers lazily:
   Most user callchains never evaluate an FPR DW_CFA_register rule.
   Track whether state->fprs was populated via a new fprs_valid flag in
   ARCH_UNWIND_USER_REGS: unwind_user_init_regs() only copies GPRs and
   clears fprs_valid, while unwind_user_get_reg() calls
   save_user_fpu_regs() on demand if a DWARF FPR (16..31) is actually
   requested for the topmost frame.  unwind_user_sigreturn() copies the
   validated gprs and fprs arrays from _sigregs directly into state and
   sets state->fprs_valid = true (avoiding zero-initializing regs on
   every non-signal frame or copying uninitialized struct padding) so
   signal-interrupted frames read the saved signal context rather than
   the signal handler's live FPU state.

2. Harden unwind_user_get_reg() GPR indexing against Spectre v1:
   The DWARF register number passed to unwind_user_get_reg() originates
   from untrusted user .eh_frame bytecode (u8, 0..255). Clamp @regnum
   with array_index_nospec(regnum, ARRAY_SIZE(state->gprs)) before
   indexing state->gprs[] so speculative execution past the bounds check
   cannot read past the end of state->gprs[] (the FPR path already masks
   bits 0..3 into 0..15).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/s390/include/asm/unwind_user.h       | 34 +++++++++++++++--------
 arch/s390/include/asm/unwind_user_types.h | 10 +++++--
 arch/s390/kernel/signal.c                 |  5 ++--
 3 files changed, 33 insertions(+), 16 deletions(-)

diff --git a/arch/s390/include/asm/unwind_user.h b/arch/s390/include/asm/unwind_user.h
index f172b988396f..94e81a92dce3 100644
--- a/arch/s390/include/asm/unwind_user.h
+++ b/arch/s390/include/asm/unwind_user.h
@@ -7,8 +7,8 @@
 #include <linux/array_size.h>
 #include <linux/build_bug.h>
 #include <linux/errno.h>
+#include <linux/nospec.h>
 #include <linux/sched.h>
-#include <linux/sched/task_stack.h>
 #include <linux/stddef.h>
 #include <linux/string.h>
 #include <linux/unwind_dwarf_cfi.h>
@@ -41,19 +41,15 @@ static inline int unwind_user_word_size(struct pt_regs *regs)
  *
  * Copy all GPRs, which includes the SP (r15), the preferred frame pointer
  * (r11), and the link register (r14).  s390 has no HAVE_UNWIND_USER_FP, but
- * CFI may define the CFA relative to r11.  Also copy all FPRs, which requires
- * saving the user FPU state.  GCC saves call-saved GPRs in FPRs in leaf
- * functions.
+ * CFI may define the CFA relative to r11.  FPRs are saved lazily in
+ * unwind_user_get_reg() only when a leaf function actually references an FPR
+ * via DW_CFA_register.
  */
 static inline void unwind_user_init_regs(struct unwind_user_state *state,
 					 struct pt_regs *regs)
 {
-	int i;
-
 	memcpy(state->gprs, regs->gprs, sizeof(state->gprs));
-	save_user_fpu_regs();
-	for (i = 0; i < ARRAY_SIZE(state->fprs); i++)
-		state->fprs[i] = current->thread.ufpu.vxrs[i].high;
+	state->fprs_valid = false;
 	state->sp_valid = true;
 	state->ra_valid = true;
 	state->regs_valid = true;
@@ -94,14 +90,21 @@ static inline bool unwind_user_cfi_arch(unsigned int ws,
  * @regnum: DWARF register number (0..15 GPRs, 16..31 FPRs).
  *
  * Resolves register rules in the topmost frame and in a frame interrupted by
- * a signal.  GCC saves call-saved GPRs in FPRs in leaf functions.
+ * a signal.  GCC saves call-saved GPRs in FPRs in leaf functions; for the
+ * topmost frame, user FPU state is flushed lazily on first FPR lookup.
  *
  * Return: 0 on success, or -EINVAL for an unsupported register number.
  */
 static inline int unwind_user_get_reg(struct unwind_user_state *state,
 				      unsigned long *val, unsigned int regnum)
 {
-	if (regnum <= 15) {
+	if (regnum < ARRAY_SIZE(state->gprs)) {
+		/*
+		 * @regnum originates from untrusted user .eh_frame bytecode;
+		 * clamp it before indexing @state->gprs to prevent Spectre v1
+		 * speculative out-of-bounds reads.
+		 */
+		regnum = array_index_nospec(regnum, ARRAY_SIZE(state->gprs));
 		*val = state->gprs[regnum];
 		return 0;
 	}
@@ -111,12 +114,19 @@ static inline int unwind_user_get_reg(struct unwind_user_state *state,
 		/*
 		 * Convert the DWARF FPR number (16..31) to the FPR number
 		 * (0..15): rotate the lower three bits left, keep bit 3.
+		 * The explicit bitmasks keep @fpr unconditionally in 0..15
+		 * even under speculation.
 		 */
 		fpr  = (regnum & 3) << 1;
 		fpr |= (regnum & 4) >> 2;
 		fpr |= (regnum & 8);
 
-		*val = state->fprs[fpr];
+		if (state->fprs_valid) {
+			*val = state->fprs[fpr];
+		} else {
+			save_user_fpu_regs();
+			*val = current->thread.ufpu.vxrs[fpr].high;
+		}
 		return 0;
 	}
 	return -EINVAL;
diff --git a/arch/s390/include/asm/unwind_user_types.h b/arch/s390/include/asm/unwind_user_types.h
index f9bbc5446142..7238624e58c4 100644
--- a/arch/s390/include/asm/unwind_user_types.h
+++ b/arch/s390/include/asm/unwind_user_types.h
@@ -2,13 +2,18 @@
 #ifndef _ASM_S390_UNWIND_USER_TYPES_H
 #define _ASM_S390_UNWIND_USER_TYPES_H
 
+#include <linux/types.h>
+
 /*
  * Register state of the interrupted context: All GPRs and FPRs, to resolve
  * register rules, such as CFA in r1 with stack clash protection, or call-saved
  * GPRs saved in other GPRs or in FPRs in leaf functions.
  *
  * The SP (r15), preferred FP (r11), and RA (r14) alias their GPR.  The FPRs
- * are in hardware order, i.e. not in DWARF register order.
+ * are in hardware order, i.e. not in DWARF register order.  @fprs_valid is
+ * false for the topmost frame so user FPU state is only saved lazily if an
+ * FPR register rule is actually evaluated, and true after signal-frame
+ * recovery where @fprs was copied from user _sigregs.
  */
 #define ARCH_UNWIND_USER_REGS				\
 	union {						\
@@ -21,6 +26,7 @@
 			unsigned long sp;		\
 		};					\
 	};						\
-	unsigned long fprs[16];
+	unsigned long fprs[16];				\
+	bool fprs_valid;
 
 #endif /* _ASM_S390_UNWIND_USER_TYPES_H */
diff --git a/arch/s390/kernel/signal.c b/arch/s390/kernel/signal.c
index f01dac397239..51c3e6ccaf0b 100644
--- a/arch/s390/kernel/signal.c
+++ b/arch/s390/kernel/signal.c
@@ -531,7 +531,6 @@ bool unwind_user_sigreturn(struct unwind_user_state *state)
 
 	BUILD_BUG_ON(sizeof(regs.gprs) != sizeof(sr->regs.gprs));
 	BUILD_BUG_ON(sizeof(regs.fprs) != sizeof(sr->fpregs.fprs));
-	BUILD_BUG_ON(sizeof(regs) != sizeof(regs.gprs) + sizeof(regs.fprs));
 	if (get_user(ip, &sr->regs.psw.addr) ||
 	    copy_from_user(regs.gprs, &sr->regs.gprs, sizeof(regs.gprs)) ||
 	    copy_from_user(regs.fprs, &sr->fpregs.fprs, sizeof(regs.fprs)))
@@ -541,7 +540,9 @@ bool unwind_user_sigreturn(struct unwind_user_state *state)
 		goto bad_sigframe;
 
 	state->ip = ip;
-	state->regs = regs;
+	memcpy(state->gprs, regs.gprs, sizeof(regs.gprs));
+	memcpy(state->fprs, regs.fprs, sizeof(regs.fprs));
+	state->fprs_valid = true;
 	state->ra_valid = true;
 	state->sp_valid = true;
 	state->regs_valid = true;
-- 
2.98.0.rc1.299.g237ac43ce3-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
