Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1A9606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 25 Dec 2026 11:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yzJmdNvq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=fh5+bzwB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Mime-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=92Gkcx9utFt9vzb72uWBNfHdx6Xd7x3ayEOIRuRsRd0=; b=yzJmdNvqTU9cCuDTB+Zr08Fc2w
	iurWiTXG84FXQmkihBL2TRYNH7wY9f+M/jDO/zC33bdd2TwsfM9vG6aqnU90R8/u6+oGH1J+DalSu
	Mg41j+SH7u+v3MpnZtoS8x8gnkwPHJD4j1krjzxND+z/vmHEf9ovuE+L+YRW1elG8Kvw40/IvpXBV
	N1kunKM+toCYhwmndwbJiSpTvt8GDVK0ko6mMd6kF6XEBJYIe0kAfHbF5I1gHTvkB3uZKWA3vo2/z
	hl7WrXVIAnDBw/oNVsBVty3Yyb2SbJN+yG2j8n03ruaN4X2UXO63tqeaVc4JiO2KZMI8PKJdY1/g4
	kE7awU2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3ny-0000000GKBY-2v1o;
	Fri, 25 Dec 2026 11:49:50 +0000
Received: from va-2-35.ptr.blmpb.com ([209.127.231.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3nv-0000000GKAv-3lyV
	for linux-riscv@lists.infradead.org;
	Fri, 25 Dec 2026 11:49:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1798199377; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=CNdXSnZXY0VjSKuhr3PDy18BvRtzQcAC+qIJaBIscKU=;
 b=fh5+bzwBHTHi9Bog7SZY3tKxTOFTyyawAdTHZPMKfJ9HzujkgPjL2qekp2rMvVcSlS9OwZ
 8PRdQEugk5ldaWIpRy/6qL9vm1qXtDymWP0jRJti50bGUT0A2LqLoQUQdy6CSR1Em6egxw
 3KR3aAKE8+ocvR0q7QXpaoPeiPh3md8NULdZJD145aZjPw4ip/IkMfVUwMJZegjTSPzLtS
 S+Heu4OgUFyc0hqt5eZTVxRk/6qHdMTDph/ypoKvnpsKOq+GISwWhc0Yu/4qD+LHcTb9b7
 vLUTwsT5ApY/j5XydYdElbP4plwx0/Ly1f+MksXcm+6mIwbCIK4kdl1mgK0Pag==
From: "Yicong Yang" <yang.yicong@picoheart.com>
Received: from G9WYR9K0VW ([120.234.49.250]) by smtp.feishu.cn with ESMTPS; Fri, 25 Dec 2026 19:49:35 +0800
Subject: [PATCH] irqchip/riscv-imsic: Add support for split IPI
Date: Fri, 25 Dec 2026 19:49:32 +0800
Message-Id: <20261225114932.31325-1-yang.yicong@picoheart.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.54.0
To: <anup@brainfault.org>, <tglx@kernel.org>, 
	<linux-riscv@lists.infradead.org>
X-Lms-Return-Path: <lba+26b2e584f+24c972+lists.infradead.org+yang.yicong@picoheart.com>
X-Original-From: Yicong Yang <yang.yicong@picoheart.com>
Cc: <pjw@kernel.org>, <palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, 
	<alex@ghiti.fr>, <linux-kernel@vger.kernel.org>, 
	<geshijian@picoheart.com>, <yang.yicong@picoheart.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_034948_204557_BCDFED65 
X-CRM114-Status: GOOD (  28.49  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The IPIs is implemented by ipi-mux using a single IID on IMSIC
based system. The enable and status of each IPI is managed by
software using atomics thus:
- introduce additional memory access and synchronize overhead
  across CPUs
- barriers between software status and doorbell ring are
  required to ensure visibility. This may further enforce
  hardware to ring the doorbells serialized for IPI broadcast

ipi-mux is necessary and simple to support IPI with less IIDs
per hardware irqfile, e.g. 63. But for high-end server processors
there are usually more IIDs per irqfile thus support to use split
IIDs for each IPI interrupt separately is possible and will help
with the performace. Split IID for each IPI could get rid of the
software managed IPI status and eliminate the related overhead.

Add a split IPI mode besides ipi-mux to support using separate IIDs
for each IPI. Currently user need to enable the split IPI explicitly
by cmdline, otherwise the driver will fallback to the ipi-mux.

With split IPI, significant performance improvement observed for IPI
latency and throughput (and users, e.g. TLB invalidation) on our platform:
                                                    Base   Split    Change
Latency (lower is better)
 smp_call_function_single, CPU 7 -> 8 callback      1.000   0.861   +13.86%
 smp_call_function_single, CPU 7 -> 31 callback     1.000   0.876   +12.39%
 smp_call_function_single, 16-pair callback latency 1.000   0.886   +11.37%
 smp_call_function_many, 31-target completion       1.000   0.688   +31.21%
 libmicro mprotect (-P 1 -T 32 -l 262144 -w)        1.000   0.726   +27.44%
 libmicro munmap (-P 1 -T 32 -l 262144 -w)          1.000   0.859   +14.10%
Throughput (higher is better)
 smp_call_function_single, 16 pairs, callbacks/s    1.000   1.089    +8.90%
 smp_call_function_many, 31 targets, callbacks/s    1.000   1.454   +45.37%
 libmicro mprotect, 32 threads, samples/s           1.000   1.304   +30.38%
 libmicro munmap, 32 threads, samples/s             1.000   1.153   +15.25%
Elapsed time (lower is better)
 hackbench (-P -g 1 -f 16)                          1.000   0.915    +8.54%
 hackbench (-T -g 1 -f 16)                          1.000   0.924    +7.60%

Signed-off-by: Yicong Yang <yang.yicong@picoheart.com>
---
 .../admin-guide/kernel-parameters.txt         |   6 +
 drivers/irqchip/Kconfig                       |   9 +
 drivers/irqchip/irq-riscv-imsic-early.c       | 195 +++++++++++++++++-
 drivers/irqchip/irq-riscv-imsic-platform.c    |   2 +-
 drivers/irqchip/irq-riscv-imsic-state.c       |   4 +-
 drivers/irqchip/irq-riscv-imsic-state.h       |  55 +++++
 6 files changed, 264 insertions(+), 7 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 36a6e3bfeb74..bf58b783d3b4 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -2757,6 +2757,12 @@ Kernel parameters
 			and thus want to reduce MMIO traps when triggering IPIs
 			to multiple harts.
 
+	irqchip.riscv_imsic_split_ipi=
+			[RISC-V,EARLY]
+			Enables support to use a separate IMSIC interrupt identity
+			for each IPI type. This requires the kernel to be built
+			with CONFIG_RISCV_IMSIC_SPLIT_IPI.
+
 	irqfixup	[HW]
 			When an interrupt is not handled search all handlers
 			for it. Intended to get systems with badly broken
diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index de26e80246b8..74a50ad2490b 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -656,6 +656,15 @@ config RISCV_IMSIC
 	select IRQ_MSI_IOMMU
 	select IRQ_MSI_LIB
 
+config RISCV_IMSIC_SPLIT_IPI
+	bool "Use separate IMSIC interrupt identities for RISC-V IPIs"
+	depends on RISCV_IMSIC && SMP
+	help
+	  Allow the IMSIC to deliver each IPI type using its own interrupt
+	  identity instead of multiplexing them on a single identity.
+	  Select this mode at boot with irqchip.riscv_imsic_split_ipi=1.
+	  Without the parameter, the IMSIC still uses IPI multiplexing.
+
 config RISCV_RPMI_SYSMSI
 	bool
 	depends on RISCV && MAILBOX
diff --git a/drivers/irqchip/irq-riscv-imsic-early.c b/drivers/irqchip/irq-riscv-imsic-early.c
index 06726a062b75..49a5c5b58eeb 100644
--- a/drivers/irqchip/irq-riscv-imsic-early.c
+++ b/drivers/irqchip/irq-riscv-imsic-early.c
@@ -16,15 +16,18 @@
 #include <linux/irqchip.h>
 #include <linux/irqchip/chained_irq.h>
 #include <linux/irqchip/riscv-imsic.h>
+#include <linux/kstrtox.h>
 #include <linux/module.h>
 #include <linux/pci.h>
 #include <linux/spinlock.h>
 #include <linux/smp.h>
+#include <asm/barrier.h>
 
 #include "irq-riscv-imsic-state.h"
 
 static int imsic_parent_irq;
 bool imsic_noipi __ro_after_init;
+DEFINE_STATIC_KEY_FALSE_RO(imsic_split_ipi_key);
 
 static int __init imsic_noipi_cfg(char *buf)
 {
@@ -33,6 +36,172 @@ static int __init imsic_noipi_cfg(char *buf)
 }
 early_param("irqchip.riscv_imsic_noipi", imsic_noipi_cfg);
 
+#ifdef CONFIG_RISCV_IMSIC_SPLIT_IPI
+
+static bool imsic_split_ipi_requested __initdata;
+static struct irq_domain *imsic_split_ipi_domain __ro_after_init;
+
+static int __init imsic_split_ipi_cfg(char *buf)
+{
+	bool enable;
+	int ret;
+
+	ret = kstrtobool(buf, &enable);
+	if (ret)
+		return ret;
+
+	imsic_split_ipi_requested = enable;
+	return 0;
+}
+early_param("irqchip.riscv_imsic_split_ipi", imsic_split_ipi_cfg);
+
+static void imsic_split_ipi_send(unsigned int cpu, unsigned int id)
+{
+	struct imsic_local_config *local = per_cpu_ptr(imsic->global.local, cpu);
+
+	writel_relaxed(id, local->msi_va);
+}
+
+static void imsic_split_ipi_send_mask(struct irq_data *d, const struct cpumask *mask)
+{
+	unsigned int id = irqd_to_hwirq(d);
+	unsigned int cpu;
+
+	/* Order queued work before the relaxed MMIO writes to the doorbells. */
+	RISCV_FENCE(w, o);
+	for_each_cpu(cpu, mask)
+		imsic_split_ipi_send(cpu, id);
+}
+
+static void imsic_split_ipi_mask(struct irq_data *d)
+{
+	__imsic_id_clear_enable(irqd_to_hwirq(d));
+}
+
+static void imsic_split_ipi_unmask(struct irq_data *d)
+{
+	__imsic_id_set_enable(irqd_to_hwirq(d));
+}
+
+static const struct irq_chip imsic_split_ipi_chip = {
+	.name		= "IMSIC-Split-IPI",
+	.irq_mask	= imsic_split_ipi_mask,
+	.irq_unmask	= imsic_split_ipi_unmask,
+	.ipi_send_mask	= imsic_split_ipi_send_mask,
+};
+
+static int imsic_split_ipi_alloc(struct irq_domain *d, unsigned int virq,
+				 unsigned int nr_irqs, void *arg)
+{
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < nr_irqs; i++) {
+		ret = irq_set_percpu_devid(virq + i);
+		if (ret)
+			return ret;
+
+		irq_domain_set_info(d, virq + i, IMSIC_IPI_ID + i,
+				    &imsic_split_ipi_chip, NULL,
+				    handle_percpu_devid_irq, NULL, NULL);
+	}
+
+	return 0;
+}
+
+static const struct irq_domain_ops imsic_split_ipi_domain_ops = {
+	.alloc	= imsic_split_ipi_alloc,
+	.free	= irq_domain_free_irqs_top,
+};
+
+static int __init imsic_split_ipi_init(void)
+{
+	struct fwnode_handle *fwnode;
+	struct irq_domain *domain;
+	int virq;
+
+	if (imsic_noipi || !imsic_split_ipi_requested)
+		return -ENODEV;
+
+	if (riscv_ipi_have_virq_range())
+		return -EEXIST;
+
+	if (imsic->global.nr_ids < IPI_MAX)
+		return -ENOSPC;
+
+	fwnode = irq_domain_alloc_named_fwnode("IMSIC-Split-IPI");
+	if (!fwnode)
+		return -ENOMEM;
+
+	domain = irq_domain_create_linear(fwnode, IPI_MAX + 1,
+					  &imsic_split_ipi_domain_ops, NULL);
+	if (!domain) {
+		virq = -ENOMEM;
+		goto out_free_fwnode;
+	}
+
+	domain->flags |= IRQ_DOMAIN_FLAG_IPI_SINGLE;
+	irq_domain_update_bus_token(domain, DOMAIN_BUS_IPI);
+	virq = irq_domain_alloc_irqs(domain, IPI_MAX, NUMA_NO_NODE, NULL);
+	if (virq < 0)
+		goto out_remove_domain;
+
+	imsic_split_ipi_domain = domain;
+	riscv_ipi_set_virq_range(virq, IPI_MAX);
+
+	/* IID 1 is already reserved. Keep the remaining IPI IDs out of MSI allocation. */
+	for (unsigned int id = IMSIC_IPI_ID + 1; id <= IPI_MAX; id++)
+		irq_matrix_assign_system(imsic->matrix, id, false);
+
+	static_branch_enable(&imsic_split_ipi_key);
+	pr_info("%pfwP: providing split IPIs using interrupts %d-%d\n",
+		imsic->global.fwnode, IMSIC_IPI_ID, IPI_MAX);
+
+	return 0;
+
+out_remove_domain:
+	irq_domain_remove(domain);
+out_free_fwnode:
+	irq_domain_free_fwnode(fwnode);
+	return virq;
+}
+
+static void imsic_split_ipi_restore(void)
+{
+	unsigned int id, virq;
+
+	for (id = IMSIC_IPI_ID; id <= IPI_MAX; id++) {
+		virq = irq_find_mapping(imsic_split_ipi_domain, id);
+		__imsic_eix_update(id, 1, false, irq_percpu_is_enabled(virq));
+	}
+}
+
+static int imsic_handle_split_ipi(unsigned long iid)
+{
+	/* Pair with imsic_split_ipi_send_mask() */
+	RISCV_FENCE(i, r);
+	return generic_handle_domain_irq(imsic_split_ipi_domain, iid);
+}
+
+#else /* CONFIG_RISCV_IMSIC_SPLIT_IPI */
+
+static inline int __init imsic_split_ipi_init(void)
+{
+	return -ENODEV;
+}
+
+static inline void imsic_split_ipi_restore(void)
+{
+}
+
+
+static inline int imsic_handle_split_ipi(unsigned long iid)
+{
+	return -EINVAL;
+}
+
+#endif /* CONFIG_RISCV_IMSIC_SPLIT_IPI */
+
 #ifdef CONFIG_SMP
 static void imsic_ipi_send(unsigned int cpu)
 {
@@ -46,6 +215,11 @@ static void imsic_ipi_starting_cpu(void)
 	if (imsic_noipi)
 		return;
 
+	if (imsic_split_ipi_enabled()) {
+		imsic_split_ipi_restore();
+		return;
+	}
+
 	/* Enable IPIs for current CPU. */
 	__imsic_id_set_enable(IMSIC_IPI_ID);
 }
@@ -56,7 +230,8 @@ static void imsic_ipi_dying_cpu(void)
 		return;
 
 	/* Disable IPIs for current CPU. */
-	__imsic_id_clear_enable(IMSIC_IPI_ID);
+	if (!imsic_split_ipi_enabled())
+		__imsic_id_clear_enable(IMSIC_IPI_ID);
 }
 
 static int __init imsic_ipi_domain_init(void)
@@ -66,6 +241,13 @@ static int __init imsic_ipi_domain_init(void)
 	if (imsic_noipi)
 		return 0;
 
+	virq = imsic_split_ipi_init();
+	if (!virq)
+		return 0;
+	else if (virq != -ENODEV)
+		pr_warn("%pfwP: split IPI setup failed (%d), fallback to IPI Mux\n",
+			imsic->global.fwnode, virq);
+
 	/* Create IMSIC IPI multiplexing */
 	virq = ipi_mux_create(IPI_MAX, imsic_ipi_send);
 	if (virq <= 0)
@@ -75,7 +257,8 @@ static int __init imsic_ipi_domain_init(void)
 	riscv_ipi_set_virq_range(virq, IPI_MAX);
 
 	/* Announce that IMSIC is providing IPIs */
-	pr_info("%pfwP: providing IPIs using interrupt %d\n", imsic->global.fwnode, IMSIC_IPI_ID);
+	pr_info("%pfwP: providing IPIs using interrupt %d (IPI Mux)\n",
+		imsic->global.fwnode, IMSIC_IPI_ID);
 
 	return 0;
 }
@@ -107,6 +290,11 @@ static void imsic_handle_irq(struct irq_desc *desc)
 	while ((local_id = csr_swap(CSR_TOPEI, 0))) {
 		local_id >>= TOPEI_ID_SHIFT;
 
+		if (imsic_split_ipi_enabled() && imsic_id_is_split_ipi(local_id)) {
+			imsic_handle_split_ipi(local_id);
+			continue;
+		}
+
 		if (!imsic_noipi && local_id == IMSIC_IPI_ID) {
 			if (IS_ENABLED(CONFIG_SMP))
 				ipi_mux_process();
@@ -213,8 +401,7 @@ static int __init imsic_early_probe(struct fwnode_handle *fwnode)
 	 * Setup cpuhp state (must be done after setting imsic_parent_irq)
 	 *
 	 * Don't disable per-CPU IMSIC file when CPU goes offline
-	 * because this affects IPI and the masking/unmasking of
-	 * virtual IPIs is done via generic IPI-Mux
+	 * because IPI enable state is managed separately from device MSIs.
 	 */
 	cpuhp_setup_state(CPUHP_AP_IRQ_RISCV_IMSIC_STARTING, "irqchip/riscv/imsic:starting",
 			  imsic_starting_cpu, imsic_dying_cpu);
diff --git a/drivers/irqchip/irq-riscv-imsic-platform.c b/drivers/irqchip/irq-riscv-imsic-platform.c
index 8961c4cdd981..044a6cf89fb0 100644
--- a/drivers/irqchip/irq-riscv-imsic-platform.c
+++ b/drivers/irqchip/irq-riscv-imsic-platform.c
@@ -357,7 +357,7 @@ int imsic_irqdomain_init(void)
 	pr_info("%pfwP: per-CPU IDs %d at base address %pa\n",
 		imsic->global.fwnode, global->nr_ids, &global->base_addr);
 	pr_info("%pfwP: total %d interrupts available\n",
-		imsic->global.fwnode, num_possible_cpus() * (global->nr_ids - 1));
+		imsic->global.fwnode, num_possible_cpus() * (global->nr_ids - imsic_ipi_num()));
 
 	return 0;
 }
diff --git a/drivers/irqchip/irq-riscv-imsic-state.c b/drivers/irqchip/irq-riscv-imsic-state.c
index d7ce474124b5..3e43dfebac37 100644
--- a/drivers/irqchip/irq-riscv-imsic-state.c
+++ b/drivers/irqchip/irq-riscv-imsic-state.c
@@ -135,7 +135,7 @@ static bool __imsic_local_sync(struct imsic_local_priv *lpriv)
 	lockdep_assert_held(&lpriv->lock);
 
 	for_each_set_bit(i, lpriv->dirty_bitmap, imsic->global.nr_ids + 1) {
-		if (!i || (!imsic_noipi && i == IMSIC_IPI_ID))
+		if (!i || imsic_id_is_ipi(i))
 			goto skip;
 		vec = &lpriv->vectors[i];
 
@@ -420,7 +420,7 @@ void imsic_vector_debug_show(struct seq_file *m, struct imsic_vector *vec, int i
 	seq_printf(m, "%*starget_cpu      : %5u\n", ind, "", vec->cpu);
 	seq_printf(m, "%*starget_local_id : %5u\n", ind, "", vec->local_id);
 	seq_printf(m, "%*sis_reserved     : %5u\n", ind, "",
-		   (!imsic_noipi && vec->local_id <= IMSIC_IPI_ID) ? 1 : 0);
+		   !vec->local_id || imsic_id_is_ipi(vec->local_id));
 	seq_printf(m, "%*sis_enabled      : %5u\n", ind, "", is_enabled ? 1 : 0);
 	seq_printf(m, "%*sis_move_pending : %5u\n", ind, "", mvec ? 1 : 0);
 	if (mvec) {
diff --git a/drivers/irqchip/irq-riscv-imsic-state.h b/drivers/irqchip/irq-riscv-imsic-state.h
index d4da6e50afb4..8348d4bdcb37 100644
--- a/drivers/irqchip/irq-riscv-imsic-state.h
+++ b/drivers/irqchip/irq-riscv-imsic-state.h
@@ -10,6 +10,7 @@
 #include <linux/irqchip/riscv-imsic.h>
 #include <linux/irqdomain.h>
 #include <linux/fwnode.h>
+#include <linux/jump_label.h>
 #include <linux/timer.h>
 
 #define IMSIC_IPI_ID				1
@@ -105,4 +106,58 @@ void imsic_state_offline(void);
 int imsic_setup_state(struct fwnode_handle *fwnode, void *opaque);
 int imsic_irqdomain_init(void);
 
+#ifdef CONFIG_RISCV_IMSIC_SPLIT_IPI
+DECLARE_STATIC_KEY_FALSE(imsic_split_ipi_key);
+
+static inline bool imsic_split_ipi_enabled(void)
+{
+	return IS_ENABLED(CONFIG_RISCV_IMSIC_SPLIT_IPI) &&
+	       static_branch_unlikely(&imsic_split_ipi_key);
+}
+
+static inline bool imsic_id_is_split_ipi(unsigned long id)
+{
+	return id >= IMSIC_IPI_ID && id < IMSIC_IPI_ID + IPI_MAX;
+}
+
+static inline bool imsic_id_is_ipi(unsigned long id)
+{
+	if (imsic_split_ipi_enabled())
+		return imsic_id_is_split_ipi(id);
+
+	return id == IMSIC_IPI_ID && !imsic_noipi;
+}
+
+static inline unsigned int imsic_ipi_num(void)
+{
+	if (imsic_split_ipi_enabled())
+		return IPI_MAX;
+
+	return 1;
+}
+
+#else /* CONFIG_RISCV_IMSIC_SPLIT_IPI */
+
+static inline bool imsic_split_ipi_enabled(void)
+{
+	return false;
+}
+
+static inline bool imsic_id_is_split_ipi(unsigned long id)
+{
+	return false;
+}
+
+static inline bool imsic_id_is_ipi(unsigned long id)
+{
+	return !imsic_noipi && id == IMSIC_IPI_ID;
+}
+
+static inline unsigned int imsic_ipi_num(void)
+{
+	return 1;
+}
+
+#endif /* CONFIG_RISCV_IMSIC_SPLIT_IPI */
+
 #endif
-- 
2.54.0 (Apple Git-157)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
