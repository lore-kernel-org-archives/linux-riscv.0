Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1016606A325
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 13:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xLYO+Qqj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=YZNue3oN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=luEez4AzrIH/R073rHRcJfl0mLkM9KFbdQVHAAha/Ww=; b=xLYO+Qqj4nvnzqz6EVkyq8/9+J
	wDFG4jJIP6Bb3OFS4JAVn9yF/oMS6TvaY4mv6Jtw/u4tAgtPSdKyuHNz3Ffu3J+CL9hmW8DnwaBNS
	Ntfmsw1qxB3uagVend8QT6QwULcGUqjHOFVry6kxfLY1Ap03aW3t8kkAbaKLx6S9TgpHYct/NAANO
	WEJb2pfhNXEmb0a6UDC5MA4I7JSS4MUv/rPZZ5r6hHQk3JBftbgfc8XiiwH9aMu6BkTdoRPvFxrgU
	py4hJ5mzWvOuwwIJ7nkr6yz5myPqFSAZpxxvPH7husuNTX9V27HbBmHxTn4aDvlRQhbChRK4R+Hj0
	r6PV4xew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0eK-00000000nWp-1wX5;
	Fri, 11 Dec 2026 13:27:00 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0eH-00000000nUi-2y9J
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 13:26:58 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709cfd292;
	Fri, 11 Dec 2026 21:26:54 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Paul Walmsley <pjw@kernel.org>,
	Samuel Holland <samuel.holland@sifive.com>,
	dmaengine@vger.kernel.org
Cc: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: sf-pdma: initialize channels before requesting interrupts
Date: Fri, 11 Dec 2026 21:26:51 +0800
Message-ID: <20261211132652.1375352-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa26549050603a1kunmd526e738dee53
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHh9CVh4YSUtOTUtLSx5NGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=YZNue3oNLC+EW51+zV0H+Wgd1PECF8kizXqgPzReKUsrL76Due4tbEyGzF4pAbEh75DOgS+ToJb+jXwCkQgS5ZMJWVfDoTdyY5AUFGErBp06rUJHJceizSD7HLy6aDMpreJnusCTQuCGzbxlatFEpUfa/yHfOnzNXxfKmHu6Ayc=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=wPPkmPcTUF7rPnti4a3q6Ybn3WneIkbPEYd2em1cOSQ=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_052657_978066_9116EB98 
X-CRM114-Status: GOOD (  10.53  )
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

sf_pdma_probe() requests the done and error interrupts before
sf_pdma_setup_chans() initializes chan->regs, the spinlocks and the
tasklets, and before PDMA_CTRL is cleared. A pending interrupt left
by firmware or a previous user fires as soon as the IRQ is enabled,
and sf_pdma_done_isr()/sf_pdma_err_isr() dereference a NULL
regs->ctrl.

Initialize the channels first, then register the interrupt handlers.

The crash seen when the interrupt arrives during the window:

 BUG: kernel NULL pointer dereference, address: 0000000000000000
 RIP: 0010:sf_pdma_done_isr+0x38/0x100 [sf_pdma]
 Call Trace:
  <IRQ>
  sf_pdma_done_isr+0x38/0x100 [sf_pdma]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_simple_irq+0xdf/0x100

Fixes: 6973886ad58e ("dmaengine: sf-pdma: add platform DMA support for HiFive Unleashed A00")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/dma/sf-pdma/sf-pdma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

Tested on a v7.3 kernel (x86_64, KASAN + LOCKDEP) with the unmodified
driver bound to a stub platform device and a memmap register page.
Injecting the done interrupt right after devm_request_irq() crashes in
sf_pdma_done_isr() on the NULL regs->ctrl (4/4 runs); with this change
applied the same PoC produces no warning, because the controller is
quiesced before the handler is registered. Both the unmodified and the
patched module build with W=1 without new warnings; checkpatch
--strict is clean.

diff --git a/drivers/dma/sf-pdma/sf-pdma.c b/drivers/dma/sf-pdma/sf-pdma.c
index 4770ec3470cb..bb98a6388b3e 100644
--- a/drivers/dma/sf-pdma/sf-pdma.c
+++ b/drivers/dma/sf-pdma/sf-pdma.c
@@ -531,12 +531,12 @@ static int sf_pdma_probe(struct platform_device *pdev)
 	if (IS_ERR(pdma->membase))
 		return PTR_ERR(pdma->membase);
 
+	sf_pdma_setup_chans(pdma);
+
 	ret = sf_pdma_irq_init(pdev, pdma);
 	if (ret)
 		return ret;
 
-	sf_pdma_setup_chans(pdma);
-
 	pdma->dma_dev.dev = &pdev->dev;
 
 	/* Setup capability */

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
