Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF61606A325
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 08:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KxxL1qeM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDBAi5GO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LoH4ZgkPq7aAPDaSN6LdXEy0d+tC5qKmTbVO3PlVPHY=; b=KxxL1qeMyoLnTDhhIxQg8hJFI+
	jhcpLaCtU7T2CDNSoZAkSy+7TmXZ12zDAhrK8Etnwplrld9yH/PP7aRbfcda85Be9U7o4onc4fDRA
	pkOBUOjHUEIpWEnxJxjyPryWEX47U/hlvUWy5AuGPd01cin3m2KwV/I3SddVxWyJyugxUyy/f44QL
	Kpx+U93ugTDp6V7Oxjr3EsGd7k1gq07KsVIKSjwzpS3PNkhEelZSe2igVf+CcDOcrcnB3xabXk9KL
	QiameOGWSCWRRVLS3pGQnIrIk/uAXKYoOqFp94+e9IA7nOx23zr6IHFvn9GxUOMwhVDhKILza42sP
	wMDWTG5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ81-00000006zJW-1Tat;
	Tue, 01 Dec 2026 08:22:22 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7z-00000006zGN-1lV3
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 08:22:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 285FA44439;
	Tue,  1 Dec 2026 08:22:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CFC51F00899;
	Tue,  1 Dec 2026 08:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113338;
	bh=JbacQUldg6mx/22ppWGA1qq2FbdCqZL4/Oh5EWl+sZM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CDBAi5GO8GGgBNwwWtRQePfTC97bGXNbRdtso394hvYm9C4ovgivpHkUANdxx/mhr
	 RuHZCpirsjUzigs6OP5VitSPgwk6IGfTjYB/bpfDBpyHhJf5zg2XTUyLaW0ADMeHEo
	 uLkMIEouaZ1Z7kZtJWlB5W/dSZd+nJZ6nRMgds22vonQhqMIM5Q6LjvAyBESGSb4a6
	 fSg7+seQ7NLTXx0HhtEbepTmiQzW5DQpGu9ARCbu0Ri262veqq19ETGiWqDJBwTYLS
	 5s744BkJHnM0G9rY8L7PCRmYa3Bt9//sBQGTcM1uUlCipqrne8FL/fBU6BkR8GWVuP
	 wQoB8al3RJn7w==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 08:21:00 +0000
Subject: [PATCH v2 8/8] mmc: sdhci-of-k1: Implement SD clock gating for
 voltage switch
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-07-k3-sdhci-fix-v2-8-539d59063418@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4596; i=dlan@kernel.org;
 h=from:subject:message-id; bh=p9WY+HNE2GNDRKJY0hUxBkG1PR2fRK6ghVSYs7Ets54=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDoOLOpKAuGYV421l7Q2ePnPhqocaQsf/aag0N
 FR5ctTGZ2aJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6DixsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+0eSg/9Gs/cYrYlwO2q0WWm/1YKWlyV0Kw/rmebklOdRynzg8/B3t8NqvLK6
 MQacTWLwsT/n0brix5SpKQTq3x5yS9047Y0bvOQhpGJsLq0PUwPTa8arYq42GC9YueGs0djLEwe
 qGS+8+qJuKaoGOlz5zVwlAd3HnBMM7IPiy+eE4sCeZuFgaoaud1yGFJ6Bxb1zuCdG52fyRPwobY
 1AxChM5yTXT84WoXaSwzYS5edY4xkbVG6b/8K53LsfHlFz8Xgaj+Vr2dSTAjEgphrj9l/eFd9xA
 w3tRinIwDhSx8Gqj1OF7SNbErVDpfQHiUirS3DvrIXim0ccj/ytgsseB7FIsYAtK9n8FB4bF5zK
 GqsAaImYXLqYU3AASwzfD3zJuav0Exd8qKZNEBtyYwrRnfse9Am+Ub7lAKyAzKmbxPTD5E7+qSO
 hjBU6qyjZjFVhEJrdsvvuh5KJgs9zQy6Cuwugn8W/ocbG7D1+cCiXRQmYFunL0soNiXegGelLB+
 BFZR7OuOUCWufzqSNa8Pt2UGgAcKAQG0KgTy9SE3efR4gzYAXPabHB/+/hqHiNQhJd8eGEiSPmn
 pvrCxTpcFu4HZ48hQg+yKnUJ1hzmead41Ox1aHP7WktNd4pr9Vbrm/nBu1ds+3oYz2imsxbbOqk
 KlnwUfZJYznwGXTdNbS7yoHaw6llRE=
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

reset() permanently set OVRRD_CLK_OEN and FORCE_CLK_ON for SD/SDIO hosts
and never cleared them, so the SD clock was forced on for the lifetime of
the controller and hardware auto gating never took effect.

These bits are only needed during the CMD11 1.8V voltage switch, where
the clock has to keep running so DAT[3:0] can be sampled after the
switch. Add a set_clk_gate() helper, force the clock on from set_clock()
when CMD11 is in flight, and restore auto gating from card_busy() once
the switch completes.

card_busy() is registered for all card types since the CMD11 sequence is
an SD/SDIO path and the DAT[0] level check is generic.

Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/host/sdhci-of-k1.c | 49 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 45 insertions(+), 4 deletions(-)

diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
index e573d739f350..d8d70a0d4857 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -12,6 +12,7 @@
 #include <linux/mmc/card.h>
 #include <linux/mmc/host.h>
 #include <linux/mmc/mmc.h>
+#include <linux/mmc/sd.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/of_device.h>
@@ -164,6 +165,16 @@ static void spacemit_sdhci_prepare_tuning(struct sdhci_host *host)
 		spacemit_sdhci_setbits(host, SDHC_HS200_USE_RFIFO, SPACEMIT_SDHC_PHY_FUNC_REG);
 }
 
+static void spacemit_sdhci_set_clk_gate(struct sdhci_host *host, unsigned int auto_gate)
+{
+	if (auto_gate)
+		spacemit_sdhci_clrbits(host, SDHC_OVRRD_CLK_OEN | SDHC_FORCE_CLK_ON,
+				       SPACEMIT_SDHC_OP_EXT_REG);
+	else
+		spacemit_sdhci_setbits(host, SDHC_OVRRD_CLK_OEN | SDHC_FORCE_CLK_ON,
+				       SPACEMIT_SDHC_OP_EXT_REG);
+}
+
 static void spacemit_sdhci_reset(struct sdhci_host *host, u8 mask)
 {
 	sdhci_reset(host, mask);
@@ -174,9 +185,6 @@ static void spacemit_sdhci_reset(struct sdhci_host *host, u8 mask)
 	if (host->mmc->caps2 & MMC_CAP2_NO_MMC) {
 		/* SD/SDIO: bypass PHY, use TX internal clock */
 		spacemit_sdhci_setbits(host, SDHC_TX_INT_CLK_SEL, SPACEMIT_SDHC_TX_CFG_REG);
-
-		spacemit_sdhci_setbits(host, SDHC_OVRRD_CLK_OEN | SDHC_FORCE_CLK_ON,
-				       SPACEMIT_SDHC_OP_EXT_REG);
 	} else {
 		/* eMMC: use PHY function mode */
 		spacemit_sdhci_setbits(host, SDHC_PHY_FUNC_EN | SDHC_PHY_PLL_LOCK,
@@ -213,6 +221,20 @@ static void spacemit_sdhci_set_clock(struct sdhci_host *host, unsigned int clock
 		spacemit_sdhci_clrbits(host, SDHC_TX_INT_CLK_SEL, SPACEMIT_SDHC_TX_CFG_REG);
 
 	sdhci_set_clock(host, clock);
+
+	if (host->mmc->caps2 & MMC_CAP2_NO_MMC) {
+		/*
+		 * During CMD11 voltage switch to 1.8V, temporarily force the
+		 * clock on to ensure DAT[3:0] can be sampled correctly after
+		 * the switch. Auto gating is restored in card_busy() once the
+		 * switch completes.
+		 */
+		if ((SDHCI_GET_CMD(sdhci_readw(host, SDHCI_COMMAND)) == SD_SWITCH_VOLTAGE) &&
+		    host->mmc->ios.signal_voltage == MMC_SIGNAL_VOLTAGE_180) {
+			if (clock)
+				spacemit_sdhci_set_clk_gate(host, 0);
+		}
+	}
 };
 
 static void spacemit_sdhci_phy_dll_init(struct sdhci_host *host)
@@ -512,6 +534,23 @@ static void spacemit_sdhci_get_tuning_params(struct device *dev,
 	device_property_read_u8(dev, "spacemit,tx-delay", &sdhst->tx_delaycode);
 }
 
+static int spacemit_sdhci_card_busy(struct mmc_host *mmc)
+{
+	struct sdhci_host *host = mmc_priv(mmc);
+	u32 present_state;
+
+	present_state = sdhci_readl(host, SDHCI_PRESENT_STATE);
+
+	if (host->mmc->caps2 & MMC_CAP2_NO_MMC) {
+		if ((SDHCI_GET_CMD(sdhci_readw(host, SDHCI_COMMAND)) == SD_SWITCH_VOLTAGE) &&
+		    host->mmc->ios.signal_voltage == MMC_SIGNAL_VOLTAGE_180)
+			/* Recover auto clock after voltage switch */
+			spacemit_sdhci_set_clk_gate(host, 1);
+	}
+
+	return !(present_state & SDHCI_DATA_0_LVL_MASK);
+}
+
 static const struct sdhci_ops spacemit_sdhci_ops = {
 	.get_max_clock		= spacemit_sdhci_clk_get_max_clock,
 	.reset			= spacemit_sdhci_reset,
@@ -576,8 +615,10 @@ static int spacemit_sdhci_probe(struct platform_device *pdev)
 
 	sdhci_get_of_property(pdev);
 
+	mops = &host->mmc_host_ops;
+	mops->card_busy = spacemit_sdhci_card_busy;
+
 	if (!(host->mmc->caps2 & MMC_CAP2_NO_MMC)) {
-		mops = &host->mmc_host_ops;
 		mops->hs400_prepare_ddr	= spacemit_sdhci_pre_select_hs400;
 		mops->hs400_complete	= spacemit_sdhci_post_select_hs400;
 		mops->hs400_downgrade	= spacemit_sdhci_pre_hs400_to_hs200;

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
