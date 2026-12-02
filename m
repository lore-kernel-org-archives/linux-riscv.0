Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF13A606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 04:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AkmPX/lG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HVkJ8Soe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=24U4cF5kzVE7JnZiMOWFwCEIMk6lKMskJLTqYvQSYAU=; b=AkmPX/lGlhfpAyBRrSby9z+n4V
	m+9ikaXpOwbGtUZaWwQoA6RvTyAj/XRe3W96yl88URQKIImdlND/6gCFBJiihKQqlZrGSPHhAJ893
	41j5s10M+MFuiiduqdg8fbwQLtT2QvbuzfD2/K3jC3M6TjtUDIguQUIxMbXW4nOwti0bD66S3kKuM
	JJmbJ32ayYqz99b6pNb5DgVhBldLGGLOfZ+bvPuVNAV9nxOqHclRgxUHN+OA/1XmpwdCydOujOYmo
	3TBhqT8M/7FwXtYea9V3Klu7494GDLE7zqa54Wg5kAuWCElWhaLfJ8E2/fFPggSxLac4Izalmol9n
	g30y5Lkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbZR-0000000AABs-2ahG;
	Wed, 02 Dec 2026 04:03:53 +0000
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbZP-0000000AAAL-0RyL
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 04:03:52 +0000
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-1a3c08d6928so19376034c88.0
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 20:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184230; x=1796789030; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jre9ZTW2YCIHNFub40v6hUdQYG9ToQrVMFOhMTonCA8=;
        b=HVkJ8SoeSgr56WM8r9Yt56kSpURoKTaE8TYx6uL3Pbm2RqbcBOK8HZ/6HD2SdKzLA5
         JbnmoWGAqYw3eNKqO0bGOgbh+CrXUnzepGv45XdGXNoUwsyhHGT6aHWfKWYwGzRrjIH2
         H2bT1PvSDCmXGllpfowxW+I//VNMpdiQVQexrrYhNA1j9LLSe1XgOCY7QcErZjrHpcvd
         ncdy1heXnYGT4KrELwJNDHSFGYBBp/ql8cAuRHWx5BLxz0JlVpeTHPdO4bbBfJOsxj3z
         CcyPy76MT1WUeCZdAbylQw+i3PMFz4JNCKmK0RnRviwatUojuWxVRiPmjv4t2NQrTwOC
         rCXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184230; x=1796789030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jre9ZTW2YCIHNFub40v6hUdQYG9ToQrVMFOhMTonCA8=;
        b=HG+hS3sIo9mQ1a+ssCvAso9LqEUeIAI80uTMN2lFBtyjBKz4cHUX6kKNt7wTcOND51
         67j7OdMyq1T5+mEZT8tSTuwAq8KzUHFq+k/xo/UeBK1SVYPFChcx0/yRIJyIhkaGDWtT
         58doA0/n3A7F0tsoG2rIFQqjy6OQVnuA7Diwm7r9/T9mgcdr2L5t4KYnuefCMjhyF8YK
         gnffVQ/qwiIM4YjU2Fjb8dfS1ULk50PTXY2aD7gLm63GsZi56rDr2dio+dEq2GYaWPaB
         0xDqMvqovuLZ5KdnAlQsYWwd0qY6FVOXZQbY17ChJu2XEPaHJ/ftg7Kf/cgCRNe4h0h7
         ziAw==
X-Forwarded-Encrypted: i=1; AL+hErEVmeLzLfQ3ZphU5QUez8hkPxDUbe91djT/cM7bywral1aulbehZbl53Bwf/AeAPvmHVh/eAWbDiIYIIQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8Ub8RIVJBPuGZcOXjXapj6UAQbw7pzT886MQ/aF1IeiHVEY5Gd
	ED4xpbwmv598hREDa0m1X0yo5VUZgsklNSBh03lJYhNlzK07YIVaeoAc
X-Gm-Gg: AZFdTZdYx5QTJqg2lRYXEjlrTJotNHUAwhtmHhDu2vlFXTcCpuPb8sbqujE5kXYdtfc
	fLxuk533azLCkpfCirdFR0COeTKhKwaNDIGL7WmFfCqllgGfbz636SLNZ5+tUgZE4V9LZ1CNKuV
	y85cL9kwycIMjv+G0w7Xgn0URdiXGLrxs4Mzto8x/WO4h9lgbbrnsXagR+bxg4bC4ArG48wKoWp
	Nf1GCGUtiNLFLilGKfBSDqKdIJLeH9R8mAW+vFmDHoGE5CTMfJ4jBEfIDnJYLFJOVwnPhZhSvmk
	8TFNBwuyGA63mBCVCJ76D5upejN7tVRB/kE6cdHgfNYtmhzKOURejfyGaX9FARAYUlzr/ISZ1v8
	yvSFBlrosdZatetcPBl1kpThya3HkNSGajD4M9JPGZ1o3Y5nQFmivM+OelBGV/wJlkIU6jlK8Vx
	TTfuegP/ceJ3w7GPxUPGtGyzyJ6gVHQmXZmAf9TMqRxEv0whFOxpW0Ze3Tw97lBhV+2Mv2w5170
	Yir/hJQpX+teSU6rEGV1WjvhMh/OLJhrDMtkxse6JeXUcuXHnj5uQqWUZ78apmJIsc6X2MHsChd
	YPRTQVbyoi9VoDuDPocVXoOcBaMCss72mz88NMSBiKDlUB4TES+4rcK4KbNcmVGaVlfaK5jHZDF
	1gNyC8ZxfsCZoGnx22tyVGrDKfHVnix1cdw==
X-Received: by 2002:a05:701a:8458:20b0:1b5:b9a4:8037 with SMTP id a92af1059eb24-1b5b9a4841bmr4902742c88.27.1796184229848;
        Tue, 01 Dec 2026 20:03:49 -0800 (PST)
Received: from pop-os.tail4adac7.ts.net ([2601:647:4080:d44b:ad52:d54f:afd9:833a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm140420321c88.14.2026.12.01.20.03.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:03:49 -0800 (PST)
From: Cong Wang <xiyou.wangcong@gmail.com>
To: linux-kernel@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Andy Chiu <tchiu@tenstorrent.com>,
	daichengrong <daichengrong@iscas.ac.cn>,
	Troy Mitchell <troy@kernel.org>,
	linux-riscv@lists.infradead.org,
	Cong Wang <cwang@multikernel.io>
Subject: [RFC PATCH 2/2] riscv: lib: Use the vector registers for large memcpy()
Date: Tue,  1 Dec 2026 20:03:44 -0800
Message-ID: <20261202040344.1259264-3-xiyou.wangcong@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202040344.1259264-1-xiyou.wangcong@gmail.com>
References: <20261202040344.1259264-1-xiyou.wangcong@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_200351_188106_202E41CC 
X-CRM114-Status: GOOD (  34.30  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cong Wang <cwang@multikernel.io>

Copy with the vector registers when a memcpy() is large enough to pay for
a kernel-mode vector section. memmove() and memset() are left alone.

On a SpacemiT A100 core (1024-bit vectors), hot buffers, ns per copy:

            kernel thread         one copy per system call
  bytes     scalar    vector      scalar    vector
   4096        337       338         365       368
   8192        657       498         714       683
  16384       1304       775        1830       983
  65536       8240      2674        7780      2875
 262144      32400     10180       31800     10380
1048576     131700     45400      131800     47500

The first two columns are copies in a loop from a kernel thread, which
has no user vector state. The last two are from a task that uses the
vector registers itself. A system call leaves nothing of the user's to
save, but a page fault or an interrupt from user space does: there the
state has to be saved for the copy and loaded again on the return to
user space. That takes about 230 ns on this core, more than the 160 ns
the vector copy gains at 8192 bytes and less than the 530 ns it gains at
16384. Hence two thresholds: RISCV_ISA_V_MEMCPY_THRESHOLD, a build-time
option like the one for user copies, which defaults to 8192, and twice
that when the user's state is live in the registers.

The gain depends on the vector length. The same test on a SpacemiT X100
core (256-bit vectors):

            kernel thread         one copy per system call
  bytes     scalar    vector      scalar    vector
   4096        249       250         250       264
   8192        487       497         491       578
  16384        955       891         981      1074
  65536       3977      3769        5200      4825
 262144      27600     21200       27700     21900
1048576     110900     85100      109600     86400

There the vector copy pays from 16384 bytes in a kernel thread and from
65536 in a system call, so a kernel built for such cores wants a higher
RISCV_ISA_V_MEMCPY_THRESHOLD.

memcpy() gets a short entry sequence, patched in only when the vector
extension is present, that sends copies of at least the first threshold to
a helper. Smaller copies pay about 1 ns for it here. Cores that have only
XTheadVector keep the scalar copy. The helper falls back to the scalar code
unless it runs in task context with interrupts on and no kernel-mode vector
section is active already. A softirq can interrupt a task between the load
and the store of an update of the status word in its user register frame,
for example in fstate_save(). A vector section updates that word too, and
the stale store would lose the task's vector state. Interrupts off is where
entry code and lock debugging run, and a nested section would have to save
the outer one's registers.

Vectorized memcpy() was part of the kernel-mode vector series and was
dropped from it [1] because kernel_vector_begin() changes state in the
task struct: the copy of the task struct in fork then captured a
softirq state that lockdep rejected. So a copy that overlaps the current
task struct, the user register frame on its stack or the task's vector
save areas, which are what a vector section writes to, stays scalar as
well.

Long copies are split into sections of 256 KB so that softirqs or a
reschedule are not held off for longer than that takes.

The purgatory builds memcpy.S without the entry sequence, as it has no
alternatives patching.

Link: https://lore.kernel.org/linux-riscv/20231229143627.22898-1-andy.chiu@sifive.com/ [1]
Signed-off-by: Cong Wang <cwang@multikernel.io>
Reviewed-by: Troy Mitchell <troy@kernel.org>
---
 arch/riscv/Kconfig                      |  10 +++
 arch/riscv/include/asm/asm-prototypes.h |   4 +
 arch/riscv/lib/Makefile                 |   1 +
 arch/riscv/lib/memcpy.S                 |  12 +++
 arch/riscv/lib/memcpy_vector.S          |  17 ++++
 arch/riscv/lib/riscv_v_helpers.c        | 102 ++++++++++++++++++++++--
 arch/riscv/purgatory/Makefile           |   2 +
 7 files changed, 143 insertions(+), 5 deletions(-)
 create mode 100644 arch/riscv/lib/memcpy_vector.S

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index d2db8f40c616..88b2b9f8a88b 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -680,6 +680,16 @@ config RISCV_ISA_V_UCOPY_THRESHOLD
 	  Prefer using vectorized copy_to_user()/copy_from_user() when the
 	  workload size exceeds this value.
 
+config RISCV_ISA_V_MEMCPY_THRESHOLD
+	int "Threshold size for vectorized memcpy()"
+	depends on RISCV_ISA_V
+	range 1 1073741823
+	default 8192
+	help
+	  Prefer using vectorized memcpy() when the copy is at least this
+	  large. Twice this size is required when the user's Vector state
+	  has to be saved for the copy.
+
 config RISCV_ISA_V_PREEMPTIVE
 	bool "Run kernel-mode Vector with kernel preemption"
 	depends on PREEMPTION
diff --git a/arch/riscv/include/asm/asm-prototypes.h b/arch/riscv/include/asm/asm-prototypes.h
index a0ca9efff267..40988bf9bbf9 100644
--- a/arch/riscv/include/asm/asm-prototypes.h
+++ b/arch/riscv/include/asm/asm-prototypes.h
@@ -15,6 +15,10 @@ long long __ashlti3(long long a, int b);
 
 #ifdef CONFIG_RISCV_ISA_V
 
+asmlinkage void *__memcpy_scalar(void *dst, const void *src, size_t n);
+asmlinkage void *enter_vector_memcpy(void *dst, const void *src, size_t n);
+asmlinkage void __asm_vector_memcpy(void *dst, const void *src, size_t n);
+
 #ifdef CONFIG_MMU
 asmlinkage int enter_vector_usercopy(void *dst, void *src, size_t n, bool enable_sum);
 #endif /* CONFIG_MMU  */
diff --git a/arch/riscv/lib/Makefile b/arch/riscv/lib/Makefile
index f668b98970bd..c05db41d60c4 100644
--- a/arch/riscv/lib/Makefile
+++ b/arch/riscv/lib/Makefile
@@ -21,3 +21,4 @@ lib-$(CONFIG_64BIT)	+= tishift.o
 lib-$(CONFIG_RISCV_ISA_ZICBOZ)	+= clear_page.o
 obj-$(CONFIG_FUNCTION_ERROR_INJECTION) += error-inject.o
 lib-$(CONFIG_RISCV_ISA_V)	+= riscv_v_helpers.o
+lib-$(CONFIG_RISCV_ISA_V)	+= memcpy_vector.o
diff --git a/arch/riscv/lib/memcpy.S b/arch/riscv/lib/memcpy.S
index 6f1d3681fecf..6a33557e1d12 100644
--- a/arch/riscv/lib/memcpy.S
+++ b/arch/riscv/lib/memcpy.S
@@ -5,6 +5,8 @@
 
 #include <linux/linkage.h>
 #include <asm/asm.h>
+#include <asm/hwcap.h>
+#include <asm/alternative-macros.h>
 
 /* void *memcpy(void *, const void *, size_t) */
 SYM_FUNC_START(__memcpy_scalar)
@@ -105,7 +107,17 @@ SYM_FUNC_START(__memcpy_scalar)
 6:
 	ret
 SYM_FUNC_END(__memcpy_scalar)
+
+#if defined(CONFIG_RISCV_ISA_V) && !defined(RISCV_PURGATORY)
+SYM_FUNC_START(__memcpy)
+	ALTERNATIVE("j __memcpy_scalar", "nop", 0, RISCV_ISA_EXT_ZVE32X, CONFIG_RISCV_ISA_V)
+	li	t0, CONFIG_RISCV_ISA_V_MEMCPY_THRESHOLD
+	bltu	a2, t0, __memcpy_scalar
+	tail	enter_vector_memcpy
+SYM_FUNC_END(__memcpy)
+#else
 SYM_FUNC_ALIAS(__memcpy, __memcpy_scalar)
+#endif
 SYM_FUNC_ALIAS_WEAK(memcpy, __memcpy)
 SYM_FUNC_ALIAS(__pi_memcpy, __memcpy_scalar)
 SYM_FUNC_ALIAS(__pi___memcpy, __memcpy_scalar)
diff --git a/arch/riscv/lib/memcpy_vector.S b/arch/riscv/lib/memcpy_vector.S
new file mode 100644
index 000000000000..2b7e83b96059
--- /dev/null
+++ b/arch/riscv/lib/memcpy_vector.S
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#include <linux/linkage.h>
+#include <asm/asm.h>
+
+/* void __asm_vector_memcpy(void *dst, const void *src, size_t len) */
+SYM_FUNC_START(__asm_vector_memcpy)
+1:
+	vsetvli	t0, a2, e8, m8, ta, ma
+	vle8.v	v0, (a1)
+	sub	a2, a2, t0
+	add	a1, a1, t0
+	vse8.v	v0, (a0)
+	add	a0, a0, t0
+	bnez	a2, 1b
+	ret
+SYM_FUNC_END(__asm_vector_memcpy)
diff --git a/arch/riscv/lib/riscv_v_helpers.c b/arch/riscv/lib/riscv_v_helpers.c
index 7bbdfc6d4552..2f7fc4f9fa9d 100644
--- a/arch/riscv/lib/riscv_v_helpers.c
+++ b/arch/riscv/lib/riscv_v_helpers.c
@@ -4,14 +4,106 @@
  * Author: Andy Chiu <andy.chiu@sifive.com>
  */
 #include <linux/linkage.h>
-#include <asm/asm.h>
+#include <linux/minmax.h>
+#include <linux/preempt.h>
+#include <linux/sched.h>
+#include <linux/sizes.h>
+#include <linux/string.h>
 
-#include <asm/vector.h>
+#include <asm/asm.h>
+#include <asm/asm-prototypes.h>
 #include <asm/simd.h>
+#include <asm/vector.h>
 
-#ifdef CONFIG_MMU
-#include <asm/asm-prototypes.h>
-#endif
+/*
+ * A vector section that is not preemptible keeps softirqs off, or preemption
+ * on PREEMPT_RT. Bounds how long one copy does that.
+ */
+#define VECTOR_MEMCPY_SECTION	SZ_256K
+
+/*
+ * Giving up the user's vector state and bringing it back on the return to
+ * user space costs about as much as the vector section itself.
+ */
+#define VECTOR_MEMCPY_USER_THRESHOLD	(2 * CONFIG_RISCV_ISA_V_MEMCPY_THRESHOLD)
+
+static bool memcpy_overlaps(const void *p, size_t n, const void *area, size_t size)
+{
+	return area && p < area + size && area < p + n;
+}
+
+/*
+ * kernel_vector_begin() and kernel_vector_end() write to the task struct,
+ * to the user register frame on the task's stack and to the task's vector
+ * save areas. A copy of those would read or overwrite that state while it
+ * is in flux.
+ */
+static bool touches_vector_state(const void *p, size_t n)
+{
+	struct thread_struct *thread = &current->thread;
+
+	return memcpy_overlaps(p, n, current, sizeof(*current)) ||
+	       memcpy_overlaps(p, n, task_pt_regs(current), sizeof(struct pt_regs)) ||
+	       memcpy_overlaps(p, n, thread->vstate.datap, riscv_v_vsize) ||
+	       memcpy_overlaps(p, n, thread->kernel_vstate.datap, riscv_v_vsize);
+}
+
+/* The registers hold user state that a vector section has to save. */
+static bool user_vstate_is_live(void)
+{
+	struct pt_regs *regs = task_pt_regs(current);
+
+	return riscv_v_vstate_query(regs) &&
+	       !__riscv_v_vstate_check(regs->status, INITIAL) &&
+	       !test_thread_flag(TIF_RISCV_V_DEFER_RESTORE);
+}
+
+static bool memcpy_may_use_vector(const void *dst, const void *src, size_t n)
+{
+	/*
+	 * A softirq can interrupt a task between the load and the store of
+	 * an update of regs->status, which a vector section updates too.
+	 * The stale store then loses the task's vector state.
+	 *
+	 * Interrupts off is allowed for kernel-mode vector, but it is where
+	 * entry code and lock debugging run, which must not end up here.
+	 *
+	 * Any vector flag means that the registers are spoken for: by a
+	 * vector section, preemptible or not, that this copy runs inside
+	 * or has interrupted, or by a KVM vcpu. Using them would mean
+	 * saving theirs first.
+	 */
+	if (!in_task() || irqs_disabled() || riscv_v_flags())
+		return false;
+
+	if (n < VECTOR_MEMCPY_USER_THRESHOLD && user_vstate_is_live())
+		return false;
+
+	return !touches_vector_state(dst, n) && !touches_vector_state(src, n);
+}
+
+/* Reached from memcpy() for copies of RISCV_ISA_V_MEMCPY_THRESHOLD or more. */
+asmlinkage notrace void *enter_vector_memcpy(void *dst, const void *src, size_t n)
+{
+	void *ret = dst;
+
+	if (!memcpy_may_use_vector(dst, src, n))
+		return __memcpy_scalar(dst, src, n);
+
+	do {
+		size_t len = min(n, VECTOR_MEMCPY_SECTION);
+
+		kernel_vector_begin();
+		__asm_vector_memcpy(dst, src, len);
+		kernel_vector_end();
+
+		dst += len;
+		src += len;
+		n -= len;
+	} while (n);
+
+	return ret;
+}
 
 #ifdef CONFIG_MMU
 size_t riscv_v_usercopy_threshold = CONFIG_RISCV_ISA_V_UCOPY_THRESHOLD;
diff --git a/arch/riscv/purgatory/Makefile b/arch/riscv/purgatory/Makefile
index b0358a78f11a..cde246e846f3 100644
--- a/arch/riscv/purgatory/Makefile
+++ b/arch/riscv/purgatory/Makefile
@@ -44,6 +44,8 @@ $(obj)/strrchr.o: $(srctree)/arch/riscv/lib/strrchr.S FORCE
 CFLAGS_sha256.o := -D__DISABLE_EXPORTS -D__NO_FORTIFY
 CFLAGS_string.o := -D__DISABLE_EXPORTS
 CFLAGS_ctype.o := -D__DISABLE_EXPORTS
+# The purgatory has no alternatives patching and no kernel-mode vector.
+AFLAGS_memcpy.o := -DRISCV_PURGATORY
 
 # When profile-guided optimization is enabled, llvm emits two different
 # overlapping text sections, which is not supported by kexec. Remove profile
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
