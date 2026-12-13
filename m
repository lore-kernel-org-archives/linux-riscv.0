Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD3B606A327
	for <linux-riscv@archiver.kernel.org>; Sun, 13 Dec 2026 02:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=twyUMFT9;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oFQJQGyt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6oih9GUCEpTLmcFrKitaGefr532WYZT0OXH8n7959Q0=; b=twyUMFT9hgGz6VMhCA8ZKAFM9m
	uRWJO/yyWfrt4CnMl4Z9wZknfffd+c15XVPu5DXQ0KhORGYmSCnrh27sIRL67Com8bu1urlvifMPk
	We5Eud2Wd4qxWSzbgMlXwaXLCE0OtWKKZRAJROoPQLpoSnpfxAe0yo0YkmYn+uCgqUGjeTEE2MMea
	A4h4+DMrBR2aI0DEmCB/Yv5hGwW1QcpgUbka8O6+/ce3PhPjMoWJL/Z20jMHlIA+CCBKuvl7Ixwms
	5f+RmABvbppvqGOkoIodRPlwagNhp8cXfyskDYCU9+7AVkHRP/yof2DSRfQr3TNDPlzUMJrbmyNIK
	6VgO1G0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcZa9-00000003tvj-0dwF;
	Sun, 13 Dec 2026 02:45:01 +0000
Received: from out-116.mta0.migadu.com ([2001:41d0:1004:224b::74] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcZa5-00000003tv9-25O2
	for linux-riscv@lists.infradead.org;
	Sun, 13 Dec 2026 02:44:59 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=oXB9svEVxgicEMOy3MXTpnqIsPpYcu09Hvm51qlC504=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797129891; v=1; x=1797734691;
 b=oFQJQGytalL5mgRIvOewMBUjZoj9knL/P/Vz2HkM3ijZt6nYbGsfOguifCIg6nV1QZbDTQ/K
 45N4+jD2iopI3/R0mgdHi4GyMD3Hrpq660m2r6hqkJHIrBGHdxxcoolVkNP+JEqWYU+Y8nVRw18
 SsZGEO2jiMk2p80VhDv44Bd0=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 727f878c49adf5b2;
	Sun, 13 Dec 2026 02:44:50 +0000
X-Mizu-Trace-ID: 727f878c49adf5b2
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Thomas Gleixner <tglx@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Samuel Holland <samuel.holland@sifive.com>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Radu Rendec <radu@rendec.net>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	chengyang.chou@mediatek.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH] irqchip/sifive-plic: Restore enables on CPU online
Date: Sun, 13 Dec 2026 10:44:28 +0800
Message-ID: <20261213024434.51840-1-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.48.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_184458_046990_055FB831 
X-CRM114-Status: GOOD (  14.92  )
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

On a system with one PLIC per socket, an interrupt routed by the PLIC
of a socket can only be delivered to the harts of that socket. When all
of them go offline, migrate_one_irq() cannot move the interrupt, warns
"set affinity failed(-22)", and the interrupt stays routed to the last
of these CPUs, with its enable bit set in that hart's context.

When that CPU comes back online, the interrupt is still not delivered.
OpenSBI clears the enable bits of the hart's contexts when it starts
the hart, and plic_starting_cpu() only sets the threshold again. Linux
still considers the interrupt enabled and routed to an online CPU, but
the device behind it gets no more interrupts.

This can be reproduced on QEMU virt. With two NUMA nodes, it has two
sockets with one PLIC each, and the PLIC of the second socket handles
the PCI interrupts:

  $ qemu-system-riscv64 -M virt -smp 2 -nographic \
      -object memory-backend-ram,id=m0,size=128M \
      -numa node,cpus=0,memdev=m0 -numa node,cpus=1 \
      -kernel Image -initrd rootfs.cpio -drive file=disk.img,format=raw
  ...
  # cat /sys/devices/system/node/node1/cpulist
  1
  # echo 0 > /sys/devices/system/cpu/cpu1/online
  IRQ12: set affinity failed(-22).
  CPU1: off
  # cat /proc/irq/12/effective_affinity_list
  1
  # echo 1 > /sys/devices/system/cpu/cpu1/online
  # dd if=/dev/vda of=/dev/null bs=512 count=1 iflag=direct // The dd hangs.

Since commit 14ff9e54dd14 ("irqchip/sifive-plic: Cache the interrupt
enable state"), handler::enable_save holds the enable state of each
context. Write it back in plic_starting_cpu() before the threshold is
set, the same way plic_irq_resume() does after a system suspend.

The patch was written with the help of an AI coding assistant.

Fixes: ccbe80bad571 ("irqchip/sifive-plic: Enable/Disable external interrupts upon cpu online/offline")
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
I don't have any RISC-V hardware, so this has only been tested on QEMU.
I ran into this on a two-socket QEMU VM while testing numa=fake, which
turned out to be unrelated.

 drivers/irqchip/irq-sifive-plic.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/irqchip/irq-sifive-plic.c b/drivers/irqchip/irq-sifive-plic.c
index 85d1755e767d..8be32d53c11d 100644
--- a/drivers/irqchip/irq-sifive-plic.c
+++ b/drivers/irqchip/irq-sifive-plic.c
@@ -507,6 +507,7 @@ static int plic_dying_cpu(unsigned int cpu)
 static int plic_starting_cpu(unsigned int cpu)
 {
 	struct plic_handler *handler = this_cpu_ptr(&plic_handlers);
+	u32 __iomem *enable = handler->enable_base;
 
 	if (plic_parent_irq)
 		enable_percpu_irq(plic_parent_irq,
@@ -514,6 +515,17 @@ static int plic_starting_cpu(unsigned int cpu)
 	else
 		pr_warn("%pfwP: cpu%d: parent irq not available\n",
 			handler->priv->fwnode, cpu);
+
+	/*
+	 * SBI firmware may clear the enable bits of this context when it
+	 * starts the hart. Restore them, so interrupts which are still
+	 * routed to this CPU are delivered again.
+	 */
+	scoped_guard(raw_spinlock, &handler->enable_lock) {
+		for (unsigned int i = 0; i < handler->priv->irq_groups; i++)
+			writel(handler->enable_save[i], enable + i);
+	}
+
 	plic_set_threshold(handler, PLIC_ENABLE_THRESHOLD);
 
 	return 0;

base-commit: 0ff77dc2f2ed090ee1c7de01c2b4e68f546f6fd7
-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
