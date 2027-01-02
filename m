Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EAB2606A683
	for <linux-riscv@archiver.kernel.org>; Sat,  2 Jan 2027 10:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=al6Nsaje;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EM8sD2G9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uVPsjUvbB/iU/FNr3dVQvVUp1vadU8/000hmHVHE814=; b=al6Nsajeo2cDytbTQ5mHVv+iSa
	wzef7ynphhsuZlIHAudNz3GBK/rvcqxdV1ZE+2KPwXDXvDLH2TgoF7hmGaNR0ZNbYkJ5WBfhUTP76
	3WW+UBEdTSc3xo+5iMgpFjE7jdIkgyNiW89MzJHMj2lI7RqD4ATYDc2pk14Amp9iB9S6yBKGxTOnz
	ozhh4OoOzO/3X+/kz4sbp3GQuShDEl/550Oc6uPjwo6VEL0yW7ZP4xZ5QmtzLN9Tn8+75oKLFhc8a
	uQCtNDdN2S5KbJ0RgiMQabeEXG8cD6rdaA2kDiomS5mLJ+5hfBmoMuiNTm1ZP/3BEOoBsom4m7oYZ
	U1QLbKFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjwAP-00000002MVo-2T6y;
	Sat, 02 Jan 2027 10:16:53 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjwAO-00000002MVH-3H7m
	for linux-riscv@lists.infradead.org;
	Sat, 02 Jan 2027 10:16:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 895C543211;
	Sat,  2 Jan 2027 10:16:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E677B1F000CA;
	Sat,  2 Jan 2027 10:16:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798885012;
	bh=i2nkaa/ndNnzcb/KSSyK83qlEHaGwqqgMTAKTVGcY1E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EM8sD2G9dC5lylsZ6rahuYifJRWZw1fRCishnOBplspBGtsBe/4PSpkES0efIPdLu
	 v7qO368GGF4T/5eho5gt3vN9SDCDrTfhYrHsK+OwPstDSqklUsrQBfgiYTC/s7ZaFq
	 VztK4DVcA60ETkM5+pQxULnsNIVYXa/UXWSNlwJE7z/rqFnQvndHibxLEA7HpbYn9N
	 De3urTfS7lWUKSf0l1FgitK5s3j+0JCH/yE92/cm6IDw6yByPps6v12Vsf3OBGjcng
	 G7mZdR84KmJupWzHGLfvU7rZMWGT/ylD/yJa52kPCxK6Js7bm1UlOeQqE+JxuZjZwj
	 1MN/6aThMmpag==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-efi@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	x86@kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v5 04/10] tpm: vtpm_proxy: Gate EPOLLOUT on STATE_WAIT_RESPONSE_FLAG
Date: Sat,  2 Jan 2027 12:16:21 +0200
Message-ID: <20270102101627.2103016-5-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270102101627.2103016-1-jarkko@kernel.org>
References: <20270102101627.2103016-1-jarkko@kernel.org>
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

vtpm_proxy_fops_poll() always reports EPOLLOUT, even when the next
write() cannot succeed:

1. Before read() consumes a request, vtpm_proxy_fops_write() returns
   -EIO because STATE_WAIT_RESPONSE_FLAG is clear.
2. After vtpm_proxy_fops_undo_open() clears STATE_OPENED_FLAG,
   vtpm_proxy_fops_write() returns -EPIPE.

Fix:

1. Report EPOLLOUT | EPOLLWRNORM only while STATE_WAIT_RESPONSE_FLAG
   is set. Wake pollers with both bits when vtpm_proxy_fops_read()
   sets the flag so that callers waiting only for POLLWRNORM wake up.
2. Return EPOLLHUP | EPOLLERR when STATE_OPENED_FLAG is clear.
   select() checks EPOLLERR but not EPOLLHUP for writefds. Without
   EPOLLERR, a caller waiting only for write access can sleep forever
   if tpm_chip_register() fails.

Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index b67386cdd696..98072f1e38a4 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -120,6 +120,7 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 	set_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
+	wake_up_interruptible_poll(&proxy_dev->wq, EPOLLOUT | EPOLLWRNORM);
 
 	return len;
 }
@@ -185,23 +186,18 @@ static ssize_t vtpm_proxy_fops_write(struct file *filp, const char __user *buf,
 static __poll_t vtpm_proxy_fops_poll(struct file *filp, poll_table *wait)
 {
 	struct proxy_dev *proxy_dev = filp->private_data;
-	__poll_t ret;
 
 	poll_wait(filp, &proxy_dev->wq, wait);
 
-	ret = EPOLLOUT;
-
-	mutex_lock(&proxy_dev->buf_lock);
-
-	if (proxy_dev->req_len)
-		ret |= EPOLLIN | EPOLLRDNORM;
-
+	guard(mutex)(&proxy_dev->buf_lock);
 	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state))
-		ret |= EPOLLHUP;
-
-	mutex_unlock(&proxy_dev->buf_lock);
+		return EPOLLHUP | EPOLLERR;
+	if (proxy_dev->req_len)
+		return EPOLLIN | EPOLLRDNORM;
+	if (test_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state))
+		return EPOLLOUT | EPOLLWRNORM;
 
-	return ret;
+	return 0;
 }
 
 /*
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
