Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8AAB606A327
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 10:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wXdxN182;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jrPyBKI1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BwydJiPuxfQvGoeN5DedCEpgBenjmHUEVZPL9HVEm5s=; b=wXdxN182Rde395mxJQrmc0ouSa
	cqKZqvfDSh+BKI8YQJ2DG3cz2FDCTz/JOKCavcMza/4br9+lQDK1kPjL0a0zhUHnm6N3h4s/deSDV
	j5vNlOvThv4Lh92GJSVLu2I7QMxC6VJ/prVF1ej6gOSrDtArRaJNP0cUKqiIztb2mah5w8spbJ91A
	Ep8zocnaBMIrFtWK8RRUpq8nC65uOj4Ld9UnQB97u+E7a+GsfzATpUz2dtOj71mXdZw6mQEg84MiX
	7uxI8h3lEk9v4E8oqOF75pEGK3AD12SgFFXG/Bxrk6MiFBt4pJV06uaWrMRE/Qofq+NiqSIBwG/W4
	sYw8Rneg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLWH-00000007T1M-2Uue;
	Tue, 01 Dec 2026 10:55:33 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLWF-00000007T0v-3vd5
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 10:55:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9509F415D1;
	Tue,  1 Dec 2026 10:55:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5173A1F000C1;
	Tue,  1 Dec 2026 10:55:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122531;
	bh=ySJ2ZDNUlrm0bCES1ieeniilfk7hHgDijKO3VuFpxxY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jrPyBKI1epfYXa9pQyuJy4ehLanc0WK1m2EmIz9d3snEhQ13ccmKXsG2nlaDDS2ti
	 OzDj56UEfUV3AUqXUQXBeF6+t6F69oDDNUB5inJZWfH6Rs5CGEAKR0PhLcP6o/+zqs
	 YjmsyH74xfBMftaUT4RCZj+dG7k9ez32N+7nGWJsIUs/issKv3vkfeYSsPsjJGFmbF
	 WUlCzykpOg7jIFjZf/WHRhKmaF+mSLzgqy53d6u7AlYY8Zj1rIapw4o26c5eiZ/fk7
	 1oOh2ZtfmcuFYkd5SE1C3B5h49Gma/VQ06CMQoIPbj9iiGoq6tE5yO+rejwwPp7YxV
	 kRvE8CNBIesww==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 10:54:40 +0000
Subject: [PATCH RESEND v2 1/8] mmc: sdhci-of-k1: No pinctrl state switching
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-07-k3-sdhci-fix-v2-1-6645f4fe6eb1@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1064; i=dlan@kernel.org;
 h=from:subject:message-id; bh=8mXC4NMP+roK5u+bHb4MqPKuyHjzTykrkfNsZkr0hVU=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDqeAABD6cjkATHQvoc5Qkn9BMWLUrgyGMCo55
 5Uegyj48NiJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6ngBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+1aghAAnedsF7B305b+Lp1Cr5KNyyF4GvA8W/Hmw10LxJ4TguDp0ZEVK1iCI
 kHJ0+DiwRWKgPYSwQfOWimIIAqUctqmnikwHO3+O2Vku6eVzKiI/JOroGKxhXDfoIGqASab+Qsn
 +kyeW+Ev9HOrunuJolmXFVF7Zs5JJVWQrdJmoxnMb9Wpm0QuJnNg2m9lHkxMYWT+NXI4hEwTFEI
 IjVUTSNf12J08N3n/pBohwLvaITk3f8z4Ub/YMNSwk0AwgTeVTc0gQR9ejYS7DcmWE41ayfeGXf
 bKngoZAaE7M9/St5u8Tz2Bibly6BXbcUoFkiwQDgRlHycVgy9WUQnoFQZ9S2NWiNyJpOlUmzBLk
 UWJJB0TyvOdMgDfanJQkjeSBdn23f+mzQzzCjUYluE1y6OhwjqD25GE4XpBc69mmZ+F+an8kmKk
 q+UxurpVRbQ0nTN32FzQOtBGbhJ2eJnebeilSReSwVf+MNbQy9mZsv5VvAJ7eUnTG5n090n5tvt
 Rc1lgQ1oUuwOFTVA8E8lpSJcfaR+L8oM6aRLeI6tjjxncQb4SGE92GE5lehu0N16Q6LOSkyKOQ/
 GCY/xbKKulrFidu/5gBkHofbmuj8aX7TimQfDPvH2p6VhQzhIIDkN5EAT95Xhvs+xPkpRNit9jG
 qYzorKW8AVpC4fZklVYXQY5D+vymNA=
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
index 37b0911e7cf2..9596d79fa97f 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -407,8 +407,12 @@ static int spacemit_sdhci_start_signal_voltage_switch(struct mmc_host *mmc,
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
