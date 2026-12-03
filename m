Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE833606A33D
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 12:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nJU0Etd4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=FouhkRT8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FzPoK5TGhV2lrVxR+8fzpOa11Dc4BM077/mp1lJCOKs=; b=nJU0Etd4k4jcdxIy6HEkiF6oBR
	7iitCvl3f09O4yCa7Tvxr/GPvx3jYqX4GPB3A1kQ/hf4KndbA/qGk82b/uOh5zOHpwKcRGGXJXm1d
	ip3X/MwMTNRfi+IkXheoHxgtAKrdhun4bgzmjHGhipgyEJ/FRUgsiF64kaPHBj/aOScHvZyHpcB6r
	uke8A0SX2KVnGKazmgxgG5dF2c4zkwHEIsZupkBAXSOZo9s/P2ADT8EUPKLYqCUxFjZTMWMlPj5Od
	cAbvtlFAbWQS0a8KjTM9D1lK3wbl8wPW0PPYnhGptuvYXqRLdyr0FU/dy6BC0KreaT65gxw7LYELU
	m9w0m7uQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5yt-0000000EbCz-3sX9;
	Thu, 03 Dec 2026 12:32:11 +0000
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5ys-0000000EbBP-0znv
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 12:32:11 +0000
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2f11330e550so37697785ad.0
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 04:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301129; x=1796905929; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7LyAzMUYoXsM6aL198pvSxLK5eik/b+NtPei7NEGBZk=;
        b=FouhkRT8Mqq22GCNPNMij0RV6oP4TPTd5q5GupMoAEzYuVgdMdAze0lqACGVV9v6Ed
         PYQxuOuTIyUzkAdy42CtTw0MAVbwVyILG8fvLrXVN6JL7XhQRfuw1N/FAOmxMt0T36Yw
         h9JLIwd/UhaEvY6sA+zJtiG+f8rBNFZuXO6kXMDu7pohfNLRcmeG0PxUUx8HBJkf81KY
         ecTlPxpsUSnkZOpfHa84SpemnqkeSmA52viFTjupv2OY1xfO1eJflsgwNVNo9EB31EMi
         IvwBsCvQdTh9gUuq5K9P1Reon1jYCBLqY7PNkTbKoclU1o5D7O76yx5Rh9GGdjy+XO+Z
         i6sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301129; x=1796905929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7LyAzMUYoXsM6aL198pvSxLK5eik/b+NtPei7NEGBZk=;
        b=atzEKCAgdrOTwvbQlMOLjC90CEEjWkf5XSRmYs7UpMFbM1WOzO5pkYAzd+uIfAnsTx
         tZVhmdmBVbQHopDpj/0eaVm0hLKqHwbcyDNSb/PXN06TuZ5R9UpaVRqngrW/fP6RxAuo
         tTnYnn0wfwk5A5oEWuAsuTlgq0p27oaDbo0MLNVlR1ErK/gY2ybV0i+EoaaoKWxkHp8O
         NXVD/HWic28A0U5UdntZ34lcRdPCMeWt8pyYvVHNsM6Tx1zJFxESgrf/5BMnPh58Ztmo
         eKFi6OHLasWt+higCrc44RhpAWpCtdQYHPE9+d1GYrI2e8qqZPmwzsE5GfVwzkXAWT4/
         my2w==
X-Forwarded-Encrypted: i=1; AL+hErH9Nzy10OWXoUehQflM8jyP99bvedt06E4lUQq+VY0uuh0tbBxct4PnSdXHGnFFqWHpyGjKqNsTC/kFQg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+VvlwX2MskIHZZWY0Xa5ykKNy9MdJ9epzl12c7bEfdd2ml+jta
	oMx+wi22mqQiftYZGG1iCOdMr2PVWI1OWht58d74ofiYTf5BCV7+RvxuPH5xDHyRePA=
X-Gm-Gg: AZFdTZeu33ch1d1vI0U5UHExeLuxjCHaHQXlFHw5J2qVZMVlEMAFlW9l9pCMExXZaH7
	3aHTMyEi2yh48LnZ6ByCztTD4w/BQXDltOVy6X6o6VOK1SW1vDc8K8Oojn5MG54qZ9BYaWJPhmQ
	gFuQ+YkIEwQECNn2oN6SpNVc7ghS+zSbZ0m5KzEpbC7xz6Tf/V3W30PqFyP4mIkO8f8MAbrqfqq
	y4qqKGfrof9E27Ld3T4mQiAWLq+uoaIr5KnQcltupvIWSieG/bCfTffdUKvpsiEadk/TyY6sHJX
	FX1yGDGIyjhd91hozlOgVSLaKChoEl7pMt8tNJXwA9DxhRqA6427Xm7PhjXDNjku95CUZtOVkTJ
	qcGpcRqlA13Tj9HTX3ZlVFJNMz8/BTJy/sJon+oJ2MmoxQt9T0//deFDfeW36n+iSt3B//pGHqU
	TqM9veQ2xfkPgYgc01pdKCwSVI1AAF9Yc91F8pX33SUySprL3B7X1FFgdXQrTxQ/vcuoM9aZl8C
	YzOO1gxkq/f5uWh3Geuz2syOcC6YcPQUFrBXjgBt4CC/v0sX6lwQIzskc/lKHN+rxqhuc4vEbXF
	83YqdPMv+keCLpZic/qnjD1FNF3ZnYT4lr8CDB2cMGmDv8H7e7zywMWfV+VbKSAQuhrHuoXKQ8f
	mm3XHfQ==
X-Received: by 2002:a17:903:3250:b0:2ef:e59b:f562 with SMTP id d9443c01a7336-2f03f203247mr511835465ad.58.1796301128955;
        Thu, 03 Dec 2026 04:32:08 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([63.216.146.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm81745605ad.30.2026.12.03.04.32.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 04:32:07 -0800 (PST)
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
Subject: [PATCH v2 2/5] irqchip/riscv-imsic: Complete pending vector moves on the outgoing CPU
Date: Thu,  3 Dec 2026 20:31:44 +0800
Message-ID: <20261203123147.32183-3-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261203123147.32183-1-zhangzhanpeng.jasper@bytedance.com>
References: <20261203123147.32183-1-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_043210_281824_85B10DCC 
X-CRM114-Status: GOOD (  13.07  )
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

When a CPU is going offline, forced move completion can return the
source vector to the matrix before running its pending local sync.
This clears the vector's IRQ number while leaving its move_next link
and dirty bit set. The outgoing CPU then runs local sync and can look
up irq_data for IRQ 0 when checking the temporary MSI target.

Run local sync on the outgoing CPU if the source still points to the
same destination. This forwards any pending MSIs and clears the link
before returning the ID to the matrix. Drop the destination's reverse
link after releasing the source CPU's lock.

Fixes: 51611130d57d ("irqchip/riscv-imsic: Implement irq_force_complete_move() for IMSIC")
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/irqchip/irq-riscv-imsic-state.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/irqchip/irq-riscv-imsic-state.c b/drivers/irqchip/irq-riscv-imsic-state.c
index 453591443..07e703989 100644
--- a/drivers/irqchip/irq-riscv-imsic-state.c
+++ b/drivers/irqchip/irq-riscv-imsic-state.c
@@ -377,18 +377,23 @@ void imsic_vector_unmask(struct imsic_vector *vec)
 
 void imsic_vector_force_move_cleanup(struct imsic_vector *vec)
 {
+	struct imsic_vector *prev = READ_ONCE(vec->move_prev);
 	struct imsic_local_priv *lpriv;
-	struct imsic_vector *mvec;
 	unsigned long flags;
 
-	lpriv = per_cpu_ptr(imsic->lpriv, vec->cpu);
+	if (!prev)
+		return;
+
+	/* The caller runs on the old CPU and serializes affinity changes. */
+	lpriv = this_cpu_ptr(imsic->lpriv);
 	raw_spin_lock_irqsave(&lpriv->lock, flags);
+	if (prev->move_next == vec)
+		__imsic_local_sync(lpriv);
+	raw_spin_unlock_irqrestore(&lpriv->lock, flags);
 
-	mvec = READ_ONCE(vec->move_prev);
+	lpriv = per_cpu_ptr(imsic->lpriv, vec->cpu);
+	raw_spin_lock_irqsave(&lpriv->lock, flags);
 	WRITE_ONCE(vec->move_prev, NULL);
-	if (mvec)
-		imsic_vector_free(mvec);
-
 	raw_spin_unlock_irqrestore(&lpriv->lock, flags);
 }
 

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
