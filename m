Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CEB9606A32C
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 12:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v3xrttSZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=O7OF+bbs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KSOJeRhmK41i/bvX25ZmzOyCmqLT4fAt8PtVfF6ZCoM=; b=v3xrttSZGnXcSn3TfGsNfVp6sg
	3/a0OL4AyFR+c6+AkakG56I0GnQkaiosWd0ZXJfDeu9/JB/PSaAW8VCacAPvDNu+alwrI1XUYBh5k
	PINvtSv7ojTWy5SWMVjBgRMQDirqZZ2TH3mcDXbyIOhZlGf+yc74oU4IuUvkH6yZu6e65hGUJfgbd
	++9ZIgUJZpwbX/YaJCVy5fGFNQh+1a8ey6IazO4qWUQvaEUpPWqhC01YpiqP/Rvy0rznoqO83DoyQ
	JddE0nzKYRJaWh0OVsVh10tpHgfMMXAlVg6KIZEuRHCWKaJ8KHN+C1jzILIrUzAPdz0a2J2E9k6ZB
	+7QKrKAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5zB-0000000EbNp-0uad;
	Thu, 03 Dec 2026 12:32:29 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5z8-0000000EbLd-0lk6
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 12:32:28 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2efe591a1f6so47104915ad.2
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 04:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301145; x=1796905945; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c5L+4xgQm4mclTQl36i0jf9wk150hFElKaSsTsQLcSk=;
        b=O7OF+bbsQIvuncaQa7TUF6MzrIhNhIOgAWoc13RnuovZZNmXTVmqSIf2hv5xeSCdut
         V69CyeJFElLoofNSaTT74/w12u2K48pKwoiw2bCrQkUm9Tp+q0fyRTslKE8rxciYnpSL
         O5CvEKAsmzO3zgKcc1MD/mjR6tCm1UobmW82E1T+E1lwfWvVZiBhUZFaQNlrty5ucF3i
         nKcHamrJ2k+ggX5N0vFA3OIxXK/xMEx6kQ6XUFT4ZJH6D6Z65v+y+pRlb5YU3zCnxdd3
         Pmfr4LKtfAG7F3Oc23/ndcQAzlu0JZ8nAkS3r6g17Ke4RsAgihLCabOBZGPHkLyqRniC
         yBFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301145; x=1796905945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c5L+4xgQm4mclTQl36i0jf9wk150hFElKaSsTsQLcSk=;
        b=dDFvVeWlapD8oYC1qllCSUfDasJf0M5HVS+F8SR9FnDUK0TTVWyBmE9Mc4ftvdy6OJ
         2uY8WddC5p5KSL9B6tEZbnu6NO+iYUrCmCFRTmiebsT6oJH3i5kl+hsw7sQ012eMnjHM
         F/eFN1PdbJuyv9cQx2t1nILIAnWC0fkYh31bWutfpSwFNLTQFN0ynVVCwQ8Fk/0w9dNB
         RvDc2AltzUL+LJd7rO9e+3BUc1XK6C5xIn0MsAJQCE33QiyKp7XvpAqmk7SiQ9SRT3X9
         lo/2BAwogM+v8RbBpmtcC3IoAro2Vv6W8fjFaHGZBWqj8NxHR/KWwxYC3z9O+67weYDT
         PKCg==
X-Forwarded-Encrypted: i=1; AL+hErGoCrKVd/tjWiyoMAb4OTB1feiLvp4ymvFcnaL74ccO0znMSE87ZKrxLjMP0DmQpz9I7Hm0ypRNuW72Eg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8d3Agr14hwZ502+7wJi94OHDh8j3hvhmLkOi8VEXZX8tE+NjqC
	S91mC9AXgzUswlGdlDp5V+yQ6RZdWmvy6VzikLe9kMmS83KIy3CTK7Kcf72pg0NvGxY=
X-Gm-Gg: AZFdTZd3prOakJiSZABi/knWifNi1sEWy0XmI5nBgGVpli/BN6iAbiH+jnVVyX5AUhf
	CQZD2Ren0oGDBvw7XaPZroAVz30xDoLmuf8FVE7GNWN/mNjsRgmTpS+4Z+zdrCyk1TkZjBLAkq5
	Sp+nzGvVqhL67wF19SxCptLzbITDtXX2jR7YPkNwkIZTpZSk3zAQeJiuIAKcDRAHH6zUnO69mRu
	oY6baM+V7pjPI+VhUm3Md4jAePSnoQBFjXv7dO4Vubcm070EYY/MnkhoLEkwiGwm6+eZscUDG7y
	6hi81NURQloIxOOR75ShZt+4YTT5Oz3yTHFgdYZZEbVQ99VeQtVcmGelunbHqRK/z1jhhujS7GG
	SsB2kTBuO5RdDRIWflOpsqQoj6L0YV5OxpIqPTlgzI+M1DOiUBkGTpUGO68GcsRXCZdMf3ZLq0c
	Nir3ZtBEDvhYa0yApkFj/EvfZRLacEk/eLbnbiP2wVBtdXCgrs4ijHT05r2hZNtQyIL6+uabmRy
	RO81psFI9mFFTMRPR1XvRqBF4p9JCm6aStOVNcYK7Xt/4jJq1xMtuGe/Ejgz1TR0/Sw3S2Otyrp
	XNXmoqHCni3QF4l2FyJxFx7g3weW1vLahTldkhv+xyvGjCKDCCr7ONBZENvIkhck9enPm/6jFh6
	PyOkvLw==
X-Received: by 2002:a17:902:f642:b0:2ed:fdb:b37a with SMTP id d9443c01a7336-2f03ef84acbmr452977005ad.4.1796301144925;
        Thu, 03 Dec 2026 04:32:24 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([63.216.146.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm81745605ad.30.2026.12.03.04.32.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 04:32:23 -0800 (PST)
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
Subject: [PATCH v2 5/5] irqchip/riscv-imsic: Use the recorded temporary MSI ID at completion
Date: Thu,  3 Dec 2026 20:31:47 +0800
Message-ID: <20261203123147.32183-6-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261203123147.32183-1-zhangzhanpeng.jasper@bytedance.com>
References: <20261203123147.32183-1-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_043226_228433_EFC4837E 
X-CRM114-Status: GOOD (  11.64  )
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

The IRQ core can replace the IRQ chip before entering the domain
free callback. If the old CPU finishes a move in that interval, the
chip flags no longer describe how the device's MSI was programmed.
The old CPU can consequently leave the temporary ID's pending bit
set and a later owner of an otherwise free ID can receive it.

Use the temporary ID recorded before programming the device instead
of looking up the IRQ descriptor. If another IRQ or another move is
using that ID, sample its pending bit without clearing it. Otherwise
consume the pending bit before releasing the old vector.

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/irqchip/irq-riscv-imsic-state.c | 49 +++++++++++++++----------
 1 file changed, 29 insertions(+), 20 deletions(-)

diff --git a/drivers/irqchip/irq-riscv-imsic-state.c b/drivers/irqchip/irq-riscv-imsic-state.c
index 840e83fde..d4db4a481 100644
--- a/drivers/irqchip/irq-riscv-imsic-state.c
+++ b/drivers/irqchip/irq-riscv-imsic-state.c
@@ -65,7 +65,7 @@ const struct imsic_global_config *imsic_get_global_config(void)
 }
 EXPORT_SYMBOL_GPL(imsic_get_global_config);
 
-static bool __imsic_eix_read_clear(unsigned long id, bool pend)
+static bool __imsic_eix_read(unsigned long id, bool pend, bool clear)
 {
 	unsigned long isel, imask;
 
@@ -74,17 +74,20 @@ static bool __imsic_eix_read_clear(unsigned long id, bool pend)
 	isel += pend ? IMSIC_EIP0 : IMSIC_EIE0;
 	imask = BIT(id & (__riscv_xlen - 1));
 
-	return !!(imsic_csr_read_clear(isel, imask) & imask);
+	if (clear)
+		return !!(imsic_csr_read_clear(isel, imask) & imask);
+
+	return !!(imsic_csr_read(isel) & imask);
 }
 
 static inline bool __imsic_id_read_clear_enabled(unsigned long id)
 {
-	return __imsic_eix_read_clear(id, false);
+	return __imsic_eix_read(id, false, true);
 }
 
 static inline bool __imsic_id_read_clear_pending(unsigned long id)
 {
-	return __imsic_eix_read_clear(id, true);
+	return __imsic_eix_read(id, true, true);
 }
 
 void __imsic_eix_update(unsigned long base_id, unsigned long num_id, bool pend, bool val)
@@ -147,10 +150,29 @@ static bool imsic_tmp_id_shared(struct imsic_local_priv *lpriv,
 	return false;
 }
 
+static void imsic_forward_pending_tmp_msi(struct imsic_local_priv *lpriv,
+					  struct imsic_vector *src,
+					  struct imsic_vector *dst)
+{
+	struct imsic_local_config *local;
+	u16 tmp_id = READ_ONCE(src->move_tmp_id);
+
+	if (!tmp_id || !__imsic_eix_read(tmp_id, true, false))
+		return;
+
+	/* Leave a shared pending bit set for its other users. */
+	if (!imsic_tmp_id_shared(lpriv, src, tmp_id) &&
+	    !__imsic_id_read_clear_pending(tmp_id))
+		return;
+
+	local = per_cpu_ptr(imsic->global.local, dst->cpu);
+	writel_relaxed(dst->local_id, local->msi_va);
+}
+
 static bool __imsic_local_sync(struct imsic_local_priv *lpriv)
 {
-	struct imsic_local_config *tlocal, *mlocal;
-	struct imsic_vector *vec, *tvec, *mvec;
+	struct imsic_local_config *mlocal;
+	struct imsic_vector *vec, *mvec;
 	bool ret = true;
 	int i;
 
@@ -218,20 +240,7 @@ static bool __imsic_local_sync(struct imsic_local_priv *lpriv)
 			 *
 			 * For details, see imsic_irq_set_affinity().
 			 */
-			tvec = vec->local_id == mvec->local_id ?
-				NULL : &lpriv->vectors[mvec->local_id];
-
-			if (tvec && !irq_can_move_in_process_context(irq_get_irq_data(vec->irq)) &&
-			    __imsic_id_read_clear_pending(tvec->local_id)) {
-				/* Retrigger temporary vector if it was already in-use */
-				if (READ_ONCE(tvec->enable)) {
-					tlocal = per_cpu_ptr(imsic->global.local, tvec->cpu);
-					writel_relaxed(tvec->local_id, tlocal->msi_va);
-				}
-
-				mlocal = per_cpu_ptr(imsic->global.local, mvec->cpu);
-				writel_relaxed(mvec->local_id, mlocal->msi_va);
-			}
+			imsic_forward_pending_tmp_msi(lpriv, vec, mvec);
 
 			if (__imsic_id_read_clear_pending(vec->local_id)) {
 				mlocal = per_cpu_ptr(imsic->global.local, mvec->cpu);

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
