Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBC4606A31F
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 12:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=01GJRaUR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4F1IOCA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VoQxD4zZWnCZ0QgKIR7Bd6rSANFvC/1bjMHG6AiJVos=; b=01GJRaURCPnyBFBQ8hxDfGLMiO
	zKG39HsxYTsAabELxFmr6ANqBneWT9eyjM/7RdMkOUiuJpDn0nWA40Jy8Sr9u74CI7kkEu90vosnp
	IpRQe+bcdFUnyxxe/l4cF5v3ITaE8hcJEv2zePbr5euX0pmHFxlWeRX4laADXRE/PNrHohWVROlZu
	uDrih83bsfFoaSc9bYHJZ3tMuHH7MoJqr8mVNcX31uahEfb7lykDTTSiVehGQnOXMD2QbA8c55A9l
	exMH6feUP4QJwzjaw7rfPd5HDvrNgMR+fFmyiMs+TdzohF5E16MV8s/vyCQwLACr1JVGVa6Fbe9kS
	7Bc7TwCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghst-0000000F34C-1Ux9;
	Thu, 24 Dec 2026 12:25:27 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghss-0000000F32E-1o2u
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 12:25:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id D8A28618F4;
	Thu, 24 Dec 2026 12:25:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 23B9E1F000D9;
	Thu, 24 Dec 2026 12:25:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115125;
	bh=EfhkLl830tgHhab5IkjJGCw6Ky8RXvV4XC9peAjk3ew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y4F1IOCA+z0VptV8javuA/Cld52wIBM/7Clm7j6OfJTc5Zb7uLbtsYFiRcW65Qvy4
	 ctAksgjOs4oV2vZc4P6cCcwLXHwHxeKI5UZwEozDdYQ8fb0cyTPCqqCP80/JFzvTpu
	 9akw7QQk2t9Ob3BK6FOV2glYcnkIxX+Y+JzQ8Kak+YPbUp/iCkWMN8jwe48BwG8NbI
	 FiGbTKwx0g8lznS5HvB7xb4ujCIVZAzw+dsFNekWJ/wgf2JXlTgeBzx5YTB4KKOgQz
	 pjf4FX6l8KBJ9O8JSFqVpMqQucvQjvH+1s8i2rOEh1zdBNYQmL31kEpd6bhcEp2EcP
	 6NDmmnfbOY7ZQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>,
	linux-doc@vger.kernel.org,
	linux-efi@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	x86@kernel.org
Subject: [PATCH v4 05/10] tpm: vtpm_proxy: Cancel proxy_dev->work instead of flushing it
Date: Thu, 24 Dec 2026 14:24:55 +0200
Message-ID: <20261224122500.2024904-6-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224122500.2024904-1-jarkko@kernel.org>
References: <20261224122500.2024904-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Closing the file descriptor returned by VTPM_PROXY_IOC_NEW_DEV can call
vtpm_proxy_fops_release() before vtpm_proxy_work() finishes:

1. If proxy_dev->work is pending, flush_work() forces it to run.
   tpm_chip_register() then issues commands that no one can read.
2. If vtpm_proxy_work() is running, tpm_chip_register() can be waiting
   for a response in tpm_try_transmit().

In vtpm_proxy_delete_device(), do this:

1. Call vtpm_proxy_fops_undo_open() once to clear STATE_OPENED_FLAG
   so that vtpm_proxy_tpm_req_canceled() reports cancellation.
2. Call cancel_work_sync() to cancel pending work or wait for
   vtpm_proxy_work() to finish before testing STATE_REGISTERED_FLAG.

Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index 98072f1e38a4..f024eb3fd1c4 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -468,18 +468,6 @@ static void vtpm_proxy_work(struct work_struct *work)
 		set_bit(STATE_REGISTERED_FLAG, &proxy_dev->state);
 }
 
-/*
- * vtpm_proxy_work_stop: make sure the work has finished
- *
- * This function is useful when user space closed the fd
- * while the driver still determines timeouts.
- */
-static void vtpm_proxy_work_stop(struct proxy_dev *proxy_dev)
-{
-	vtpm_proxy_fops_undo_open(proxy_dev);
-	flush_work(&proxy_dev->work);
-}
-
 /*
  * vtpm_proxy_work_start: Schedule the work for TPM 1.2 & 2 initialization
  */
@@ -597,14 +585,13 @@ static struct file *vtpm_proxy_create_device(
  */
 static void vtpm_proxy_delete_device(struct proxy_dev *proxy_dev)
 {
-	vtpm_proxy_work_stop(proxy_dev);
-
 	/*
-	 * A client may hold the 'ops' lock, so let it know that the server
-	 * side shuts down before we try to grab the 'ops' lock when
-	 * unregistering the chip.
+	 * Wake up anyone waiting for a response before waiting for
+	 * tpm_chip_register() to finish or taking chip->ops_sem for write
+	 * in tpm_chip_unregister().
 	 */
 	vtpm_proxy_fops_undo_open(proxy_dev);
+	cancel_work_sync(&proxy_dev->work);
 
 	if (test_bit(STATE_REGISTERED_FLAG, &proxy_dev->state))
 		tpm_chip_unregister(proxy_dev->chip);
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
