Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19942606A685
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 14:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vrLZ5fxZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MH5gR2mU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9u+9cPSR2KjolcewxQMx/oT4Hcp+9qi3C3uqrdLeIfA=; b=vrLZ5fxZlBZ1QoLvmDPP8u9n6P
	mHsfxe6IGY8bgfD+YCQQBogG0bTYpgu/eDSVQCXOQcBzHdixlClgvDdT4+F81CVTNjnNOg/r00DAu
	Y1VP8OMHoDWJHVZZ1E4zbpWzAKTlPtQ71eLvdxdHahWK/SOiI2c5xF02nZ9ddxoec6EwoEqpzpFjw
	db8bIGCRJWTgrd24aFjYxoLWMfIUEDvsHDTh8rBvfsgYbBkYy/aZ3w6R1L0Xt1UTaEkq4qU4wRBA/
	PmyNJATtl2vvV1hI5nLWP/bpZQHxDzu+9lxngSgBckGWl0RBhFns44gdj357glg3hzSVGAcnY//U4
	YGBAd1mA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1S-0000000FSoZ-3xmm;
	Thu, 10 Dec 2026 14:21:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1R-0000000FSlw-2cCi
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 14:21:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BA7F6629E8;
	Thu, 10 Dec 2026 14:21:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A48C01F00A07;
	Thu, 10 Dec 2026 14:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912484;
	bh=+0g917tiwCCvjxle3VFpT2sP21p7+gOxfoeRwkgB3ME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MH5gR2mURjQq00OcT+2eTrvk1ZoiAcBZxefGn4v/D3g2JJGfQq5hBgdrW71Xd07WP
	 Yo/8Q/896aTbjumHFPqndQGph/xELChzlecm/llZK391KdF+Q/5PqWbu75k37qQUgQ
	 YfMn4pfwHxgCaRpDH9TmnCDYHTRJeGEaiYQfoS8B+fx5JGntXDu61BSTZUHTeXguk3
	 6bLJNEwYIsO+MbAQHAktM9RwlnHeDxTXRJihjlzBJH1GlpJ34peq+hgVkkee6IUjYK
	 LwruQb7h4xpXCU9EJPPoDuS6eKk9nOBw8ajaHFFf5NUc4/d5Xz2d3j/TPplrNG+Tm5
	 goAysnt47/DkQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Rahul Pathak <rahul@summations.net>,
	Anup Patel <anup@brainfault.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 3/9] mailbox: riscv-sbi-mpxy: Validate shmem bounds in message send helpers
Date: Thu, 10 Dec 2026 14:20:25 +0000
Message-ID: <20261210142101.2525555-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210142101.2525555-1-lee@kernel.org>
References: <20261210142101.2525555-1-lee@kernel.org>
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Neither mpxy_send_message_with_resp() nor
mpxy_send_message_without_resp() verifies that tx_len fits within
mpxy_shmem_size before copying into mpxy->shmem.  In addition,
mpxy_send_message_with_resp() checks rx_bytes against max_rx_len but
never verifies that firmware's returned sret.value is non-negative and
within mpxy_shmem_size before copying out of mpxy->shmem.

Reject tx_len > mpxy_shmem_size with -EINVAL in both send helpers, and
reject negative or out-of-bounds sret.value with -EOVERFLOW in
mpxy_send_message_with_resp().

Fixes: bf3022a4eb11 ("mailbox: Add RISC-V SBI message proxy (MPXY) based mailbox driver")
Closes: https://sashiko.dev/#/bug/linux-3c3c0397-a448-41ba-bb19-e7f98ccf265a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Adapt cleanly after dropping the preceding riscv-sbi-mpxy irqsave patch
 drivers/mailbox/riscv-sbi-mpxy-mbox.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/mailbox/riscv-sbi-mpxy-mbox.c b/drivers/mailbox/riscv-sbi-mpxy-mbox.c
index 4ebce35a8b6c..5f607ee4bb5c 100644
--- a/drivers/mailbox/riscv-sbi-mpxy-mbox.c
+++ b/drivers/mailbox/riscv-sbi-mpxy-mbox.c
@@ -245,7 +245,7 @@ static int mpxy_send_message_with_resp(u32 channel_id, u32 msg_id,
 
 	if (!mpxy->shmem_active)
 		return -ENODEV;
-	if (!tx && tx_len)
+	if ((!tx && tx_len) || tx_len > mpxy_shmem_size)
 		return -EINVAL;
 
 	get_cpu();
@@ -257,6 +257,12 @@ static int mpxy_send_message_with_resp(u32 channel_id, u32 msg_id,
 	sret = sbi_ecall(SBI_EXT_MPXY, SBI_EXT_MPXY_SEND_MSG_WITH_RESP,
 			 channel_id, msg_id, tx_len, 0, 0, 0);
 	if (rx && !sret.error) {
+		if (sret.value < 0 ||
+		    (unsigned long)sret.value > mpxy_shmem_size) {
+			put_cpu();
+			return -EOVERFLOW;
+		}
+
 		rx_bytes = sret.value;
 		if (rx_bytes > max_rx_len) {
 			put_cpu();
@@ -280,7 +286,7 @@ static int mpxy_send_message_without_resp(u32 channel_id, u32 msg_id,
 
 	if (!mpxy->shmem_active)
 		return -ENODEV;
-	if (!tx && tx_len)
+	if ((!tx && tx_len) || tx_len > mpxy_shmem_size)
 		return -EINVAL;
 
 	get_cpu();
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
