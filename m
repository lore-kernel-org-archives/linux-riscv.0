Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006B9606A325
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 10:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ADC5Ym5+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNDOP9n8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jadhOn5yj4gwXtSXajGUV9fyRK4OxA4DhJffZfpPQGo=; b=ADC5Ym5+V0lKpIrX8nP5dtk6Nm
	cDhmjUJT0LiDwgPSlm6isy8ipmRNRMLs1Oud9qQUfIPm1a0w6nETQp9pDwgaZ2URTqrric3HPJj7T
	pdVWyEF1UHs0+r8THjzfQbz286kgrEKzkbpZdDlnreKwUN9bwAiRzNFbNF5rqCbVfbZ1as2NEZl2n
	CJ1Wn6HFVFjtr05iz5o/X6/S6gjwOF9BVv4GS7oL9ibqUGJb+NiILeoqkqWrQiOvVldXhraWMdZU5
	WI6Xw7x2F0Zk32Y5ba3I26hHlRspKseSKC2TtrpP/tZd5ISUN2lKwvUs1Cc/EEN79sxKMx6NiKD3I
	065jsAkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLWO-00000007T4l-3cfZ;
	Tue, 01 Dec 2026 10:55:40 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLWN-00000007T4A-2wo3
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 10:55:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0A72C60DD3;
	Tue,  1 Dec 2026 10:55:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 612831F00893;
	Tue,  1 Dec 2026 10:55:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122538;
	bh=FmDsnmbnFrIC7notCCQoZIgdYIOQ6VlXib7+K9zMaDM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JNDOP9n8DXQc9NSilsC5589521Cpr2dPVYnVrYBup+okTZq+/Cx8B8JBI6mly1YFf
	 2gq0diXsnVxBZtHeYRC82u/FXuY4ZnQmCINIEK+/unJdl2mFp7GIXmKy08jO6ER0tU
	 +Z/mUnM54wvMlbvyF/KGzZnoR/qNjHXEnDfZWbgcs74lzP06GGWzIPPLyiwt935VWL
	 PuplElhkXLN9KNrI0m5HRc5nmjDnGEsvyIoHYOiZw47/3SojKqaWJB9a23XGDJHeN/
	 KbJUq900N737cedQXzY47SZnXQ/PMMFMr2IY50Nh9k7XC4dDYeDfd210ezy+MqQXj6
	 +ZkdnSiFI5dRA==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 10:54:42 +0000
Subject: [PATCH RESEND v2 3/8] mmc: sdhci-of-k1: Drop duplicated voltage
 settings
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-07-k3-sdhci-fix-v2-3-6645f4fe6eb1@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=984; i=dlan@kernel.org;
 h=from:subject:message-id; bh=3puq5OFtO5HI5QZQ4nL+3Hx/CZvdFgwkQP7kD6RHS3E=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDqeHTUqbGWU7+NW6qP7ngFvJIe5wM5FazgOO4
 QI3kZdLpmuJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6nhxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+3+NQ//YZeBlEQlOe+yQp5Ue03nche4JC8iDLMQXCdJnTYsHLq3YUVBHZDXR
 xOJrzeMJxjMcqXqRKDe9g5oEWr0VsC2KL4418kiI8BRLBq4HMOcrHcAzdB328lk7VEc+/lxSxVF
 ygt2p3zZvisS8H0kKAd/OV4Rg1iEZyUx0swp7nD4flBobd+sSq4yrhfoWHoiDQ5fHZKWg/1NWsq
 kCd845Jk+pT9QDzOlWQ99+0OWfFxFOSNtvxs2yhhEjUayd4K8nQ7Or89ZCNJtW9QJIJOhEVA3Kt
 usxddmXvoBOggioJuDRciFGXDaRnwQgFTdnEmzpEYCCPbooNgx/GaX4oIiJVLdt/kYyng5zYaC/
 soVSQpxg7Hw1E+CW3lWJe8IMJRJyNKZR8lwqTnXb/G73KEI64iNN5PRPe0fLZ+mx7jRIs2f/omx
 wA0NwHeHMk/+16FCWVnjKzHkMyFuzJPZdbNELx4wKlHjOT/pEo+IZ2Fcao5TW3V2wPST9XJefYB
 EGR6XVG9biF1NhFGBpL/FV7mEILa06Lgp75G13MN97zmtj9QExTHgDcokMJ1LI+UOmB58i23iRa
 Xw33yf4hrT0k2eiAizR77pD6h2t+pVmb/i5L15et/X2LlcLwwf+X12KDySG7GPa+epnfWMYeaXY
 56rSDiXuXHb3wmDniCgJLJN6UVGY4Y=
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

No need to set 1.8V Signal for non-SDIO hosts, it will duplicate
what sdhci_start_signal_voltage_switch() already handled there.

Fixes: e5502d15b0f3 ("mmc: sdhci-of-k1: add support for SpacemiT K1 SoC")
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/host/sdhci-of-k1.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
index 68b9958f8683..f86f3636f5a9 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -195,9 +195,6 @@ static void spacemit_sdhci_set_uhs_signaling(struct sdhci_host *host, unsigned i
 		spacemit_sdhci_setbits(host, SDHC_MMC_HS400, SPACEMIT_SDHC_MMC_CTRL_REG);
 
 	sdhci_set_uhs_signaling(host, timing);
-
-	if (!(host->mmc->caps2 & MMC_CAP2_NO_SDIO))
-		spacemit_sdhci_setbits(host, SDHCI_CTRL_VDD_180, SDHCI_HOST_CONTROL2);
 }
 
 static void spacemit_sdhci_set_clock(struct sdhci_host *host, unsigned int clock)

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
