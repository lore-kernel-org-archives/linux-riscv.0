Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA1D606A336
	for <linux-riscv@archiver.kernel.org>; Sun, 13 Dec 2026 16:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q9Xaq+x7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nD9dtwcq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ikf95fpBNBTnuUuECnO6nWbivGMI2c3dkGMlz03dsz4=; b=Q9Xaq+x7CvDt1ZSuIqPwXHTdIH
	sLpFMKluc9G5YFS7ttcU8E/UyoV2P5+mtWr4Dm1rRy1sMqrdh6dZPPteCgW+jbQDfNIP4Il46crz1
	7f5QG/WuiLwQZn4rDwNSW2rh8b1D6cDlisqOeScdNyZlT5VzhS/vYmUuoTs1+LellbmilJEh7Z8zD
	06R+uHcIbKvZ8FBaHyeeyJSROrI5O/5e0oSs4VHcGgyoPbw7ldQCbAi+fzkF85YK7C+oB5z8GDhPs
	3s8itAps1P4zG/D52esdzqFS/4fuX45/RCA+z37KFinrFWHkfEUSmdRq2s/KJKRgprUa7Voq0Vd++
	ELlDsA1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcm2p-00000005GpS-2AA9;
	Sun, 13 Dec 2026 16:03:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcm2n-00000005Gp8-2xUj
	for linux-riscv@lists.infradead.org;
	Sun, 13 Dec 2026 16:03:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1788861240;
	Sun, 13 Dec 2026 16:03:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01DA61F00936;
	Sun, 13 Dec 2026 16:03:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177804;
	bh=RZpCktZCSN+8rKmSkDP2cc6iyQ5Dj6JBah73qdAZZ/Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nD9dtwcqvOY4Fa0HHHAZXxmpWEG/fmr7oa77OVUuSmbqT1j1B6Bz6o6DOFlcuIAp2
	 e7wbhjvdDKASrenJJyE9T+QLBbRkNSlADAbDacbRcQfl6WRLEYQgrQEM2mHWzsgPE6
	 /X4uBRmd1bSP6yxLscuSSsIy9Ri0sJgS6ox83/DszUWv0JWTNkHDVRSgSnMCRM/pvm
	 scBuWWUS1mzPvxGH+ESAYBUlZUxtDzeLjgLA0j31f73JTnt3bpvUlLBzAmsBYr+sMf
	 um7wfjDSzHP39q0yzAlVTKxagFJJgFnoOzCiFLGS2725rYSZg9iAE6Fl9N33HYpb29
	 YtVGFXmbSW+Gw==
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
Subject: [PATCH v3 3/9] mailbox: riscv-sbi-mpxy: Validate shmem bounds in message send helpers
Date: Sun, 13 Dec 2026 16:01:13 +0000
Message-ID: <20261213160241.3094679-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213160241.3094679-1-lee@kernel.org>
References: <20261213160241.3094679-1-lee@kernel.org>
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

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/mailbox/riscv-sbi-mpxy-mbox.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/mailbox/riscv-sbi-mpxy-mbox.c b/drivers/mailbox/riscv-sbi-mpxy-mbox.c
index 2134ceea1044..966992fceeba 100644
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
