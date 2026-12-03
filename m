Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 938BA606A688
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 13:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ox8zx7Uj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PsWpeOvq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YzD9DWK2zmzrXZJoc2mMTRyaOFv0PoChc5rxZ56YKKQ=; b=Ox8zx7UjyWt+EVxvEm8bHCO5U1
	SVZGS/W+cJg3F3QiNRgEIznBd260WUnqvvW1JxYSuxMJvxo2Cuv1cDtjuqICfbRW4IbAOuCFEhN3o
	UruYDul5gfEyUwTa7b2LEsW/zHUOLRs2No/Z8bBP2khFFHBgTApFjZw4/yDd78Fqs4+d4Jl1EO24n
	dN4mtFWC/eyLRyQaKJvbaxkmrT1dj7MdG0gcGX3xpFL1nQI1pxdGjP87thk6c5pLpUqPqtMuX43kt
	IzU16PPuKgUxihlN6GBvBTL438qULGsio/tP2lxWylICLKGct8Livgq8koeN5vXC5mUQ27i6zgmI+
	01d0r1cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7Hy-0000000EpH1-29ut;
	Thu, 03 Dec 2026 13:56:00 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7Ht-0000000EpEr-3N7C
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 13:55:57 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so6442206b3a.3
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 05:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306153; x=1796910953; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p12lAvKml5u4ZUwapUFFSyy47rAtA6PfgvTl+a1oaHg=;
        b=PsWpeOvq1namLiTMgjCWHYZi5Tlzg5/wb7nMWwdRGdYBS9cE9BSZqm8yqBI3u/UGWE
         EXIeFGvvO5sJYVB9IbaB29xAkK+pzwuvXKX+hFV5bYHLif5XysXqqTxX0Wc5GBMfxOgz
         atwaJTfnZnRNjUj2mY4jQhALNwtcK+1PNuXkwvSHCOk0ECjuADPPBEYjL0TxMQCTQJkH
         70zUt4nbJrOBJf6NzYQzNqd6FtZuQklTrXCBwjDvfkpB9XwmmNv4nxX5zqn2dqdeZ0f8
         BV8jA2ASMYnlSzphHpxI1IvyPGT4LaDwFbe8n1kQh6p4l0pFNPn3uCwCzFfIYiPCCCvO
         jJsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306153; x=1796910953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=p12lAvKml5u4ZUwapUFFSyy47rAtA6PfgvTl+a1oaHg=;
        b=ZVqLGQyKDPdrageEbZx6hh/v8CsSWb0MjyePXEz8bwJO9ByW7pnRjfqldKowVWkts6
         Tn+2WaiEFc8feORSA3CajeyxqQ5aq6RRGIliU9aiuX4Thpgu5sdqBbv4t9xu3vZHzO++
         p7Py+X7mRfSgk7w9tXdXduZhvxx1gfrKMJmvM9ELjcUcSF6t8/v0ZIDUzfGgscVcQ/O0
         VdfDhLh+fOEoj36yDeAwuadK3FdjBrYn+eOC3XjYnoPygNvM0dNRQU5LCJwZiC6cs7Jl
         1nxmDJ80wsIAg0Zb+/kZ0fdJtqpXiO3FOgeRRJYrvl619e3ZdjKe4ydmjbQ+q0nsF0s0
         wyTg==
X-Forwarded-Encrypted: i=1; AL+hErFuYezukX8RaAkpEQcY28CADXFL6gi5rJeW/HeBdx6vVPQ1ikwKcGiLWRINa6ciur2MM9Jyjgy3THFPeg==@lists.infradead.org
X-Gm-Message-State: APuU4Z92BER4cX1g83YiMZT6vttKNmtKSJGSuUq4p4WXsDLYRIx3Pc9U
	/5WKHd7Svw2yYv2WMN4YIEcnAuVi8/XxGAl3t14B9ivMUakSji+jvJTw3MABk3UWP/4=
X-Gm-Gg: AZFdTZeFzjlZkDHEP9cAzkNRxBN6/X8lvn+JRcmzSTdIgO+nPH9NezGaBCrWuklT4D2
	/LtOQS9DvzhZnvlQQJFHFHKUj+pFgYfthZMIM0k0L4JQgW1SNha8Wyp5JMC6j15zWn20B1mM77a
	HR4oWltJzNJ1Tky66sn6IKBUkw6WNGcWHqRNIL5yg3Wk33XWR/PW7tmXFPYa4nFyKh0hKH79YCH
	vXoxfWKuST0v1lNUJng9gei3V+e6RvAvYzj1Pom4YQyKM1esFq/twWRIqNIjp6FiiKvYTAkSXXN
	LGs/Kd7793HgnjnCJI1dNrhLj65niwHs8Igjw4Y9NvuUhPFDfgCx/MlYHCJdA7oJhfsludpVvU9
	1b6U2MdSEZ5/erVB7Ms/lMli5I4K9bbXhJXdqE0h+L3g8qDmhTRZma2Tsf8sKHvWT/LXBuFG8AN
	1mAvmxaXTC8ZiesAZsXnod4P4iwLOgufEfvsmHClZwcGc5aNnhp5AFTSmFVVyaxZ6dr5Pe7p4G7
	6Q7kcnf5V8ggJ0m3qbvTxUg7h32EZQ86zzRH62zo3QfqF6DLZHDYoQe/DePuL3EzinmBhPlA1eG
	7tXgt9xCOBv+8nHyU4xvb5gmAheARnev8l69wYyN3ohTJigjUTbH6FA/4hNT51/psQgV
X-Received: by 2002:a05:6a20:a107:b0:3de:b0cc:b0ed with SMTP id adf61e73a8af0-4014c94a7aemr46711848637.18.1796306152744;
        Thu, 03 Dec 2026 05:55:52 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.55.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:55:52 -0800 (PST)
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
Subject: [PATCH v11 02/10] riscv: add infrastructure for preemptible this_cpu operations
Date: Thu,  3 Dec 2026 21:53:20 +0800
Message-Id: <20261203135328.32990-3-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_055553_873338_353A1011 
X-CRM114-Status: GOOD (  19.45  )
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
 arch/riscv/include/asm/asm.h         | 19 ++++++++++++
 arch/riscv/include/asm/percpu.h      | 46 ++++++++++++++++++++++++++++
 arch/riscv/include/asm/ptrace.h      | 22 +++++++++++++
 arch/riscv/include/asm/thread_info.h |  1 +
 arch/riscv/kernel/Makefile           |  1 +
 arch/riscv/kernel/asm-offsets.c      |  2 ++
 arch/riscv/kernel/entry-common.c     | 30 ++++++++++++++++++
 arch/riscv/kernel/entry.S            | 10 ++++++
 arch/riscv/mm/extable.c              | 18 -----------
 9 files changed, 131 insertions(+), 18 deletions(-)
 create mode 100644 arch/riscv/kernel/entry-common.c

diff --git a/arch/riscv/include/asm/asm.h b/arch/riscv/include/asm/asm.h
index 06ac38f733b0a..57af10a936d9b 100644
--- a/arch/riscv/include/asm/asm.h
+++ b/arch/riscv/include/asm/asm.h
@@ -81,6 +81,25 @@
 
 /* Common assembly source macros */
 
+/*
+ * Save and clear the active per-CPU GPR state on exception entry. Entry
+ * paths which bypass handle_exception, such as SBI Supervisor Software
+ * Events (SSE), must pair this with pcpu_gprs_exit around their handlers.
+ */
+.macro pcpu_gprs_entry tsk regs tmp
+	lhu \tmp, TASK_TI_PCPU_GPRS(\tsk)
+	REG_S \tmp, PT_PCPU_GPRS(\regs)
+	sh zero, TASK_TI_PCPU_GPRS(\tsk)
+.endm
+
+/*
+ * Restore the saved state before resuming the interrupted context. tmp must
+ * contain PT_PCPU_GPRS from the interrupted frame.
+ */
+.macro pcpu_gprs_exit tsk tmp
+	sh \tmp, TASK_TI_PCPU_GPRS(\tsk)
+.endm
+
 /*
  * NOP sequence
  */
diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index faf9a75ec66d7..3cd60ef18815e 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -3,12 +3,58 @@
 #ifndef __ASM_PERCPU_H
 #define __ASM_PERCPU_H
 
+#include <linux/bits.h>
+#include <linux/stringify.h>
 #include <linux/thread_info.h>
 
+#include <asm/asm.h>
 #include <asm/current.h>
+#include <asm/gpr-num.h>
 
 #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
 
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
+	"li %[" #off "], " __PCPU_GPRS_VALUE "\n"\
+	"sh %[" #off "], %[" #gprs "]\n"		\
+	REG_L " %[" #off "], %[" #pcpu_offset "]\n"\
+	"add %[" #addr "], %[" #pcp "], %[" #off "]\n"
+
+#define __PCPU_GPRS_END(gprs)						\
+	"sh zero, " gprs "\n"
+
 #include <asm-generic/percpu.h>
 
 #endif /* __ASM_PERCPU_H */
diff --git a/arch/riscv/include/asm/ptrace.h b/arch/riscv/include/asm/ptrace.h
index addc8188152f7..355818c709b36 100644
--- a/arch/riscv/include/asm/ptrace.h
+++ b/arch/riscv/include/asm/ptrace.h
@@ -53,6 +53,8 @@ struct pt_regs {
 	unsigned long cause;
 	/* a0 value before the syscall */
 	unsigned long orig_a0;
+	/* Active preemptible per-CPU operation, if any. */
+	unsigned long pcpu_gprs;
 };
 
 #define PTRACE_SYSEMU			0x1f
@@ -145,6 +147,26 @@ static inline unsigned long regs_get_register(struct pt_regs *regs,
 	return *(unsigned long *)((unsigned long)regs + offset);
 }
 
+static __always_inline unsigned long
+regs_get_gpr(struct pt_regs *regs, unsigned int offset)
+{
+	if (unlikely(!offset || offset > MAX_REG_OFFSET))
+		return 0;
+
+	return *(unsigned long *)((unsigned long)regs + offset);
+}
+
+static __always_inline void regs_set_gpr(struct pt_regs *regs,
+					 unsigned int offset, unsigned long val)
+{
+	if (unlikely(!offset || offset > MAX_REG_OFFSET))
+		return;
+
+	*(unsigned long *)((unsigned long)regs + offset) = val;
+}
+
+void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs);
+
 /**
  * regs_get_kernel_argument() - get Nth function argument in kernel
  * @regs:       pt_regs of that context
diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/asm/thread_info.h
index f10ba62b61016..51c4076763c1b 100644
--- a/arch/riscv/include/asm/thread_info.h
+++ b/arch/riscv/include/asm/thread_info.h
@@ -63,6 +63,7 @@ struct thread_info {
 	long			user_sp;	/* User stack pointer */
 	unsigned long		syscall_work;	/* SYSCALL_WORK_ flags */
 	unsigned long		pcpu_offset;
+	unsigned short		pcpu_gprs;
 #ifdef CONFIG_SHADOW_CALL_STACK
 	void			*scs_base;
 	void			*scs_sp;
diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
index f54c336bf547c..bf786d5dd4de3 100644
--- a/arch/riscv/kernel/Makefile
+++ b/arch/riscv/kernel/Makefile
@@ -52,6 +52,7 @@ obj-y	+= alternative.o
 obj-y	+= cpu.o
 obj-y	+= cpufeature.o
 obj-y	+= entry.o
+obj-y	+= entry-common.o
 obj-y	+= irq.o
 obj-y	+= process.o
 obj-y	+= ptrace.o
diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/asm-offsets.c
index f4f7ee976cd94..38f246a691c60 100644
--- a/arch/riscv/kernel/asm-offsets.c
+++ b/arch/riscv/kernel/asm-offsets.c
@@ -39,6 +39,7 @@ void asm_offsets(void)
 
 	OFFSET(TASK_TI_CPU, task_struct, thread_info.cpu);
 	OFFSET(TASK_TI_PCPU_OFFSET, task_struct, thread_info.pcpu_offset);
+	OFFSET(TASK_TI_PCPU_GPRS, task_struct, thread_info.pcpu_gprs);
 	OFFSET(TASK_TI_PREEMPT_COUNT, task_struct, thread_info.preempt_count);
 	OFFSET(TASK_TI_KERNEL_SP, task_struct, thread_info.kernel_sp);
 	OFFSET(TASK_TI_USER_SP, task_struct, thread_info.user_sp);
@@ -130,6 +131,7 @@ void asm_offsets(void)
 	OFFSET(PT_STATUS, pt_regs, status);
 	OFFSET(PT_BADADDR, pt_regs, badaddr);
 	OFFSET(PT_CAUSE, pt_regs, cause);
+	OFFSET(PT_PCPU_GPRS, pt_regs, pcpu_gprs);
 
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
index 628b85e3915a7..65298ac828959 100644
--- a/arch/riscv/kernel/entry.S
+++ b/arch/riscv/kernel/entry.S
@@ -198,6 +198,8 @@ SYM_CODE_START(handle_exception)
 	REG_S s4, PT_CAUSE(sp)
 	REG_S s5, PT_TP(sp)
 
+	pcpu_gprs_entry tp sp s0
+
 	/*
 	 * Set the scratch register to 0, so that if a recursive exception
 	 * occurs, the exception vector knows it came from the kernel
@@ -281,6 +283,14 @@ SYM_CODE_START_NOALIGN(ret_from_exception)
 	move a0, sp
 	call riscv_v_context_nesting_end
 #endif
+	REG_L t0, PT_PCPU_GPRS(sp)
+	beqz t0, .Lpcpu_regs_restored
+	move a0, sp
+	call riscv_pcpu_regs_fixup
+	REG_L t0, PT_PCPU_GPRS(sp)
+.Lpcpu_regs_restored:
+	pcpu_gprs_exit tp t0
+
 	REG_L a0, PT_STATUS(sp)
 	restore_userssp s3, a0
 	/*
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

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
