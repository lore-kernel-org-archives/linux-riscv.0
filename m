Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8564606A336
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 10:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TyYm4rlo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYr/7OxW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6GH4CMHxa8wqQ7foDfqjVNqI+YJLCI2tEthsMx3mSRo=; b=TyYm4rlo1EUN7anL/I8QQTplbL
	bzI/BLLSEKg5YLMrovWbsDQWPTJwdu9xfzU6nmMeViT8J1iFVyETQKyj+W/DKYLD1+HINgDhotDeH
	fUPN6wa1iotkusrZ5mjIFNlGulUvWHRq0zzDQXyMMurUKj2QhnV1KJCA2cz5+ZJ69OnZXteSzQOIr
	yp65o3HecdfKTHUepZBupE5ZQaQq33B5FA2yDbI3go3W44xXCEHFu0A6yk2NBWlEl/PWjAkqBU+r/
	deAHkjsh6tL5ERgK+wKBWBO/9TcZJ8ZslXMCdF9/ALpTxnZ6E6tyUTRE8dHBK5wDxnB3jtxbLuzhI
	Y1Y9YNSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLWM-00000007T3k-346m;
	Tue, 01 Dec 2026 10:55:38 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLWJ-00000007T2L-167W
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 10:55:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 098F3411B8;
	Tue,  1 Dec 2026 10:55:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1891F000C1;
	Tue,  1 Dec 2026 10:55:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122534;
	bh=endcR5H+rs3vlwpaZPB8084aORzUIZzHqcqHDQsy3d8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=OYr/7OxW3/RaS9T8828DmpCS5jc6PuyjZK+gnMnoDYtS1w4vsEUhKpbetDPhY1qCO
	 yTtZw3IzhcHuw+QcQcPtvKb7DcEuFuEXSZ9VliEsfzjtQk8+cRod6d5jMHY5YHFVpH
	 y/UgntireI639IJSyZazVATZrPunhZjzRZbexUnD4cfJ+xXNKN+eV2ecrwuqb4YG3X
	 20FHqPTYifJt07V8nrqN3lr0pWmXJ6iv4oy9ukLpo34UKHY/Miq36uuo5RBDupjtBc
	 WJ8o8T9wIqctFk20ANOVWvG3gCO07O5n5JfRNHTJq7rv1/7fQ5c51+lp+jYnde/651
	 2R+YSWkKf1oOw==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 10:54:41 +0000
Subject: [PATCH RESEND v2 2/8] mmc: sdhci-of-k1: Handle clock probe
 deferral
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-07-k3-sdhci-fix-v2-2-6645f4fe6eb1@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=964; i=dlan@kernel.org;
 h=from:subject:message-id; bh=zBaW7xqGAwC05N1GBJ/yDlDVd6hMVu4PAnZF0n0Oz/4=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDqeDYHT9S1BLEVSlrH/+0USE/CQnHEAZwklSV
 g1jFFvVesmJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6ngxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+2neA//c5AlO/WM8G/aOumRktqoeSnDnrKkoPw7rEuzBJ8FkCm4cG2GUAVLv
 iTjeuxV9yMJTf2drTCharlOBXVnvVYrxkFA9sYEtXaf/yqZJv6vp4FLyrBVJlISUjoWk6XIBF2U
 6om3a6uN4QZpQHYGYqAtcT4Edmj9kEiIjHp0hKXufII0tIHFDa/MG8RKg04/PvxllCVwPOlhJzv
 vIU+OznCGfHh0d9LGr+zMu41U0qut+i0sKNn/w4HLRF88vCmptwtoHWb82w1s/l7pjZNmQndATV
 +6Y46RlUb0dak4T4NaNQ0PZTkA3kyKhUho7sovrWMe4W/yfXzi00+VCiqeq8tgW0LJgTkMTNOfc
 7k4FFqb9o+i7UdM9T5aqCObzdbiDTgj9DZLlj4pVPfA+H0aGqeTlaV3o9W/5rP+fr1CHA83+MU2
 h3dhPpYymmylu5LfcqpeXti3ZRNosJRK+e7dLQ7QyUrx72n5pM5+w8pgQFRQjw43eRoTvs/BOYx
 1n61Xq49gSdQyZEwEQZ91wo1iXxMbG+RB3PU3T5XM/LO2pjYpBMLGG80uQ3q7Y2st3yEdkFqkIh
 hcoEDGRSvfOo/pELMGUOkPfA5QtejxZmCJawqyhbGLXzhUNwI9hsm3ind15MM4VtuXZfCrpC7Va
 0dDZCu1etRvn965+bIdhzh7aQ7gwe8=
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

Propagate the error code when clock subsystem isn't ready, so
it will fallback to proper probe deferral mechanism.

Fixes: e5502d15b0f3 ("mmc: sdhci-of-k1: add support for SpacemiT K1 SoC")
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/host/sdhci-of-k1.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
index 9596d79fa97f..68b9958f8683 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -445,11 +445,11 @@ static inline int spacemit_sdhci_get_clocks(struct device *dev,
 
 	sdhst->clk_core = devm_clk_get_enabled(dev, "core");
 	if (IS_ERR(sdhst->clk_core))
-		return -EINVAL;
+		return PTR_ERR(sdhst->clk_core);
 
 	sdhst->clk_io = devm_clk_get_enabled(dev, "io");
 	if (IS_ERR(sdhst->clk_io))
-		return -EINVAL;
+		return PTR_ERR(sdhst->clk_io);
 
 	pltfm_host->clk = sdhst->clk_io;
 

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
