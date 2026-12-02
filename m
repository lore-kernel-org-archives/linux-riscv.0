Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE70606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 07:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y7LGLB3X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Pg3b5j4q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Sm0AJdP7UNuWE37F1jKoMRO8a3VNsnIVYI0EnGkL4Es=; b=y7LGLB3XUXbrYFmJ5dJLXDht8R
	afTMAFWepWO+CtZJ1c3YpagLOE4iuNT78C9sVfjf1XQ63IpSjXtTHIzdIYFtUzjbszvyObIagcBB8
	ewiNwGGieYHcyeWWVoPUQPj4fIc6k56xYiRXOVDOueOdZlaRtaN2JnE63UCGLmvekZ0ht/lbBXR+j
	xqLCrkEcezqYi6YXo9seDeLSH/jwEQEGrWlsxdN2JYd2UdMIvask+VwtbWgzIxW00LyGyqZG+UqRz
	FwSRSAjtVWyW2stG+5gsNTWfGRfzSvuMgx1U/UTU7ioTpGK2+AuaDR/EZyWum6HWxd0AErjez2tBA
	UjqJy6Yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeLb-0000000ASpK-3eks;
	Wed, 02 Dec 2026 07:01:49 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeLY-0000000ASnL-1Jxe
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 07:01:46 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-38692f62b22so2131970eec.0
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 23:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796194903; x=1796799703; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j5T4X4kbuKi85O6sShgLEavtpViHEj4eSfzQUCJ7wBY=;
        b=Pg3b5j4qPdBvxs4zHbJZttviNR3VYlsaabPBm5v3tgjm9GRUyyQav5brPNDV33qAYO
         bntgEgrAOgXzgUA6SbecZZN4WYE0hZxu6n8CjKR8+ZqHFhyB+4lmFRoujiskLaIchMG9
         NsNlknfxS522LnjGjSUOLNLfEpRx2VZiKs5VOKWIxw0abXSswVBbgln8scLcclKqwQr1
         lE3HHU6ignlvPBPnOkdh3+ESLpLltrFQTtbwKj7wsI2PeBpMpOmsnaJfpKodw0ws1jpc
         mryE7uhovkCXzUofLtQ3b/kCS8+N0tI4epXX0eX+jm0D7GMzSHtxH92Sjf5HT2L4B0jd
         x5Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194903; x=1796799703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j5T4X4kbuKi85O6sShgLEavtpViHEj4eSfzQUCJ7wBY=;
        b=X1hs1pUgcURiZto+S+26BkibbynWG4b9UGo2ZXRwde7SkpqImhuOZQksmVxrfDXjD3
         zXQ0BH0D7JeT9P6G0Cd9/zccA5rbREKhx78gTPhSh340yst065Xk3PnHo+3kE4BC46Gk
         Jl6Tzl3UC9R6TbEX2Tfqd5NAXwVWzPAapy1e/iSKygk0C9K7gYx93sOZKnZxq4GYOr/9
         4JInbrPqiUpO1+hYVjXTv4Zv8dXlFHF6IM71L7KikbEXWBWVKWMjdD9cdB17AMMWri/1
         9tecwRySmjJiBNjfgG28dExpjaT5YgYiu3SjoXH4o098GJyW+zHaMGNvUav7JF1bIlu4
         wlQw==
X-Forwarded-Encrypted: i=1; AL+hErFnDujagTj/2OV4NIsQPLX3f1kwqwhbZeBC/ynG2CDA89ownssFiil4lFjz/s+dPZa9/ftb6hwBaYWFog==@lists.infradead.org
X-Gm-Message-State: APuU4Z8WjPDB/Bt7dOGZNN1O7DHm557crKW5u0uxIoOkLcQYNZV0q+67
	mZg2e/c8+QVc7jjb9hrbuFDsYQfPuqwzZIhg9MZae5mbNIGazZTwS1mStqOGnBsJET4=
X-Gm-Gg: AZFdTZfMeCUwLIv3R4K7hWwjSbJQLeyZwlPBEupx6jFhlt6DfYv0AXZU4vEVK+kOBaw
	yUa5azze1rNVKLMLtEY+8+PqaUTkVcEsRUOxngjWO8wsTf+p4CNZqE204TyjzVHtCxSSZoenvou
	+XAafLpyEUKI2frWZgbwn/6SMbViqZRnIONJH3RvDUZNVC6Fu75msswz9X7zviH6iwDU2sEiRMb
	SX9XzUif2hyEiui36QqH060vzz5CD5GXvcU+WsrbWES3cT1jq56E992lLpnH8TXzn+bC9IycTu3
	ybB8FurqVIrO49pAnGpLLjwyiyK21Y1Zf1uLJGwq9a96khjdbePPO5UaMUJT1Mi3RCo7uvmBLgI
	uHMK2zfUbiE7cS5M2WaWIjIMOtyTGly63BrrcJ34uqS53eHcGql9lFLEjopmiBDvsYkRGDfRjkJ
	4Csgr6VmHK7mEaSYzE6du6ud6s9LrLbBWDNE9Ll5L3mwlmirPyUNK1oPL1yhqmcTBGTOC9AvTCF
	4fW5twdG427Ty40I8WytgVGZYLPETpdN6/XOMUaFTTirJ1cJHBseYuP+U79xpZwQ8NSpLfE76eC
	eqpAGIdZ5Epowblz/pP17yZhB9GwLjDXcO6o6Zh3DYwdcWCQmTyK/A1Tu7cZU2BH2sxIqNZAQQR
	nV4Pu+g==
X-Received: by 2002:a05:7300:6d03:b0:375:b560:a323 with SMTP id 5a478bee46e88-3856c0ce045mr54057709eec.1.1796194902896;
        Tue, 01 Dec 2026 23:01:42 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([122.224.103.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm122961153eec.14.2026.12.01.23.01.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:01:42 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	himanshu.chauhan@oss.qualcomm.com,
	conor@kernel.org,
	anup.patel@oss.qualcomm.com
Cc: clement.leger@linux.dev,
	cuiyunhui@bytedance.com,
	atish.patra@linux.dev,
	peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	will@kernel.org,
	tglx@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	shuah@kernel.org,
	yuanzhu@bytedance.com,
	yang.susheng@zte.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangzhanpeng.jasper@bytedance.com
Subject: [PATCH v14 03/10] riscv: sse: mask events during shutdown and kexec
Date: Wed,  2 Dec 2026 15:00:07 +0800
Message-ID: <20261202070003.42491-15-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_230144_357479_39B02018 
X-CRM114-Status: GOOD (  18.30  )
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

SSE delivery is independent of normal S-mode interrupts. Firmware may also
retain an event registration until Linux explicitly unregisters it. A hart
must therefore stop accepting SSE events before Linux stops servicing the
registered handler.

Mask SSE on the local hart before panic stop, CPU stop, restart, poweroff,
and crash shutdown paths. This prevents firmware from entering Linux-owned
handler state after the corresponding CPU or kernel context is no longer
valid.

A crash kernel cannot identify or take ownership of registrations
inherited from the crashed kernel. Reject a later normal kexec while such
SSE state may still exist, rather than transferring unknown firmware state
to another kernel.

The restriction is deliberately based on firmware SSE availability, not
CONFIG_RISCV_SBI_SSE or registrations made by the crash kernel. Disabling
SSE in the crash kernel does not establish that registrations left by the
crashed kernel are absent. Consequently, normal kexec from a crash kernel
is also rejected when firmware advertises SSE but no registrations were
actually left behind. This conservative restriction remains until a safe
way to establish or clear inherited firmware state is available.

Use a common shutdown helper for halt and poweroff, which already
perform the same operations in the same order.

Link: https://lore.kernel.org/r/as7-3PbWDxygadnJ@hu-himchau-blr.qualcomm.com/
Link: https://lore.kernel.org/r/0305b6b3-8292-4a4d-a473-dc26a39beca1@linux.dev/
Reviewed-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 arch/riscv/kernel/machine_kexec.c | 11 +++++++++++
 arch/riscv/kernel/reset.c         | 27 ++++++++++++++++++++++-----
 arch/riscv/kernel/smp.c           | 17 +++++++++++++++++
 3 files changed, 50 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/kernel/machine_kexec.c b/arch/riscv/kernel/machine_kexec.c
index 738df176ff6f..24e7affae70b 100644
--- a/arch/riscv/kernel/machine_kexec.c
+++ b/arch/riscv/kernel/machine_kexec.c
@@ -14,10 +14,13 @@
 #include <asm/set_memory.h>	/* For set_memory_x() */
 #include <linux/compiler.h>	/* For unreachable() */
 #include <linux/cpu.h>		/* For cpu_down() */
+#include <linux/crash_dump.h>
 #include <linux/reboot.h>
 #include <linux/interrupt.h>
 #include <linux/irq.h>
 
+#include <asm/sse.h>
+
 /*
  * machine_kexec_prepare - Initialize kexec
  *
@@ -36,6 +39,13 @@ machine_kexec_prepare(struct kimage *image)
 	unsigned int control_code_buffer_sz = 0;
 	int i = 0;
 
+	/* A crash kernel cannot tear down registrations inherited from firmware. */
+	if (is_kdump_kernel() && image->type != KEXEC_TYPE_CRASH &&
+	    riscv_sse_available()) {
+		pr_err("Normal kexec from a crash kernel is unsupported with SSE\n");
+		return -EOPNOTSUPP;
+	}
+
 	/* Find the Flattened Device Tree and save its physical address */
 	for (i = 0; i < image->nr_segments; i++) {
 		if (image->segment[i].memsz <= sizeof(fdt))
@@ -127,6 +137,7 @@ void
 machine_crash_shutdown(struct pt_regs *regs)
 {
 	local_irq_disable();
+	riscv_sse_mask_current_hart();
 
 	/* shutdown non-crashing cpus */
 	crash_smp_send_stop();
diff --git a/arch/riscv/kernel/reset.c b/arch/riscv/kernel/reset.c
index 14eb08a6db85..55482404f6f7 100644
--- a/arch/riscv/kernel/reset.c
+++ b/arch/riscv/kernel/reset.c
@@ -6,9 +6,26 @@
 #include <linux/efi.h>
 #include <linux/reboot.h>
 #include <linux/pm.h>
+#include <linux/smp.h>
 
-static void __noreturn default_power_off(void)
+#include <asm/sse.h>
+
+#ifndef CONFIG_SMP
+void __noreturn panic_smp_self_stop(void)
+{
+	riscv_sse_mask_current_hart();
+	local_irq_disable();
+
+	for (;;)
+		cpu_relax();
+}
+#endif
+
+static void __noreturn riscv_shutdown(void)
 {
+	riscv_sse_mask_current_hart();
+	do_kernel_power_off();
+
 	while (1)
 		wait_for_interrupt();
 }
@@ -18,6 +35,8 @@ EXPORT_SYMBOL(pm_power_off);
 
 void machine_restart(char *cmd)
 {
+	riscv_sse_mask_current_hart();
+
 	/*
 	 * UpdateCapsule() depends on the system being reset via ResetSystem().
 	 */
@@ -30,12 +49,10 @@ void machine_restart(char *cmd)
 
 void machine_halt(void)
 {
-	do_kernel_power_off();
-	default_power_off();
+	riscv_shutdown();
 }
 
 void machine_power_off(void)
 {
-	do_kernel_power_off();
-	default_power_off();
+	riscv_shutdown();
 }
diff --git a/arch/riscv/kernel/smp.c b/arch/riscv/kernel/smp.c
index 07027cfeba4b..5b05243e1deb 100644
--- a/arch/riscv/kernel/smp.c
+++ b/arch/riscv/kernel/smp.c
@@ -22,10 +22,13 @@
 #include <linux/irq.h>
 #include <linux/irq_work.h>
 #include <linux/nmi.h>
+#include <linux/panic.h>
 
 #include <asm/tlbflush.h>
 #include <asm/cacheflush.h>
 #include <asm/cpu_ops.h>
+#include <asm/sbi.h>
+#include <asm/sse.h>
 
 static const char * const ipi_names[] = {
 	[IPI_RESCHEDULE]	= "Rescheduling interrupts",
@@ -66,8 +69,18 @@ int riscv_hartid_to_cpuid(unsigned long hartid)
 	return -ENOENT;
 }
 
+void __noreturn panic_smp_self_stop(void)
+{
+	riscv_sse_mask_current_hart();
+	local_irq_disable();
+
+	for (;;)
+		cpu_relax();
+}
+
 static void ipi_stop(void)
 {
+	riscv_sse_mask_current_hart();
 	set_cpu_online(smp_processor_id(), false);
 	while (1)
 		wait_for_interrupt();
@@ -78,6 +91,7 @@ static atomic_t waiting_for_crash_ipi = ATOMIC_INIT(0);
 
 static inline void ipi_cpu_crash_stop(unsigned int cpu, struct pt_regs *regs)
 {
+	riscv_sse_mask_current_hart();
 	crash_save_cpu(regs, cpu);
 
 	atomic_dec(&waiting_for_crash_ipi);
@@ -241,6 +255,8 @@ void smp_send_stop(void)
 {
 	unsigned long timeout;
 
+	riscv_sse_mask_current_hart();
+
 	if (num_online_cpus() > 1) {
 		cpumask_t mask;
 
@@ -288,6 +304,7 @@ void crash_smp_send_stop(void)
 		return;
 
 	cpus_stopped = 1;
+	riscv_sse_mask_current_hart();
 
 	/*
 	 * If this cpu is the only one alive at this point in time, online or
-- 
2.50.1 (Apple Git-155)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
