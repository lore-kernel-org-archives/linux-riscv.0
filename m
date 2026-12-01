Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A1D606A336
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 08:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kZbb3eFO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOOUkVku
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NGs3bL7N8p5XqavaPn3gu83mcwRRBctLSQGEdmE/wnI=; b=kZbb3eFOinV67M2LPaOBmUm30q
	5XtHti6+EotaTdMp/CXiVHJoaQIh7oJK/rxHAvC3LUTtgvH39hAUeTOM/nzdzBUTYigxgPXdjp9CJ
	6lXH8xECxUsjfMrUgzur/BT7Qn7JPIMcyHzHvqVTEMTTfyrIJ8bAnGkmsmceewKAS0+n/fBSXr17r
	GgPFn2XBd8YQWL2bJZJ/gUJHSXZIPvZKcyEh/WB4nVCy1RkfGTZary6Ey9RLl0ZHDvJ81k5XJqLcn
	dZ2ZHm8NKpnIuLbRF7gW+KPdbnm3PpeP3Z5oUjqpH+2VfQFTQFjN1yf7wmUCD4ZEI0Kmhyiq5C+ZX
	+EXTHllw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7q-00000006z7s-0jLL;
	Tue, 01 Dec 2026 08:22:10 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7p-00000006z72-2NBA
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 08:22:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BECA36237F;
	Tue,  1 Dec 2026 08:22:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28E251F000C1;
	Tue,  1 Dec 2026 08:22:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113328;
	bh=9Jlnwvao7bIDgyHHz9dALJY64KbctYz2H2r9ifD5SpM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TOOUkVkuSUFJ0/kjr3DVwuxSnS8lCbXmfq+Tode/cRY/pl91GKG2ye4RWXDrx0IIV
	 wJ2IAhUUOwCXBSSY8ycE9CllLsa1/6GOl8lHMFA2VBvYL6lHpi/+OYB53Emg4EJFT2
	 UsfMEWhF9IHOHGyvWRD8dp2iYwlKKARhT5jqI+JbYJtqDB2fKFga7BPl0G4YBmwkTG
	 eZAAGdGqpkrjBmkEJlSbwYQXI+6A5bLpuQlNoEfEaAQosLxZxAf6dj29pwWi1+7dJd
	 pVisoUzKKwAu/MOW1a5aPJi2KgVqAY+vOIWagWVwLsY5d+es/wntAO3eqoWGhez5xd
	 +8HgMlWba9D1w==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 08:20:58 +0000
Subject: [PATCH v2 6/8] mmc: sdhci-of-k1: Use finest delay granularity for
 RX tuning
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-07-k3-sdhci-fix-v2-6-539d59063418@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=956; i=dlan@kernel.org;
 h=from:subject:message-id; bh=J11bFd+DTkmhF6vSFS1PLqyTHd5zpvbb4SuIQlz0PBk=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDoOENuPl6XFlxhSuTDPk0IZCu3UKRfXvILrUB
 5QJbucTqVeJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6DhBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+28qxAAmt5y4VFbBZgnILfgeEh8f7EjjrYWLYN0iyBkXziks9AKKHKorlY8c
 NgfDcuCzyP0NgFjCVt7b/NYR0g9VpRRZ4gm+1vE+PVNhI61lLMQafM1jnVdS96Y4NtmkEPbmSLM
 g/gGNj3WC2/MBhnTlXAUNBJFzDqWKuNmSw4Y6isA28YoesT4dHFr1KGpat9oPKhKH2TTcoYz7dW
 h81Uj/ZaUCMjKzOmyVRMG4C/T8Ed+zaLaBGgWhx/YA4w4EQRJYgkYeDraKN+dyBdKobzcb5oekf
 BpG6tgRQA08NUsDLHMB5N/B9UjpJKIznlezDCMWEYR2zAOijnfkaCvk7bU8MLd36L0Agp+Q2koc
 IK83c0JVt/1okkLBHsm5gYQkBbAio6Yu/p7GlsKLwFpJkTxHuU32VV1k71tW5+cY69Bf4uvYkTQ
 dymOcCGkVVIpo4D3spsG7ru3CSJRRbpA1PaHlfPbIGw+sMAxoZ9yBqZbHpxOjm4IjG4ReSw3yGX
 GAPLlM7CFSFjlYuDQwVRU6e81Wo7bigiyj5+8WyO6z29XKZFlFNkJgNuMoURznMN8E2ZdVprz7i
 VyhZzAHXP0Pgq8XeK6R7slgJWN7TvwKlOWEF3jYLmVA2VrS+l95LWuvdGCmwTJYyu2iK64Qwtws
 iRv1oD9Aq9nU0p21TXKPg7bj6mHCcI=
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

Initialize the RX delay line to 0 (finest step size) instead of 9.
This improves tuning precision by allowing smaller delay increments
when searching for the optimal sampling point.

Fixes: e9cb83c10071 ("mmc: sdhci-of-k1: add comprehensive SDR tuning support")
Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/host/sdhci-of-k1.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
index 6e8d7cc381e4..3e62c6e708ca 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -84,7 +84,7 @@
 #define  SDHC_RX_DLINE_GAIN             BIT(8)
 #define  SDHC_TX_DLINE_REG_MASK         GENMASK(23, 16)
 
-#define SPACEMIT_RX_DLINE_REG		9
+#define SPACEMIT_RX_DLINE_REG		0
 #define SPACEMIT_RX_TUNE_DELAY_MIN	0x0
 #define SPACEMIT_RX_TUNE_DELAY_MAX	0xFF
 

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
