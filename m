Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161D3606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 08:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AhVRQlN2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dNpscbWu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dEWLLksoRcoqvU4aIESQHf4dlVXnfHBLgd8dyJWadeU=; b=AhVRQlN2oS3N/Assbdh/MNLW3o
	KqlsRC47n63o3dEdDR+/bJVhOfs4aS2cdjckxm2a7CE+l4XSZFRDRcnNwfII5IuMaXVbpIv7sjDf3
	TNa+E5KVVcxXSeTrJBI43QyklfRp39K5Tq8URdbXFl7Wi52yt/6SEZCz+7e5AI3eDVPNActeU/lsn
	zDLA8JTUX9H/MYwOTN5p+N305+nfZeEmM/xo0smqGC2M3KsvQ3n/Ffoh6l5yuSwZqn1PpNEQVQQ+0
	/oOlaAW37ZkO388AmEmie4fb5d+gyY+aOyufdLyn2ChajBZQsWAgH4KzVxeYZTE5lwCz1AZ/hjzkg
	AHBua4qQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiovy-00000005Bte-2GXN;
	Wed, 30 Dec 2026 08:21:22 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiovw-00000005BtJ-1yhf
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 08:21:21 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f76bb5e893so59438405ad.2
        for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 00:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798618879; x=1799223679; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kg8opq5ZpT357imEkCLM+Sy0wOJlXeJ/FMqyqg2R8+E=;
        b=dNpscbWuOo2mNcgizFmJxxL/FdzZP8eKPKzxoaTcIhrMjsr1f6yELlQjwDAyWZm0bA
         cW7Xmc+JZobtIlOeIgdJpfkIy2WArTyMoGh6V506tK8a9oveXrpJAe62AvFLZXdsNuRr
         E75v7QfEalXOtIczyHWt1FppjlbI0jUjsQxIZtB0TfAgrTCMjPJtZ/ZxgBqIrGD+3FZD
         jCVi0yEgNRBPMG8mx6zTc3wHjgyB7Fv0oSDvYbPEuTkvnfVzkkOrAMkhLYpdZpqetpqZ
         2M8qqo40nf7x/lldYNF9McS8T7P1ZRrTZBUnFp8k6qyb26Sn1Ym+vm5ZkkJ/E6QoiI0w
         3guA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798618879; x=1799223679;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kg8opq5ZpT357imEkCLM+Sy0wOJlXeJ/FMqyqg2R8+E=;
        b=gLKvM3IKVryFCMeTDC0IdSMtwJXdsXQlt4Hlxkdvs1aIEliQc5+ggDdfn2bOygsO66
         sLTFQ3padWnXB5MU8qKgm89gfzsCISSnSOX/y6pjFcZa+ADmp1eyYNJ9KsY8gxDSTYE3
         VM7PuRgSGO7jNZeEr4HWKs1dsYLpcqgycLrQ81SaDmsbC64Z5x2pcPO+ZkM2qRvAkXuM
         IpOnJ7Pyl4oPrNyYNPI6ezwdRX6NdZFhRKN0ohSjkb2gh/TkGzN4E6kdskS13uoDpen6
         1HpHzrlGIec8gPg7GobyuLtAyrYoaUS/AJLlnsjKj4ELNqpf0+pShh2pleuxrFxgxueY
         2/Og==
X-Gm-Message-State: AB4q+uGT17xmNIEiL4yIX4t0xvgy5HDI01zEUT+/Mi2wt8uj7T9xxHhh
	OKwNnvQsIsaoCyri7WWE8irDgQIf4Za0v0cxsgYEVVRvURhiyD3Wr3Kf
X-Gm-Gg: AZFdTZehYKdG6eZQk22yJgcycfgbBADjk1sLAdcsEqkoBAkghp9ixxA1EI7fMiaEv1r
	txGWpmPdWvmncCekHCstIqG6WYXHrXAs9XyxVpOF/PipB5UYGei2/IfxklNPNRoBD+JTV+oVx/9
	ENskmwdVvn4WhS76ff25PudN19lMBvvemTSJavfInQrCv81VCeGEGOBoJbVM9ERCkm6jUNTsmwl
	/pgCwmNNNCZ8Oo8gqtzDxVl8SLHs8wuOZ8/Qmdtmo805dzlhGnWSmnAHFPzDzHIwdV+WkA7irid
	gckdJ8UqUzayHe/KDEEgAis0wfxNQHErVLbvLtKb7aSqA+L5YzJkCGH1OHw/SlF4qLN1S7uCo0n
	sKdak524WjjOHJ9QRCLtFDaP5+uvtQ6XX/rbPvbJ89fSCpfXZstY+uC2oYlR8kwQ0cNXO69Gdsr
	BZsVcD4Zq9lkW6K+PklGE1go2nEo7d3HfMJQOt+ep5+KasOeyCnMD6D8onz5rsbIXHg2kPiw9V/
	JN4+lqSdo7LR1632kdaCN+20nU85MZMSIWtWDVf1CsT3rmCSFDOZS1Bd6Di1xBGsDTr6jknUqMb
	JMEQ7DggvbgWssekO+yZeKoDY9c005UEE/9C1dihqsjYMsuapy9Ojbs=
X-Received: by 2002:a17:903:46c8:b0:2f5:3f6f:128 with SMTP id d9443c01a7336-2f7722fcdcfmr179581455ad.13.1798618878657;
        Wed, 30 Dec 2026 00:21:18 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f840ffc8aasm41352695ad.58.2026.12.30.00.21.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:21:18 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Paul Walmsley <pjw@kernel.org>,
	Samuel Holland <samuel.holland@sifive.com>
Cc: linux-riscv@lists.infradead.org,
	dmaengine@vger.kernel.org
Subject: [PATCH] dmaengine: sf-pdma: Fix terminating a transfer while it completes
Date: Wed, 30 Dec 2026 16:21:14 +0800
Message-Id: <20261230082114.554267-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_002120_538730_7C314EDD 
X-CRM114-Status: UNSURE (   8.74  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sf_pdma_terminate_all() frees chan->desc and clears it under
vchan.lock, yet sf_pdma_errbh_tasklet() reads the field without
holding the vchan.lock. This can lead to potential UAF issues.

  CPU0						CPU1
  sf_pdma_errbh_tasklet()   sf_pdma_terminate_all()
  desc = chan->desc
								spin_lock(&chan->vchan.lock);
								kfree(chan->desc)
								chan->desc = NULL
								spin_unlock(&chan->vchan.lock);
  spin_lock(&chan->lock);
  use desc->async_tx
  	-> use after free
  spin_unlock(&chan->lock);

Check chan->desc under the vchan->lock in sf_pdma_errbh_tasklet, and
copy the callback before the lock gets dropped.

Found by an experimental static analyzer for concurrency bugs. The patch
is manually written, with partial textual assistance from Claude. The
bug was examined through source-code inspection.

Fixes: 6973886ad58e ("dmaengine: sf-pdma: add platform DMA support for HiFive Unleashed A00")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
diff --git a/drivers/dma/sf-pdma/sf-pdma.c b/drivers/dma/sf-pdma/sf-pdma.c
index f8ab79923e44..7eeacee06a4e 100644
--- a/drivers/dma/sf-pdma/sf-pdma.c
+++ b/drivers/dma/sf-pdma/sf-pdma.c
@@ -321,14 +321,22 @@ static void sf_pdma_donebh_tasklet(struct tasklet_struct *t)
 static void sf_pdma_errbh_tasklet(struct tasklet_struct *t)
 {
        struct sf_pdma_chan *chan = from_tasklet(chan, t, err_tasklet);
-       struct sf_pdma_desc *desc = chan->desc;
+       struct dmaengine_desc_callback cb;
        unsigned long flags;

+       spin_lock_irqsave(&chan->vchan.lock, flags);
+       if (!chan->desc) {
+               spin_unlock_irqrestore(&chan->vchan.lock, flags);
+               return;
+       }
+       dmaengine_desc_get_callback(chan->desc->async_tx, &cb);
+       spin_unlock_irqrestore(&chan->vchan.lock, flags);
+
        spin_lock_irqsave(&chan->lock, flags);
        if (chan->retries <= 0) {
                /* fail to recover */
                spin_unlock_irqrestore(&chan->lock, flags);
-               dmaengine_desc_get_callback_invoke(desc->async_tx, NULL);
+               dmaengine_desc_callback_invoke(&cb, NULL);
        } else {
                /* retry */
                chan->retries--;
--
2.46.0

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
