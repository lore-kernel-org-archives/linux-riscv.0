Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588FE606A326
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 02:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aPMQmJa/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=fJCbe87x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N1m3pvMxr83Os4qokkHkvExk3RDmOqQ66hnFTE25H2A=; b=aPMQmJa/kR7Lr627SkEeBkED3Y
	PLO3W4yXj1dIH+RiuvjHp1cnVrsKAb+Df+h+bzDpWAsw+8+MLb1lKg1qDWtDGft8JR0/CfmmR4KP+
	ANKGYaFrb91jbG0U27fFsxdtef3LA/lKaEW4WsLz6QbXn/29dkeihY302RkKuFidVGe0qBIE2LHNi
	pzZm4Eph9OCLGyx7A5IICnP5I5gN3D+OH7kHjTEYqWckmIVeCjwBsqQH9sNVDy5CSaKBgJlQEqW3s
	y5sZchtBLMkG1cnmLxkzA4rsoXqEv13W5GKGENo9CV3JVbC5UPs8hQLQUkkN6Mq5OPl1OgWEUhU0F
	WFLCPNUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOcO-00000004R3k-2ABq;
	Mon, 07 Dec 2026 02:38:20 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOcK-00000004Qz9-3pGN
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 02:38:19 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-387504e1934so2999564eec.1
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 18:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611095; x=1797215895; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/pgOceKe4hdGKna9ezGYz7lpa56ihrPV2EMnpjGLQe4=;
        b=fJCbe87xq44c926LShDLaHTSkPfGPGPm/ALJN/GQpRDWn1Eql5Jd4to5+aITxDxVz0
         7uI8LJjeX+78Q3LOZ26HcOWgpYJIEqXO1htxr0y3uyNegOhzskGjjLND5NQzNk4iKer6
         SPVeNLFsyJ6N1hefLUPLhp3WPBtU3tCdnaTP9XIP2xiDOH9IG/hBdyac3WoxrFqFdfRO
         Gp+bJ5/NoeKNUrw1ppI3kDUXlXeS5vJPgJUBb069eHFcdSeCr3X/B7977kCz3KWb6o6J
         We2DBR20jlUPOPNy61rgmaYaZdiQMxIY7u5LCI5riIygXj50KLo9kDTgabZFPhB7bjAj
         zPOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611095; x=1797215895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/pgOceKe4hdGKna9ezGYz7lpa56ihrPV2EMnpjGLQe4=;
        b=Q/erMp4SXRR9LmlhJUZbsw7a9CNXyd8zctKB+fYo4RNf/rkth2t7cP7tfbtiz/kGu0
         A3CO/QZ4ZnGatBbI+8mH0BE5jY6F6nkt0D4BOD/VR54OO4R+hSCjWENgfq4FRB2FgeOt
         541exO9HUhLOHZ9Clg8ooUMnWZ8dTilIc3CjHvd5qcxOK5/Ic5Ii0tji+QDTiAte++GH
         AHXz7zW9mTdLXzSEpDRYQx1jkRQkcCw9IOEXuRSyADzo2FWzMX8bVPkyX+wzBsyyEzVj
         pJVOs5909KK6sHwOX35vqIs2CcQlH1zqljHWTe1MbMG7hHAvRhmDrmo7+z6aTrfYQ71x
         i/JA==
X-Forwarded-Encrypted: i=1; AL+hErHNuwEB1XRVSgterhOZ7ZZXOeldUktSPCOgx10aGYEGBkvPx8s5thKYkNy++++Uyj69CbBiiG/VWvq5iQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGK8zfDfe0Z0qPu0ZWNDVuzSqWNgXDKQFAUKC+okMeU1p95ma8r
	qlt2jCczeHt/Bh9puQfB66U/OxeQkWFK8vWtB/Dys4BbpbcT4kaDIHVI3jS7QL6GbcU=
X-Gm-Gg: AZFdTZcb6JxaTSW0XGWf0ryUohJQU8vbRMQMDEl2zcAB3SMcW0y/z+MjtgT0Jz5aLRk
	MJs6GS2cM6DOYr7Y87ttpzWvFEogfs98gG9kaCZ5ffoh56ZzUOzjRbtK79xRHCnNcx0WOSdd3M2
	A1RAGqEdx8Q/U12vNRRLajmsS2eArvxBVhygktrlReC8FiEMJrT8Z31gq+gafp/IBKWwlV4k5Wt
	qreXk/SHQ7SZIhCUP+Le5xF0NchFnu9GbwKlz0zCq3dw5fyleVewGv4k6QshAL2LvHqJ0O5Et8q
	IA9Enk/fuFZfZDBpGa2K1imGxBIOAnEWG2Ka0Icx5YT3+E9nDwCJ30LiA4+nSvrOHUAV9W7HXnZ
	aKuYEEyDwWnM0sc9feh+5CIwTLYqPZfhyr9ZUuYS0/kg+3jd9PCKNdGtmC4LOriCXnQDUsf0qYe
	4xh2wxtVE985tTQ2P19WC/ip0LdvTILFh2syuDnFeswfjd8wIHus+zNwI92BRdb9lKmLxgcIv7P
	jVhH5qRFwwz58uuenNJhDiEW0zYS1Y0vHNaoQnv/VxI+NtAvKXMjncMBAvwHFXP4J+E12dLclNR
	diqPUdN1Fi8TrTdfjAD2qrDbzJqpABVZsyYCAx05jrBjDvK7ZG2Ls6ysB/p6iXf9sm2b
X-Received: by 2002:a05:7300:4628:b0:385:e4d9:e0e7 with SMTP id 5a478bee46e88-38751fbefd9mr10689758eec.5.1796611094392;
        Sun, 06 Dec 2026 18:38:14 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.37.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:38:13 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	oleg@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bjorn@kernel.org,
	pulehui@huawei.com,
	puranjay@kernel.org,
	broonie@kernel.org,
	cuiyunhui@bytedance.com,
	dave@stgolabs.net,
	david.laight.linux@gmail.com,
	jszhang@kernel.org,
	tglx@kernel.org,
	conor.dooley@microchip.com,
	thuth@redhat.com,
	ajones@ventanamicro.com,
	ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	debug@rivosinc.com,
	seanwascoding@gmail.com,
	andybnac@gmail.com,
	menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com,
	wangruikang@iscas.ac.cn,
	atishp@rivosinc.com,
	apatel@ventanamicro.com,
	arnd@arndb.de,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	morbo@google.com,
	justinstitt@google.com,
	qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v13 02/10] riscv: add infrastructure for preemptible this_cpu operations
Date: Mon,  7 Dec 2026 10:35:45 +0800
Message-Id: <20261207023553.4591-3-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_183816_962811_1B4D905B 
X-CRM114-Status: GOOD (  20.08  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Generic this_cpu operations disable preemption or local interrupts to
keep per-CPU accesses on the current CPU. Provide infrastructure for
RISC-V operations to remain preemptible.

Track the registers used for per-CPU address generation so exception
return can repair an interrupted operation after CPU migration.

Preserve this state across exception handlers so handlers can use
per-CPU operations independently. Make the entry/exit protocol available
to NMI-like paths, including SBI Supervisor Software Events.

Suggested-by: David Laight <david.laight.linux@gmail.com>
Link: https://lore.kernel.org/r/20261108213254.67805ef0@pumpkin
Suggested-by: Jisheng Zhang <jszhang@kernel.org>
Link: https://lore.kernel.org/r/avG07pmpcLGkq5i-@xhacker
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/asm.h         | 21 ++++++++++++
 arch/riscv/include/asm/percpu.h      | 50 +++++++++++++++++++++++++++-
 arch/riscv/include/asm/ptrace.h      | 26 +++++++++++++++
 arch/riscv/include/asm/thread_info.h |  8 ++++-
 arch/riscv/kernel/Makefile           |  6 ++++
 arch/riscv/kernel/asm-offsets.c      |  4 +++
 arch/riscv/kernel/entry-common.c     | 30 +++++++++++++++++
 arch/riscv/kernel/entry.S            | 17 ++++++++++
 arch/riscv/mm/extable.c              | 18 ----------
 9 files changed, 160 insertions(+), 20 deletions(-)
 create mode 100644 arch/riscv/kernel/entry-common.c

diff --git a/arch/riscv/include/asm/asm.h b/arch/riscv/include/asm/asm.h
index 06ac38f733b0a..f39b49faae18c 100644
--- a/arch/riscv/include/asm/asm.h
+++ b/arch/riscv/include/asm/asm.h
@@ -81,6 +81,27 @@
 
 /* Common assembly source macros */
 
+#ifdef CONFIG_SMP
+/*
+ * Save and clear the active per-CPU GPR state on exception entry. Entry
+ * paths which bypass handle_exception, such as SBI Supervisor Software
+ * Events (SSE), must pair this with pcpu_gprs_exit around their handlers.
+ */
+.macro pcpu_gprs_entry tsk regs tmp
+	REG_L \tmp, TASK_TI_PCPU_GPRS(\tsk)
+	REG_S \tmp, PT_PCPU_GPRS(\regs)
+	REG_S zero, TASK_TI_PCPU_GPRS(\tsk)
+.endm
+
+/*
+ * Restore the saved state before resuming the interrupted context. tmp must
+ * contain PT_PCPU_GPRS from the interrupted frame.
+ */
+.macro pcpu_gprs_exit tsk tmp
+	REG_S \tmp, TASK_TI_PCPU_GPRS(\tsk)
+.endm
+#endif
+
 /*
  * NOP sequence
  */
diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index bbb88a42b48f8..008533fba57ff 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -3,13 +3,61 @@
 #ifndef __ASM_PERCPU_H
 #define __ASM_PERCPU_H
 
+#include <linux/bits.h>
+#include <linux/stringify.h>
 #include <linux/thread_info.h>
 
+#include <asm/asm.h>
 #include <asm/current.h>
+#include <asm/gpr-num.h>
 
 #ifdef CONFIG_SMP
 #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
-#endif
+
+#define PCPU_GPR_PCP_SHIFT	0
+#define PCPU_GPR_PCP		GENMASK(4, 0)
+#define PCPU_GPR_OFF_SHIFT	5
+#define PCPU_GPR_OFF		GENMASK(9, 5)
+#define PCPU_GPR_ADDR_SHIFT	10
+#define PCPU_GPR_ADDR		GENMASK(14, 10)
+
+#define __PCPU_GPR_NUM(gpr)	".L__gpr_num_%[" __stringify(gpr) "]"
+
+#define __PCPU_GPRS_VALUE						\
+	"("								\
+		"(.L__pcpu_gpr_pcp << " __stringify(PCPU_GPR_PCP_SHIFT) ") | " \
+		"(.L__pcpu_gpr_off << " __stringify(PCPU_GPR_OFF_SHIFT) ") | " \
+		"(.L__pcpu_gpr_addr << " __stringify(PCPU_GPR_ADDR_SHIFT) ")" \
+	")"
+
+#define __PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)			\
+	".set .L__pcpu_gpr_pcp, " __PCPU_GPR_NUM(pcp) "\n" \
+	".set .L__pcpu_gpr_off, " __PCPU_GPR_NUM(off) "\n" \
+	".set .L__pcpu_gpr_addr, " __PCPU_GPR_NUM(addr) "\n" \
+	".if ((.L__pcpu_gpr_pcp == .L__pcpu_gpr_off) || " \
+	      "(.L__pcpu_gpr_pcp == .L__pcpu_gpr_addr) || " \
+	      "(.L__pcpu_gpr_off == .L__pcpu_gpr_addr))\n" \
+	".error \"PCPU GPRs overlap\"\n" \
+	".endif\n"
+
+/*
+ * Mark a region where the per-CPU offset and address registers may need to
+ * be rewritten by exception return after migration.  The three registers
+ * must remain distinct for the whole region.
+ */
+#define __PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)		\
+	__DEFINE_ASM_GPR_NUMS						\
+	__PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)			\
+	"li %[" __stringify(off) "], " __PCPU_GPRS_VALUE "\n"	\
+	REG_S " %[" __stringify(off) "], %[" __stringify(gprs) "]\n"	\
+	REG_L " %[" __stringify(off) "], %[" __stringify(pcpu_offset) "]\n" \
+	"add %[" __stringify(addr) "], %[" __stringify(pcp) "], "	\
+	     "%[" __stringify(off) "]\n"
+
+#define __PCPU_GPRS_END(gprs)						\
+	REG_S " zero, %[" __stringify(gprs) "]\n"
+
+#endif /* CONFIG_SMP */
 
 #include <asm-generic/percpu.h>
 
diff --git a/arch/riscv/include/asm/ptrace.h b/arch/riscv/include/asm/ptrace.h
index addc8188152f7..338612cb5d28d 100644
--- a/arch/riscv/include/asm/ptrace.h
+++ b/arch/riscv/include/asm/ptrace.h
@@ -53,6 +53,10 @@ struct pt_regs {
 	unsigned long cause;
 	/* a0 value before the syscall */
 	unsigned long orig_a0;
+#ifdef CONFIG_SMP
+	/* Active preemptible per-CPU operation, if any. */
+	unsigned long pcpu_gprs;
+#endif
 };
 
 #define PTRACE_SYSEMU			0x1f
@@ -145,6 +149,28 @@ static inline unsigned long regs_get_register(struct pt_regs *regs,
 	return *(unsigned long *)((unsigned long)regs + offset);
 }
 
+static __always_inline unsigned long
+regs_get_gpr(struct pt_regs *regs, unsigned int offset)
+{
+	if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
+		return 0;
+
+	return *(unsigned long *)((unsigned long)regs + offset);
+}
+
+static __always_inline void regs_set_gpr(struct pt_regs *regs,
+					 unsigned int offset, unsigned long val)
+{
+	if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
+		return;
+
+	*(unsigned long *)((unsigned long)regs + offset) = val;
+}
+
+#ifdef CONFIG_SMP
+void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs);
+#endif
+
 /**
  * regs_get_kernel_argument() - get Nth function argument in kernel
  * @regs:       pt_regs of that context
diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/asm/thread_info.h
index 523e95c1eedb8..7889ffe8ecc72 100644
--- a/arch/riscv/include/asm/thread_info.h
+++ b/arch/riscv/include/asm/thread_info.h
@@ -61,14 +61,20 @@ struct thread_info {
 	 */
 	long			kernel_sp;	/* Kernel stack pointer */
 	long			user_sp;	/* User stack pointer */
-	unsigned long		syscall_work;	/* SYSCALL_WORK_ flags */
 #ifdef CONFIG_SMP
+	/*
+	 * Keep the offset and frequently written GPR state on the same
+	 * cache line. Match the state width to pt_regs and assembly accesses.
+	 */
 	unsigned long		pcpu_offset;
+	unsigned long		pcpu_gprs;
 #endif
 #ifdef CONFIG_SHADOW_CALL_STACK
+	/* Keep both pointers on one cache line for shadow-stack checks. */
 	void			*scs_base;
 	void			*scs_sp;
 #endif
+	unsigned long		syscall_work;	/* SYSCALL_WORK_ flags */
 #ifdef CONFIG_64BIT
 	/*
 	 * Used in handle_exception() to save a0, a1 and a2 before knowing if we
diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
index f54c336bf547c..1f0639d807f1a 100644
--- a/arch/riscv/kernel/Makefile
+++ b/arch/riscv/kernel/Makefile
@@ -3,6 +3,11 @@
 # Makefile for the RISC-V Linux kernel
 #
 
+KASAN_SANITIZE_entry-common.o := n
+UBSAN_SANITIZE_entry-common.o := n
+KCOV_INSTRUMENT_entry-common.o := n
+CFLAGS_entry-common.o += -DDISABLE_BRANCH_PROFILING
+
 CFLAGS_syscall_table.o	+= $(call cc-disable-warning, override-init)
 CFLAGS_compat_syscall_table.o += $(call cc-disable-warning, override-init)
 
@@ -52,6 +57,7 @@ obj-y	+= alternative.o
 obj-y	+= cpu.o
 obj-y	+= cpufeature.o
 obj-y	+= entry.o
+obj-$(CONFIG_SMP) += entry-common.o
 obj-y	+= irq.o
 obj-y	+= process.o
 obj-y	+= ptrace.o
diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/asm-offsets.c
index 50fdfe75eaf78..9cfd0ee8e6316 100644
--- a/arch/riscv/kernel/asm-offsets.c
+++ b/arch/riscv/kernel/asm-offsets.c
@@ -40,6 +40,7 @@ void asm_offsets(void)
 	OFFSET(TASK_TI_CPU, task_struct, thread_info.cpu);
 #ifdef CONFIG_SMP
 	OFFSET(TASK_TI_PCPU_OFFSET, task_struct, thread_info.pcpu_offset);
+	OFFSET(TASK_TI_PCPU_GPRS, task_struct, thread_info.pcpu_gprs);
 #endif
 	OFFSET(TASK_TI_PREEMPT_COUNT, task_struct, thread_info.preempt_count);
 	OFFSET(TASK_TI_KERNEL_SP, task_struct, thread_info.kernel_sp);
@@ -132,6 +133,9 @@ void asm_offsets(void)
 	OFFSET(PT_STATUS, pt_regs, status);
 	OFFSET(PT_BADADDR, pt_regs, badaddr);
 	OFFSET(PT_CAUSE, pt_regs, cause);
+#ifdef CONFIG_SMP
+	OFFSET(PT_PCPU_GPRS, pt_regs, pcpu_gprs);
+#endif
 
 	OFFSET(SUSPEND_CONTEXT_REGS, suspend_context, regs);
 
diff --git a/arch/riscv/kernel/entry-common.c b/arch/riscv/kernel/entry-common.c
new file mode 100644
index 0000000000000..164505962d131
--- /dev/null
+++ b/arch/riscv/kernel/entry-common.c
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/bitfield.h>
+#include <linux/compiler.h>
+#include <linux/percpu.h>
+
+#include <asm/current.h>
+#include <asm/ptrace.h>
+
+/*
+ * If the interrupted context had an active per-CPU operation, rewrite its
+ * saved offset and address registers for the CPU on which it will resume.
+ */
+void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs)
+{
+	unsigned long pcpu_offset = __my_cpu_offset;
+	unsigned long gprs = regs->pcpu_gprs;
+	unsigned long pcp;
+	unsigned int reg_pcp;
+	unsigned int reg_off;
+	unsigned int reg_addr;
+
+	reg_pcp = FIELD_GET(PCPU_GPR_PCP, gprs);
+	reg_off = FIELD_GET(PCPU_GPR_OFF, gprs);
+	reg_addr = FIELD_GET(PCPU_GPR_ADDR, gprs);
+
+	pcp = regs_get_gpr(regs, reg_pcp * sizeof(unsigned long));
+	regs_set_gpr(regs, reg_off * sizeof(unsigned long), pcpu_offset);
+	regs_set_gpr(regs, reg_addr * sizeof(unsigned long), pcp + pcpu_offset);
+}
diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
index 628b85e3915a7..bb50317deecc5 100644
--- a/arch/riscv/kernel/entry.S
+++ b/arch/riscv/kernel/entry.S
@@ -198,6 +198,10 @@ SYM_CODE_START(handle_exception)
 	REG_S s4, PT_CAUSE(sp)
 	REG_S s5, PT_TP(sp)
 
+#ifdef CONFIG_SMP
+	pcpu_gprs_entry tp sp s0
+#endif
+
 	/*
 	 * Set the scratch register to 0, so that if a recursive exception
 	 * occurs, the exception vector knows it came from the kernel
@@ -281,6 +285,16 @@ SYM_CODE_START_NOALIGN(ret_from_exception)
 	move a0, sp
 	call riscv_v_context_nesting_end
 #endif
+#ifdef CONFIG_SMP
+	REG_L t0, PT_PCPU_GPRS(sp)
+	beqz t0, .Lpcpu_regs_restored
+	move a0, sp
+	call riscv_pcpu_regs_fixup
+	REG_L t0, PT_PCPU_GPRS(sp)
+	pcpu_gprs_exit tp t0
+.Lpcpu_regs_restored:
+#endif
+
 	REG_L a0, PT_STATUS(sp)
 	restore_userssp s3, a0
 	/*
@@ -341,6 +355,9 @@ SYM_CODE_START_LOCAL(handle_kernel_stack_overflow)
 	REG_S x3,  PT_GP(sp)
 	REG_S x5,  PT_T0(sp)
 	save_from_x6_to_x31
+#ifdef CONFIG_SMP
+	pcpu_gprs_entry tp sp s0
+#endif
 
 	REG_L s0, TASK_TI_KERNEL_SP(tp)
 	csrr s1, CSR_STATUS
diff --git a/arch/riscv/mm/extable.c b/arch/riscv/mm/extable.c
index e252eba55edec..cb64c58148a83 100644
--- a/arch/riscv/mm/extable.c
+++ b/arch/riscv/mm/extable.c
@@ -27,24 +27,6 @@ static bool ex_handler_fixup(const struct exception_table_entry *ex,
 	return true;
 }
 
-static inline unsigned long regs_get_gpr(struct pt_regs *regs, unsigned int offset)
-{
-	if (unlikely(!offset || offset > MAX_REG_OFFSET))
-		return 0;
-
-	return *(unsigned long *)((unsigned long)regs + offset);
-}
-
-static inline void regs_set_gpr(struct pt_regs *regs, unsigned int offset,
-				unsigned long val)
-{
-	if (unlikely(offset > MAX_REG_OFFSET))
-		return;
-
-	if (offset)
-		*(unsigned long *)((unsigned long)regs + offset) = val;
-}
-
 static bool ex_handler_uaccess_err_zero(const struct exception_table_entry *ex,
 					struct pt_regs *regs)
 {
-- 
2.39.5


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
