Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89A3606A69B
	for <linux-riscv@archiver.kernel.org>; Sat,  2 Jan 2027 12:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qN4ujxDX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDusGB8s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=os/Jl5K2lPWHA98vUHnLuphY4DwGRi0bgVjyoqZMT8Y=; b=qN4ujxDXql6x1WTkeHlQjUZqhL
	4NFfzaneTpLhiZiBIuD2OUf7ppXpzYjUVVzb5UW2WEd+PmqdbxCThX8cUUtmHxGcW+bot1LSx7sfV
	EEtn/qQOsL2K8kARi4th/K1chDRZPivBV69YaW3Y9GSFO3ARfEN2LbnuoUTYgg+NlSM8y42suT+oG
	XK1XWMkgXqsgaT3KhwL2tqX0IObgHmDJZjZjo4ld2Uj3MY2rBAGYyx8dHF0Nvq4M6FpF9s6EKxKAo
	XbQpTLg/XEK/9KQpsizwWTE8bM7ykzZsRN6aITi6e6ck6GGOYRSA4bQrwRT16K7xWpTgFegkEd5jX
	q0XvpIqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjyZJ-00000002W2O-04wq;
	Sat, 02 Jan 2027 12:50:45 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjyZH-00000002W1x-3Rv7
	for linux-riscv@lists.infradead.org;
	Sat, 02 Jan 2027 12:50:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id D9DB060F2D;
	Sat,  2 Jan 2027 12:50:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 152121F000D8;
	Sat,  2 Jan 2027 12:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798894242;
	bh=qLfcUxoAZC14uwASreGrT91QtukO20vbQD1ys3zsVgg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oDusGB8s2W5wJ0+X5v9bpWu6K3tFTpZZzytQDK5DAI8hKzcQB2D89ptsyWCRZ6Zk3
	 ekPCL5UNzKffIbu+rpknhzX8NqOpKo4ZwU6wnRqP7yYpGK8ZG3sCeliO5nnFnUWnQw
	 UM/rtyrJjHxpNhA2X40RgI4sLCxs4t5O8ZoUyZ3yvrfWW0dgGUw9ttNMcyQE7dzAET
	 yUbWInJBznhkQNVu3UJ3H8/zgsFcTzmnm9gOcBwEQ2s6v+y6SaLYWzWv8s0jYl9sFj
	 TVx0v/hu8LusEIkuEi/WLGo34ROhskUaE4+aeVj6xpUtnZYg1x4pHASRtmqtLLRWIo
	 RjSgvPSEhIjKw==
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
Subject: [PATCH v6 01/10] tpm: vtpm_proxy: Use atomic bit operations on proxy_dev->state
Date: Sat,  2 Jan 2027 14:50:18 +0200
Message-ID: <20270102125027.2306243-2-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270102125027.2306243-1-jarkko@kernel.org>
References: <20270102125027.2306243-1-jarkko@kernel.org>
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
