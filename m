Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D076606A331
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 08:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aZxM81r3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNRVOFDa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q8kfsTee4dsGvShi+EnTonck0GI6ieZpAXrtBGuGRlA=; b=aZxM81r31ug4Yqj8q/X2BViJ17
	jCLHYJ+7eAxi4wYzewRMC5cKtLC6zP6P4c4r0MgRgY4UEf2B5K+MnH1+Pv8v6IwrCiuEef9MN0ANf
	Q2MuhB6HJNRt23BaQEMcWNNFFf4cDZg75gl9aPhzaBR2Sx63UnVX/FpMfh1bpiHnhGZi9DgZwgr6K
	6LxxATUAP17xZgChxEDEXc8+fJUpQ3uy5qID2o/1d2Ym8GXUkS2XCDYpJ6cCHzSsP7Vd4KaZUTmSP
	h8/npqSDtnsmLEulbouBbxLyea0tlZ4onvBiqbsQFdUntlzB3Q5bXtZUg2thfJ21uj/vHYJimObQU
	yClCXmcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7P-00000006yq4-3KmA;
	Tue, 01 Dec 2026 08:21:43 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7P-00000006ypx-1oP2
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 08:21:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D78E141912;
	Tue,  1 Dec 2026 08:21:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A5741F000C1;
	Tue,  1 Dec 2026 08:21:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113302;
	bh=PlPuKajU4MqPMf+Doj6U8MBtmLkp2vFSAuyFbqIH7zc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dNRVOFDaFB3aJcvYuPcBQNeHq7ZZFSbyvC1hRUnnxGp1YIKFvpWAKMh0v37iz/VWV
	 xxhV6ARdMYkZi7DUr4YN55WtnrWaDMXijyOI1Y4JC76VefcYH5jFLAxgwz1r5VT7Ei
	 /PGwfjarkeMD4WSuBOFiENzTs3sASx+rqg5vG1dkAIY0b1P05FC+lYIlKjA6On+XH1
	 QTJLazVbwMojWnhx+ZUYcdclDLCRJNM7i5+u8Xyc1l0NEDL50cFi8SuurVrOXdyIev
	 yKdHmKm8DwvphJ8dYl7NXSyqHO0eK/PwxzrKa6a1X4HXTRJu7Aisp6pOhlnKtaP/OX
	 gD4qrCGY5N11g==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 08:20:53 +0000
Subject: [PATCH v2 1/8] mmc: sdhci-of-k1: No pinctrl state switching
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-07-k3-sdhci-fix-v2-1-539d59063418@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1064; i=dlan@kernel.org;
 h=from:subject:message-id; bh=SfLdG1skhRrWqyk8k04A5ifjFocCEDYwdsPQX1IWgGU=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDoN0vTr80CCzla/qDRbgRTvESwyS0SKJKuwf1
 hS7Ij50uBKJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6DdBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+23Aw//ezrwS7sUX2osO5QNps8VcxHNf9RK+jHvNtJWg5ItiS6Qgx6R5+psx
 RULByM76hPU5NBKY8QWafMcPFil4YLfWk3CgBK8GfBrK2ZsgVvhhc90MZHZSze32PEYA3MBlW0w
 5I500Me2BqvbJO5QW4EJA1cGRc2Ry6OwASKvazuQQOZTOZUDxTktyj6y3v9WpEgoektYoSMiEFR
 IiG5DkFxIt0hoW0Oh6NTTQZPZt1qcg77BNuA/MjPy7VWGCwt4YMWRJEgN3lgcX5K+La906AnurP
 hM3SR8SBpJTC9bHOv9E+9ThSTcwcHrJhiyJffcZua9NWIeUzbAC8ad/G2AXzMGvJydOJCi2VJs2
 GG8z80aP5ibvcf+gCj3pAOaRnMzoVRxEK4yBmDqDJxp3g5U9MczZZoEs9u2icRo/F46DOtztZPT
 FjbEXDJquHhRC+k/Tb5ipf2k33PwvQAZN3YgzhIu6n1FiUPBLrli7T4UoMNjjnpt/qaxPIMSAR9
 7Wf845OBYk9B+5dCplh7umtRcjvv8bPIrh8T50dd8+cGglhRj9wVySihQsM8/8BfKWfBARpu9YN
 9qFOcWi1lDwCHpmELShlqNYxsBPtMsok0C6zknYlLGPGFbwmF5UVQ+gzoGBDw1t+/V4g7T6qcXT
 Janzmtrl4qKAD3+e+6LjtdMrCD/i6A=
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

No need to switch pinctrl state if the SDHCI controller only support 1.8v
IO voltage which DT will only provide a "default" pinctrl state, otherwise
function pinctrl_select_state() will trigger a NULL pointer error.

Fixes: 00a97fc57c09 ("mmc: sdhci-of-k1: add regulator and pinctrl voltage switching support")
Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/host/sdhci-of-k1.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
index ee613e1417fa..010a871c7f25 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -411,8 +411,12 @@ static int spacemit_sdhci_start_signal_voltage_switch(struct mmc_host *mmc,
 	if (ret)
 		return ret;
 
+	/* No pinctrl */
 	if (!sdhst->pinctrl)
 		return 0;
+	/* No "uhs" state */
+	if (!sdhst->pinctrl_uhs)
+		return 0;
 
 	/* Select appropriate pinctrl state based on signal voltage */
 	switch (ios->signal_voltage) {

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
