Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 187AE606A32C
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 12:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fBwIIe16;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Riuan+95
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VKIYAdFM/BUt0kcM9EZFujA9GR1cM/1oLCXiEN/R+2M=; b=fBwIIe16NFztWW8y1JLknJsJdQ
	PkwP2GltrmUBzkgQdv7y3mrOWrWt7nXVgf9fjc4SfEdBCA4jp0UevHm1OCcYZMSfnKIlR+eNESrrX
	kVr+UCnYjy5paDbcUMU6IGBzatlACFMRIhJLqVGvzc0oSnKELqndNG+V1BAqOYletW0vbtA9BbtQ0
	WUjRQJPKzUOvg07zl56eMvUWlGAgkhs6VSnO8jCRiQh7c1OGb4DKk4pZjLMJRll5fBxafWhFF98BK
	Y09IdhMp8Y5ttttsdeaNQ0Qvix5CPtJnjMAci9gVD5tidJgF8DSgkOXP73/6ylYf2hP1s+DbXJupO
	P/o4/FPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5z2-0000000EbHM-03xn;
	Thu, 03 Dec 2026 12:32:20 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5yx-0000000EbDj-1Q0o
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 12:32:18 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso6512000a12.3
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 04:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301134; x=1796905934; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=utycsePFVT5NdV7+hA3Wg+bf5sGJBmfT3HpJb4NCzl0=;
        b=Riuan+95yIEcTCV+3YU2A5GPLhxMqK7qrTLkVvLC1ckTwieEG+OpBx+Mti5crFsfQk
         F68AQWr6nq/Kwc3fqNzwb9lckDw7WO4LHc0qc3cQnmhRGA66qBWV4hWllm1CQUWEW1FU
         X34DEapdRWvht/7eoDi485bFheJUmWlEgVatgSlyWgzui5wvkF0P9ho4Nu4qnMyCABDF
         CjB8rdmMx0Y45s/eG5v9ad6EyqcwX8rD3I7nraMRX5TKN7jsUddUxSMq3qSs9bgNdMAG
         2vZZI9XKVpI+ghYrppRDq7s+vQFZKiu+qq/dALT31pl0WDDTN1h5TemyevvVSimyM8p7
         +nsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301134; x=1796905934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=utycsePFVT5NdV7+hA3Wg+bf5sGJBmfT3HpJb4NCzl0=;
        b=NLtR77oqYdSm8PZFDfTloFa/wP28x3lK42wLzLOQxbdkK1qyEVnfCpeFbA8oj75GqU
         VVWFBD2ewVtldrB06NKDAcQGu6U0q1NlCBPwhy36CqtJcpb48tlUTJ50MeM+6mYFV2gg
         s6rUVhIIrfpQZ2GfRsrxd+X21eD/zdRLIwbWXxp5nFsfsTY+sgVe65HoYEYi0vCsNabZ
         /5qWv7hJkypTvSR3Ev301pHPfF8sVecRdtHLFIHZ2zw39JOPQzzg8uBiD4upk2SLwRY7
         aMDY6qetsduEJ2U+jkUwxDVVUffUciGvyx8bmML/RKpeULBKn3xuPv3+W9ebCFAc1Yo3
         t0jA==
X-Forwarded-Encrypted: i=1; AL+hErGaZ/XXSmx0tVtQ3vmvBxF6kGnli9z1le4isIlyM64o7wVScKMqT5giUU1qJ5Ol6vBL0+YE4dA3oQn3dg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9mOXyzrz63ufcLUoEg98K5arX3kQpItpdEqXjPQFQu8qtwUZV1
	xhtKvMImenxs/Ol1OqgMaf+Y7t4XqM4tmrjeP/wgAJmpzih6VgOzdE/eWJFtDwD2FZw=
X-Gm-Gg: AZFdTZfiwfhrHVrs1aBU40tRMolSNtKG3eKmdYqnochCa3XVxex8OJs5gQhuVWDPgqd
	V/7U9+SdVK2ecIZyyeVoN0cURXs71Ip/KA6oEAQRV981cwsHZwMpIBYilWO+UEetRh5raNDey+J
	AcejKVO2RUsLSJs6kp0XLpIOrYZgEV/Kj+/56tGmsMJYOiCQ98ig+AEdMJcJ46w5YnppyHa1Un6
	w0IrJGhB/B5X9blt+0tLPjaZaUkVDJvxRef3YVUp2R2nJbO6mcJAF9jlGzN2xEnjOB4beEEkXx/
	BuR6hDdgcevcrPzbFWVXxJIygpqu97ZtaMp+oO/Bx0xxXV2VE9pXV4ZQyx5BnYGvlsiKEkSqiLw
	vkjYP2GHgycnlDKyi8LOkom+FkzCB0AGnC6uwmRd3vKu2swpvvYZ75/tPuAgJkpjzfO8osA6SOR
	0ShKrZPnO99PxXZv72JK7ls0kIfujhjCiMbrbI8KbMwX7ZpCkgr1CAs3sWzIJS0Wg+3mc+pfD87
	+v+H0FXmz42Kp66+INT2HpqD918qCVko6VfptknsoYrAEgy09Be2LY0aYD95847+4NahyK5zq5V
	w/Q/pCSQKVr4LjNMwHbY0O5RIP8pAbH9AM7o+ugJI4w0iqUM9t/Y1AKBzuYwoTwi2hgOXTUWtHM
	d3nHABQ==
X-Received: by 2002:a17:903:3b83:b0:2f1:95c8:a71c with SMTP id d9443c01a7336-2f195c8ac4cmr21170645ad.18.1796301134092;
        Thu, 03 Dec 2026 04:32:14 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([63.216.146.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm81745605ad.30.2026.12.03.04.32.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 04:32:13 -0800 (PST)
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
Subject: [PATCH v2 3/5] irqchip/riscv-imsic: Wait for the matching vector move
Date: Thu,  3 Dec 2026 20:31:45 +0800
Message-ID: <20261203123147.32183-4-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261203123147.32183-1-zhangzhanpeng.jasper@bytedance.com>
References: <20261203123147.32183-1-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_043215_988354_FBFB3F61 
X-CRM114-Status: GOOD (  12.84  )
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

The destination keeps move_prev until its local sync observes that
the old CPU has completed the move. In the meantime, the source ID
can be recycled and begin a move for a different IRQ. A non-NULL
move_next then makes the destination wait for an unrelated move.

Wait only while the source still points to this destination. Order
the old CPU's MSI writes before publishing completion and pair that
publication with the destination's acquire load.

Fixes: 0f67911e821c ("irqchip/riscv-imsic: Separate next and previous pointers in IMSIC vector")

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/irqchip/irq-riscv-imsic-state.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/irqchip/irq-riscv-imsic-state.c b/drivers/irqchip/irq-riscv-imsic-state.c
index 07e703989..cc27fd624 100644
--- a/drivers/irqchip/irq-riscv-imsic-state.c
+++ b/drivers/irqchip/irq-riscv-imsic-state.c
@@ -192,10 +192,10 @@ static bool __imsic_local_sync(struct imsic_local_priv *lpriv)
 		mvec = READ_ONCE(vec->move_prev);
 		if (mvec) {
 			/*
-			 * If the old vector has not been updated then
-			 * try again in the next sync-up call.
+			 * The old slot may have been reused for another IRQ.
 			 */
-			if (READ_ONCE(mvec->move_next)) {
+			/* Pair with the old CPU publishing move completion. */
+			if (smp_load_acquire(&mvec->move_next) == vec) {
 				ret = false;
 				continue;
 			}
@@ -238,7 +238,10 @@ static bool __imsic_local_sync(struct imsic_local_priv *lpriv)
 				writel_relaxed(mvec->local_id, mlocal->msi_va);
 			}
 
-			WRITE_ONCE(vec->move_next, NULL);
+			/* Order the retriggers before publishing completion. */
+			wmb();
+			/* Pair with the destination checking move_next. */
+			smp_store_release(&vec->move_next, NULL);
 			imsic_vector_free(vec);
 		}
 

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
