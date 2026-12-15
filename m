Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55690606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 16:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oZUZdFF7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwJ46ClJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q2KuDp6vGU5XGEMLIKmTqKIeK4ZVuj119v4lE4MczSE=; b=oZUZdFF7ALnIGJo5Kwsb0TMq2K
	NX5mC5BcUO3LHKGa+Rl40jrsI+lCmygLGtrtm3EqJ56WvUnzttJeRqihdEtYUemt9xj2PDVvfLddD
	1eIgIBks2TmaozzAVMbmixrnQu5WiQY7WVzHtJsSxmcwgtSZz6Nlv/o/EzopBXsaAS5wegVcXD1MQ
	gN4A+akKse3VchbzGitLUx5Lmu7ZUuzwFKsk1medcyczMbI3Mgqrl70Gdj14Ei937wh+QMZcLCu8P
	9lw1pMLe7rcroqGgSCwUNQyw+xf+XVqRwB/A3mNgis5OT3XkrONiPVyQuMna3QRerCLMxAh6KR2Gy
	hA0/OYyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVT1-0000000BB0N-0oNU;
	Tue, 15 Dec 2026 16:33:31 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVSz-0000000BAzg-4B4N
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 16:33:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE84B4196A;
	Tue, 15 Dec 2026 16:33:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B02E11F01569;
	Tue, 15 Dec 2026 16:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352409;
	bh=VTNACPRzA3pyzk3Ti5BiLWLPtQLPYoOl0xvjs/7QxPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IwJ46ClJzDsr+SP7Ex4dWNZ/TXLIDGxoQvzClo+99+asajwZaap58r+nSwQEounf3
	 T/ajXfEjwreD3A+a04jxY5LSEuKCGk0YROQfUCqqUSfzuy2qlT6BJgBxApI4lxjZt6
	 IN2s6wrrnVyMInTCZ2s9AWBT0XG7MCEHYgAjx+7WTRIuAoIk6wxE2T+5bavccWft9i
	 fBghJU04axjmmVUo4H3LO7+ffqacUWBvgnmPE0jSQk2Fh/j4CCLwiAUsSFy9MCgoUa
	 IM1IA4O3rwo2gJXvR27hNwD6yUVGC6rqX6URjzgpKiJ6X9BZnyWnPIkG0tq0uKi/V6
	 panBffpXd9MQw==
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
Subject: [PATCH v2 2/2] pinctrl: mpfs-mssio: move config lockdown check to the correct function
Date: Tue, 15 Dec 2026 16:33:17 +0000
Message-ID: <20261215163318.2861664-6-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215163318.2861664-4-conor@kernel.org>
References: <20261215163318.2861664-4-conor@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2401; i=conor.dooley@microchip.com; h=from:subject; bh=xvuG05qFUu67hWMZRkLUqoONw+ZWGqoH8q9TahPhPvA=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNmK2efkE3MWrY0+7ni9M3/Sc75JS1LLjH3+ybx95b9uQ /ci9WkWHaUsDGJcDLJiiiyJt/tapNb/cdnh3PMWZg4rE8gQBi5OAZjIz1pGhnNbQ8PT1rwoDz6y XW7vypL1N4U22oSe7F117O6MCmljVneGf1alL/lWbK57EmXe/dReQDD/ws1GZR+hcM8ti3JaAkP +8gAA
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

Since setting a config can now fail, modify setting the configs for a
group so that it reports encountered errors.

Reported-by: sashiko-bot@kernel.org
Fixes: ae8294d0d1e9 ("pinctrl: mpfs-mssio: check bank lockdown before trying to modify pin configurations")
Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
 drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
index 52bc4fe003c1..bb596b6dd4d4 100644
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
@@ -618,8 +619,11 @@ static int mpfs_pinctrl_pinconf_group_set(struct pinctrl_dev *pctrl_dev, unsigne
 	if (ret)
 		return ret;
 
-	for (int i = 0; i < group->grp.npins; i++)
-		mpfs_pinctrl_pin_set_config(pctrl, group->grp.pins[i], val);
+	for (int i = 0; i < group->grp.npins; i++) {
+		ret = mpfs_pinctrl_pin_set_config(pctrl, group->grp.pins[i], val);
+		if (ret)
+			return ret;
+	}
 
 	if (bank_voltage)
 		mpfs_pinctrl_set_bank_voltage(pctrl, group->grp.pins[0], bank_voltage);
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
