Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C388C606A335
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 08:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QD+KPIHC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOzcEk5W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=At12/OygFsnrnAF522KuCp39/rRdW/hVNMCFeH65GEU=; b=QD+KPIHC04KZCm2/tLG3UHs9q8
	3JbyH3a2sXWsBu+2tPDUN3E2Fr7RqvM76KaTdMmgcAXBUYpRzpbtAKVs6rqShEl1hlXpRdSrf3ODz
	nqaPi0KxSl15FDCNsDPzZskANMYXLSkfb3sDK3s/NUZJqMUoO5HJHb3ful3LL2GkgC85bdKrTScJY
	OXIE3uja6OFo6R6HgP6/rqOpw7lgSKoiplSxDCN68u6KTy1NsbmPHC3usL1HAJve0QBR9DRC/+fME
	mIuYlt/fr6upYiS4ZrhCEi6sNpIoES5TpwEowZDAWPJmfTSsPd+pxTaVQZhWbDVN9yL+fpb9qDAFd
	BGZlgSlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7m-00000006z4F-0F3q;
	Tue, 01 Dec 2026 08:22:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7l-00000006z3C-1Z1U
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 08:22:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C04C743D81;
	Tue,  1 Dec 2026 08:22:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 466641F00898;
	Tue,  1 Dec 2026 08:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113324;
	bh=8mNQk+QGecAj7BXdvihEyfXoFxmQzu+a29FVZ8oMDx0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gOzcEk5W3hGT5MQNpBw/BR2mKYKmAtAwwzeeA7laKAPjfBsEXKe3CM2dviDwxDc0U
	 8q/uG2o8kAkO4/D3bhGa7UCtGHtlBm2HEZPJjz9/GYTjBN3J968c0xvv4lUCt/yf1/
	 /Sr3WoX4rm27CBFAlFQSF9K+VID/B0MIVtsQgmg0BmrLXSeLMoPjEf+fYJo8gJQa1z
	 gnu3w8WT5p8MzJCGbAquQjNKS1HZBuG7V4mF493td8S4RNLezGPdLUjcEwYD2GOa7g
	 WTYteIsAbjn4PHbtubQjXTWRL4+ewmVEGU2fDbPkGuq6XUgVHcl/zakKyEWd0sPQdM
	 ShUIAGRALKzwA==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 08:20:57 +0000
Subject: [PATCH v2 5/8] mmc: sdhci-of-k1: Configure PHY mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-07-k3-sdhci-fix-v2-5-539d59063418@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2246; i=dlan@kernel.org;
 h=from:subject:message-id; bh=ZkYsQfWPOIImyDSKDMOSkBKvBT8nGeck/0pqcJ/ObpU=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDoOBzVNbGrEKvsNV26OV6wGw2LNGS3+7vU/gI
 ceIC1pKvRyJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6DgRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+0/bBAAh0kFPlSpMQMF2Xh+eLr4NBmJPwn8/1Pfs1x5CDrxfFgofaslRRZea
 2TWJfj8CLTJqKcLLTyPUQsBIjjrPTXVoo4eEQ6E1OCaQTJ3w+jOgrI4noiUU89uk64LDFQCOs5g
 14tose+WdZljY507BQ8jXSh2zVXNosQxSVFdipYvN+JWyJtsv21m5ytSMLI9mr+0oIQlig3JDg6
 b/a3AOtvtoEWM4rINtrbuPlxm6nKDbMLT58luhYE4SeXueyXlsO2v3yz9XV8iDNXXOZk+3CfB33
 g+8LJBpt8KfhiJbN/SK1hOxWJdqhIaXZGhEQmDS3Hv06sz9jVUqy1FOGwau11iQvti2hIPUw4Od
 g4y1Di1wpMsfae1nfbvL7vKSDWwBVYYV8cmDN+wCG3aU1YSczjN1mhyG78z5j/F5MuJcM04uySG
 KcE5O4CdvKhzKucN7dQTci2PIy1zYKgt337bT9KIsXlpceINlW3sPHJhlrkj2HKP91s+nPzSqjX
 YyErQkdjyM51b/BRIu/sNWcb/oiyltf4b2QZtNRf4NM+HGQ/7LconuimkyAuu4X06JQjc3FoKMv
 EccbJTNtGnRp0B707eKZ5zPZnBjEK4DJWZOM3WeOpBM2tvtmsymOI7z4txxBnkDhzIOej5XB31N
 RHCON5JRl2JYqKa/0OBbCIcv/f7zIY=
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
index ce0c58e0b3c2..6e8d7cc381e4 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -170,21 +170,25 @@ static void spacemit_sdhci_reset(struct sdhci_host *host, u8 mask)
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
