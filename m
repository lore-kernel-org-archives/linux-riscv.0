Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2970D606A33D
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 10:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iz8+jndh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODrB1yLq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QCQQhE6FSrr7WY+U9df/fl6bmHl+gY0x/zbC6peBjc8=; b=iz8+jndhuKBqTsTuKV5pLQl3jF
	+Ayx6DUQs7iSpx3OhTPdgUFG3w2woKxY/yny1MyLD2Th7thdf3PAVLH/jfFLqdw4AvkiZHZ3Pr1CN
	Tt8zlZcbn5odxMn+PZh+L5FafM5BAKlKzzUl+Yz5ufg5pywiDkfKfD8/Y8zB7t6fCXW1fOZgFhsL3
	0+N21X1MP/A6q67/ha5PybKwauz/wgoB5FrNOpd5KQe97vtgxvbwCA1ZS9o8fsXyl4ywiMmdrQEDF
	RaLNc21UIojt/o4dxdqLjBQ3rMBbnfTnW3fTf6hdaLJ3gmv8kJTgkeKY9uCwwp+NnERemRkyA3uJ7
	P+db46Lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLWV-00000007T9v-30aD;
	Tue, 01 Dec 2026 10:55:47 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLWU-00000007T8u-3o8h
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 10:55:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 871E044358;
	Tue,  1 Dec 2026 10:55:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 733291F00919;
	Tue,  1 Dec 2026 10:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122546;
	bh=RwhFYQSA/8ypKNIo/MzB78MmxdO/VX2J1qkaKKNjhC4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ODrB1yLqJ4ZLisNwUWyuyFan7FTtI6vlci7LkjKce1gPA56Jimw7UP0hlTK4IEQ3K
	 JVaskjuH34mg+dqJr2Jk12SpWdOnWa0vH3KaPBGabAWcW3nwQEPYYX/UiqOkKwJM9m
	 voeULbl08RhZ/v6DZc9cje24fwwft91yMlPGvdjhryAzrl7M4lZXq0nrDU1cm8wZJN
	 kotqoBHB9nFkPNiw7x5OXZEhIZJ2S3jH2+XEgPdwYy5SEklW4FvQc16tSgCrTJHQrg
	 RJG0AhE36cCWMekyWn+bsnMC4Ns6yU9QL0wc/mk4X4Nd6Sma2l6qfWGeHHlIkf/kRs
	 lDt1kEWDGixJA==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 10:54:44 +0000
Subject: [PATCH RESEND v2 5/8] mmc: sdhci-of-k1: Configure PHY mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-07-k3-sdhci-fix-v2-5-6645f4fe6eb1@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2246; i=dlan@kernel.org;
 h=from:subject:message-id; bh=YGxyXQVCihCbqPnJAo/N7J52g2gAjL3nk9PsjnTp6QY=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDqeN4ZPYil1Hn69eXWyvfSmg6I21M6YvrKk4p
 R2FiAdrM9KJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6njRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+06sg/+IQkLiotzpze1XekBdTZqL29ye1V/LL99jFbec7C4i+iu5KgiTO65h
 46s7UcYR4/0YRtISU86FQNDGYw5EeAQr8bdF1z6p6osJ6inaD304sIR2qvA0NyRyt8wQHajNoIj
 1BqYsrdijbpPFobWwVDmV+Tnmx5rkaNP3RWWapebb0nF6oIQ45/yeJiiZ6/LJG4ynpoXHzZLk89
 fSjMGsPamZlan8wInFGce/Fn739/zS2An5WxCXF0oNt9kHNio5YdKIH1gUJzmemaryVnE7bojgd
 vCOMX0ZaGzUdbOxmMBiLQgB66D/JY6ZR0IInvj5r8EstQjyzhJgFRZgNWL8FQMJ5Y5QRSeCd9UT
 irPz65iRx5shOPp8blVQF+7EKXkxnORYjBC+QB4ojYdCHGsyT9bri1BW1uZyJsee8KIvS9vsPJq
 10DAPHzhI5uOebSLnVRI16UxfqBBoFgtlohkk5NS0/JBa97MXdy9Jki8LVyyFhaFaKA2AJVAQ8i
 +mb7OE/GfnqQ1/aF+BMi6foZTb/ob2VmC0hChpm5+HaxQHrvRa6Nm9YDl9jpDfli5rEwWedMpUK
 GpT1aaVZwfFbcYcTIK7EEoPJOIJBdPhc4R0mpQ4uYMMdtYGPcMrRGc6sEU5BzqS1qbSxeeHCB9b
 +h9WeVhqJhoKV8MBh8yNGSV2xkWLbI=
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

Apply PHY configuration only for eMMC hosts which enable PHY function mode,
and configure drive strength and bias. While for SD/SDIO hosts mode, bypass
the PHY mode and select TX internal clock instead.

Fixes: f87b273e4b6d ("mmc: sdhci-of-k1: enable essential clock infrastructure for SD operation")
Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/host/sdhci-of-k1.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
index 5fb4692b58cd..01bc0f4bd6de 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -169,21 +169,25 @@ static void spacemit_sdhci_reset(struct sdhci_host *host, u8 mask)
 	if (mask != SDHCI_RESET_ALL)
 		return;
 
-	spacemit_sdhci_setbits(host, SDHC_PHY_FUNC_EN | SDHC_PHY_PLL_LOCK,
-			       SPACEMIT_SDHC_PHY_CTRL_REG);
+	if (host->mmc->caps2 & MMC_CAP2_NO_MMC) {
+		/* SD/SDIO: bypass PHY, use TX internal clock */
+		spacemit_sdhci_setbits(host, SDHC_TX_INT_CLK_SEL, SPACEMIT_SDHC_TX_CFG_REG);
+
+		spacemit_sdhci_setbits(host, SDHC_OVRRD_CLK_OEN | SDHC_FORCE_CLK_ON,
+				       SPACEMIT_SDHC_OP_EXT_REG);
+	} else {
+		/* eMMC: use PHY function mode */
+		spacemit_sdhci_setbits(host, SDHC_PHY_FUNC_EN | SDHC_PHY_PLL_LOCK,
+				       SPACEMIT_SDHC_PHY_CTRL_REG);
 
-	spacemit_sdhci_clrsetbits(host, SDHC_PHY_DRIVE_SEL,
-				  SDHC_RX_BIAS_CTRL | FIELD_PREP(SDHC_PHY_DRIVE_SEL, 4),
-				  SPACEMIT_SDHC_PHY_PADCFG_REG);
+		spacemit_sdhci_clrsetbits(host, SDHC_PHY_DRIVE_SEL,
+					  SDHC_RX_BIAS_CTRL | FIELD_PREP(SDHC_PHY_DRIVE_SEL, 4),
+					  SPACEMIT_SDHC_PHY_PADCFG_REG);
 
-	if (!(host->mmc->caps2 & MMC_CAP2_NO_MMC))
 		spacemit_sdhci_setbits(host, SDHC_MMC_CARD_MODE, SPACEMIT_SDHC_MMC_CTRL_REG);
+	}
 
 	spacemit_sdhci_setbits(host, SDHC_GEN_PAD_CLK_ON, SPACEMIT_SDHC_LEGACY_CTRL_REG);
-
-	if (host->mmc->caps2 & MMC_CAP2_NO_MMC)
-		spacemit_sdhci_setbits(host, SDHC_OVRRD_CLK_OEN | SDHC_FORCE_CLK_ON,
-				       SPACEMIT_SDHC_OP_EXT_REG);
 }
 
 static void spacemit_sdhci_set_uhs_signaling(struct sdhci_host *host, unsigned int timing)

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
