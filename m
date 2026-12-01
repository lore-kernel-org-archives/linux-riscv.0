Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E057606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 08:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GibzL1ON;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nG+iZAZr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FDcH8bBGncoB86j0Nz1It0aA6xJnqIeJbCZdk028LBI=; b=GibzL1ON+/MxC2N0jMmDFph+iD
	a0lSx4AcbIFZzVuFYZlIdtX31FRY613IvDWmIQMgPsx9/3uMv287F11xFUwv+ti8EMvTXXj7gTVS4
	5xFEMFRP1WeST/SiL/RzxaQcjULySiGaamNkwMQqyKiKzr6uefg2nTjUktwQrQ3b68HVyurrEri7+
	kpx7qviMgVfUbg8RNlGn0NxvMRK/f4/47AxJ0h7s/tWJTY6tesVjiOALe9cEXCdurce2+G4EJ0zI2
	RSAukEuB/RCBVacksH7EhzAjna4261wXAtt0pglODzKyVm6SLvEw2LAH/IgaSjtPKSkIAC1lpak7U
	dxg6zTbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7w-00000006zEc-174J;
	Tue, 01 Dec 2026 08:22:16 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7u-00000006zCJ-2mW6
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 08:22:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1D7A0622A1;
	Tue,  1 Dec 2026 08:22:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F8381F00923;
	Tue,  1 Dec 2026 08:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113333;
	bh=dVSUHXJ72uNbhq/hTUULBmezkqjH+VWMpUHzh+BtPLU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nG+iZAZrX+kmf7sWgi/UxcNLUUBBNEBJd0+8K5ON6R5ZIHP4Scws1TJRh9exWvrXR
	 z1+/HivMg0HWLnCysmqwa7gyXP1sPRRsEem8tpvlIIOXUsgOlGJvYRzntyKZvHwP5M
	 wi4/6w8RPyRypUjNDo/2ydfJ4xzPY63OJsV+mRWoksBLlDpqXajOLPZl7OYe3wCxUM
	 zPRBLytv0oNeI5GQVp8qirSh2vhR0tpyGwkV3tZBkV4URgqpDD0OjHS/IBoWh5Zofv
	 xfQR4bEh6OlVoZUIF8MPb8kXKas/sq9h/+gqK4/CqwR1u9qOxZCW1dY787gXNjdbeP
	 429QEKeYS1qJA==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 08:20:59 +0000
Subject: [PATCH v2 7/8] mmc: sdhci-of-k1: Improve RX tuning window
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-07-k3-sdhci-fix-v2-7-539d59063418@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1387; i=dlan@kernel.org;
 h=from:subject:message-id; bh=3QDqBh/UTQLA7j0zY2v3QCF51icbzwngmT4rDj3CkjM=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDoOIpp9HTncDGRwhu96RqEqbd9l33nSxZ1743
 3pcUrG9YcmJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6DiBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+0C6xAAkVoY6BrWi0uZZBkz7FijsbTVLESOsTZkXecod9VGw94C+5mI43/IK
 1vfX0qYttIqbBOX+2jrK/QufiVypEJM1wwESdMmo0ISKy7EMm8E/CRBgj+nepdk0RwKiuR0AkgL
 0ke2jFKuwxw7VOzCJE3rp4xuyKzzpw/J2vXXy8WskG7KodT6u/NraIoj/+2Z9MF551GJECcVQgu
 WnYmMurIIDgMHuZioN68WNWAZFdRkDZz+egblSR2M0/kCPkbNzjjUfK+2V+Ysynu9w66qh18JXm
 NF58J76daCA+DvoGDy7fN4/gFt72oaUTuE9acI8RQtX62TVaiHr0IVMAU6FWwXVvzTk7C6xJEyF
 1pDK4VOUKuO8Hg+mKITaqxn3HeXwm8EA1sDYNg1qXU78+ZFFrbuSZYvwvsmsZUp/TG8exkWy8GS
 /5u5gSByAl5cKU8QxJ1eqyxjs8/Niw2TwzNpgY74nnfGbLUpaZ7caFDNAAZxt9LlwesRl9eNP/W
 cYPbMcaP9D4nF3oHxqzWkAoXo3SYp6/ThcMqsJakAQmdlsO+sDV0Tj7uLMF9K03bL0ms4o2mSSa
 iGbc4PmpgvJWOVHuhAfQ4rIPct80CB2kk+7PYp+4UC9AaqY+LmAnQ7g3Z15jzF8mDa7CFUEFlAu
 xFmhaQD+ENmh4FZ/blkuc1Y3uEB1hg=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Trevor Gamblin <tgamblin@baylibre.com>, Hung-Chun Tseng <alan.tseng.cs@gmail.com>, linux-mmc@vger.kernel.org, Adrian Hunter <adrian.hunter@intel.com>, linux-kernel@vger.kernel.org, Vincent Legoll <legoll@online.fr>, Long Wan <long.wan@linux.spacemit.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, Yixun Lan <dlan@kernel.org>, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, Iker Pedrosa <ikerpedrosam@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Long Wan <long.wan@linux.spacemit.com>

Raise the minimum delay codes of RX tuning window from 3 to 50, to more
accurately retrieve a valid configuration.

A window of 3 codes wide leaves no sampling margin, which will result
tuning tests reporting success on a configuration that drifts out of the
window under thermal or power variation.

Fixes: e9cb83c10071 ("mmc: sdhci-of-k1: add comprehensive SDR tuning support")
Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/host/sdhci-of-k1.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
index 3e62c6e708ca..e573d739f350 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -87,6 +87,7 @@
 #define SPACEMIT_RX_DLINE_REG		0
 #define SPACEMIT_RX_TUNE_DELAY_MIN	0x0
 #define SPACEMIT_RX_TUNE_DELAY_MAX	0xFF
+#define SPACEMIT_RX_TUNE_WINDOW_LIMIT	50
 
 #define SPACEMIT_TX_TUNING_DLINE_REG	0x00
 #define SPACEMIT_TX_TUNING_DELAYCODE	127
@@ -320,7 +321,7 @@ static int spacemit_sdhci_execute_tuning(struct sdhci_host *host, u32 opcode)
 		max_pass_start = current_start;
 	}
 
-	if (max_pass_len < 3) {
+	if (max_pass_len < SPACEMIT_RX_TUNE_WINDOW_LIMIT) {
 		dev_err(mmc_dev(host->mmc), "Tuning failed: no stable window found\n");
 		return -EIO;
 	}

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
