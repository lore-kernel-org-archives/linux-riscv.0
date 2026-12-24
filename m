Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2616606A31F
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 12:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K8fvL7aE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5/LviBm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1jOIGT4UIg9iGpvxrvOmpZ/60jUGyyLlOVG6mtttqSM=; b=K8fvL7aEw8jFK8irng0X/OSIA2
	/ToYRS9ScvH0xzGfiykMly/mRWLVRT6u6tXWP47kX259OhgeaY/kIVL8/mQ2pqcSZxZjO4aXA3qAe
	xQEvUmZHG/nnFRXBFZMuZhBlYJkEIm0/lgTsP14NH5Vzuf4Ds6M+lL9kwrk9h9uwhwAkO/URuEB5d
	dSYoQhgIuTjwTJ45l5dHNTUYuEhUWYfFVOw9Mj6CKnCGjj9QtYUS06366lSZXAEah9cVYr2f39inc
	IrmBTFWxrovaAEv4ezMpSqrj1LN/WJjSwykfDz1dL4M18BbqwJ95akrQI2hFSbjK24cVFl4m/sCsv
	9JgrKbOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghsx-0000000F38k-1rEs;
	Thu, 24 Dec 2026 12:25:31 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghsw-0000000F37M-1OSs
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 12:25:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id C749B61D8C;
	Thu, 24 Dec 2026 12:25:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id EF3501F000DB;
	Thu, 24 Dec 2026 12:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115129;
	bh=c9+Ppv0uw1d4IhQXxIoaLMx5k7eX1I1yRbuokNb/Rss=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G5/LviBm8qXThzXVyHESz1WB4rlG4KwBC0WkvGrtay/RPojH4ilN8xdHkVfJv/10/
	 5qwBCzGFQ4W3/LI5OAKtusUFVsybxeWFDuEn6VQMxY0iweQ0i9p6JLtBk/6rKhNluB
	 jjNFHb/4bn6uQf/UeP8WjSzniNEO8JjCnBn37l/nkUPe4uJcNZqJI7FguqT7zGtYj2
	 XqOlEcwmh6B3EFO2mjshY5qnoGW0stGt83aKD700bEMB6D9/Inht79piYpUFwgladv
	 ViTSx/6IPagE8mtpfiuraTZKrgd+EAoQFqyas2zY1PLhHn5+4rYCIvYBITl0qgqPIL
	 mDYY1wthL8chQ==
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
Subject: [PATCH v4 06/10] tpm: vtpm_proxy: Queue proxy_dev->work after copy_to_user()
Date: Thu, 24 Dec 2026 14:24:56 +0200
Message-ID: <20261224122500.2024904-7-jarkko@kernel.org>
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

VTPM_PROXY_IOC_NEW_DEV can start tpm_chip_register() even when it
returns -EFAULT:

1. vtpm_proxy_create_device() queues proxy_dev->work.
2. vtpm_proxy_work() calls tpm_chip_register(), which can issue a TPM
   command and wait for a response.
3. copy_to_user() fails in vtpmx_ioc_new_dev(). The ioctl returns
   -EFAULT without installing the file descriptor needed to read
   the command.

Move queue_work() into vtpmx_ioc_new_dev():

1. Queue proxy_dev->work only after copy_to_user() succeeds.
2. Call fd_install() last so another thread cannot close the file
   descriptor before queue_work() runs.

Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index f024eb3fd1c4..86e2f2d7ae5e 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -468,14 +468,6 @@ static void vtpm_proxy_work(struct work_struct *work)
 		set_bit(STATE_REGISTERED_FLAG, &proxy_dev->state);
 }
 
-/*
- * vtpm_proxy_work_start: Schedule the work for TPM 1.2 & 2 initialization
- */
-static inline void vtpm_proxy_work_start(struct proxy_dev *proxy_dev)
-{
-	queue_work(workqueue, &proxy_dev->work);
-}
-
 /*
  * Code related to creation and deletion of device pairs
  */
@@ -562,8 +554,6 @@ static struct file *vtpm_proxy_create_device(
 	if (proxy_dev->flags & VTPM_PROXY_FLAG_TPM2)
 		proxy_dev->chip->flags |= TPM_CHIP_FLAG_TPM2;
 
-	vtpm_proxy_work_start(proxy_dev);
-
 	vtpm_new_dev->fd = fd;
 	vtpm_new_dev->major = MAJOR(proxy_dev->chip->dev.devt);
 	vtpm_new_dev->minor = MINOR(proxy_dev->chip->dev.devt);
@@ -621,6 +611,7 @@ static long vtpmx_ioc_new_dev(struct file *file, unsigned int ioctl,
 	void __user *argp = (void __user *)arg;
 	struct vtpm_proxy_new_dev __user *vtpm_new_dev_p;
 	struct vtpm_proxy_new_dev vtpm_new_dev;
+	struct proxy_dev *proxy_dev;
 	struct file *vtpm_file;
 
 	if (!capable(CAP_SYS_ADMIN))
@@ -643,6 +634,8 @@ static long vtpmx_ioc_new_dev(struct file *file, unsigned int ioctl,
 		return -EFAULT;
 	}
 
+	proxy_dev = vtpm_file->private_data;
+	queue_work(workqueue, &proxy_dev->work);
 	fd_install(vtpm_new_dev.fd, vtpm_file);
 	return 0;
 }
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
