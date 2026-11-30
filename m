Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E22606A320
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 22:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R072BTER;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=brvpU+Kn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=93uUojbXd1bibvALyHUK2VSFcevLPhmYfwJi/2I82Us=; b=R072BTERu5U2FEsS6Uu+X9z6Ib
	PYmxrUREtoOKT/splPohfeypbqCS5Qy1IJQ3bENOXrufKHGZDcgwTfYN/2zHRG6BDZdB3ewgm4Ely
	wBJ3Ctf1ddoOuep5zZYQ/cn2O5q7bblWKBFr8D2wtnNy+9J9MeJ7iFwUBvs0JJbIdlQMM8bpfoaq1
	BAGuuhLnc6yhkhLynjUX7EornD9C+nTtKpU/LAED3w+JWy/Wamt/k7LLEPWXlM7cSgbiKAzJFsojD
	uTw/Yc2xOZoLUwluz2YveYEtJd3RetAcZJ3Y7L4WQJBJ5+wSIkouU5DlLf5rqmg+FcRA87D5/z3Tn
	Tz9+6hIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9SK-00000005wik-2QPm;
	Mon, 30 Nov 2026 22:02:40 +0000
Received: from mail-oi1-x232.google.com ([2607:f8b0:4864:20::232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9SH-00000005whZ-36y2
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 22:02:39 +0000
Received: by mail-oi1-x232.google.com with SMTP id 5614622812f47-53ec92375d2so6710332b6e.1
        for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 14:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tenstorrent.com; s=google; t=1796076156; x=1796680956; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cWCiffmQ4OxK1Za+5rpDX5McVehyNdiDqjdHDTZIcfA=;
        b=brvpU+Knm7vF+Cb1+96O0fc0Xx+AoIqxSV27Nv2OeYfbvMwKQouscEWE/Cvhm1YJtL
         c+liUd0CnmMSQKEuGTKksc6iD5HNHZYIEXfzB2JHbQGtPtX7FPU1wu9iXv2UvN8rIb+W
         hQgi/NTel402Eai8P8rosYv6aTLdhr8r88ugeAuGseAS61z8Nm03eTQi/jqD672gGGwQ
         758BZtV7wZfIWbkC6D2e0F2AtOgHhuSMh2DsiBY2gF+dUidxwNripZADf8+O90ngYf3n
         isuAp5VoWsehL/b9u2FNWX7itOJB/t3mgBTXsoj5nk7cXdAvrYOmq0WkpZMEYPIZSb3y
         tQmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076156; x=1796680956;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cWCiffmQ4OxK1Za+5rpDX5McVehyNdiDqjdHDTZIcfA=;
        b=nurTONrELXCRCG9rfi3cQ+ZsjqOzmnpCNeCvcwDaIiVAWSut1PKjnT+hahHSdBjypU
         9HbSGXT7GsXd4mbipwxtwgA64PVcxtDaiu+nDK67gXC0z3f21/CFWd7fjuE+gaj0iLpV
         1/MAmRDsIw9qGZ93Kwp0HK3ONbkrKsqaISsUO+NXwda0m4cuAcOdirBXOfW7Xxxn5Qm7
         3AEIceRYXMEBN0Ql+MAOF+bfZVycm/EroYmla1SgQ1Ie6Ksy3m1kx5RcX9E0N1USIeMc
         EBkvbNhn25rWavvuzRHF79B/Os3xIm9IGJEvQXgLlKPiHmORfTdxgfpQ1IAnsIGe6Y9R
         KaBw==
X-Forwarded-Encrypted: i=1; AL+hErHsbZrOYi0V/vGeQrYPXd3P6GS40Jesy/LFWk2C4r5xQva3Ay2zUQwveyG2iF/Nq+C725phH1sfZILo9A==@lists.infradead.org
X-Gm-Message-State: APuU4Z8okMfZ2nNe6t6xsP658Hlvb2nvoi45ETeTM9W1VSNfRHoGWssk
	kte5d6LPA+082mdK3pnCBuaUIfVBQWjB08a+SB+Lw1WIdqyfkM2OkEdE5aQGIpUXEfw=
X-Gm-Gg: AZFdTZdSJyNRz4oQBTnAgJQCnrn2xr8HUWcrW70JXsrOE09Eg404UG/OCmc0Hwf4/kt
	JROQjtotCSls7Var/rBHEMppXG0dRwwvYUH3mROKvgAckE2bU69UxnDk1b56iOPHsVC9QBGC2H+
	51Fac//T+fyDjlMipA+IalyMJRsQBc6tKHlo4l6frQWdrLMeDn5G1f7PMLmDcEOP7Qv/q7jpYoT
	5GBs7k1q60Z9BMPH60ZIjLh7g8/KyW4awisHzeAHjFUpNAbWhw3mxoTFrTljMSLGsNFW69xICEn
	gE+432LRad8GRoAWyW3AAmo/FAXg8xVJbv4FgYWrgKifn8HyUGPnxQfrUUFaXm7tRB7DcrdZnwq
	TWoq+6ne5yNwHFUFgm4+WtPs2ZNyuRGZBfZJtt9b+ThLUsnTVqX/aoZXmYfQ4+aXj3YV+TxZPoN
	8AhPDguNmV4eQs80cnyOU3Lkl8lnU40oY4CoGjL1FEiAbd6ON44XTS4t/ZwZU4mvDoG6yimr7mP
	u4yQeP6Zh+3IIJsxYX14DdtVCmF3bqLTtTLvX100Z0vXDZe6y63laQBlp/r5iOo1L7kXcmahNeu
	wTNcxl8OV/y755XFEdYaz7c7JQ8r/ANFrbefWzroXikOPHR8R6Z2B8tL5JX2CKuagms=
X-Received: by 2002:a05:6808:4f09:b0:4b9:a8ac:479 with SMTP id 5614622812f47-57a0a517207mr37485713b6e.23.1796076155593;
        Mon, 30 Nov 2026 14:02:35 -0800 (PST)
Received: from lima-default.tail89d63.ts.net ([12.55.13.134])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a347636b9sm26166911b6e.7.2026.11.30.14.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:02:34 -0800 (PST)
From: Andy Chiu <tchiu@tenstorrent.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Oleg Nesterov <oleg@redhat.com>,
	Andy Chiu <andybnac@gmail.com>,
	Eric Biggers <ebiggers@google.com>,
	linux-riscv@lists.infradead.org
Cc: Andy Chiu <tchiu@tenstorrent.com>,
	Guobin Zhang <guobin.zhang@intel.com>,
	dfustini@oss.tenstorrent.com,
	greentime.hu@sifive.com,
	Anup Patel <anup@brainfault.org>,
	Charlie Jenkins <thecharlesjenkins@gmail.com>,
	Kaiwen Xue <kaiwenx@rivosinc.com>,
	Deepak Gupta <debug@rivosinc.com>,
	Sergey Matyukevich <geomatsi@gmail.com>,
	Drew Fustini <fustini@kernel.org>,
	Yicong Yang <yang.yicong@picoheart.com>,
	Ivy Lopez <skunkolee@gmail.com>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Troy Mitchell <troy.mitchell@linux.dev>,
	Jisheng Zhang <jszhang@kernel.org>,
	Conor Dooley <conor.dooley@microchip.com>,
	Zong Li <zong.li@sifive.com>,
	Nam Cao <namcao@linutronix.de>,
	Samuel Holland <samuel.holland@sifive.com>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Yunhui Cui <cuiyunhui@bytedance.com>,
	Yong-Xuan Wang <yongxuan.wang@sifive.com>,
	Andrew Jones <andrew.jones@linux.dev>,
	Zishun Yi <vulab@iscas.ac.cn>
Subject: [PATCH v1] riscv: fix missed update on an interrupted RMW of regs->status
Date: Mon, 30 Nov 2026 16:01:57 -0600
Message-ID: <20261130220217.2422005-1-tchiu@tenstorrent.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_140237_903802_7CE7F205 
X-CRM114-Status: GOOD (  19.30  )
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

Before this patch, preempt_disable is not enough to protect the SR_FS
update in signal handling. As kernel-mode vector, which also update
regs->status, is allowed in softirq context and it can come right after
serving an interrupt.

Move SR_FS and SR_VS into its own separate field in pt_regs so that
RMW of SR_FS does not need to carry the same synchronization primitive
as non-atomic update of SR_VS. Also, export vendor's alternative macros
so that they can be reused in assembly code.

CC: Guobin Zhang <guobin.zhang@intel.com>
Fixes: 956895b9d8f7 ("riscv: vector: make Vector always available for softirq context")
Signed-off-by: Andy Chiu <tchiu@tenstorrent.com>
---
 arch/riscv/include/asm/csr.h                  |  9 +++
 arch/riscv/include/asm/ptrace.h               |  2 +
 arch/riscv/include/asm/switch_to.h            | 10 ++--
 arch/riscv/include/asm/vector.h               | 30 ++--------
 arch/riscv/include/asm/vendor_extensions.h    | 18 +++---
 .../include/asm/vendor_extensions/thead.h     | 10 +++-
 arch/riscv/kernel/asm-offsets.c               |  2 +
 arch/riscv/kernel/entry.S                     | 57 ++++++++++++++++++-
 arch/riscv/kernel/kernel_mode_vector.c        |  2 +-
 arch/riscv/kernel/process.c                   |  1 +
 10 files changed, 99 insertions(+), 42 deletions(-)

diff --git a/arch/riscv/include/asm/csr.h b/arch/riscv/include/asm/csr.h
index 621f84d1898f..71c7fd9d8f26 100644
--- a/arch/riscv/include/asm/csr.h
+++ b/arch/riscv/include/asm/csr.h
@@ -27,6 +27,14 @@
 #define SR_ELP		SR_SPELP
 #endif
 
+#define SR_OFF		_AC(0x00000000, UL)
+#define SR_INITIAL	_AC(0x00000001, UL)
+#define SR_CLEAN	_AC(0x00000002, UL)
+#define SR_DIRTY	_AC(0x00000003, UL)
+#define SR_VS_THEAD_SHIFT		23
+#define SR_VS_SHIFT			9
+#define SR_FS_SHIFT			13
+
 #define SR_FS		_AC(0x00006000, UL) /* Floating-point Status */
 #define SR_FS_OFF	_AC(0x00000000, UL)
 #define SR_FS_INITIAL	_AC(0x00002000, UL)
@@ -52,6 +60,7 @@
 #define SR_XS_DIRTY	_AC(0x00018000, UL)
 
 #define SR_FS_VS	(SR_FS | SR_VS) /* Vector and Floating-Point Unit */
+#define SR_FS_VS_THEAD	(SR_FS | SR_VS_THEAD)
 
 #ifndef CONFIG_64BIT
 #define SR_SD		_AC(0x80000000, UL) /* FS/VS/XS dirty */
diff --git a/arch/riscv/include/asm/ptrace.h b/arch/riscv/include/asm/ptrace.h
index addc8188152f..a56498055218 100644
--- a/arch/riscv/include/asm/ptrace.h
+++ b/arch/riscv/include/asm/ptrace.h
@@ -49,6 +49,8 @@ struct pt_regs {
 	unsigned long t6;
 	/* Supervisor/Machine CSRs */
 	unsigned long status;
+	u8 sr_vs;
+	u8 sr_fs;
 	unsigned long badaddr;
 	unsigned long cause;
 	/* a0 value before the syscall */
diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/switch_to.h
index 970f89935f0e..61588f7b03cf 100644
--- a/arch/riscv/include/asm/switch_to.h
+++ b/arch/riscv/include/asm/switch_to.h
@@ -22,21 +22,19 @@ extern void __fstate_restore(struct task_struct *restore_from);
 
 static inline void __fstate_clean(struct pt_regs *regs)
 {
-	regs->status = (regs->status & ~SR_FS) | SR_FS_CLEAN;
+	regs->sr_fs = SR_CLEAN;
 }
 
 static inline void fstate_off(struct task_struct *task,
 			      struct pt_regs *regs)
 {
-	preempt_disable();
-	regs->status = (regs->status & ~SR_FS) | SR_FS_OFF;
-	preempt_enable();
+	regs->sr_fs = SR_FS_OFF;
 }
 
 static inline void fstate_save_preempt_off(struct task_struct *task,
 					   struct pt_regs *regs)
 {
-	if ((regs->status & SR_FS) == SR_FS_DIRTY) {
+	if (regs->sr_fs == SR_DIRTY) {
 		__fstate_save(task);
 		__fstate_clean(regs);
 	}
@@ -45,7 +43,7 @@ static inline void fstate_save_preempt_off(struct task_struct *task,
 static inline void fstate_restore_preempt_off(struct task_struct *task,
 					      struct pt_regs *regs)
 {
-	if ((regs->status & SR_FS) != SR_FS_OFF) {
+	if (regs->sr_fs != SR_OFF) {
 		__fstate_restore(task);
 		__fstate_clean(regs);
 	}
diff --git a/arch/riscv/include/asm/vector.h b/arch/riscv/include/asm/vector.h
index 3381a535abb4..5ac50d138da2 100644
--- a/arch/riscv/include/asm/vector.h
+++ b/arch/riscv/include/asm/vector.h
@@ -22,24 +22,6 @@
 #include <asm/vendor_extensions.h>
 #include <asm/vendor_extensions/thead.h>
 
-#define __riscv_v_vstate_or(_val, TYPE) ({				\
-	typeof(_val) _res = _val;					\
-	if (has_xtheadvector()) \
-		_res = (_res & ~SR_VS_THEAD) | SR_VS_##TYPE##_THEAD;	\
-	else								\
-		_res = (_res & ~SR_VS) | SR_VS_##TYPE;			\
-	_res;								\
-})
-
-#define __riscv_v_vstate_check(_val, TYPE) ({				\
-	bool _res;							\
-	if (has_xtheadvector()) \
-		_res = ((_val) & SR_VS_THEAD) == SR_VS_##TYPE##_THEAD;	\
-	else								\
-		_res = ((_val) & SR_VS) == SR_VS_##TYPE;		\
-	_res;								\
-})
-
 extern unsigned long riscv_v_vsize;
 int riscv_v_setup_vsize(void);
 bool insn_is_vector(u32 insn_buf);
@@ -87,27 +69,27 @@ static __always_inline bool has_xtheadvector(void)
 
 static inline void __riscv_v_vstate_clean(struct pt_regs *regs)
 {
-	regs->status = __riscv_v_vstate_or(regs->status, CLEAN);
+	regs->sr_vs = SR_CLEAN;
 }
 
 static inline void __riscv_v_vstate_dirty(struct pt_regs *regs)
 {
-	regs->status = __riscv_v_vstate_or(regs->status, DIRTY);
+	regs->sr_vs = SR_DIRTY;
 }
 
 static inline void riscv_v_vstate_off(struct pt_regs *regs)
 {
-	regs->status = __riscv_v_vstate_or(regs->status, OFF);
+	regs->sr_vs = SR_OFF;
 }
 
 static inline void riscv_v_vstate_on(struct pt_regs *regs)
 {
-	regs->status = __riscv_v_vstate_or(regs->status, INITIAL);
+	regs->sr_vs = SR_INITIAL;
 }
 
 static inline bool riscv_v_vstate_query(struct pt_regs *regs)
 {
-	return !__riscv_v_vstate_check(regs->status, OFF);
+	return !!(regs->sr_vs);
 }
 
 static __always_inline void riscv_v_enable(void)
@@ -311,7 +293,7 @@ static inline void riscv_v_vstate_discard(struct pt_regs *regs)
 static inline void riscv_v_vstate_save(struct __riscv_v_ext_state *vstate,
 				       struct pt_regs *regs)
 {
-	if (__riscv_v_vstate_check(regs->status, DIRTY)) {
+	if (regs->sr_vs == SR_DIRTY) {
 		__riscv_v_vstate_save(vstate, vstate->datap);
 		__riscv_v_vstate_clean(regs);
 	}
diff --git a/arch/riscv/include/asm/vendor_extensions.h b/arch/riscv/include/asm/vendor_extensions.h
index b00149be2627..ff8815e87013 100644
--- a/arch/riscv/include/asm/vendor_extensions.h
+++ b/arch/riscv/include/asm/vendor_extensions.h
@@ -6,6 +6,15 @@
 #ifndef _ASM_VENDOR_EXTENSIONS_H
 #define _ASM_VENDOR_EXTENSIONS_H
 
+/*
+ * The alternatives need some way of distinguishing between vendor extensions
+ * and errata. Incrementing all of the vendor extension keys so they are at
+ * least 0x8000 accomplishes that.
+ */
+#define RISCV_VENDOR_EXT_ALTERNATIVES_BASE	0x8000
+
+#ifndef __ASSEMBLER__
+
 #include <asm/cpufeature.h>
 
 #include <linux/array_size.h>
@@ -32,13 +41,6 @@ extern struct riscv_isa_vendor_ext_data_list *riscv_isa_vendor_ext_list[];
 
 extern const size_t riscv_isa_vendor_ext_list_size;
 
-/*
- * The alternatives need some way of distinguishing between vendor extensions
- * and errata. Incrementing all of the vendor extension keys so they are at
- * least 0x8000 accomplishes that.
- */
-#define RISCV_VENDOR_EXT_ALTERNATIVES_BASE	0x8000
-
 #define VENDOR_EXT_ALL_CPUS			-1
 
 bool __riscv_isa_vendor_extension_available(int cpu, unsigned long vendor, unsigned int bit);
@@ -95,4 +97,6 @@ static __always_inline bool riscv_cpu_has_vendor_extension_unlikely(const unsign
 	return __riscv_isa_vendor_extension_available(cpu, vendor, ext);
 }
 
+#endif /* !__ASSEMBLER__ */
+
 #endif /* _ASM_VENDOR_EXTENSIONS_H */
diff --git a/arch/riscv/include/asm/vendor_extensions/thead.h b/arch/riscv/include/asm/vendor_extensions/thead.h
index e85c75b3b340..bab7f952f651 100644
--- a/arch/riscv/include/asm/vendor_extensions/thead.h
+++ b/arch/riscv/include/asm/vendor_extensions/thead.h
@@ -4,13 +4,15 @@
 
 #include <asm/vendor_extensions.h>
 
-#include <linux/types.h>
-
 /*
  * Extension keys must be strictly less than RISCV_ISA_VENDOR_EXT_MAX.
  */
 #define RISCV_ISA_VENDOR_EXT_XTHEADVECTOR		0
 
+#ifndef __ASSEMBLER__
+
+#include <linux/types.h>
+
 extern struct riscv_isa_vendor_ext_data_list riscv_isa_vendor_ext_list_thead;
 
 #ifdef CONFIG_RISCV_ISA_VENDOR_EXT_THEAD
@@ -44,4 +46,6 @@ static inline void disable_xtheadvector(void) { }
 #define THEAD_VLB_V_V16T0		".long	0x012028807\n\t"
 #define THEAD_VLB_V_V24T0		".long	0x012028c07\n\t"
 
-#endif
+#endif /* !__ASSEMBLER__ */
+
+#endif /* _ASM_RISCV_VENDOR_EXTENSIONS_THEAD_H */
diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/asm-offsets.c
index a75f0cfea1e9..0cb413569538 100644
--- a/arch/riscv/kernel/asm-offsets.c
+++ b/arch/riscv/kernel/asm-offsets.c
@@ -128,6 +128,8 @@ void asm_offsets(void)
 	OFFSET(PT_GP, pt_regs, gp);
 	OFFSET(PT_ORIG_A0, pt_regs, orig_a0);
 	OFFSET(PT_STATUS, pt_regs, status);
+	OFFSET(PT_SR_VS, pt_regs, sr_vs);
+	OFFSET(PT_SR_FS, pt_regs, sr_fs);
 	OFFSET(PT_BADADDR, pt_regs, badaddr);
 	OFFSET(PT_CAUSE, pt_regs, cause);
 
diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
index 628b85e3915a..8da33dc16278 100644
--- a/arch/riscv/kernel/entry.S
+++ b/arch/riscv/kernel/entry.S
@@ -16,6 +16,9 @@
 #include <asm/thread_info.h>
 #include <asm/asm-offsets.h>
 #include <asm/errata_list.h>
+#include <asm/vendorid_list.h>
+#include <asm/vendor_extensions.h>
+#include <asm/vendor_extensions/thead.h>
 #include <linux/sizes.h>
 
 	.section .irqentry.text, "ax"
@@ -125,6 +128,42 @@
 		CONFIG_RISCV_USER_CFI)
 .endm
 
+/*
+ * xtheadvector keeps its VS field at a different position in sstatus than
+ * standard RVV. The helpers below pick the right encoding at boot.
+ */
+.macro li_sr_sum_fs_vs reg
+	ALTERNATIVE(__stringify(li \reg, SR_SUM | SR_FS_VS),
+		__stringify(li \reg, SR_SUM | SR_FS_VS_THEAD; nop),
+		THEAD_VENDOR_ID,
+		RISCV_VENDOR_EXT_ALTERNATIVES_BASE + RISCV_ISA_VENDOR_EXT_XTHEADVECTOR,
+		CONFIG_RISCV_ISA_V)
+.endm
+
+.macro li_sr_fs_vs reg
+	ALTERNATIVE(__stringify(li \reg, SR_FS_VS),
+		__stringify(li \reg, SR_FS_VS_THEAD; nop),
+		THEAD_VENDOR_ID,
+		RISCV_VENDOR_EXT_ALTERNATIVES_BASE + RISCV_ISA_VENDOR_EXT_XTHEADVECTOR,
+		CONFIG_RISCV_ISA_V)
+.endm
+
+.macro srli_sr_vs rd, rs
+	ALTERNATIVE(__stringify(srli \rd, \rs, SR_VS_SHIFT),
+		__stringify(srli \rd, \rs, SR_VS_THEAD_SHIFT),
+		THEAD_VENDOR_ID,
+		RISCV_VENDOR_EXT_ALTERNATIVES_BASE + RISCV_ISA_VENDOR_EXT_XTHEADVECTOR,
+		CONFIG_RISCV_ISA_V)
+.endm
+
+.macro slli_sr_vs rd, rs
+	ALTERNATIVE(__stringify(slli \rd, \rs, SR_VS_SHIFT),
+		__stringify(slli \rd, \rs, SR_VS_THEAD_SHIFT),
+		THEAD_VENDOR_ID,
+		RISCV_VENDOR_EXT_ALTERNATIVES_BASE + RISCV_ISA_VENDOR_EXT_XTHEADVECTOR,
+		CONFIG_RISCV_ISA_V)
+.endm
+
 SYM_CODE_START(handle_exception)
 	/*
 	 * If coming from userspace, preserve the user thread pointer and load
@@ -178,7 +217,7 @@ SYM_CODE_START(handle_exception)
 	 * Disable the FPU/Vector to detect illegal usage of floating point
 	 * or vector in kernel space.
 	 */
-	li t0, SR_SUM | SR_FS_VS
+	li_sr_sum_fs_vs t0
 #ifdef CONFIG_64BIT
 	li t1, SR_ELP
 	or t0, t0, t1
@@ -187,6 +226,9 @@ SYM_CODE_START(handle_exception)
 	REG_L s0, TASK_TI_USER_SP(tp)
 	csrrc s1, CSR_STATUS, t0
 	save_userssp s2, s1
+	li_sr_fs_vs t0
+	and t2, t0, s1
+	xor s1, t2, s1
 	csrr s2, CSR_EPC
 	csrr s3, CSR_TVAL
 	csrr s4, CSR_CAUSE
@@ -197,6 +239,12 @@ SYM_CODE_START(handle_exception)
 	REG_S s3, PT_BADADDR(sp)
 	REG_S s4, PT_CAUSE(sp)
 	REG_S s5, PT_TP(sp)
+	srli_sr_vs t3, t2
+	srli t2, t2, SR_FS_SHIFT
+	andi  t2, t2, SR_DIRTY
+	andi  t3, t3, SR_DIRTY
+	sb t3, PT_SR_VS(sp)
+	sb t2, PT_SR_FS(sp)
 
 	/*
 	 * Set the scratch register to 0, so that if a recursive exception
@@ -303,6 +351,13 @@ SYM_CODE_START_NOALIGN(ret_from_exception)
 	REG_L  a2, PT_EPC(sp)
 	REG_SC x0, a2, PT_EPC(sp)
 
+	lb t0, PT_SR_VS(sp)
+	lb t1, PT_SR_FS(sp)
+	slli_sr_vs t0, t0
+	slli t1, t1, SR_FS_SHIFT
+	or a0, a0, t0
+	or a0, a0, t1
+
 	csrw CSR_STATUS, a0
 	csrw CSR_EPC, a2
 
diff --git a/arch/riscv/kernel/kernel_mode_vector.c b/arch/riscv/kernel/kernel_mode_vector.c
index b9481a3e40e3..506384ff1de5 100644
--- a/arch/riscv/kernel/kernel_mode_vector.c
+++ b/arch/riscv/kernel/kernel_mode_vector.c
@@ -195,7 +195,7 @@ asmlinkage void riscv_v_context_nesting_start(struct pt_regs *regs)
 		return;
 
 	depth = riscv_v_ctx_get_depth();
-	if (depth == 0 && __riscv_v_vstate_check(regs->status, DIRTY))
+	if (depth == 0 && regs->sr_vs == SR_DIRTY)
 		riscv_preempt_v_set_dirty();
 
 	riscv_v_ctx_depth_inc();
diff --git a/arch/riscv/kernel/process.c b/arch/riscv/kernel/process.c
index 34c1d498d1ca..f7297b9ffd9e 100644
--- a/arch/riscv/kernel/process.c
+++ b/arch/riscv/kernel/process.c
@@ -98,6 +98,7 @@ void __show_regs(struct pt_regs *regs)
 
 	pr_cont("status: " REG_FMT " badaddr: " REG_FMT " cause: " REG_FMT "\n",
 		regs->status, regs->badaddr, regs->cause);
+	pr_cont("status.vs=%02x\tstatus.fs=%02x\n", regs->sr_vs, regs->sr_fs);
 }
 void show_regs(struct pt_regs *regs)
 {

base-commit: d1a8d411533d6be16ac79796c02a9bfc7d7958f1
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
