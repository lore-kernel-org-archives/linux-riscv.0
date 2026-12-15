Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD361606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 12:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BtKKegvr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ZIs+61dW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KI1LYVlSVQqhmZec5pMr8L6NVwC+Y53I9MALVQu0/cY=; b=BtKKegvrawB1M5m+fko3IVKVmz
	1UzE7w/9fkTdYs9ylt+3RO5TcAlSihBEyqp21aJ8l2/75GeiJzTGuB7+9hYqMNPRbrhUOG1jgj+9i
	2DRXtTXdB2nZjb8ItgNSBIGgQkTXQ/9Fc+4C/wPOWLuRhUKtG8cKnuFOY+7viNlelukr7qYZXO4Sh
	2DIqkaeVyDl8R6lmWXmulryY2vGRA39vf2IGqEveK6gSHGceJh2lCeSzfOlRfSYdKkQmUEOTcLNdC
	gVIqfBOIhcaZNwBq2Qd1TFmFnvqgQVZbTsTaNErYBdKoEJ/Hj7wweEKzdzLwu+x/o2U47gyHTalbM
	9ShjwnLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRaJ-0000000ATJ4-292W;
	Tue, 15 Dec 2026 12:24:47 +0000
Received: from mout-p-101.mailbox.org ([2001:67c:2050:0:465::101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRaF-0000000ATFq-0HCJ
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 12:24:44 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jpbpG5GWJz8vl9;
	Tue, 15 Dec 2026 13:24:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797337479;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sEecyGqbiondsNgcnsxWS4eMdi/qH9wNH2XQ3IfhJ8Q=;
	b=ZIs+61dWiIFU/2XfqnzS0iF/pe4oLudHDfmOUns6PdISvmh09BTuEzdziZckktp/ojyreK
	nOjWp5L9VqLsu/+9g3qHK6/ARa3oLJybU1ieMND228g1zwNckABXDrHJis2VIPoLmLxuK3
	sAR6XOScLuibBJy5UmvXNftljpHPXocRsI3Ui9W6ioG+y9kWiMrn1C0UNVWu2PnlQ+XojV
	2utK9jAMCIWRDTO6klo/gxy3bLtW4bjFam52zjPFEpKn+BUz05hoNqaOOxuewuuHWKDc0E
	4dtlb7FeGe9ceQ4JtkzYZAlbXZaRnpI6ZlyMdV7UENdrLurh9Ir/aQa+2O8HEw==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Date: Tue, 15 Dec 2026 20:24:01 +0800
Subject: [PATCH 3/3] cpufreq: dt-platdev: Sync initial OPPs on SpacemiT K1
 SoC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-3-a0a03cd70564@mailbox.org>
References: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
In-Reply-To: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Shuwei Wu <shuwei.wu@mailbox.org>, Aurelien Jarno <aurelien@aurel32.net>
Cc: linux-pm@vger.kernel.org, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797337453; l=900;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=A5vVj5FeSSTxiK5gr1OSk8biglOtVt02FCwa+NUlCzE=;
 b=PbdXFrdaj8Z6IhlOVBMIgcbXegDFFaTv6wAyD+GAhcjUhPVAS33zk37U02sP4fRaLC7kGEh1z
 Qp5zf49uXZhDhFqlnyUXsaesj+YbQbaoWw32eYZp69/07ujBwlZyow7
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-ID: 072133612d39f96e0b3
X-MBO-RS-META: 9qoqxs3sb9sgjkd9e8h7cyytxfu6h6zi
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_042443_493225_2A45C433 
X-CRM114-Status: GOOD (  10.34  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable sync_initial_opp on SpacemiT K1 SoC to ensure both clusters vote
for their boot voltage before either can scale down.

Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
---
 drivers/cpufreq/cpufreq-dt-platdev.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/cpufreq/cpufreq-dt-platdev.c b/drivers/cpufreq/cpufreq-dt-platdev.c
index bce4c87573a1..553a6c60b202 100644
--- a/drivers/cpufreq/cpufreq-dt-platdev.c
+++ b/drivers/cpufreq/cpufreq-dt-platdev.c
@@ -81,7 +81,10 @@ static const struct of_device_id allowlist[] __initconst = {
 		{ .have_governor_per_policy = true, },
 	},
 
-	{ .compatible = "spacemit,k1", },
+	{ .compatible = "spacemit,k1",
+	  .data = &(struct cpufreq_dt_platform_data)
+		{ .sync_initial_opp = true, },
+	},
 
 	{ .compatible = "st-ericsson,u8500", },
 	{ .compatible = "st-ericsson,u8540", },

-- 
2.55.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
