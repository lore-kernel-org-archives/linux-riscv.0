Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1BF606A31D
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 01:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bemqUP6h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fk8LLlag
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=H4o/GMlhB1fL4BHJIWb50Q5tUaiL1mtCTmqBr7yACA8=; b=bemqUP6hT0SdnmhE9V3G62BWBB
	8unX0+2Eoqux31hJP405xaFam8kAHSCU1WGMp6+u2kIl5rsaLd1PSEDvnKwA7zB5LRi9j6kyGXiff
	P7pGq81jdor0DbBcMi8831B/Xcw4Zz6qm7qxxPMKMOCgG9Q9FJYZUhlQbQQfi57xf+Qv3usrfguIJ
	D8Lv4aUO3UOXahwI5UxCSrea9B+Ga6wI7oB+OsVk2gqR4XqgGta8V6ZJuJtKGrArB+VS0BvknPJIf
	ewJlIZyYuNyCVJE51QtgIF1ipAqY21juDndileJmkXlWLfCZ9Sp2iArShAaXNQMIsJLDQ5jdDpvVY
	Bk+/j/Tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMgo-00000000wc9-0lvd;
	Fri, 18 Dec 2026 01:23:18 +0000
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMgj-00000000wb4-3tGH
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 01:23:16 +0000
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2f03f3631b2so7397705ad.2
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 17:23:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797556993; x=1798161793; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9/1cF4YT2BmNdaepxGo9gIU7NWU1/6s/9Q6muorDKHo=;
        b=Fk8LLlagQVevX64Pw95N/co/Kah72TtXLorU48jQwLU2C5dvn4RrgR9sS+n0PSFQnb
         XiYPzaoYPmjbEaA5bWx8siYyFXR7Dv65gwRP6O6P72qMUs6RAsyP88FOnWF1yx40io3f
         W4WAGN58BGj9n4Blh4Y2ObFrgX8vfETiRVIRIwfvK7JV1Y1LUqzZqYnxGhyvp1YUwmO6
         pHF37AaQq9N8MFJCBy1MeSVnHsJMkB+zE7x8FWVhYKs9HANXENtvKrxnTyOT7FDc9LGq
         37Zg3mod0So+qZ+Lk0ocZ+ZfuDWG+BIz+60iYrB/M2E2rpC7urccNmsq7oFT57SOJ/Yw
         87KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797556993; x=1798161793;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/1cF4YT2BmNdaepxGo9gIU7NWU1/6s/9Q6muorDKHo=;
        b=p8TnJdsG8j0fsat4BrZ2A754LTlPfSt3I7jWNzgphPF8RYfhl3xjy4wCQG6zck+OHD
         5YLObD93Oy3WLWatioy8nu23CU5rRSrYaTek9hM1fxMBM/lpv0NPzDRuMJqCqAWf5TxZ
         h6Du1p4qTDn05ckakPFH6suquQdCUUot+h0IpxHqUDmHRPsypGjdAEiAR/BcjdFOB99a
         dX03x8tQSyI5WBDbqZs9l3ch7taRnEZmiXopbW4osGe5km0GYAzLgwGs3NAMxdxFxlV0
         6TWurWiRGThAg8tItn2fcujSBAv9t0zZq58NPGI0I0EFgdtSytgLsgPDj6fO72FUPF2E
         mtzA==
X-Gm-Message-State: AB4q+uF0C/mVZN3Z0CHCGxOcPIbn+rSXtuZZch1QFtPJjqUgzFw6eq/p
	u6TE5UKI1ZJGv8AX97TEkG4MOfll2DngmUWOBjVzVuqv9rDMn6lCpsvX
X-Gm-Gg: AZFdTZcLcCqWE7/7YelWrZNnGgJU16/vFMOiuXj7C8O71XdESDfNsbQhyfpeajap20B
	MG2hx2fABBiLbxBoVVHhxAduzrhFJ90z9+0KsSHQIQVrPSAGbskG9X14A3UEb6aUlVIWuwaW0TJ
	lSCs36P8cU4uV4DsRd+CLlq77qpd0LyHjFGJoHSF2XKzFXbiEwkkbDRo0sQJ+VZPKhkY7+5vkdE
	BvbBb4wtYupFzJG/49Qg/ZrnsUQIR71sqJRkQJb0nqsVYfux5Af71ZFb2fIbLm/mw3hG+Gpfyli
	j/uEPqGBnxcEizkeSDxktCeKyVoAlkgs5YYsgD/BT3ROv8XiUIz+c+u+ZmaALjz6t53k1uZJ8M8
	gE419VRuhfgyB2P+AZujoNw6nJcmuKu/ljWzmVia6BXqiNkaS+sj2mia8q+UJz3a1/88WKtJwlW
	xGRVzfT34TLnkqq8VQzx5uy5H2iPr2s+Oo+KgJuU8DDwDzNDG2DmllnbkZIgaQ8AioYGAhVoXwp
	NI4Z2BGq1HG0xdliLUkHbIEoQBUbGHkJD6r6ZR77u9rx56qjA9/+Uy9t2Jtb1FLwFEiaAs+z+wU
	NwGYMsxfoFa6/xIxqH2zjvX+5OBPixSciih+MYe/nuQs+T/Y
X-Received: by 2002:a17:903:2285:b0:2f4:1e89:522b with SMTP id d9443c01a7336-2f56b684e2amr4628865ad.50.1797556992417;
        Thu, 17 Dec 2026 17:23:12 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52bf8788esm52894885ad.11.2026.12.17.17.23.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:23:12 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Anup Patel <anup@brainfault.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	"GUO Ren (XuanTie)" <guoren@kernel.org>,
	Hui Wang <hui.wang@canonical.com>,
	Deepak Gupta <debug@rivosinc.com>,
	Drew Fustini <fustini@kernel.org>,
	Jisheng Zhang <jszhang@kernel.org>,
	Charles Mirabile <cmirabil@redhat.com>,
	Martin Kaiser <martin@kaiser.cx>,
	Rui Qi <qirui.001@bytedance.com>,
	Osama Abdelkader <osama.abdelkader@gmail.com>
Cc: linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yixun Lan <dlan@gentoo.org>,
	Longbin Li <looong.bin@gmail.com>,
	Guodong Xu <guodong.xu@oss.qualcomm.com>
Subject: [RFC PATCH] RISC-V: Add priority check to IPI device
Date: Fri, 18 Dec 2026 09:22:40 +0800
Message-ID: <20261218012242.105521-1-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_172315_156101_9D041C0A 
X-CRM114-Status: GOOD (  28.28  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a SoC both uses IMSIC and ACLINT SSWI device, the used IPI device
depends on which device appears first in the devicetree. It will cause
undesired behavior like the closed link mentioned.

Add a priority to each IPI device, so every interrupt controller can
register its own IPI device, and the architecture can decide which
one to used.

Reported-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
Closes: https://lore.kernel.org/all/20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com/
Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
---
 arch/riscv/include/asm/smp.h            |  33 ++++++-
 arch/riscv/kernel/Makefile              |   1 +
 arch/riscv/kernel/ipi.c                 | 103 ++++++++++++++++++++++
 arch/riscv/kernel/irq.c                 |   1 +
 arch/riscv/kernel/sbi-ipi.c             |  75 +++++++---------
 drivers/irqchip/irq-aclint-sswi.c       |  71 +++++----------
 drivers/irqchip/irq-riscv-imsic-early.c | 109 ++++++++++++++----------
 include/linux/cpuhotplug.h              |   3 +-
 8 files changed, 257 insertions(+), 139 deletions(-)
 create mode 100644 arch/riscv/kernel/ipi.c

diff --git a/arch/riscv/include/asm/smp.h b/arch/riscv/include/asm/smp.h
index bed39fff1f8a..7b92989a7051 100644
--- a/arch/riscv/include/asm/smp.h
+++ b/arch/riscv/include/asm/smp.h
@@ -12,6 +12,7 @@
 
 #define INVALID_HARTID ULONG_MAX
 
+struct irq_desc;
 struct seq_file;
 extern unsigned long boot_cpu_hartid;
 
@@ -27,6 +28,25 @@ enum ipi_message_type {
 	IPI_MAX
 };
 
+struct riscv_ipi_device {
+	struct hlist_node node;
+	const char *name;
+
+	int priority;
+
+	unsigned int nr_ipi;
+	unsigned int irq;
+
+	void (*mux_send)(unsigned int cpu);
+
+	void (*handle)(struct irq_desc *desc);
+
+	int (*startup)(unsigned int cpu, int irq);
+	int (*teardown)(unsigned int cpu, int irq);
+
+	void (*post_setup)(bool selected);
+};
+
 #ifdef CONFIG_SMP
 
 #include <linux/jump_label.h>
@@ -60,7 +80,10 @@ void riscv_ipi_disable(void);
 /* Check if IPI interrupt numbers are available */
 bool riscv_ipi_have_virq_range(void);
 
-/* Set the IPI interrupt numbers for arch (called by irqchip drivers) */
+void riscv_ipi_register(struct riscv_ipi_device *dev);
+void ipi_init(void);
+
+/* Set the IPI interrupt numbers for arch */
 void riscv_ipi_set_virq_range(int virq, int nr);
 
 /* Check other CPUs stop or not */
@@ -111,6 +134,14 @@ static inline bool riscv_ipi_have_virq_range(void)
 	return false;
 }
 
+static inline void riscv_ipi_register(struct riscv_ipi_device *dev)
+{
+}
+
+static inline void ipi_init(void)
+{
+}
+
 static inline void riscv_ipi_set_virq_range(int virq, int nr)
 {
 }
diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
index f54c336bf547..7f92ef39d5b3 100644
--- a/arch/riscv/kernel/Makefile
+++ b/arch/riscv/kernel/Makefile
@@ -86,6 +86,7 @@ obj-$(CONFIG_RISCV_ISA_V)	+= vector.o
 obj-$(CONFIG_RISCV_ISA_V)	+= kernel_mode_vector.o
 obj-$(CONFIG_SMP)		+= smpboot.o
 obj-$(CONFIG_SMP)		+= smp.o
+obj-$(CONFIG_SMP)		+= ipi.o
 obj-$(CONFIG_SMP)		+= cpu_ops.o
 
 obj-$(CONFIG_RISCV_BOOT_SPINWAIT) += cpu_ops_spinwait.o
diff --git a/arch/riscv/kernel/ipi.c b/arch/riscv/kernel/ipi.c
new file mode 100644
index 000000000000..7d491d81eca4
--- /dev/null
+++ b/arch/riscv/kernel/ipi.c
@@ -0,0 +1,103 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Multiplex several IPIs over a single HW IPI.
+ *
+ * Copyright (c) 2022 Ventana Micro Systems Inc.
+ */
+
+#define pr_fmt(fmt) "riscv: ipi: " fmt
+#include <linux/cpu.h>
+#include <linux/init.h>
+#include <linux/irq.h>
+#include <linux/irqdomain.h>
+#include <linux/list.h>
+#include <asm/smp.h>
+
+static __ro_after_init HLIST_HEAD(ipi_devices);
+static struct riscv_ipi_device *ipi_candidate __initdata;
+static const struct riscv_ipi_device *device __ro_after_init;
+static int ipi_virq __ro_after_init;
+
+void __init riscv_ipi_register(struct riscv_ipi_device *ipi_device)
+{
+	if (!hlist_unhashed(&ipi_device->node))
+		return;
+
+	hlist_add_head(&ipi_device->node, &ipi_devices);
+	if (!ipi_candidate || ipi_device->priority > ipi_candidate->priority)
+		ipi_candidate = ipi_device;
+}
+
+static int ipi_starting_cpu(unsigned int cpu)
+{
+	return device->startup(cpu, ipi_virq);
+}
+
+static int ipi_dying_cpu(unsigned int cpu)
+{
+	return device->teardown(cpu, ipi_virq);
+}
+
+void __init ipi_init(void)
+{
+	struct riscv_ipi_device *ipi_device = ipi_candidate;
+	struct irq_domain *domain;
+	int virq = 0, ret;
+
+	if (!ipi_device) {
+		/* At least CLINT is always registered in M mode */
+		if (!IS_ENABLED(CONFIG_RISCV_M_MODE))
+			pr_err("unable to find available IPI devices\n");
+		return;
+	}
+
+	/* Find parent domain and register chained handler */
+	domain = irq_find_matching_fwnode(riscv_get_intc_hwnode(), DOMAIN_BUS_ANY);
+	if (!domain) {
+		pr_err("unable to find INTC IRQ domain\n");
+		goto notify;
+	}
+
+	ipi_virq = irq_create_mapping(domain, ipi_device->irq);
+	if (!ipi_virq) {
+		pr_err("unable to create INTC IRQ mapping\n");
+		goto notify;
+	}
+
+	virq = ipi_mux_create(ipi_device->nr_ipi, ipi_device->mux_send);
+	if (virq <= 0) {
+		pr_err("unable to create muxed IPIs\n");
+		goto notify;
+	}
+
+	device = ipi_device;
+
+	/* Setup chained handler to the parent domain interrupt */
+	irq_set_chained_handler(ipi_virq, ipi_device->handle);
+
+notify:
+	hlist_for_each_entry(ipi_device, &ipi_devices, node) {
+		if (ipi_device->post_setup)
+			ipi_device->post_setup(ipi_device == device);
+	}
+
+	if (!device)
+		return;
+
+	ret = cpuhp_setup_state(CPUHP_AP_IRQ_RISCV_IPI_MUX_STARTING,
+				"irqchip/riscv-ipi-mux:starting", ipi_starting_cpu,
+				device->teardown ? ipi_dying_cpu : NULL);
+	if (ret) {
+		pr_err("failed to register IPI hotplug callbacks: %d\n", ret);
+		irq_set_chained_handler(ipi_virq, NULL);
+		device = NULL;
+		return;
+	}
+
+	/* Set vIRQ range */
+	riscv_ipi_set_virq_range(virq, device->nr_ipi);
+
+	/* Announce which device is providing IPIs */
+	pr_info("providing IPIs using interrupt %d with device %s (priority %d)\n",
+		device->irq, device->name, device->priority);
+}
diff --git a/arch/riscv/kernel/irq.c b/arch/riscv/kernel/irq.c
index 017d42e778be..b843f9f3957f 100644
--- a/arch/riscv/kernel/irq.c
+++ b/arch/riscv/kernel/irq.c
@@ -153,4 +153,5 @@ void __init init_IRQ(void)
 	if (!handle_arch_irq)
 		panic("No interrupt controller found.");
 	sbi_ipi_init();
+	ipi_init();
 }
diff --git a/arch/riscv/kernel/sbi-ipi.c b/arch/riscv/kernel/sbi-ipi.c
index eeec178a9b95..76343fafce3b 100644
--- a/arch/riscv/kernel/sbi-ipi.c
+++ b/arch/riscv/kernel/sbi-ipi.c
@@ -10,14 +10,12 @@
 #include <linux/init.h>
 #include <linux/irq.h>
 #include <linux/irqchip/chained_irq.h>
-#include <linux/irqdomain.h>
 #include <asm/sbi.h>
+#include <asm/smp.h>
 
 DEFINE_STATIC_KEY_FALSE(riscv_sbi_for_rfence);
 EXPORT_SYMBOL_GPL(riscv_sbi_for_rfence);
 
-static int sbi_ipi_virq;
-
 static void sbi_ipi_handle(struct irq_desc *desc)
 {
 	struct irq_chip *chip = irq_desc_get_chip(desc);
@@ -30,57 +28,46 @@ static void sbi_ipi_handle(struct irq_desc *desc)
 	chained_irq_exit(chip, desc);
 }
 
-static int sbi_ipi_starting_cpu(unsigned int cpu)
+static int sbi_ipi_starting_cpu(unsigned int cpu, int irq)
 {
-	enable_percpu_irq(sbi_ipi_virq, irq_get_trigger_type(sbi_ipi_virq));
+	enable_percpu_irq(irq, irq_get_trigger_type(irq));
 	return 0;
 }
 
-void __init sbi_ipi_init(void)
+static void __init sbi_ipi_post_setup(bool selected)
 {
-	int virq;
-	struct irq_domain *domain;
-
-	if (riscv_ipi_have_virq_range())
+	if (!selected)
 		return;
 
-	domain = irq_find_matching_fwnode(riscv_get_intc_hwnode(),
-					  DOMAIN_BUS_ANY);
-	if (!domain) {
-		pr_err("unable to find INTC IRQ domain\n");
-		return;
-	}
-
-	sbi_ipi_virq = irq_create_mapping(domain, RV_IRQ_SOFT);
-	if (!sbi_ipi_virq) {
-		pr_err("unable to create INTC IRQ mapping\n");
-		return;
-	}
-
-	virq = ipi_mux_create(IPI_MAX, sbi_send_ipi);
-	if (virq <= 0) {
-		pr_err("unable to create muxed IPIs\n");
-		irq_dispose_mapping(sbi_ipi_virq);
-		return;
-	}
-
-	irq_set_chained_handler(sbi_ipi_virq, sbi_ipi_handle);
-
-	/*
-	 * Don't disable IPI when CPU goes offline because
-	 * the masking/unmasking of virtual IPIs is done
-	 * via generic IPI-Mux
-	 */
-	cpuhp_setup_state(CPUHP_AP_IRQ_RISCV_SBI_IPI_STARTING,
-			  "irqchip/sbi-ipi:starting",
-			  sbi_ipi_starting_cpu, NULL);
-
-	riscv_ipi_set_virq_range(virq, IPI_MAX);
-	pr_info("providing IPIs using SBI IPI extension\n");
-
 	/*
 	 * Use the SBI remote fence extension to avoid
 	 * the extra context switch needed to handle IPIs.
 	 */
 	static_branch_enable(&riscv_sbi_for_rfence);
 }
+
+static struct riscv_ipi_device sbi_ipi_device __ro_after_init = {
+	.name		= "SBI IPI",
+	.priority	= 0,
+	.nr_ipi		= IPI_MAX,
+	.irq		= RV_IRQ_SOFT,
+	.startup	= sbi_ipi_starting_cpu,
+	.mux_send	= sbi_send_ipi,
+	/*
+	 * Don't disable IPI when CPU goes offline because
+	 * the masking/unmasking of virtual IPIs is done
+	 * via generic IPI-Mux
+	 */
+	.teardown	= NULL,
+	.handle		= sbi_ipi_handle,
+	.post_setup	= sbi_ipi_post_setup,
+};
+
+void __init sbi_ipi_init(void)
+{
+	if (IS_ENABLED(CONFIG_RISCV_SBI_V01) ||
+	    (!sbi_spec_is_0_1() && sbi_probe_extension(SBI_EXT_IPI))) {
+		riscv_ipi_register(&sbi_ipi_device);
+		pr_info("Register SBI IPI device\n");
+	}
+}
diff --git a/drivers/irqchip/irq-aclint-sswi.c b/drivers/irqchip/irq-aclint-sswi.c
index 34572db94f3d..11206bfff158 100644
--- a/drivers/irqchip/irq-aclint-sswi.c
+++ b/drivers/irqchip/irq-aclint-sswi.c
@@ -16,7 +16,6 @@
 #include <asm/sbi.h>
 #include <asm/vendorid_list.h>
 
-static int sswi_ipi_virq __ro_after_init;
 static DEFINE_PER_CPU(void __iomem *, sswi_cpu_regs);
 
 static void aclint_sswi_ipi_send(unsigned int cpu)
@@ -43,22 +42,33 @@ static void aclint_sswi_ipi_handle(struct irq_desc *desc)
 	chained_irq_exit(chip, desc);
 }
 
-static int aclint_sswi_starting_cpu(unsigned int cpu)
+static int aclint_sswi_starting_cpu(unsigned int cpu, int irq)
 {
-	enable_percpu_irq(sswi_ipi_virq, irq_get_trigger_type(sswi_ipi_virq));
+	enable_percpu_irq(irq, irq_get_trigger_type(irq));
 
 	return 0;
 }
 
-static int aclint_sswi_dying_cpu(unsigned int cpu)
+static int aclint_sswi_dying_cpu(unsigned int cpu, int irq)
 {
 	aclint_sswi_ipi_clear();
 
-	disable_percpu_irq(sswi_ipi_virq);
+	disable_percpu_irq(irq);
 
 	return 0;
 }
 
+static struct riscv_ipi_device sswi_ipi_device __ro_after_init = {
+	.name		= "ACLINT SSWI",
+	.priority	= 10,
+	.nr_ipi		= IPI_MAX,
+	.irq		= RV_IRQ_SOFT,
+	.mux_send	= aclint_sswi_ipi_send,
+	.startup	= aclint_sswi_starting_cpu,
+	.teardown	= aclint_sswi_dying_cpu,
+	.handle		= aclint_sswi_ipi_handle,
+};
+
 static int __init aclint_sswi_parse_irq(struct fwnode_handle *fwnode, void __iomem *reg)
 {
 	u32 contexts = of_irq_count(to_of_node(fwnode));
@@ -102,9 +112,7 @@ static int __init aclint_sswi_parse_irq(struct fwnode_handle *fwnode, void __iom
 
 static int __init aclint_sswi_probe(struct fwnode_handle *fwnode)
 {
-	struct irq_domain *domain;
 	void __iomem *reg;
-	int virq, rc;
 
 	if (!is_of_node(fwnode))
 		return -EINVAL;
@@ -116,45 +124,7 @@ static int __init aclint_sswi_probe(struct fwnode_handle *fwnode)
 	}
 
 	/* Parse SSWI setting */
-	rc = aclint_sswi_parse_irq(fwnode, reg);
-	if (rc < 0)
-		return rc;
-
-	/* If mulitple SSWI devices are present, do not register irq again */
-	if (sswi_ipi_virq)
-		return 0;
-
-	/* Find riscv intc domain and create IPI irq mapping */
-	domain = irq_find_matching_fwnode(riscv_get_intc_hwnode(), DOMAIN_BUS_ANY);
-	if (!domain) {
-		pr_err("%pfwP: Failed to find INTC domain\n", fwnode);
-		return -ENOENT;
-	}
-
-	sswi_ipi_virq = irq_create_mapping(domain, RV_IRQ_SOFT);
-	if (!sswi_ipi_virq) {
-		pr_err("unable to create ACLINT SSWI IRQ mapping\n");
-		return -ENOMEM;
-	}
-
-	/* Register SSWI irq and handler */
-	virq = ipi_mux_create(IPI_MAX, aclint_sswi_ipi_send);
-	if (virq <= 0) {
-		pr_err("unable to create muxed IPIs\n");
-		irq_dispose_mapping(sswi_ipi_virq);
-		return virq < 0 ? virq : -ENOMEM;
-	}
-
-	irq_set_chained_handler(sswi_ipi_virq, aclint_sswi_ipi_handle);
-
-	cpuhp_setup_state(CPUHP_AP_IRQ_ACLINT_SSWI_STARTING,
-			  "irqchip/aclint-sswi:starting",
-			  aclint_sswi_starting_cpu,
-			  aclint_sswi_dying_cpu);
-
-	riscv_ipi_set_virq_range(virq, IPI_MAX);
-
-	return 0;
+	return aclint_sswi_parse_irq(fwnode, reg);
 }
 
 /* generic/MIPS variant */
@@ -166,8 +136,9 @@ static int __init generic_aclint_sswi_probe(struct fwnode_handle *fwnode)
 	if (rc)
 		return rc;
 
-	/* Announce that SSWI is providing IPIs */
-	pr_info("providing IPIs using ACLINT SSWI\n");
+	pr_info("%pfwP: Register ACLINT SSWI IPI device\n", fwnode);
+
+	riscv_ipi_register(&sswi_ipi_device);
 
 	return 0;
 }
@@ -198,8 +169,10 @@ static int __init thead_aclint_sswi_probe(struct fwnode_handle *fwnode)
 	if (rc)
 		return rc;
 
+	riscv_ipi_register(&sswi_ipi_device);
+
 	/* Announce that SSWI is providing IPIs */
-	pr_info("providing IPIs using THEAD ACLINT SSWI\n");
+	pr_info("%pfwP: Register THEAD ACLINT SSWI IPI device\n", fwnode);
 
 	return 0;
 }
diff --git a/drivers/irqchip/irq-riscv-imsic-early.c b/drivers/irqchip/irq-riscv-imsic-early.c
index 06726a062b75..b668ee64ddbf 100644
--- a/drivers/irqchip/irq-riscv-imsic-early.c
+++ b/drivers/irqchip/irq-riscv-imsic-early.c
@@ -58,31 +58,10 @@ static void imsic_ipi_dying_cpu(void)
 	/* Disable IPIs for current CPU. */
 	__imsic_id_clear_enable(IMSIC_IPI_ID);
 }
-
-static int __init imsic_ipi_domain_init(void)
-{
-	int virq;
-
-	if (imsic_noipi)
-		return 0;
-
-	/* Create IMSIC IPI multiplexing */
-	virq = ipi_mux_create(IPI_MAX, imsic_ipi_send);
-	if (virq <= 0)
-		return virq < 0 ? virq : -ENOMEM;
-
-	/* Set vIRQ range */
-	riscv_ipi_set_virq_range(virq, IPI_MAX);
-
-	/* Announce that IMSIC is providing IPIs */
-	pr_info("%pfwP: providing IPIs using interrupt %d\n", imsic->global.fwnode, IMSIC_IPI_ID);
-
-	return 0;
-}
 #else
+static void imsic_ipi_send(unsigned int cpu) { }
 static void imsic_ipi_starting_cpu(void) { }
 static void imsic_ipi_dying_cpu(void) { }
-static int __init imsic_ipi_domain_init(void) { return 0; }
 #endif
 
 /*
@@ -139,13 +118,13 @@ static void imsic_hw_states_init(void)
 	imsic_local_delivery(true);
 }
 
-static int imsic_starting_cpu(unsigned int cpu)
+static int imsic_starting_cpu(unsigned int cpu, int irq)
 {
 	/* Mark per-CPU IMSIC state as online */
 	imsic_state_online();
 
 	/* Enable per-CPU parent interrupt */
-	enable_percpu_irq(imsic_parent_irq, irq_get_trigger_type(imsic_parent_irq));
+	enable_percpu_irq(irq, irq_get_trigger_type(irq));
 
 	/* Initialize the IMSIC registers to enable the interrupt delivery */
 	imsic_hw_states_init();
@@ -153,7 +132,7 @@ static int imsic_starting_cpu(unsigned int cpu)
 	return 0;
 }
 
-static int imsic_dying_cpu(unsigned int cpu)
+static int imsic_dying_cpu(unsigned int cpu, int irq)
 {
 	/* Cleanup IPIs */
 	imsic_ipi_dying_cpu();
@@ -166,6 +145,59 @@ static int imsic_dying_cpu(unsigned int cpu)
 	return 0;
 }
 
+static int imsic_parent_starting_cpu(unsigned int cpu)
+{
+	return imsic_starting_cpu(cpu, imsic_parent_irq);
+}
+
+static int imsic_parent_dying_cpu(unsigned int cpu)
+{
+	return imsic_dying_cpu(cpu, imsic_parent_irq);
+}
+
+static void __init imsic_setup_parent_irq(void)
+{
+	int rc;
+
+	imsic_noipi = true;
+
+	/* Setup chained handler to the parent domain interrupt */
+	irq_set_chained_handler(imsic_parent_irq, imsic_handle_irq);
+
+	/*
+	 * Setup cpuhp state (must be done after setting imsic_parent_irq)
+	 *
+	 * Don't disable per-CPU IMSIC file when CPU goes offline
+	 * because this affects IPI and the masking/unmasking of
+	 * virtual IPIs is done via generic IPI-Mux
+	 */
+	rc = cpuhp_setup_state(CPUHP_AP_IRQ_RISCV_IMSIC_STARTING,
+			       "irqchip/riscv/imsic:starting",
+			       imsic_parent_starting_cpu, imsic_parent_dying_cpu);
+	if (rc) {
+		irq_set_chained_handler(imsic_parent_irq, NULL);
+		pr_err("%pfwP: failed to set up parent IRQ: %d\n", imsic->global.fwnode, rc);
+	}
+}
+
+static void __init imsic_ipi_post_setup(bool selected)
+{
+	if (!selected)
+		imsic_setup_parent_irq();
+}
+
+static struct riscv_ipi_device imsic_ipi_device __ro_after_init = {
+	.name		= "IMSIC",
+	.priority	= 100,
+	.nr_ipi		= IPI_MAX,
+	.irq		= RV_IRQ_EXT,
+	.mux_send	= imsic_ipi_send,
+	.startup	= imsic_starting_cpu,
+	.teardown	= imsic_dying_cpu,
+	.handle		= imsic_handle_irq,
+	.post_setup	= imsic_ipi_post_setup,
+};
+
 static int imsic_pm_notifier(struct notifier_block *self, unsigned long cmd, void *v)
 {
 	switch (cmd) {
@@ -199,27 +231,18 @@ static int __init imsic_early_probe(struct fwnode_handle *fwnode)
 		return -ENOENT;
 	}
 
-	/* Initialize IPI domain */
-	rc = imsic_ipi_domain_init();
-	if (rc) {
-		pr_err("%pfwP: Failed to initialize IPI domain\n", fwnode);
+	rc = cpu_pm_register_notifier(&imsic_pm_notifier_block);
+	if (rc)
 		return rc;
+
+	if (IS_ENABLED(CONFIG_SMP) && !imsic_noipi) {
+		riscv_ipi_register(&imsic_ipi_device);
+		pr_info("%pfwP: Register IMSIC IPI device\n", fwnode);
+	} else {
+		imsic_setup_parent_irq();
 	}
 
-	/* Setup chained handler to the parent domain interrupt */
-	irq_set_chained_handler(imsic_parent_irq, imsic_handle_irq);
-
-	/*
-	 * Setup cpuhp state (must be done after setting imsic_parent_irq)
-	 *
-	 * Don't disable per-CPU IMSIC file when CPU goes offline
-	 * because this affects IPI and the masking/unmasking of
-	 * virtual IPIs is done via generic IPI-Mux
-	 */
-	cpuhp_setup_state(CPUHP_AP_IRQ_RISCV_IMSIC_STARTING, "irqchip/riscv/imsic:starting",
-			  imsic_starting_cpu, imsic_dying_cpu);
-
-	return cpu_pm_register_notifier(&imsic_pm_notifier_block);
+	return 0;
 }
 
 static int __init imsic_early_dt_init(struct device_node *node, struct device_node *parent)
diff --git a/include/linux/cpuhotplug.h b/include/linux/cpuhotplug.h
index 1b6dba159bb2..a9167e40b7b8 100644
--- a/include/linux/cpuhotplug.h
+++ b/include/linux/cpuhotplug.h
@@ -143,9 +143,8 @@ enum cpuhp_state {
 	CPUHP_AP_IRQ_EIOINTC_STARTING,
 	CPUHP_AP_IRQ_AVECINTC_STARTING,
 	CPUHP_AP_IRQ_SIFIVE_PLIC_STARTING,
-	CPUHP_AP_IRQ_ACLINT_SSWI_STARTING,
 	CPUHP_AP_IRQ_RISCV_IMSIC_STARTING,
-	CPUHP_AP_IRQ_RISCV_SBI_IPI_STARTING,
+	CPUHP_AP_IRQ_RISCV_IPI_MUX_STARTING,
 	CPUHP_AP_ARM_MVEBU_COHERENCY,
 	CPUHP_AP_PERF_X86_AMD_UNCORE_STARTING,
 	CPUHP_AP_PERF_X86_STARTING,
-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
