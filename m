Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B64606A326
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 12:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RB54FUc3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZESUWnH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=os/Jl5K2lPWHA98vUHnLuphY4DwGRi0bgVjyoqZMT8Y=; b=RB54FUc3okDae1B9kx8A8JoO//
	nY5ZdOeMDkXdbe+kvr9OpirbEbpc3sW73R712UO/gpSbIh2O/BF/F+YT8YZie7xQZ0WZF0sKJd9kl
	noOOgbaq5qjdCIlwSHKIu0+125awNisEBmDeWrOKxRl6UhZRGwKAUOey4pXCVwwk6Ji9T+fsgTA6G
	ojqkm031OJRbhes0jf6E8Vz3MqSZvJr4bY5ziQO1W9mnLdDFPYDdygj3iD78PhO2B3P/k9qQI+00w
	NdPLWtVpuF6qI21kQ2kkKXgFOwXSVy3Bs7KvFPEiIHGLWu/wsbOS3/uqL7dQXQ7bkDwBCEnbHuHY+
	0tjM0ySA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghsH-0000000F2XS-0lh4;
	Thu, 24 Dec 2026 12:24:49 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghsG-0000000F2XA-1QzP
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 12:24:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 8FCE740A3A;
	Thu, 24 Dec 2026 12:24:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E41671F000DA;
	Thu, 24 Dec 2026 12:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115087;
	bh=qLfcUxoAZC14uwASreGrT91QtukO20vbQD1ys3zsVgg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kZESUWnHcuDkwCZ1VvnaLS7gW276JzV7O4VaF+wQuuK0KU8e+Vk/LQVNgwA8kA45s
	 LropwKoQ3EmM8x4g907xD6KhAVQMd3SJXqOe948jtOFx08e6bxpYBy7O8dUJlAAuUq
	 QS+4WLf+zSOvBNVQkaWfdMSWsVSgLBb9fvedxJGUb/zaiNAUATeB0658+MLJkk3KGX
	 NOi5CqUjIo0x943C7cT521BW5bsHnY2BHeDe5j0CAGvA4cu7ymdYWuQbTyhXxH7nKI
	 L81iiItnRDBCJJZoZYlnYM6ZB9oFsTGPlRL4ZfhbJkMKtk1fw1abhJ3PKtlkIEd5rn
	 hK/U0Bhg5w3wg==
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
Subject: [PATCH v4 01/10] tpm: vtpm_proxy: Use atomic bit operations on proxy_dev->state
Date: Thu, 24 Dec 2026 14:24:25 +0200
Message-ID: <20261224122434.2024757-2-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224122434.2024757-1-jarkko@kernel.org>
References: <20261224122434.2024757-1-jarkko@kernel.org>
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

Clearing one flag with &= or setting one with |= reads and writes all
of proxy_dev->state. Taking proxy_dev->buf_lock in only one of two
concurrent writers cannot prevent a lost update:

1. vtpm_proxy_fops_undo_open() reads proxy_dev->state under buf_lock
   to clear STATE_OPENED_FLAG.
2. vtpm_proxy_work() sets STATE_REGISTERED_FLAG without buf_lock after
   tpm_chip_register() succeeds.
3. vtpm_proxy_fops_undo_open() writes back the old value with
   STATE_OPENED_FLAG cleared, losing STATE_REGISTERED_FLAG.
4. vtpm_proxy_delete_device() skips tpm_chip_unregister().

Use set_bit() and clear_bit() for all writers and test_bit() for
readers.

Fixes: c4484f791c94 ("tpm: vtpm_proxy: conditionally call tpm_chip_unregister")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 50 +++++++++++++++++--------------
 1 file changed, 27 insertions(+), 23 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index b81fd2a537df..106d2384f8cf 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -11,6 +11,7 @@
  */
 
 #include <linux/types.h>
+#include <linux/bitops.h>
 #include <linux/spinlock.h>
 #include <linux/uaccess.h>
 #include <linux/wait.h>
@@ -25,6 +26,13 @@
 
 #define VTPM_PROXY_REQ_COMPLETE_FLAG  BIT(0)
 
+enum {
+	STATE_OPENED_FLAG,
+	STATE_WAIT_RESPONSE_FLAG,
+	STATE_REGISTERED_FLAG,
+	STATE_DRIVER_COMMAND,		/* sending a driver specific command */
+};
+
 struct proxy_dev {
 	struct tpm_chip *chip;
 
@@ -34,11 +42,7 @@ struct proxy_dev {
 
 	struct mutex buf_lock;       /* protect buffer and flags */
 
-	long state;                  /* internal state */
-#define STATE_OPENED_FLAG        BIT(0)
-#define STATE_WAIT_RESPONSE_FLAG BIT(1)  /* waiting for emulator response */
-#define STATE_REGISTERED_FLAG	 BIT(2)
-#define STATE_DRIVER_COMMAND     BIT(3)  /* sending a driver specific command */
+	unsigned long state;
 
 	size_t req_len;              /* length of queued TPM request */
 	size_t resp_len;             /* length of queued TPM response */
@@ -78,13 +82,13 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 
 	sig = wait_event_interruptible(proxy_dev->wq,
 		proxy_dev->req_len != 0 ||
-		!(proxy_dev->state & STATE_OPENED_FLAG));
+		!test_bit(STATE_OPENED_FLAG, &proxy_dev->state));
 	if (sig)
 		return -EINTR;
 
 	mutex_lock(&proxy_dev->buf_lock);
 
-	if (!(proxy_dev->state & STATE_OPENED_FLAG)) {
+	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		return -EPIPE;
 	}
@@ -103,7 +107,7 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 	proxy_dev->req_len = 0;
 
 	if (!rc)
-		proxy_dev->state |= STATE_WAIT_RESPONSE_FLAG;
+		set_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
 
@@ -131,18 +135,18 @@ static ssize_t vtpm_proxy_fops_write(struct file *filp, const char __user *buf,
 
 	mutex_lock(&proxy_dev->buf_lock);
 
-	if (!(proxy_dev->state & STATE_OPENED_FLAG)) {
+	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		return -EPIPE;
 	}
 
 	if (count > sizeof(proxy_dev->buffer) ||
-	    !(proxy_dev->state & STATE_WAIT_RESPONSE_FLAG)) {
+	    !test_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		return -EIO;
 	}
 
-	proxy_dev->state &= ~STATE_WAIT_RESPONSE_FLAG;
+	clear_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 
 	proxy_dev->req_len = 0;
 
@@ -182,7 +186,7 @@ static __poll_t vtpm_proxy_fops_poll(struct file *filp, poll_table *wait)
 	if (proxy_dev->req_len)
 		ret |= EPOLLIN | EPOLLRDNORM;
 
-	if (!(proxy_dev->state & STATE_OPENED_FLAG))
+	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state))
 		ret |= EPOLLHUP;
 
 	mutex_unlock(&proxy_dev->buf_lock);
@@ -201,7 +205,7 @@ static void vtpm_proxy_fops_open(struct file *filp)
 {
 	struct proxy_dev *proxy_dev = filp->private_data;
 
-	proxy_dev->state |= STATE_OPENED_FLAG;
+	set_bit(STATE_OPENED_FLAG, &proxy_dev->state);
 }
 
 /**
@@ -214,7 +218,7 @@ static void vtpm_proxy_fops_undo_open(struct proxy_dev *proxy_dev)
 {
 	mutex_lock(&proxy_dev->buf_lock);
 
-	proxy_dev->state &= ~STATE_OPENED_FLAG;
+	clear_bit(STATE_OPENED_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
 
@@ -271,7 +275,7 @@ static int vtpm_proxy_tpm_op_recv(struct tpm_chip *chip, u8 *buf, size_t count)
 	/* process gone ? */
 	mutex_lock(&proxy_dev->buf_lock);
 
-	if (!(proxy_dev->state & STATE_OPENED_FLAG)) {
+	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		return -EPIPE;
 	}
@@ -339,13 +343,13 @@ static int vtpm_proxy_tpm_op_send(struct tpm_chip *chip, u8 *buf, size_t bufsiz,
 		return -EIO;
 	}
 
-	if (!(proxy_dev->state & STATE_DRIVER_COMMAND) &&
+	if (!test_bit(STATE_DRIVER_COMMAND, &proxy_dev->state) &&
 	    vtpm_proxy_is_driver_command(chip, buf, count))
 		return -EFAULT;
 
 	mutex_lock(&proxy_dev->buf_lock);
 
-	if (!(proxy_dev->state & STATE_OPENED_FLAG)) {
+	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		return -EPIPE;
 	}
@@ -355,7 +359,7 @@ static int vtpm_proxy_tpm_op_send(struct tpm_chip *chip, u8 *buf, size_t bufsiz,
 	proxy_dev->req_len = count;
 	memcpy(proxy_dev->buffer, buf, count);
 
-	proxy_dev->state &= ~STATE_WAIT_RESPONSE_FLAG;
+	clear_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
 
@@ -386,7 +390,7 @@ static bool vtpm_proxy_tpm_req_canceled(struct tpm_chip  *chip, u8 status)
 
 	mutex_lock(&proxy_dev->buf_lock);
 
-	ret = !(proxy_dev->state & STATE_OPENED_FLAG);
+	ret = !test_bit(STATE_OPENED_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
 
@@ -411,11 +415,11 @@ static int vtpm_proxy_request_locality(struct tpm_chip *chip, int locality)
 
 	tpm_buf_append_u8(buf, locality);
 
-	proxy_dev->state |= STATE_DRIVER_COMMAND;
+	set_bit(STATE_DRIVER_COMMAND, &proxy_dev->state);
 
 	rc = tpm_transmit_cmd(chip, buf, 0, "attempting to set locality");
 
-	proxy_dev->state &= ~STATE_DRIVER_COMMAND;
+	clear_bit(STATE_DRIVER_COMMAND, &proxy_dev->state);
 
 	if (rc < 0)
 		return rc;
@@ -455,7 +459,7 @@ static void vtpm_proxy_work(struct work_struct *work)
 	if (rc)
 		vtpm_proxy_fops_undo_open(proxy_dev);
 	else
-		proxy_dev->state |= STATE_REGISTERED_FLAG;
+		set_bit(STATE_REGISTERED_FLAG, &proxy_dev->state);
 }
 
 /*
@@ -596,7 +600,7 @@ static void vtpm_proxy_delete_device(struct proxy_dev *proxy_dev)
 	 */
 	vtpm_proxy_fops_undo_open(proxy_dev);
 
-	if (proxy_dev->state & STATE_REGISTERED_FLAG)
+	if (test_bit(STATE_REGISTERED_FLAG, &proxy_dev->state))
 		tpm_chip_unregister(proxy_dev->chip);
 
 	vtpm_proxy_delete_proxy_dev(proxy_dev);
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
