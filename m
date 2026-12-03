Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCB2606A338
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 12:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eFn9YJr5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kSsad2jf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XsTgWPIWfNBI4mjdG99PlexPTzlCvJk+o+kfScJmPbs=; b=eFn9YJr5g5lPvPPCKuqEnO7sTa
	wokTGvlludfDkj+7+PJGlyGw0pgaUsoJ4dvp6N/sQXN7FEz16Z55T5mLsKLpDmSocwljkXdufwsrO
	fXbW7DSIpE57L122lZBXkZH7YSXRabd3E4Bfm7AXPJzBLkSbUG0WeMzGyRNq7uG9oPRxTTwZwTHgr
	LygQLVztsQTbqRCEl0aqwFvpoiMKQ1Es6KDZWUDe9yvvey+8Z7fbqiRIIOLg+fvUGxg4wgSDy8B+5
	puzZUlyLpHeuKg5u7XWgcLfTq8IyHgF7ilZGCIvwukbLSHkCzDVxPzb3ZS8ByueY8go+D5ifXs1MP
	wkl6edwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5yq-0000000EbAU-2Imk;
	Thu, 03 Dec 2026 12:32:08 +0000
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5yl-0000000Eb93-0AGx
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 12:32:07 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f04e3bf46dso107868605ad.2
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 04:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301122; x=1796905922; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tbI+1mLzWlhXuxzH8rkS+9cmhR4FtEYQGJFzGejJfUk=;
        b=kSsad2jfpvwF9nE1YyUm+7J2L3hbOZJMR+Xbbqqya8Ps4vvv2RCvitGpe8c9AC6pOw
         CSkPBSBF4AeDmUv/x+v3EHxmKkxPIdMEiSvv3oAHHLuVc11uPONVwH8MDQXtTa15YBTC
         K/SlQFR+92ZszPsDnEqk9iyFYERNJOkMpbdxui8SLcmyv34eEPuJAUmTJ8kssw4LB99j
         GSmXJ4rWrJEB7KcoD35vANJTrbCPyxPtDjamJZHq9S73oZ0+UUVfZhexTNk/ohDqsSJ9
         5LK4mwOhjXzxpMTgd3N1iCO9oMVnQX1AjeA0BW7U2ECMOF/YBcQfaFVdD2Hze+nyQwkT
         xEEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301122; x=1796905922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tbI+1mLzWlhXuxzH8rkS+9cmhR4FtEYQGJFzGejJfUk=;
        b=rQ9o9I2q6g6SOm7EHm3gInQR0KxdJjy4x6KN5X1QsO7DI33f8E4LtKlnW5xh8baf4X
         Rj0KIeui/aRLUnhanzl+gF2oVSiNS1G5wrZ0Z8nqitAcpZk3u1dcAOOW+l0XsT9SN8OW
         3K2GblY/QCBEuGnZkJ2UZz82WGVvQZzbjYoCRns4qoum4JAIIchz/xdpjOwab5V111xr
         QxaPZyh4u8q/A7+Ruknp8GEH5iwnbaIUkyGDQ2bA3hhnb0gqbMaHSg7Y9/hydNIRZkrj
         FNXmM+zINSyO6vMGU2PSvClJ8ijNWeu+QUGkCNl/Rw0D0/3DWzoRe3YV58zOSIF7iXjg
         sAhQ==
X-Forwarded-Encrypted: i=1; AL+hErEfTuRFGq4golTaH3+SWDtz7HJMWO9RSYJEQrsLlLaMq4KxbzkBUoG/3nbaXRbsLroDyNBzoulFhXguaw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9h5RR6swOzvYQoHZH4BSSD0Q0uV5Bg3E9K5rMddAl08g3xbeTw
	tFgM65Bxxp3YLx8BmGqBfheUtZxhat2+soYabMF8tzXTAj5NNew8lM0As/weE5v0u10=
X-Gm-Gg: AZFdTZc3PJzVnSDyVu/hHRaQVk8DPPXNLQKN+uRDBrEPOSEFPSS1ND1gOEd8m4MMbe1
	sB2LvwSpayYSbxWUHifiEyxCqwQLYp13bB/cAYpWopiHco8m9UAquahcqttcTjbJqqfB39GuE5c
	y2ry5Usg2utfBtUBU4Rp8rUnanvwMdOL+tcUsMzfcqD+5zC7n4Y0LR15tfX+x6PP35tDGJ5A5YX
	rtlYeL/rhVqJnTwrRN9/JggmraXMFy0vD5TTBSBJYhJS5Vzodpc1TS8ePoP0cAEDlT3Umon8ecM
	lPD3b2ghaUx1cR84ulZz/bASJIyfWeZBcWMhY52s0ietWKzIgmwonCu5U0/vMV2ahRQOM/C1QLT
	C64scLWXfhlDtZw9azj+Wz0xT7+e0QW9GqL3Uo1NUdm0JoFNn6VKNR8HiyJztg/SnSZxnIiYXCJ
	wNa4CqMZC++8cQidu01RfC3s2ICgNxS3KDf5KpdEi2xEhRZr/D1Yl71uQwFvcpxjs4EVAeZZXN9
	pm+rGB3pj/+1Ynr6wpyL5j0+JUTbzL6cavVNm/pP77UNy6dswKRY41J9GSFy8dfk7BWK5gpV06d
	gFQtRLWq1pgtYKQSBhSlAWdD9a8TPk3+vHI8OL/RvNygF4eu4BRj/u6DSWxvShzsDH82iLkfvrM
	jZH8OKA==
X-Received: by 2002:a17:902:da4f:b0:2ef:f3df:7d7d with SMTP id d9443c01a7336-2f03f2527a5mr466046415ad.51.1796301121758;
        Thu, 03 Dec 2026 04:32:01 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([63.216.146.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm81745605ad.30.2026.12.03.04.31.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 04:32:01 -0800 (PST)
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
Subject: [PATCH v2 1/5] irqchip/riscv-imsic: Cancel pending vector moves on IRQ teardown
Date: Thu,  3 Dec 2026 20:31:43 +0800
Message-ID: <20261203123147.32183-2-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261203123147.32183-1-zhangzhanpeng.jasper@bytedance.com>
References: <20261203123147.32183-1-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_043204_336544_3550CCBE 
X-CRM114-Status: GOOD (  22.57  )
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

IRQ-domain teardown can release the destination vector and the IRQ
descriptor before the old CPU finishes a pending move. The old CPU
can then dereference a NULL irq_data in irq_can_move_in_process_context()
or forward a pending MSI to a recycled destination.

Before releasing the destination, cancel the matching move under the
old CPU's vector lock. This serializes teardown with move completion.
Keep the old ID allocated until its CPU clears the enable and pending
bits through the existing local sync path.

Record the temporary MSI ID before programming it so a cancellation
can find it without consulting the IRQ descriptor. The pending bit
may belong to another IRQ or to a move that is still being programmed.
Serialize publication of new vectors and temporary IDs with the
ownership check and leave the bit pending when the ID is shared.

Skip cleared IRQ mappings in the chained handler. If another live move
uses the retiring ID as its temporary target, keep the ID disabled and
allocated until that move can consume the pending bit.

Fixes: 896f8e436f99 ("irqchip/riscv-imsic: Special handling for non-atomic device MSI update")
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/irqchip/irq-riscv-imsic-early.c    |  5 +-
 drivers/irqchip/irq-riscv-imsic-platform.c |  5 +-
 drivers/irqchip/irq-riscv-imsic-state.c    | 82 +++++++++++++++++++++-
 drivers/irqchip/irq-riscv-imsic-state.h    |  5 +-
 4 files changed, 90 insertions(+), 7 deletions(-)

diff --git a/drivers/irqchip/irq-riscv-imsic-early.c b/drivers/irqchip/irq-riscv-imsic-early.c
index 06726a062..77e6cc849 100644
--- a/drivers/irqchip/irq-riscv-imsic-early.c
+++ b/drivers/irqchip/irq-riscv-imsic-early.c
@@ -95,6 +95,7 @@ static void imsic_handle_irq(struct irq_desc *desc)
 	struct imsic_local_priv *lpriv = this_cpu_ptr(imsic->lpriv);
 	struct irq_chip *chip = irq_desc_get_chip(desc);
 	unsigned long local_id;
+	unsigned int irq;
 
 	/*
 	 * Process pending local synchronization instead of waiting
@@ -118,7 +119,9 @@ static void imsic_handle_irq(struct irq_desc *desc)
 			continue;
 		}
 
-		generic_handle_irq(lpriv->vectors[local_id].irq);
+		irq = READ_ONCE(lpriv->vectors[local_id].irq);
+		if (irq)
+			generic_handle_irq(irq);
 	}
 
 	chained_irq_exit(chip, desc);
diff --git a/drivers/irqchip/irq-riscv-imsic-platform.c b/drivers/irqchip/irq-riscv-imsic-platform.c
index 5f72b2a80..e1c1f36b1 100644
--- a/drivers/irqchip/irq-riscv-imsic-platform.c
+++ b/drivers/irqchip/irq-riscv-imsic-platform.c
@@ -157,7 +157,8 @@ static int imsic_irq_set_affinity(struct irq_data *d, const struct cpumask *mask
 		tmp_vec.cpu = old_vec->cpu;
 		tmp_vec.local_id = new_vec->local_id;
 
-		/* Point device to the temporary vector */
+		/* Register the temporary ID before the device can use it. */
+		imsic_vector_set_tmp_id(old_vec, tmp_vec.local_id);
 		imsic_msi_update_msg(irq_get_irq_data(d->irq), &tmp_vec);
 	}
 
@@ -249,7 +250,7 @@ static void imsic_irq_domain_free(struct irq_domain *domain, unsigned int virq,
 {
 	struct irq_data *d = irq_domain_get_irq_data(domain, virq);
 
-	imsic_vector_free(irq_data_get_irq_chip_data(d));
+	imsic_vector_free_irq(irq_data_get_irq_chip_data(d));
 	irq_domain_free_irqs_parent(domain, virq, nr_irqs);
 }
 
diff --git a/drivers/irqchip/irq-riscv-imsic-state.c b/drivers/irqchip/irq-riscv-imsic-state.c
index 01620373b..453591443 100644
--- a/drivers/irqchip/irq-riscv-imsic-state.c
+++ b/drivers/irqchip/irq-riscv-imsic-state.c
@@ -125,6 +125,28 @@ void __imsic_eix_update(unsigned long base_id, unsigned long num_id, bool pend,
 	}
 }
 
+static void imsic_vector_free(struct imsic_vector *vec);
+
+static bool imsic_tmp_id_shared(struct imsic_local_priv *lpriv,
+				struct imsic_vector *owner, u16 tmp_id)
+{
+	unsigned int i;
+
+	lockdep_assert_held(&lpriv->lock);
+
+	if (READ_ONCE(lpriv->vectors[tmp_id].irq))
+		return true;
+
+	for (i = 1; i <= imsic->global.nr_ids; i++) {
+		struct imsic_vector *vec = &lpriv->vectors[i];
+
+		if (vec != owner && !vec->retiring && READ_ONCE(vec->move_tmp_id) == tmp_id)
+			return true;
+	}
+
+	return false;
+}
+
 static bool __imsic_local_sync(struct imsic_local_priv *lpriv)
 {
 	struct imsic_local_config *tlocal, *mlocal;
@@ -139,6 +161,25 @@ static bool __imsic_local_sync(struct imsic_local_priv *lpriv)
 			goto skip;
 		vec = &lpriv->vectors[i];
 
+		if (vec->retiring) {
+			u16 tmp_id = READ_ONCE(vec->move_tmp_id);
+
+			__imsic_id_clear_enable(i);
+			/* A live move may still need this ID's pending bit. */
+			if (imsic_tmp_id_shared(lpriv, vec, i)) {
+				ret = false;
+				continue;
+			}
+			__imsic_id_read_clear_pending(i);
+			if (tmp_id && !imsic_tmp_id_shared(lpriv, vec, tmp_id))
+				__imsic_id_read_clear_pending(tmp_id);
+			vec->retiring = false;
+			/* Clear the hardware bits before making the ID reusable. */
+			wmb();
+			imsic_vector_free(vec);
+			goto skip;
+		}
+
 		if (READ_ONCE(vec->enable))
 			__imsic_id_set_enable(i);
 		else
@@ -351,6 +392,16 @@ void imsic_vector_force_move_cleanup(struct imsic_vector *vec)
 	raw_spin_unlock_irqrestore(&lpriv->lock, flags);
 }
 
+void imsic_vector_set_tmp_id(struct imsic_vector *vec, u16 tmp_id)
+{
+	struct imsic_local_priv *lpriv = per_cpu_ptr(imsic->lpriv, vec->cpu);
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&lpriv->lock, flags);
+	WRITE_ONCE(vec->move_tmp_id, tmp_id);
+	raw_spin_unlock_irqrestore(&lpriv->lock, flags);
+}
+
 static bool imsic_vector_move_update(struct imsic_local_priv *lpriv,
 				     struct imsic_vector *vec, bool is_old_vec,
 				     bool new_enable, struct imsic_vector *move_vec)
@@ -451,24 +502,49 @@ struct imsic_vector *imsic_vector_alloc(unsigned int irq, const struct cpumask *
 
 	lpriv = per_cpu_ptr(imsic->lpriv, cpu);
 	vec = &lpriv->vectors[local_id];
-	vec->irq = irq;
+	raw_spin_lock_irqsave(&lpriv->lock, flags);
+	WRITE_ONCE(vec->irq, irq);
 	vec->enable = false;
 	vec->move_next = NULL;
 	vec->move_prev = NULL;
+	raw_spin_unlock_irqrestore(&lpriv->lock, flags);
 
 	return vec;
 }
 
-void imsic_vector_free(struct imsic_vector *vec)
+static void imsic_vector_free(struct imsic_vector *vec)
 {
 	unsigned long flags;
 
 	raw_spin_lock_irqsave(&imsic->matrix_lock, flags);
-	vec->irq = 0;
+	WRITE_ONCE(vec->irq, 0);
+	WRITE_ONCE(vec->move_tmp_id, 0);
 	irq_matrix_free(imsic->matrix, vec->cpu, vec->local_id, false);
 	raw_spin_unlock_irqrestore(&imsic->matrix_lock, flags);
 }
 
+void imsic_vector_free_irq(struct imsic_vector *vec)
+{
+	struct imsic_vector *prev = READ_ONCE(vec->move_prev);
+	struct imsic_local_priv *lpriv;
+	unsigned long flags;
+
+	if (prev) {
+		lpriv = per_cpu_ptr(imsic->lpriv, prev->cpu);
+		raw_spin_lock_irqsave(&lpriv->lock, flags);
+		/* The previous slot may have been reused after completion. */
+		if (prev->move_next == vec) {
+			prev->retiring = true;
+			WRITE_ONCE(prev->irq, 0);
+			WRITE_ONCE(prev->move_next, NULL);
+			__imsic_remote_sync(lpriv, prev->cpu);
+		}
+		raw_spin_unlock_irqrestore(&lpriv->lock, flags);
+	}
+
+	imsic_vector_free(vec);
+}
+
 static void __init imsic_local_cleanup(void)
 {
 	struct imsic_local_priv *lpriv;
diff --git a/drivers/irqchip/irq-riscv-imsic-state.h b/drivers/irqchip/irq-riscv-imsic-state.h
index 189829b86..cc0766b77 100644
--- a/drivers/irqchip/irq-riscv-imsic-state.h
+++ b/drivers/irqchip/irq-riscv-imsic-state.h
@@ -21,7 +21,9 @@ struct imsic_vector {
 	/* Details saved by driver in the vector */
 	unsigned int				irq;
 	/* Details accessed using local lock held */
+	u16					move_tmp_id;
 	bool					enable;
+	bool					retiring;
 	struct imsic_vector			*move_next;
 	struct imsic_vector			*move_prev;
 };
@@ -89,10 +91,11 @@ static inline struct imsic_vector *imsic_vector_get_move(struct imsic_vector *ve
 }
 
 void imsic_vector_force_move_cleanup(struct imsic_vector *vec);
+void imsic_vector_set_tmp_id(struct imsic_vector *vec, u16 tmp_id);
 void imsic_vector_move(struct imsic_vector *old_vec, struct imsic_vector *new_vec);
 
 struct imsic_vector *imsic_vector_alloc(unsigned int irq, const struct cpumask *mask);
-void imsic_vector_free(struct imsic_vector *vector);
+void imsic_vector_free_irq(struct imsic_vector *vec);
 
 void imsic_vector_debug_show(struct seq_file *m, struct imsic_vector *vec, int ind);
 void imsic_vector_debug_show_summary(struct seq_file *m, int ind);

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
