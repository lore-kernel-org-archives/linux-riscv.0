Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2811606A336
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 08:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YctPJZUE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGS+0tQF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RqWLULWY86PUhkwTlcwnXYyq5sJxGUdqVaZFQX/evx8=; b=YctPJZUEHXQ3OfcYpNzd1OMEyI
	RRsCpsHAeOWwgZy2uuaYqk9Y8pJdCjMdGequ29ykrVRyR8N72c3hXz3l/K5c4u6XnqPTpERYXBrkA
	n+qU6DUNiCBivm7+YGEU/T1hRxwmKAhKToSQwtSsRAd3Q+pdz4GRKZ5gYaw912uXiyPbih6XBURpb
	/HE8h/D88FsOdAfu7fdvdCH1XRtDB2nCX/sm3NoF6QoYQ1wB7XmlcRPzfLlJh2+HFSblHgfCSwMyD
	WiErULWJoJhGB1qq4IOqye16Zqm1ci/hk3AD8XHMWwstjcsVzUR+zuKFwwi+OXrP2Xy+D9w2DeRa3
	BlbT3eIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2Az-0000000DqyC-18kI;
	Thu, 03 Dec 2026 08:28:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2Ay-0000000Dqx1-1UmD
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 08:28:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1E70942223;
	Thu,  3 Dec 2026 08:28:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B0DD1F0089A;
	Thu,  3 Dec 2026 08:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286504;
	bh=GYE6u5ncNadgpt4setYPx7NVb0fD67ZSwkrEk65gOVw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EGS+0tQFpZEmUFlFsHAwO5cjKGheVixtCWDEsnSJexIkcdeQNDqTd03vDp/iyg66V
	 BFV81GBYGaClibBa/CjYivj0FM7dYaCPUg/xjTCMf/Bz9TkG+Hm/0QThQhNyjdC4wg
	 SQ0JWzRqReov4wKGvBq3Rdxa+dqBDyCFmZjP3wloAplsiaxSxXl84RBleqhxCj94Td
	 aOVF5prE4mLGVIPH37Tq4/pA4icBbDd5idjucEhqNF1ujbUtuS2uohhrTxVu6vALGv
	 9BdAoSlcWRbD3wy74zYZ6Jm1+6Ch2PjeEp+odvzDdV8oD1sGbOqHqhAT2m6yqR04mX
	 1xE3wDIMCYyEw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Anup Patel <apatel@ventanamicro.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	linux-riscv@lists.infradead.org,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>,
	Rahul Pathak <rahul@summations.net>
Subject: [PATCH 04/10] mailbox: riscv-sbi-mpxy: Validate shmem bounds in message send helpers
Date: Thu,  3 Dec 2026 08:28:04 +0000
Message-ID: <96236f960c12610380ce44ada543508670a99b0f.1796286447.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796286447.git.lee@kernel.org>
References: <cover.1796286447.git.lee@kernel.org>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Cc: Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>
Cc: Anup Patel <apatel@ventanamicro.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>
Cc: linux-riscv@lists.infradead.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>
Cc: Paul Walmsley <pjw@kernel.org>
Cc: Rahul Pathak <rahul@summations.net>

 drivers/mailbox/riscv-sbi-mpxy-mbox.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/mailbox/riscv-sbi-mpxy-mbox.c b/drivers/mailbox/riscv-sbi-mpxy-mbox.c
index 90b1972a42ea..8f0af2e3eb94 100644
--- a/drivers/mailbox/riscv-sbi-mpxy-mbox.c
+++ b/drivers/mailbox/riscv-sbi-mpxy-mbox.c
@@ -249,7 +249,7 @@ static int mpxy_send_message_with_resp(u32 channel_id, u32 msg_id,
 	unsigned long rx_bytes;
 	struct sbiret sret;
 
-	if (!tx && tx_len)
+	if ((!tx && tx_len) || tx_len > mpxy_shmem_size)
 		return -EINVAL;
 
 	guard(irqsave)();
@@ -265,6 +265,9 @@ static int mpxy_send_message_with_resp(u32 channel_id, u32 msg_id,
 	sret = sbi_ecall(SBI_EXT_MPXY, SBI_EXT_MPXY_SEND_MSG_WITH_RESP,
 			 channel_id, msg_id, tx_len, 0, 0, 0);
 	if (rx && !sret.error) {
+		if (sret.value < 0 || (unsigned long)sret.value > mpxy_shmem_size)
+			return -EOVERFLOW;
+
 		rx_bytes = sret.value;
 		if (rx_bytes > max_rx_len)
 			return -ENOSPC;
@@ -283,7 +286,7 @@ static int mpxy_send_message_without_resp(u32 channel_id, u32 msg_id,
 	struct mpxy_local *mpxy;
 	struct sbiret sret;
 
-	if (!tx && tx_len)
+	if ((!tx && tx_len) || tx_len > mpxy_shmem_size)
 		return -EINVAL;
 
 	guard(irqsave)();
-- 
2.56.1.911.g883d8bcb20-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
