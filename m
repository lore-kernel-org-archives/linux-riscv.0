Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F342606A691
	for <linux-riscv@archiver.kernel.org>; Sat,  2 Jan 2027 12:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TldecEMz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2hYnPaN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6t/rJetow1RxxAMPmcj5qIc+q294ukwtkw2s/HlmXBU=; b=TldecEMzJjHvFtyExUrO7ZVG5o
	7T4Thqt2qZfeHI1byUdzUD1xYD/STz23QJwcLlSFjEd6ebXRt9YI3Aq4wSEUL26V0PZYka5792kmd
	HkfZgJLQZ/wYRZmw+oGf1zJqmJY1gM9Nkz7BwxeGg/kARiR8jWkY2VK5rRsDHyECCcLlJlYbmzuOK
	B1MGMQ7+pqvi09Yn5vye7wV3VLFbby+njgzLbIzg/xk3uHQs4EmUxYBgL/1aBZO2v5cReGbOfAd5S
	3AWtbrALMGknUu+HzHsK835kc6AjA3AwUx3ry/uMXbqBnSW7DZPEKSqCmhVpJg+XBWgXBXkiGCD45
	O3ize3jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjyZQ-00000002W5l-19mb;
	Sat, 02 Jan 2027 12:50:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjyZO-00000002W4s-3fzW
	for linux-riscv@lists.infradead.org;
	Sat, 02 Jan 2027 12:50:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 6FEEF430AB;
	Sat,  2 Jan 2027 12:50:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CCDE21F000E6;
	Sat,  2 Jan 2027 12:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798894250;
	bh=eWdnWcNQTdUSJNZ22Dyp9cfa3X4IYJ99o1kd2odQTvI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n2hYnPaN/rauJ9lqzpMLoOJmwLcOYIv9hR4goDs1j3edN8Y6aKPYCcLmk83k7dZH5
	 TLuMGoxhLB75l79ef8QIAlKtASI2eG4KQ+K7WdftPMESnwpZjDyrU34uBHaQ13T4F5
	 7nLogdiR985uWlpowkYXapVoEFbh4/vg37hoLNLxuVoY+U967jYuML3UTkLRP60Dfg
	 0wA7pWB+Nbr94HSLSfd1ZACcVPPK1f8H0VfPveuMRshAzk5q4+eNdSNPnGTbr5iw7V
	 dhCT4qGO9uXUjWhVdRHJPdX/Z1etNaIq3fCr92I8fn1y1LRzZtaq1aQrsOeLgItKc3
	 g/Y5lLdagNmrQ==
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
Subject: [PATCH v6 03/10] tpm: vtpm_proxy: Honor O_NONBLOCK in vtpm_proxy_fops_read()
Date: Sat,  2 Jan 2027 14:50:20 +0200
Message-ID: <20270102125027.2306243-4-jarkko@kernel.org>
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

vtpm_proxy_fops_read() waits for proxy_dev->req_len to become nonzero
before taking proxy_dev->buf_lock. This causes two problems:

1. With O_NONBLOCK set, read() sleeps instead of returning -EAGAIN.
2. If two readers wake up for the same request, the first reader
   clears proxy_dev->req_len. The second reader returns zero as if
   it had reached EOF.

Fix:

1. Check proxy_dev->req_len under proxy_dev->buf_lock and return
   -EAGAIN if no request is queued and O_NONBLOCK is set.
2. For a blocking read, drop the lock before waiting and recheck
   proxy_dev->req_len under the lock after each wakeup.

Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 34 +++++++++++++++++++------------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index 66fd723ea529..b67386cdd696 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -80,21 +80,29 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 	size_t len;
 	int sig;
 
-	sig = wait_event_interruptible(proxy_dev->wq,
-		proxy_dev->req_len != 0 ||
-		!test_bit(STATE_OPENED_FLAG, &proxy_dev->state));
-	if (sig)
-		return -EINTR;
+	for (;;) {
+		mutex_lock(&proxy_dev->buf_lock);
 
-	mutex_lock(&proxy_dev->buf_lock);
+		if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state)) {
+			mutex_unlock(&proxy_dev->buf_lock);
+			return -EPIPE;
+		}
+
+		len = proxy_dev->req_len;
+		if (len)
+			break;
 
-	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state)) {
 		mutex_unlock(&proxy_dev->buf_lock);
-		return -EPIPE;
+		if (filp->f_flags & O_NONBLOCK)
+			return -EAGAIN;
+
+		sig = wait_event_interruptible(proxy_dev->wq,
+					       READ_ONCE(proxy_dev->req_len) != 0 ||
+					       !test_bit(STATE_OPENED_FLAG, &proxy_dev->state));
+		if (sig)
+			return -EINTR;
 	}
 
-	len = proxy_dev->req_len;
-
 	if (count < len || len > sizeof(proxy_dev->buffer)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		pr_debug("Invalid size in recv: count=%zd, req_len=%zd\n",
@@ -108,7 +116,7 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 	}
 
 	memset(proxy_dev->buffer, 0, len);
-	proxy_dev->req_len = 0;
+	WRITE_ONCE(proxy_dev->req_len, 0);
 	set_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
@@ -156,7 +164,7 @@ static ssize_t vtpm_proxy_fops_write(struct file *filp, const char __user *buf,
 	}
 
 	clear_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
-	proxy_dev->req_len = 0;
+	WRITE_ONCE(proxy_dev->req_len, 0);
 	proxy_dev->resp_len = count;
 
 	mutex_unlock(&proxy_dev->buf_lock);
@@ -358,8 +366,8 @@ static int vtpm_proxy_tpm_op_send(struct tpm_chip *chip, u8 *buf, size_t bufsiz,
 
 	proxy_dev->resp_len = 0;
 
-	proxy_dev->req_len = count;
 	memcpy(proxy_dev->buffer, buf, count);
+	WRITE_ONCE(proxy_dev->req_len, count);
 
 	clear_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
