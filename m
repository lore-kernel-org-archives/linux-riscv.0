Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87469606A322
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 05:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UsNLwKxa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BbNT1puU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=o1aZUuMUMV2345ttgg4pjKsjqfTBmd0nm6RPRwIvP/Y=; b=UsNLwKxaBQtrSQZ9sFvVf9c74R
	e99p/qCgPD62QHwN6Uzs1TD5DK0mG6cqTXbXTNRAya561Z6K4nOcXh7FQC+7TlvKIfStRYibhi1aG
	gXhL5ZPN1OHwbkWHIUpKQxUcagzsz4qjkQP+pwI1XRqj0PyhwJ4wuV/09bghLf/sLNyTAnDSb02/D
	/ue9g2/aGpfzcWHzjy0Zxnuh4SvA9k2AjNbg1uFlep++ZdHTrT8AWcYbmZzlGWvX2AG0IoWP3asbc
	dMJypvofRw/GfKuPGa+7TB4JN8XuVDV8W6UxzSeQppweigL99orNcdyVGGsV3VhTN36XzNelCiSZ7
	ekcxUq7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhdF-0000000CVE8-0OOH;
	Wed, 16 Dec 2026 05:32:53 +0000
Received: from mail-dy1-x1347.google.com ([2607:f8b0:4864:20::1347])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhd4-0000000CV15-37fd
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 05:32:44 +0000
Received: by mail-dy1-x1347.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso2089395eec.1
        for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 21:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399161; x=1798003961; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eKkbEZ+l1PWyrbTdOZ1ijvPGeqOYpGjip2G40DM7h8M=;
        b=BbNT1puURg+TYumm0enk+yIAe54fJI0Oa+1JvF6DqnRzqdnvKlr8tL0IowRLQfKl5x
         hhOFGg6Fpaa3ZTEpg3eeyyIUNw7mIOTVotjVLyUiAt8+WSJZFJlG6+oIUCWn1jlhKX/X
         phYhzHM19NWLZZCEdcNczAodaAMmSjUdlHVYT1WRfXrpGi9WTBQmixDvMfVH9VGMDBUv
         YcccHf+BDsBejl9Cu1+LWdx93YGGlQUbhvjrtWZI6xc5W7J0Hja+AVMIr+J7r1ULMHkh
         qt6UKLKFthT608jIyPBbddd1DA4kQXL1D9UOkf0c87z9w3wtB5j2DKTXMIl37G6HTHVF
         bWuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399161; x=1798003961;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eKkbEZ+l1PWyrbTdOZ1ijvPGeqOYpGjip2G40DM7h8M=;
        b=DL8RiBxbfz/lXrCtkU7qJOoQHPWhvHK+hDI8C478OsIednOWkyKfbCecUBQ9kscGui
         4KGt85hdtCS7JCuOyEozJ2LiRPxhqY3Ls0hL+3xjXt0FarnBqqUy842lOKqVizIG1jNa
         NYx0auXx5GyZKQA2uA89KaU5MOn74oI3WtAiyotKp69q+9jkfZb5LGri1at10meBpU8M
         OkmnRPZ5tsru9o2wosFteH8Gl9cDlDYBkJme7nok7xK1x1MvWmQkHzLw2gG0nFH73HoB
         yDaM3WSvfaT1ZtXGE3gEgzJJJ/7zUM1geTBM3SxHsUBOTprN6NEsraBze5iYkgmNQvQG
         ZGmA==
X-Forwarded-Encrypted: i=1; AL+hErFUfRa9iMLqvqq03t7AH/7Vbqk1qBoS3a993TMdEMROaQh3htLV0oB73ZzRgUrUlO2Ecr7AgcxFfoT7Rg==@lists.infradead.org
X-Gm-Message-State: AB4q+uF6yoF8YWPiPe6f9vzyeziHdR/Pxngxty6I+Z/OXLi6+78KMkLz
	4MRZWaiXGn0wUy4NDUxfrdBGvyUH8DcL0/CmcTepfVbfTLyYE82AxrZBGp3Xhsy0TZjYSJ9cIdx
	cSMEKgU6BuQ==
X-Received: from dycnb2.prod.google.com ([2002:a05:7301:b02:b0:386:9be5:2d95])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:547:b0:383:71a:2b14
 with SMTP id 5a478bee46e88-38a540bcd56mr2323067eec.10.1797399160703; Tue, 15
 Dec 2026 21:32:40 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:16 -0800
In-Reply-To: <20261216053228.145757-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216053228.145757-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216053228.145757-5-irogers@google.com>
Subject: [RFC PATCH v5 04/16] unwind_user: Support register rule for SP, FP
 and RA
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com, 
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org, arnd@arndb.de, 
	linux-arch@vger.kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_213243_044152_65DCC45D 
X-CRM114-Status: GOOD (  29.59  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jens Remus <jremus@linux.ibm.com>

The minimal DWARF CFI interpreter parses DW_CFA_register and records
DWARF_CFI_RULE_REGISTER with the source register number in sp_reg,
fp_reg, and ra_reg.  On s390, GCC may emit such rules in leaf functions,
where it saves call-saved GPRs in FPRs (SP, FP, and RA can all be
affected).  Without unwinder support, the walk stops at these frames,
which are often the topmost frame of a sample.

A register rule refers to the value of a register in the interrupted
context.  That value is only known in the topmost frame and in a frame
interrupted by a signal, and only if the architecture provides it.

Let an architecture extend the register state in struct unwind_user_state
by defining ARCH_UNWIND_USER_REGS in the new <asm/unwind_user_types.h>.
By default it comprises SP, FP, and RA, which are tracked across frames.
Any other register is only valid while the new regs_valid flag is set,
which is cleared after each unwind step.  The register state is also
available as struct unwind_user_regs, so that architectures can validate
its layout.

Add the unwind_user_init_regs() architecture hook to populate the
register state from pt_regs when unwinding starts.  The default
populates SP, FP, and RA using the existing hooks and does not set
regs_valid.  Add the unwind_user_get_reg() architecture hook to read
a DWARF register from the register state.  The default stub returns
-EINVAL, so register rules are rejected if the hook is not implemented,
and there is no functional change for existing architectures.

In unwind_user_next_common(), handle UNWIND_USER_REG_REGISTER for SP,
FP, and RA by resolving the value via unwind_user_get_reg() when
state->regs_valid is set.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
[irogers: rebased onto v4: add UNWIND_USER_REG_REGISTER and
 {sp,fp,ra}_reg to struct unwind_user_frame, translate them in
 kernel/unwind/user_cfi.c, degrade unresolvable FP register rules to
 fp = 0 so walks on architectures without unwind_user_get_reg() are not
 truncated, and guard unwind_user_init_regs() with CONFIG_UNWIND_USER so
 architectures without user_stack_pointer() such as m68k continue to build]

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS                             |  1 +
 include/asm-generic/Kbuild              |  1 +
 include/asm-generic/unwind_user_types.h |  5 +++
 include/linux/unwind_user.h             | 50 +++++++++++++++++++++++++
 include/linux/unwind_user_types.h       | 46 +++++++++++++++++++++--
 kernel/unwind/user.c                    | 21 +++++++++--
 kernel/unwind/user_cfi.c                | 16 +++++---
 7 files changed, 126 insertions(+), 14 deletions(-)
 create mode 100644 include/asm-generic/unwind_user_types.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 38fdab4554c6..aa5ea0090cb6 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29280,6 +29280,7 @@ USERSPACE STACK UNWINDING
 M:	Josh Poimboeuf <jpoimboe@kernel.org>
 M:	Steven Rostedt <rostedt@goodmis.org>
 S:	Maintained
+F:	include/asm-generic/unwind_user*.h
 F:	include/linux/unwind*.h
 F:	kernel/unwind/
 
diff --git a/include/asm-generic/Kbuild b/include/asm-generic/Kbuild
index b7a388bef6ea..25088bf67ad4 100644
--- a/include/asm-generic/Kbuild
+++ b/include/asm-generic/Kbuild
@@ -62,6 +62,7 @@ mandatory-y += topology.h
 mandatory-y += trace_clock.h
 mandatory-y += uaccess.h
 mandatory-y += unwind_user.h
+mandatory-y += unwind_user_types.h
 mandatory-y += vdso/clocksource.h
 mandatory-y += vdso/vsyscall.h
 mandatory-y += vermagic.h
diff --git a/include/asm-generic/unwind_user_types.h b/include/asm-generic/unwind_user_types.h
new file mode 100644
index 000000000000..f568b82e52cd
--- /dev/null
+++ b/include/asm-generic/unwind_user_types.h
@@ -0,0 +1,5 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_GENERIC_UNWIND_USER_TYPES_H
+#define _ASM_GENERIC_UNWIND_USER_TYPES_H
+
+#endif /* _ASM_GENERIC_UNWIND_USER_TYPES_H */
diff --git a/include/linux/unwind_user.h b/include/linux/unwind_user.h
index 677c6048f891..1aef51052976 100644
--- a/include/linux/unwind_user.h
+++ b/include/linux/unwind_user.h
@@ -84,6 +84,56 @@ static inline bool unwind_user_link_register(struct pt_regs *regs,
 #define unwind_user_link_register unwind_user_link_register
 #endif
 
+#ifndef unwind_user_init_regs
+/**
+ * unwind_user_init_regs() - Default initialization of the register state
+ * @state: Unwind state to populate.
+ * @regs: User-mode register state.
+ *
+ * Populate @state->sp, @state->fp, and, if the architecture has a link
+ * register, @state->ra from @regs, and set @state->sp_valid and
+ * @state->ra_valid accordingly.
+ *
+ * An architecture that defines ARCH_UNWIND_USER_REGS to provide more than the
+ * default registers must override this to populate all of them and to set
+ * @state->regs_valid.
+ */
+static inline void unwind_user_init_regs(struct unwind_user_state *state,
+					 struct pt_regs *regs)
+{
+#ifdef CONFIG_UNWIND_USER
+	state->sp = user_stack_pointer(regs);
+	state->sp_valid = true;
+	state->fp = unwind_user_frame_pointer(regs);
+	state->ra_valid = unwind_user_link_register(regs, &state->ra);
+#endif
+}
+
+#define unwind_user_init_regs unwind_user_init_regs
+#endif
+
+#ifndef unwind_user_get_reg
+/**
+ * unwind_user_get_reg() - Default stub for architectures without register rules
+ * @state: Current user unwind state.
+ * @val: Output register value.
+ * @regnum: DWARF register number.
+ *
+ * Used to resolve register rules in a frame whose register state is valid
+ * (@state->regs_valid), e.g. on s390 where GPRs may be saved in FPRs in leaf
+ * functions.
+ *
+ * Return: -EINVAL on architectures that do not support register rules.
+ */
+static inline int unwind_user_get_reg(struct unwind_user_state *state,
+				      unsigned long *val, unsigned int regnum)
+{
+	return -EINVAL;
+}
+
+#define unwind_user_get_reg unwind_user_get_reg
+#endif
+
 #ifndef unwind_user_strip_pac
 /**
  * unwind_user_strip_pac() - Default no-op PAC stripping helper
diff --git a/include/linux/unwind_user_types.h b/include/linux/unwind_user_types.h
index 1e14c3739ecd..9d8b705b41b0 100644
--- a/include/linux/unwind_user_types.h
+++ b/include/linux/unwind_user_types.h
@@ -3,8 +3,10 @@
 #define _LINUX_UNWIND_USER_TYPES_H
 
 #include <linux/bits.h>
+#include <linux/stddef.h>
 #include <linux/types.h>
 #include <linux/unwind_dwarf_cfi.h>
+#include <asm/unwind_user_types.h>
 
 struct mm_struct;
 
@@ -72,6 +74,7 @@ enum unwind_user_cfa_rule {
  * @UNWIND_USER_REG_FP_OFFSET: Saved relative to FP at *(FP + off).
  * @UNWIND_USER_REG_SP_OFFSET: Saved relative to SP at *(SP + off).
  * @UNWIND_USER_REG_VAL_OFFSET: Value is CFA + off; only used for SP.
+ * @UNWIND_USER_REG_REGISTER: Saved in another register (DW_CFA_register).
  * @UNWIND_USER_REG_UNDEFINED: Explicitly undefined (marks bottom of stack for
  *                             RA, or untracked/zeroed for FP).
  */
@@ -81,6 +84,7 @@ enum unwind_user_reg_rule {
 	UNWIND_USER_REG_FP_OFFSET,
 	UNWIND_USER_REG_SP_OFFSET,
 	UNWIND_USER_REG_VAL_OFFSET,
+	UNWIND_USER_REG_REGISTER,
 	UNWIND_USER_REG_UNDEFINED,
 };
 
@@ -96,8 +100,14 @@ enum unwind_user_reg_rule {
  * @ra_off: Byte offset used to load saved RA when @ra_rule is an offset rule.
  * @cfa_rule: CFA computation mode (&enum unwind_user_cfa_rule).
  * @sp_rule: Recovery rule for SP (&enum unwind_user_reg_rule).
+ * @sp_reg: DWARF register number holding saved SP when @sp_rule is
+ *          %UNWIND_USER_REG_REGISTER.
  * @fp_rule: Recovery rule for FP (&enum unwind_user_reg_rule).
+ * @fp_reg: DWARF register number holding saved FP when @fp_rule is
+ *          %UNWIND_USER_REG_REGISTER.
  * @ra_rule: Recovery rule for RA (&enum unwind_user_reg_rule).
+ * @ra_reg: DWARF register number holding saved RA when @ra_rule is
+ *          %UNWIND_USER_REG_REGISTER.
  * @ra_signed: True if the recovered RA carries an AArch64 PAC signature.
  */
 struct unwind_user_frame {
@@ -108,8 +118,11 @@ struct unwind_user_frame {
 	s32 ra_off;
 	u8 cfa_rule;
 	u8 sp_rule;
+	u8 sp_reg;
 	u8 fp_rule;
+	u8 fp_reg;
 	u8 ra_rule;
+	u8 ra_reg;
 	bool ra_signed;
 };
 
@@ -151,10 +164,23 @@ struct unwind_user_cfi_table {
 
 #define UNWIND_USER_MAX_SIGNALS	4U
 
+/*
+ * ARCH_UNWIND_USER_REGS - Member declarations of struct unwind_user_regs
+ *
+ * An architecture may define this in <asm/unwind_user_types.h> to extend the
+ * register state, e.g. to provide all registers an unwind rule can refer to.
+ * Must include sp, fp, and ra, which the generic code accesses, and which
+ * may alias other members.
+ *
+ * The register state is populated by unwind_user_init_regs() and, in a frame
+ * interrupted by a signal, by unwind_user_sigreturn().
+ */
+
 /**
  * struct unwind_user_state - Iteration state for a user-space stack walk
  * @ip: Current frame's user instruction pointer.
- * @sp: Current frame's user stack pointer.
+ * @sp: Current frame's user stack pointer (part of &struct unwind_user_regs
+ *      @regs, which architectures may extend via ARCH_UNWIND_USER_REGS).
  * @fp: Current frame's user frame pointer.
  * @ra: Link register value for leaf/topmost frames when @ra_valid is true.
  * @ws: User word size in bytes (4 for compat 32-bit tasks, 8 for 64-bit tasks).
@@ -165,6 +191,9 @@ struct unwind_user_cfi_table {
  * @sp_valid: True if @sp holds the exact stack pointer of the current frame;
  *            false after an architectural FP step that only establishes a lower
  *            bound on the caller's SP.
+ * @regs_valid: True if all registers of @regs hold their values at the time
+ *              the current frame was interrupted, i.e. for the topmost frame
+ *              and for a frame interrupted by a signal.
  * @signal: True if the current frame was entered from a signal trampoline, so
  *          @ip points directly at the interrupted instruction rather than
  *          immediately after a call instruction.
@@ -173,15 +202,24 @@ struct unwind_user_cfi_table {
  */
 struct unwind_user_state {
 	unsigned long				ip;
-	unsigned long				sp;
-	unsigned long				fp;
-	unsigned long				ra;
+#ifdef ARCH_UNWIND_USER_REGS
+	/* private: */
+	struct_group_tagged(unwind_user_regs, regs, ARCH_UNWIND_USER_REGS);
+	/* public: */
+#else
+	struct_group_tagged(unwind_user_regs, regs,
+		unsigned long			sp;
+		unsigned long			fp;
+		unsigned long			ra;
+	);
+#endif
 	unsigned int				ws;
 	enum unwind_user_type			current_type;
 	unsigned int				available_types;
 	unsigned int				nr_signals;
 	bool					ra_valid;
 	bool					sp_valid;
+	bool					regs_valid;
 	bool					signal;
 	bool					topmost;
 	bool					done;
diff --git a/kernel/unwind/user.c b/kernel/unwind/user.c
index 16ba2246c38b..37d806d38001 100644
--- a/kernel/unwind/user.c
+++ b/kernel/unwind/user.c
@@ -183,6 +183,11 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 		if (!add_user_off(cfa, frame->sp_off, state->ws, &sp))
 			return -EINVAL;
 		break;
+	case UNWIND_USER_REG_REGISTER:
+		if (!state->regs_valid ||
+		    unwind_user_get_reg(state, &sp, frame->sp_reg))
+			return -EINVAL;
+		break;
 	default:
 		if (unwind_user_read_reg(state, frame->sp_rule, cfa,
 					 frame->sp_off, &sp))
@@ -211,6 +216,11 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 			return -EINVAL;
 		ra = state->ra;
 		break;
+	case UNWIND_USER_REG_REGISTER:
+		if (!state->regs_valid ||
+		    unwind_user_get_reg(state, &ra, frame->ra_reg))
+			return -EINVAL;
+		break;
 	case UNWIND_USER_REG_UNDEFINED:
 		state->done = true;
 		return -ENOENT;
@@ -232,6 +242,11 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 	case UNWIND_USER_REG_SAME:
 		fp = state->fp;
 		break;
+	case UNWIND_USER_REG_REGISTER:
+		if (!state->regs_valid ||
+		    unwind_user_get_reg(state, &fp, frame->fp_reg))
+			fp = 0;
+		break;
 	case UNWIND_USER_REG_UNDEFINED:
 		fp = 0;
 		break;
@@ -249,6 +264,7 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 		state->nr_signals++;
 	state->signal = signal;
 	state->ra_valid = false;
+	state->regs_valid = false;
 	state->topmost = false;
 	return 0;
 }
@@ -351,15 +367,12 @@ static int unwind_user_start(struct unwind_user_state *state)
 		state->available_types |= UNWIND_USER_TYPE_FP;
 
 	state->ip = instruction_pointer(regs);
-	state->sp = user_stack_pointer(regs);
-	state->fp = unwind_user_frame_pointer(regs);
-	state->ra_valid = unwind_user_link_register(regs, &state->ra);
 	state->ws = unwind_user_word_size(regs);
 	if (!state->ws) {
 		state->done = true;
 		return -EINVAL;
 	}
-	state->sp_valid = true;
+	unwind_user_init_regs(state, regs);
 	state->topmost = true;
 
 	return 0;
diff --git a/kernel/unwind/user_cfi.c b/kernel/unwind/user_cfi.c
index 18600554b74b..857e5a86681d 100644
--- a/kernel/unwind/user_cfi.c
+++ b/kernel/unwind/user_cfi.c
@@ -524,6 +524,8 @@ static enum unwind_user_reg_rule cfi_to_user_reg_rule(u8 reg_rule)
 		return UNWIND_USER_REG_SP_OFFSET;
 	case DWARF_CFI_RULE_VAL_OFFSET:
 		return UNWIND_USER_REG_VAL_OFFSET;
+	case DWARF_CFI_RULE_REGISTER:
+		return UNWIND_USER_REG_REGISTER;
 	default:
 		return UNWIND_USER_REG_UNDEFINED;
 	}
@@ -611,16 +613,15 @@ int unwind_user_next_cfi(struct unwind_user_state *state,
 	}
 
 	/*
-	 * Generic user unwinding tracks SP, FP, and default RA rather than
-	 * arbitrary GPRs. Reject unsupported CFA/SP/RA rules so callers may
-	 * fall back to FP, while degrading FP REGISTER rules to UNDEFINED
-	 * (fp = 0) to avoid truncating an otherwise valid walk.
+	 * Reject unsupported CFA, SP, and RA rules so callers may fall back to
+	 * FP. Register rules for SP, FP, and RA are forwarded to
+	 * unwind_user_next_common(), which resolves them via
+	 * unwind_user_get_reg() when state->regs_valid is set (and degrades
+	 * unresolvable FP register rules to fp = 0).
 	 */
 	if (row.cfa_rule == DWARF_CFI_CFA_UNDEFINED ||
 	    row.cfa_rule == DWARF_CFI_CFA_REGISTER ||
-	    row.sp_rule == DWARF_CFI_RULE_REGISTER ||
 	    row.sp_rule == DWARF_CFI_RULE_UNDEFINED ||
-	    row.ra_rule == DWARF_CFI_RULE_REGISTER ||
 	    row.ra_rule == DWARF_CFI_RULE_VAL_OFFSET)
 		return -EINVAL;
 
@@ -632,8 +633,11 @@ int unwind_user_next_cfi(struct unwind_user_state *state,
 		.ra_off		= row.ra_off,
 		.cfa_rule	= cfi_to_user_cfa_rule(row.cfa_rule),
 		.sp_rule	= cfi_to_user_reg_rule(row.sp_rule),
+		.sp_reg		= row.sp_reg,
 		.fp_rule	= cfi_to_user_reg_rule(row.fp_rule),
+		.fp_reg		= row.fp_reg,
 		.ra_rule	= cfi_to_user_reg_rule(row.ra_rule),
+		.ra_reg		= row.ra_reg,
 		.ra_signed	= row.ra_signed,
 	};
 	*out_signal = row.signal;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
