Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E136606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 16:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WIx/34EU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xd8WRusd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gouNBzXnpHb5fA7n2MIbXjrIkkZaLRYFUV0ZF37pTHw=; b=WIx/34EUnd3xE16j5x9jpEgnfi
	++FFdGGr1IMuAE3gQJ6GHnecvtM67pLQDfVIU+GerT+wI8a3mdmTXrHY1nj/OmsDfBjkZyqiMiLQk
	/Y/IVac8RjwhElSk46osPm2YW6ifdX3KQ4Gte+2M0Qh1FMmwTMWysHiXIso2f8oWihdgtAcV6jVDH
	IihrCGeJdR621FwH+TvCt6UpmAOW5Gq9WEf0aPM+0w/OmBrtxI6kdOzRW4ZCXNa1ZbymK6ygC8R5v
	/IjbUKQcxMgPdp8KNEiS5ZqtDiBg8THyhoZh+zNkTxXakBir0d8zsn9HObGYlhDr8nhcUxVNIToWY
	mm79zksg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdV2W-0000000B7lw-35bs;
	Tue, 15 Dec 2026 16:06:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdV2W-0000000B7li-0mdN
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 16:06:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7D603431E0;
	Tue, 15 Dec 2026 16:06:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AC9E1F00936;
	Tue, 15 Dec 2026 16:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350767;
	bh=rU9n2VP2HrsvUtSdJ/fFl6UKl0m+h2nhsy5BVrAV/Ps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xd8WRusde9hQH+KRgLiVsegKhYgdaBMmSyzKF40edK4FWwJkc+ZHCviNqbuRnUzbW
	 Q/CSbYPKQqybsWViq8mTm4XfVisKrdt2ENSkeD3rYKMOBPYw6E2Q6qQB6mk/Q27AIK
	 Lvr690n8f0SnrXghMibO9C+Fd/0VsAfwxPSltzyldOnqIfz8W5vZe/+ZOkyKUiIYk0
	 YNUWhUnIdmZfeAGZl7EllWrd7PIdw0ezm1mUgvTYPjIhuyFF91KFriEhd42K2Bi5n+
	 yUBC6SmX+MwJjwpaUQoNke8mqmafd4IzM2OekjBpuPBVmUZiybZOYh5rnoOA/tSRQh
	 hXCk4sqiaNfiA==
From: Conor Dooley <conor@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: conor@kernel.org,
	Conor Dooley <conor.dooley@microchip.com>,
	Jamie.Gibbons@microchip.com,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	linux-riscv@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: [PATCH v1 1/2] pinctrl: mpfs-mssio: check return from mpfs_pinctrl_set_pin_func()
Date: Tue, 15 Dec 2026 16:05:04 +0000
Message-ID: <20261215160505.2816313-6-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215160505.2816313-5-conor@kernel.org>
References: <20261215160505.2816313-5-conor@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1288; i=conor.dooley@microchip.com; h=from:subject; bh=2rV8sbZHnUeLUuDQlM89JZNrtKdfQynghkrsnmR7zHk=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNmKqTE6qwwNraa6nduxc0+zw0J5noAXfsfc6s7vaQ3xe n7peDFPRykLgxgXg6yYIkvi7b4WqfV/XHY497yFmcPKBDKEgYtTACZybQcjw+z2c759Zt/1uvd7 XGFiXFTbd3XJg38vbSck6KxVCHjDKs7IsCNqiVXV1j9VF9hrm85n289wPFJ5teCxTYNk9BMn74l f+QE=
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Conor Dooley <conor.dooley@microchip.com>

mpfs_pinctrl_set_pin_func() can return errors, but the caller doesn't
actually check it. Do so.

Reported-by: sashiko-bot@kernel.org
Fixes: 488d704ed7b7 ("pinctrl: add polarfire soc mssio pinctrl driver")
Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
 drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
index 665a388c0c87..52bc4fe003c1 100644
--- a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
+++ b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
@@ -355,7 +355,7 @@ static int mpfs_pinctrl_set_mux(struct pinctrl_dev *pctrl_dev, unsigned int fsel
 	functions = group->data;
 
 	for (int i = 0; i < group->grp.npins; i++) {
-		int function;
+		int function, ret;
 
 		function = mpfs_pinctrl_function_map(functions[i]);
 		if (function < 0) {
@@ -363,7 +363,9 @@ static int mpfs_pinctrl_set_mux(struct pinctrl_dev *pctrl_dev, unsigned int fsel
 			return function;
 		}
 
-		mpfs_pinctrl_set_pin_func(pctrl, group->grp.pins[i], function);
+		ret = mpfs_pinctrl_set_pin_func(pctrl, group->grp.pins[i], function);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
