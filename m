Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BC7606A339
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 16:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BJlpr9yn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1J8aCkH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b4S7Ljv4xMKJGwzb4rtRLfr5lQdZZ7vCfarQIR1F+uQ=; b=BJlpr9ynPj3k7DSkP6GW1obfaN
	wPMIW7KgZcEPO14bubTE77h/KrQDmOfEBhKZOq9JGMaVjFn9o8nb4kXq/Qctr5F+MmX4xBauzi/kB
	Fc8gFVqDPS5N3uirA+bRReQbX9x11DgjDF45JAqnnXTc+g0UG8Zyyz9PyRxW5ODHb1h9K808srvaP
	ulZv3fzu4WO9FJBZjzCkQbMZmHomENn9YxnIRW1cMecMtZERc5zx+qwuO+OEhR81kyARkQ8Mns6O5
	AFmcTfGUb0MxTJd+aGIofLptdLG3mgPg4rkaDCwo7pmunA1zzuExRhgQJh+0MBAuYTN8PVElKwzih
	734KmFgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKwH-0000000Cl3M-3cZG;
	Wed, 09 Dec 2026 16:54:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKwF-0000000Cl2s-2iik
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 16:54:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6A9F0430AA;
	Wed,  9 Dec 2026 16:54:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 797681F00A04;
	Wed,  9 Dec 2026 16:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835283;
	bh=AKhi6R6wd+hNxZqExMDj2/uhdAogq1IuLj5zqwz9YNs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R1J8aCkHvn0MMD1//gH8n5QXnSPNJxGq7yQT8hml5+VgQOn33iCRjQTMIQiKxF/pT
	 Z+dTtTdmrd1WQbm9EHv9gh9PdUhRzIVnhgJPqZNflcS+2+wv/2cO437DBOHgOHBVI9
	 vVPnjmWRQxX/8djNsWRM7BUBWpRNkYd39zNx8m4ijmBrUE/a8ACrokQzJncQn4Ox7p
	 WZzElHw8ql37Suuv8dm52FUJ9oTBlJzB02RBCPRJt34rKR/OMecg48DsfVIuSp21tL
	 v2g3pGnKnWqS1obT6fRWPNy5QiQAGnIL0FPUNVybguzDM4dFvY9o/RlexPcrqe/Zmc
	 0spcMBMLTyTiA==
From: Conor Dooley <conor@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: conor@kernel.org,
	Conor Dooley <conor.dooley@microchip.com>,
	Jamie.Gibbons@microchip.com,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	linux-riscv@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 1/3] pinctrl: mpfs-mssio: fix bank voltage array size
Date: Wed,  9 Dec 2026 16:53:57 +0000
Message-ID: <20261209165355.3775544-7-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209165355.3775544-6-conor@kernel.org>
References: <20261209165355.3775544-6-conor@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1037; i=conor.dooley@microchip.com; h=from:subject; bh=fAcNLRnwFglz/8+tHpQi0MJq5ExqvpcDvrXKO5VufUY=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNmS7Qe/eGw6OHlr3OupsrxSxa+e8He55VhU3guXmrdT6 MjCYDnVjlIWBjEuBlkxRZbE230tUuv/uOxw7nkLM4eVCWQIAxenAExEbxcjw4K+C/bTdspxhodl vZn90yD51f+pIfuOi96bmyp81DbqhwYjw6+7LEWPmc4rZOdckbUUf1z+P9h113G1YM3bcueUeQ6 q8gIA
X-Developer-Key: i=conor.dooley@microchip.com; a=openpgp; fpr=F9ECA03CF54F12CD01F1655722E2C55B37CF380C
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Conor Dooley <conor.dooley@microchip.com>

The bank voltage array only has 6 entries, the size of 8 is a copy-paste
mistake from the driver strength array.

Fixes: 488d704ed7b7 ("pinctrl: add polarfire soc mssio pinctrl driver")
Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
 drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
index 8da0c5312ce3..c6849b5fc621 100644
--- a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
+++ b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
@@ -80,7 +80,7 @@ static struct mpfs_pinctrl_drive_strength mpfs_pinctrl_drive_strengths[8] = {
 	{ .ma = 16, .val = 10 },
 	{ .ma = 20, .val = 12 },
 };
-static struct mpfs_pinctrl_bank_voltage mpfs_pinctrl_bank_voltages[8] = {
+static struct mpfs_pinctrl_bank_voltage mpfs_pinctrl_bank_voltages[6] = {
 	{ .uv = 1200000, .val = 0 },
 	{ .uv = 1500000, .val = 2 },
 	{ .uv = 1800000, .val = 4 },
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
