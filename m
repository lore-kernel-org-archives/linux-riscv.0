Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58831606A321
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 16:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tPNlxyJm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHt8ivRY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gouNBzXnpHb5fA7n2MIbXjrIkkZaLRYFUV0ZF37pTHw=; b=tPNlxyJm+1cPYbcdH7SsxJWBkq
	FeOLINiZ2bnZ8vF+zxi9nSDl9ySCdA3j4jyxRk0dh2sb6DVn0dPoRKwUtkBF/jJGtgFaYNYpjH0cJ
	EAu4wFw3PYnfDH6loApl+cTzZSdgPvAREBT3+VhWkuKlEdSy33Z09b+KwUnpjNyMWHHNPrTWCfXmU
	epE1N/T0AeUFVZ+J+XbM/OzYDbisr/geaYIsSy6LrQAZ6G6l5rBOTS7cPgVTGh3dd5xpKbWn9GnvG
	4VnyAD974TGtXo9TjCEm4ZvQFc7V14TDy+6rkFM6UqEU9VsvDCeVdZZVfxlFFES7adx90BEJBJNoH
	si71aveQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVSy-0000000BAzL-3ZBa;
	Tue, 15 Dec 2026 16:33:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVSy-0000000BAz1-0XoW
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 16:33:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 91478623F6;
	Tue, 15 Dec 2026 16:33:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 576411F01564;
	Tue, 15 Dec 2026 16:33:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352407;
	bh=rU9n2VP2HrsvUtSdJ/fFl6UKl0m+h2nhsy5BVrAV/Ps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KHt8ivRYjqnpSi0aEOsUKmQu5W9LxSmD/CfmX9o18eh/BVUHmIU3exKjR87PSiR8k
	 hV0Sxpx+UkRCg4QFZJlxR//+9nsw1qPJyOI9UfQeMEhUOCVdLbqrCqAYFKMzDK2IIi
	 KnaH/2AmCZfMssZFryiA77YosH3GCZVjHtzpAI1iMvtZ0TDlQNH4bNZqvix2JBdnTy
	 dJWF5SReW67OP0SYAm5pFmCrwE02vooULt+KiFZ92xS9zTwe4qRWsVS0cnkKGsuR9V
	 g/XtMwLvvTvjKVXYB2YaR+KqjAJXAIZGsLjeowEnIj63zOTQzVYM2Ct7KKSo4U9PFb
	 kYWdrS5x4FL3A==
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
Subject: [PATCH v2 1/2] pinctrl: mpfs-mssio: check return from mpfs_pinctrl_set_pin_func()
Date: Tue, 15 Dec 2026 16:33:16 +0000
Message-ID: <20261215163318.2861664-5-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215163318.2861664-4-conor@kernel.org>
References: <20261215163318.2861664-4-conor@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1288; i=conor.dooley@microchip.com; h=from:subject; bh=2rV8sbZHnUeLUuDQlM89JZNrtKdfQynghkrsnmR7zHk=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNmK2ed0VhkaWk11O7dj555mh4XyPAEv/I651Z3f0xri9 fzS8WKejlIWBjEuBlkxRZbE230tUuv/uOxw7nkLM4eVCWQIAxenAExkUQrDP+UfkxiuBPxjFkqZ XSoRGjZPlTWDWXP5l/PXH2dUzAzTzmb4H/rbTCZ6y64zfqeKu3bJhN64df/hl5VrWRsl1734/ma mFBMA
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
