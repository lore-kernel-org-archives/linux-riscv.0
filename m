Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE60606A33A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 08:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kCJY85Ne;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgXyvq3V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bavRGZ7CcXzy7K3zVYzcvftfe3d5LFBArBPFU+pS5lc=; b=kCJY85NeN44HGX8zgvx4Nzmti7
	sZa8CHGh5NVvEabT1KftjeLEBpWZMGATkI6shlpoaAzo8dMNZegQ0ZSuIrXE/5gX2noiC6XC94Dtt
	Kk57Nl79noEBIr9euG4OoQP/AJm55HppQ36dA/LDCdHyMCQGNFd2dWWYfQEgtJPt4S9kCYOMg7cp9
	OVyT2AY5rzIdlhRipdjg7JgPyNEsbzd6nsMgikxM+DCfj+WWrKKncx4Z4eDSfLX0hhWKq2dy+D8ig
	aUh6hLB3Y4uSlJxV69eOkyYPD9A5sF/eg5XjbFOhDvXERpwoenrX1cQ2Rm3FQcatnjuUX4imE/Fud
	ahvwa3GQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7c-00000006yx8-3i3d;
	Tue, 01 Dec 2026 08:21:56 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7b-00000006yw5-2XKN
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 08:21:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 119106237D;
	Tue,  1 Dec 2026 08:21:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E91CC1F0089F;
	Tue,  1 Dec 2026 08:21:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113314;
	bh=N3na5IaHU3SNraH+zQ7iwvfm7aECZPpC2QY+huKfTDA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YgXyvq3VuhMDlKKBKNkEgKA6+wwS4JMymAReS4MgbLr4cAyfqAZD1dDvFvvqzCrXV
	 CDqriCFJJYsiaUTpDUhZJBxRl40xjCKMyUphhXXYdlzwexlR0gwdX2yoMfAluZ8lMz
	 dJMldaKHtnzgQ2kKl+UES7psKU/oQm8jl0hKVE/AgJoiudGLxt1Z6wlLOcog9f1b+q
	 msJRnBi3d5zjYaOfFkUlqMCxTK4uoSqV48crTj4OcGBcVszbP/JKVZu3dPDnfbne2y
	 eRgcUZPFz+Z2dAJ6phgCyx9bZeIT+uPBr8BMIhAeNJAwxvhxmnRGKCJiFV0kteWJ46
	 /5RwX9y4MIazg==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 08:20:55 +0000
Subject: [PATCH v2 3/8] mmc: sdhci-of-k1: Drop duplicated voltage settings
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-07-k3-sdhci-fix-v2-3-539d59063418@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=984; i=dlan@kernel.org;
 h=from:subject:message-id; bh=1Wg+0hs/zxkuZlw4P17ZQtbWt1WjK3u/ZutyD0I8jE0=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDoN783yF5YLapne1mSi6d7f3bj7eDy7WEl7VD
 8MC4j+aQB2JAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6DexsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+2FaA//byfzMYnmIby+/YJsY1TKLkBwMdKGgK3HEZ/vX85sbww438a0zCR7N
 8b7Z/CX+acl1aT5+03t/xZk4X6UI15J/8z+2v6KOdyIimfhX5UbsusRK+FKBrSUOYc9qPrjG33C
 mhO1xkQ3vPEXEhxROGtkLuO9MJA1w4pCGS5FOJPmq8jHHTN161tRnm984dicYISf5VoWIrRBBIN
 +ZqNjPcTjZu/LAemC1B7820bweWJkQ22h3IX4eUnlseiMeNhxDzS4mBVmkmj3veA2bKXGt3kl+H
 ApawoXWMOCHOjDoYiDIBTffl1qft2mqh2Wavb1M3e4n+YmtKG4cIP2xWG3hpdq8Zgb/aCtUl4KE
 m+OirQYEuIPOZuYkuDdPgIvkZ0SaAGFtcU6sA45GUkRDD/MSyMw3hzas9dRFIyMKDjBHQJ9R8eg
 JNseMVOxzbZvQMtAIn1v4aLAQU4+maN3oK9I0m+/3qayr+XQClZNw/uR4i6C1ZwVhdCtff1TJO7
 KgtVlc2gpAJUG3NLgvsrSJzwYFoVrv2NhQ0S/KtLz65DBK/dgpbMUOEsjmPGrmH7GHDfO3Ur0PZ
 53OZD4PBh2qe4iw2UyABS8bWwewt6AbPcmCniRIHr61szbQ0TVEJxhYUluWAj5X3uvpYHzRtk3H
 GRCJn4nS7spaPwpWiIvm4ODQuRoINU=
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
index 3169f360399e..9baa82ced321 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -196,9 +196,6 @@ static void spacemit_sdhci_set_uhs_signaling(struct sdhci_host *host, unsigned i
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
