Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C23606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 16:06:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bRFKD6us;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRQ+RdAS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xwGPIOOKjjgzsHhP6RkMCIcQsUaudvQ369SR8zbZTcI=; b=bRFKD6usmCIt9wzR4VcogOzdvM
	2YJ5NrJ/vDKX/M5bQQpT2m25y7cp57YCB764TtKl7Z/HaNv6emfWWCrIceEz6GHMUrwINA6weV0QS
	UZ9yHW8NYRT0QlfiKOz7mcv2s+hIcx8AH1fQquf6wFzN7bLR0LxzrKnJYRdjQLS9wUMtg1T7mTPso
	j51DpelS3Z0yBNsjAaBopk+1Yu4OlM8TJ77AGq1hHSqdK9Oj+i7zRoeqDNZLCIC2ERkDLDu8sUZ9o
	yqIqg5jDHJ5unKJyOHu39xHaQ20jG2BKd7Exab31nVJ4lAbbF6e7EmQfpFNLUXOMew7dg0610gZY9
	Mi2OF++Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdV2Z-0000000B7mr-3zzW;
	Tue, 15 Dec 2026 16:06:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdV2Y-0000000B7mK-1uIu
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 16:06:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D848845460;
	Tue, 15 Dec 2026 16:06:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8E731F00936;
	Tue, 15 Dec 2026 16:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350769;
	bh=3plsY1uzHyILL3csQNI9S5x77y1Vx2jhrFoRc+xmHek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kRQ+RdASJfy2ZrUptBjsJOjOUgCh3EdfobnzN7KIREiLFVkyHBCUNbyt14PMYtt6l
	 +MKKk+nImiy1341h028Dl3Csg7tZ+fjWwgTtLkiBsBAisfh2R3cb49J2qBlaihmz9Q
	 TE0Z0MQE71x6hqMiHYiK5BbfDHcq/uzjcwvNy+woMrXhk5tASdRM54ab+wf9YGsrwZ
	 38iAIUmsMbAp31LEPbmMktKFcIOf8JcumhbJTqCMfsDaLDQgIYbksr60th2fOdQ1rp
	 eU+lJJdaFtHCT+l2AXw3zXqvE5w3ZiZ8Vx9BWUGsVF8MOBkNhYNgtXZMlYfJIrOi29
	 zDdFSJ9w0OIcA==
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
Subject: [PATCH v1 2/2] pinctrl: mpfs-mssio: move config lockdown check to the correct function
Date: Tue, 15 Dec 2026 16:05:05 +0000
Message-ID: <20261215160505.2816313-7-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215160505.2816313-5-conor@kernel.org>
References: <20261215160505.2816313-5-conor@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1774; i=conor.dooley@microchip.com; h=from:subject; bh=3ybAG1qJr81lE8zQfVyvQJ9E21w0rmHHeQ1dl55o5tk=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNmKqTH5vdKGSYV9T+fHiSqI/8/qrE94+3hhRs7itAM+Z VfLchM6SlkYxLgYZMUUWRJv97VIrf/jssO55y3MHFYmkCEMXJwCMBHzCQx/hfeLq/Oc+f3/7M40 FQnj+R8jyn8o1Zaonq9KDfrAP3v6ZUaG+S2/vCOeCGp9CrT0dWX5Gc+le/ybbBLP6g6fwrjrP0+ yAwA=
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

Sashiko pointed out that checking lockdown was only being done for
single pin configs and not for group configs. Move the check to
mpfs_pinctrl_pin_set_config() to match where lockdown is checked for
muxing.
Pins in a group must be in the same bank, and lockdown support is per-bank,
so if the device goes into lockdown the whole bank will unmodifiable,
therefore checking at this point can't cause partial application etc.

Reported-by: sashiko-bot@kernel.org
Fixes: ae8294d0d1e9 ("pinctrl: mpfs-mssio: check bank lockdown before trying to modify pin configurations")
Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
 drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
index 52bc4fe003c1..f67cc318582a 100644
--- a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
+++ b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
@@ -559,6 +559,11 @@ static int mpfs_pinctrl_pin_set_config(struct mpfs_pinctrl *pctrl, unsigned int
 	int reg = mpfs_pinctrl_pin_to_iocfg_reg(pin);
 	int offset = mpfs_pinctrl_pin_to_iocfg_offset(pin);
 	u32 val, mask;
+	int ret;
+
+	ret = mpfs_pinctrl_check_lockdown(pctrl, pin);
+	if (ret)
+		return ret;
 
 	mask = MPFS_PINCTRL_IOCFG_MASK << offset;
 	val = config << offset;
@@ -575,10 +580,6 @@ static int mpfs_pinctrl_pinconf_set(struct pinctrl_dev *pctrl_dev, unsigned int
 	u32 val, bank_voltage = 0;
 	int ret;
 
-	ret = mpfs_pinctrl_check_lockdown(pctrl, pin);
-	if (ret)
-		return ret;
-
 	ret = mpfs_pinctrl_pinconf_generate_config(pctrl, pin, configs, num_configs, &val,
 						   &bank_voltage);
 	if (ret)
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
