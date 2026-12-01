Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D84A1606A325
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 10:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MDj3bA+j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sj1y1KmE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kc+TKEBR91ZujU2VeYm5RLAYrHaRKfqWWFNKLfm4J5U=; b=MDj3bA+j918yBVK6b3wRoP4vVI
	FYoByJ93unZQoGXqgF5b+7va/Lw9RZ4IJZnOf0Z5il0wKQ6gHnN34xAJQp7jdspo1pftfuLOoOzKP
	RZppeml667d9gJi/jTS6dKS6dsnIwAoMsW2CRZnhhzmfc9TSWGCu/svFMkpCxxcZufLWK4Dye6mFa
	sfJsjyzPhBqYR1gReh2/YviqjIrhotBqXho3/vN80z/wn2ubwbjU1bdddZDcy/CYlONLFItXp1Zp3
	S3GXqe038uWwhiPXSxzo2+9eA0VxW4T2S8slWWTtfqg7ymnuTq/l5jS81rCMTOULrD4/PH0bfzR3n
	+sfsSJiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLWf-00000007TK3-40Pl;
	Tue, 01 Dec 2026 10:55:57 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLWe-00000007THt-2FSz
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 10:55:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 016496244F;
	Tue,  1 Dec 2026 10:55:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 570E21F00897;
	Tue,  1 Dec 2026 10:55:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122555;
	bh=Hax2UOWX0fxqTw1Wli+fFkjRLSvbtnLh2wHfzVxficE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Sj1y1KmEtWULefgjZa/QjTplxTVSsNxZRIR17k6owk4/CN3oMv6eiU1MyMbp9EHKB
	 PqEMDSeZ8VJiSgCzEs03NR6qh5ba66XljRcGRSPzkCLdpu01ICxJ0Vqu/TYhKMQ2vp
	 UhEfa17WjVg0YiidcYQpZzC8IIbkurY89QvCN0rjlu2YGJ8W5aD1xSYdnFkwIsANP9
	 52KPgDfzF/v2sa+b36OC/95cf6JgmLtiqCXHVA9A7U8eS2g1SDfPnyEj1ICLAdIxjb
	 Z76LxhrnxcE8HGMp2mYGJ0DCRgkEcnDbdNkwUnGPgqFrcuPhCsClv1RTtWD45m8Veg
	 ut1eb1XyN1OFw==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 10:54:46 +0000
Subject: [PATCH RESEND v2 7/8] mmc: sdhci-of-k1: Improve RX tuning window
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-07-k3-sdhci-fix-v2-7-6645f4fe6eb1@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1387; i=dlan@kernel.org;
 h=from:subject:message-id; bh=pzjxa++K2gkQ2A4FB2T4fVi8GEyhZ0C/9iQBlkfkHVk=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDqeTzghGXcxXBO0JTJz0V2C8xLY6UrwO8Cr1u
 hRWIisNsXyJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6nkxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+2Z0RAAhAueEX3bk39PKaK6pKBMGPqdkuZDCz+9J49qE99llco72ooe81wbY
 +tRcyc4XuOP28PKJ7sLydZKeX3Fjkq1WtAB+Py2YpQOISQueH1XN8Br0KjwbO1MFeFizI8J7Hia
 dU4YZmakowoVZIkE8nqhNJ9Y4mXTqsiXnmUTOPZGN5KpFE08Q4gxs7UL2zimUGC3KkvzmOOird4
 9LymhtWHCx1S9UU0Zjs/qJt26fsgfGSZBy+4obvoqp4GzgC7CX0tpZ3QXUu2ns269CiUgHzWyiH
 HiEHT9WuM+ZgnAhmxspymZ71xRjCCX3NYiaFRc7m0KEKg0cGSaONn1wiRInCvu3mOrZzr8Xea/V
 tF3UUhvplqM7NpN69gEmpmCgufwdJXf5G1LXVOyJkF5l5P9eBtSr5oA9slpFVzzwO1gI6AiFqRf
 TIUiTPt5k3KMZMJiKno5+omWhxp9fxP3wyqhXawNmhjF5OVDbMgaWVKBQhb4/J0Sym5USAOOTlC
 qppe2ZP4FA5j01xrQoOlksneW5+YqC3VxRMkj4UjsoLnm6JGXnIPoi9ke5AGNVD53KJ/xaWb+Ho
 1Pq0VJQntx3cLTZiGE59MaV2cjwuJDkUW4B9yHm38hgXgB/WNqjmQjpl5RTspUOUMIjAGo5ZjVW
 OySkLcWgGBJKFmHfgvR56NYbE1covA=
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
index ba01434284eb..9f15cc6a4a8c 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -87,6 +87,7 @@
 #define SPACEMIT_RX_DLINE_REG		0
 #define SPACEMIT_RX_TUNE_DELAY_MIN	0x0
 #define SPACEMIT_RX_TUNE_DELAY_MAX	0xFF
+#define SPACEMIT_RX_TUNE_WINDOW_LIMIT	50
 
 #define SPACEMIT_TX_TUNING_DLINE_REG	0x00
 #define SPACEMIT_TX_TUNING_DELAYCODE	127
@@ -316,7 +317,7 @@ static int spacemit_sdhci_execute_tuning(struct sdhci_host *host, u32 opcode)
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
