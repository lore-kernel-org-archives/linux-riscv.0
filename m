Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A2A606A33A
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 12:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z+WC48Lq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DRz/uS3g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rI2iFSxwCt8KEWT86scT8h1u0NjbF+HUJdiSNh+qauQ=; b=Z+WC48Lq9eT5u5aIabOGIQHAFI
	s9jQS0pTcGPEdcsuP8AjaUGLfp9zYmmyxDFf+zACg2brRknZT8pPrXCmQt0H0gB08ZumT1LGHW/g5
	CaBpAycIjWimnhNmx/LrBNCuGn7b5Z/QpKCsCvCVMsqXWPb7Xe+n9ROUkpQfas3xYzBdJTBzto5xv
	aIz1IJ6MJo95EnN1S5je0bHAiuDkZyNNT/cT2sLGBymgSZFGzt1zuHdxRqv+0YO7VNqTczXva8ASC
	38z2tYUHIsXtgKt51rF8mVvCVJiYre843V+AcFhJswOjA4DBJOpecIizGRvLfsJSrrprMaYV+voui
	81Xe5Tlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5z5-0000000EbKE-0Tl6;
	Thu, 03 Dec 2026 12:32:23 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5z2-0000000EbHZ-3Fj4
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 12:32:22 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f020d0169eso71487575ad.0
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 04:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301140; x=1796905940; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMn9MlZjY2+5XAlYixyLZBtpzikfX5NtRNgT2i8q7E4=;
        b=DRz/uS3gLAA5meY2ePWOUi1IlYIB7TzJCYbwPwKwJ0FkB+e0Spg0OeCrv0AJXysLvc
         IrtgA+94izpP67gT93MvU1hbgUwdrx6wofzfbh4/6ORPjS9z37YRDNwqStvzo+2mv1+/
         GMecFPTIrQFDBkRPurnp93UdncFiTOS5Jj5yHfn4u3g8OgiSDQcUa4uRe/HVOBkbzbOy
         nkXEJdBXVdYaq0j+GHxIFJbLG7TxA1qt/1beRislkz1NlELqXWOjH1T+Nh/YospEmMfd
         SXh39fbulSrc8NSWAVgFvihop1bTn/9dImKNk6vOdNDtDKxR75j4jmWsuvSLepUxW5Th
         EgzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301140; x=1796905940;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WMn9MlZjY2+5XAlYixyLZBtpzikfX5NtRNgT2i8q7E4=;
        b=K/xxLKPol57PN0xaJaz4piw63N42YmqwrhgwXgfTyjhoalK0ZskW7fj9zEwT9f1NDT
         0HBFVboRpAt7WzAtPqvSqVMtm/hcqHYeWjDrlR42XiO9NhLt4UeApiafMSXzN3ZUKNPg
         Wnu22qKAEr0jU1q40iVgDvFOi4Xxuc3HBMPJhMff5sCsu6bwll64uXfZ1rCFNScSQYHa
         2LLM23Q1d6AYKRKDP7xovTI/kX4Pni9Yg42qEtSoiTj1RzUYQFWJrRvW5dyvY6AUaqpB
         c7Zw/cZb3KpJ7dqI0r4jTsgMvwmtxagKH/ux5oZiKMQlICD/Pp6l2XcMrXAVY/DHi3as
         7rmg==
X-Forwarded-Encrypted: i=1; AL+hErFiJt0VNNQu1y6YPpNrZPq1L3txRDJB06n2mN2Bpqyiu4G3N/v89h2dcCa4VmsmjSuTjibKrUzv3zMQCQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/QWwvBuy1jrSX2fPhZAT7xaJa+CS50deRLx/4xG9jrSYhUtY0L
	MDPXK3joNWBqDtj3FsDYgTsTGPPeozRFuuVr0g1uAX07jy6C4PiulsuYlLH5DEyMM+qzL8RqUT3
	40cpO
X-Gm-Gg: AZFdTZfqQf+ORqt2Fa1Zei7PwyhOotnGYXsrnFg5EIRgIwUtupSVBp0BYfUjAFmQ3/q
	VJGH6x3/HpS/dwwbXSdGESx3zRNvHZiUdEziyoGNToUu+0EX6UTopgApqMHC4Q3w5wmU/7scfiP
	1UwPhRypit0IefoEc3Qvb5TQfqe4f3WZAMlPMTOa9eH9GhT2Z4a19Bl9x6GKB6ItCmzIvPDHHrU
	P9HLpO2uphPFnu9rqkqTktmFKdbjTdGN813Az+3D4PnD/EayCTQVOX4y83uEleUbzqo4JGBcPWu
	idx0NNE5VAbTdhc1RK+hVnwVss+RGtZkFJCDBrSSO11AS0EI3a7W1Sgm5u8seAzYSbym6JhtlNs
	K0SoHDcSID0T8ouHjtEa1iv1ap77zEVeG8gaTWyBqPNv5ddXyvRRawiGPBT7Ue2XCVFNFHGDSCD
	sEe1wR5Zpe6G2mifjxAOVTO5xKp+EmzrMaom2s3PFjxSvZmKbA+o+dw9V8g+NiVbKvVLBauxgVM
	pTwimbxc5lGwrIOU/7MI37K8utyRRW34LKZkHbb3VDF+Xr7Ro2VapbOZgjuK8u5nP5CAd8yXu4p
	R6U0u7lHUBz4Mjay8r7p9J1PlxccfyAdxx9nDwfY+rBU6GU/y4dSoUOg+JKcAYfhMaklE2rzxhD
	q454jgQ==
X-Received: by 2002:a17:903:22c8:b0:2e9:84f2:3738 with SMTP id d9443c01a7336-2f03ef597e3mr438637805ad.6.1796301139445;
        Thu, 03 Dec 2026 04:32:19 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([63.216.146.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm81745605ad.30.2026.12.03.04.32.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 04:32:18 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: anup@brainfault.org,
	tglx@kernel.org
Cc: radu@rendec.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Subject: [PATCH v2 4/5] irqchip/riscv-imsic: Finish vector retirement before IRQ reuse
Date: Thu,  3 Dec 2026 20:31:46 +0800
Message-ID: <20261203123147.32183-5-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261203123147.32183-1-zhangzhanpeng.jasper@bytedance.com>
References: <20261203123147.32183-1-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_043220_817437_1575215F 
X-CRM114-Status: GOOD (  20.03  )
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

The IMSIC chained handler can read a Linux IRQ number before teardown
and look up its descriptor after the IRQ core has reused that number.
synchronize_irq() waits for the child's interrupt handler, but it does
not cover the IMSIC handler between the load and the lookup.

Clear the IRQ mapping and retire both vectors of a cancelled move on
their owning CPUs. Wait for the local sync callback on each online
owner, with no vector locks held, before returning from IRQ-domain
free. The callback runs with interrupts disabled, so the owner has
either finished dispatching the old number or will read the cleared
mapping. Return each vector ID only after clearing its hardware state.

An offline CPU flushes dirty vectors at startup. If it has already
flushed them but is not yet online for IPIs, let its local timer pick
up the retirement.

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/irqchip/irq-riscv-imsic-state.c | 79 +++++++++++++++++++++++--
 drivers/irqchip/irq-riscv-imsic-state.h |  1 +
 2 files changed, 74 insertions(+), 6 deletions(-)

diff --git a/drivers/irqchip/irq-riscv-imsic-state.c b/drivers/irqchip/irq-riscv-imsic-state.c
index cc27fd624..840e83fde 100644
--- a/drivers/irqchip/irq-riscv-imsic-state.c
+++ b/drivers/irqchip/irq-riscv-imsic-state.c
@@ -531,26 +531,83 @@ static void imsic_vector_free(struct imsic_vector *vec)
 	raw_spin_unlock_irqrestore(&imsic->matrix_lock, flags);
 }
 
+static void imsic_vector_retire(struct imsic_local_priv *lpriv, struct imsic_vector *vec)
+{
+	lockdep_assert_held(&lpriv->lock);
+
+	WRITE_ONCE(vec->irq, 0);
+	WRITE_ONCE(vec->enable, false);
+	WRITE_ONCE(vec->move_prev, NULL);
+	vec->retiring = true;
+	/* Publish cancellation to the destination's local sync. */
+	smp_store_release(&vec->move_next, NULL);
+	bitmap_set(lpriv->dirty_bitmap, vec->local_id, 1);
+}
+
+static void imsic_vector_sync_local(void *unused)
+{
+	imsic_local_sync_all(false);
+}
+
+static void imsic_vector_sync_cpu(unsigned int cpu)
+{
+#ifdef CONFIG_SMP
+	struct imsic_local_priv *lpriv = per_cpu_ptr(imsic->lpriv, cpu);
+	unsigned long flags;
+
+	/*
+	 * Complete retirement and wait for any IMSIC interrupt already
+	 * dispatching the old IRQ number before the IRQ core can reuse it.
+	 * The chained handler and this callback run with interrupts disabled.
+	 */
+	if (!smp_call_function_single(cpu, imsic_vector_sync_local, NULL, true))
+		return;
+
+	/*
+	 * An offline CPU flushes its vectors on startup. If IMSIC startup
+	 * has already run but the CPU is not yet online for IPIs, use the
+	 * local timer to pick up changes made after the startup flush.
+	 */
+	raw_spin_lock_irqsave(&lpriv->lock, flags);
+	if (lpriv->started)
+		__imsic_local_timer_start(lpriv, cpu);
+	raw_spin_unlock_irqrestore(&lpriv->lock, flags);
+#else
+	imsic_vector_sync_local(NULL);
+#endif
+}
+
 void imsic_vector_free_irq(struct imsic_vector *vec)
 {
 	struct imsic_vector *prev = READ_ONCE(vec->move_prev);
 	struct imsic_local_priv *lpriv;
 	unsigned long flags;
+	unsigned int cpu = vec->cpu;
+	int prev_cpu = -1;
 
+	/*
+	 * Stop the old vector from forwarding to this one before retiring
+	 * it. Check the link under the old CPU's lock: the old slot may
+	 * already have completed its move and been reused.
+	 */
 	if (prev) {
 		lpriv = per_cpu_ptr(imsic->lpriv, prev->cpu);
 		raw_spin_lock_irqsave(&lpriv->lock, flags);
-		/* The previous slot may have been reused after completion. */
 		if (prev->move_next == vec) {
-			prev->retiring = true;
-			WRITE_ONCE(prev->irq, 0);
-			WRITE_ONCE(prev->move_next, NULL);
-			__imsic_remote_sync(lpriv, prev->cpu);
+			imsic_vector_retire(lpriv, prev);
+			prev_cpu = prev->cpu;
 		}
 		raw_spin_unlock_irqrestore(&lpriv->lock, flags);
 	}
 
-	imsic_vector_free(vec);
+	lpriv = per_cpu_ptr(imsic->lpriv, cpu);
+	raw_spin_lock_irqsave(&lpriv->lock, flags);
+	imsic_vector_retire(lpriv, vec);
+	raw_spin_unlock_irqrestore(&lpriv->lock, flags);
+
+	if (prev_cpu >= 0)
+		imsic_vector_sync_cpu(prev_cpu);
+	imsic_vector_sync_cpu(cpu);
 }
 
 static void __init imsic_local_cleanup(void)
@@ -620,8 +677,17 @@ fail_local_cleanup:
 
 void imsic_state_online(void)
 {
+#ifdef CONFIG_SMP
+	struct imsic_local_priv *lpriv = this_cpu_ptr(imsic->lpriv);
+#endif
 	unsigned long flags;
 
+#ifdef CONFIG_SMP
+	raw_spin_lock_irqsave(&lpriv->lock, flags);
+	lpriv->started = true;
+	raw_spin_unlock_irqrestore(&lpriv->lock, flags);
+#endif
+
 	raw_spin_lock_irqsave(&imsic->matrix_lock, flags);
 	irq_matrix_online(imsic->matrix);
 	raw_spin_unlock_irqrestore(&imsic->matrix_lock, flags);
@@ -639,6 +705,7 @@ void imsic_state_offline(void)
 	struct imsic_local_priv *lpriv = this_cpu_ptr(imsic->lpriv);
 
 	raw_spin_lock_irqsave(&lpriv->lock, flags);
+	lpriv->started = false;
 	WARN_ON_ONCE(timer_delete_sync_try(&lpriv->timer) < 0);
 	raw_spin_unlock_irqrestore(&lpriv->lock, flags);
 #endif
diff --git a/drivers/irqchip/irq-riscv-imsic-state.h b/drivers/irqchip/irq-riscv-imsic-state.h
index cc0766b77..171268dc7 100644
--- a/drivers/irqchip/irq-riscv-imsic-state.h
+++ b/drivers/irqchip/irq-riscv-imsic-state.h
@@ -38,6 +38,7 @@ struct imsic_local_priv {
 #ifdef CONFIG_SMP
 	/* Local timer for synchronization */
 	struct timer_list			timer;
+	bool					started;
 #endif
 
 	/* Local vector table */

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
