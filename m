Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0BF606A32D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 16:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NuHwrPyE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNU1/vmW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EazmORq2UoLy7/Tr1+XvA3nPpNowj8234CAin7lWhgc=; b=NuHwrPyEt6MpWlX2vwmsrAr1k9
	qu3/eK6KN3fyuqtYR+sOdezz2rOck8vrDSIgO4YeJs6V0xMeWIb9bjiQH26IDBYmSGN0MMQ368PmM
	tJe4sb6pfc94WNPeDOmuxpJFRl1ZYPQ8HXFVXEYeFXoZodaeljgIHqEWx3VWc9pO6Xo4vhX4Wi8Pv
	JZpvBFHXU4EF2iWFo4pILaMNU6Dy7uWj3UPXyRz/KAYHwsO+Ey7DsWTGVA/HlT0JyDGMl32fSR887
	M06jRNfl589EgbeDRzWJXdzhXZD1KNhpjsKoDopsnDiev41dV5jYJq8ckfw4smjxaZ8z5xlcDIEP0
	qCoKrPbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKwN-0000000Cl68-0F1j;
	Wed, 09 Dec 2026 16:54:51 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKwL-0000000Cl4n-0SY8
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 16:54:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1BB4162625;
	Wed,  9 Dec 2026 16:54:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 017061F00A04;
	Wed,  9 Dec 2026 16:54:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835287;
	bh=X3c7wG+y2NqISFY+09Mg/4wfyfJzOlqElEG4RIdFMd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eNU1/vmW2Uph9i0L3MJlRxmFYDEBbKQWUqlmT927NEYBE2S7s4TtWXXQ26BDTBTxw
	 1RwD66ukIh2X9snMzL2AcqHZOYEUcO5x1jhvV2jwgZTYjWOdCiYDLGABtFmQJBLTbP
	 dUvyR8FYHpGzC6hh5OlMq16cOeGTsbhMlgFvNL536vDseEPjNVfhTNfbFbAos47jSt
	 k7plWF6uuulfk2LHlztHB1bgvj4XfTyBvZkjYvUycEnMQRUPvPDNzmXwFXlF770Q8i
	 eSevVLUL4hSPiCEuEPnYP5RzvNwrG42hHmWgwYnEllt5hOHCFtyylONdAJ86MNpvZi
	 7nQh/EZuueiKQ==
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
Subject: [PATCH v1 3/3] pinctrl: mpfs-mssio: check bank lockdown before trying to modify pin configurations
Date: Wed,  9 Dec 2026 16:53:59 +0000
Message-ID: <20261209165355.3775544-9-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209165355.3775544-6-conor@kernel.org>
References: <20261209165355.3775544-6-conor@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2268; i=conor.dooley@microchip.com; h=from:subject; bh=G5I7B9ywHGY95QK0kwWOZ9jUk7ykwxUI4ouvJGoHzwk=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNmS7YeaMnc80PiUotzyZ0108IKNchJxbzmnBzk2Cs/IX Pl13ssfHSUsDGJcDLJiiiyJt/tapNb/cdnh3PMWZg4rE8gQBi5OAZiI5DaGb7r72ndOWT7b+k+R 6qeYtMiFydcPn96+vl/cg+3YzpMPnzD8zzTvfii1cKJl7ybF8EJ5sciEkCtXZE4e0F52x/IuyyI 2PgA=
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

Bank lockdown prevents modifying pin configuration etc when enabled and
tampering with the device has been detected. Currently the driver only
interacts with lockdown when getting the pin config, but really it
should check lockdown before trying to set any settings, be that pin
configuration or muxing.

Fixes: 488d704ed7b7 ("pinctrl: add polarfire soc mssio pinctrl driver")
Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
 .../pinctrl/microchip/pinctrl-mpfs-mssio.c    | 25 ++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
index eefc5755c32d..665a388c0c87 100644
--- a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
+++ b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
@@ -270,6 +270,21 @@ static int mpfs_pinctrl_pin_to_iocfg_offset(unsigned int pin)
 	return 16 * (pin % 2);
 }
 
+static int mpfs_pinctrl_check_lockdown(struct mpfs_pinctrl *pctrl, unsigned int pin)
+{
+	int reg;
+	u32 val;
+
+	reg = mpfs_pinctrl_pin_to_iocfg_reg(pin);
+	regmap_read(pctrl->regmap, reg, &val);
+	if (FIELD_GET(MPFS_PINCTRL_LOCKDN, val)) {
+		dev_err(pctrl->dev, "Cannot set pinctrl for a locked down bank (pin %u)\n", pin);
+		return -EPERM;
+	}
+
+	return 0;
+};
+
 static void mpfs_pinctrl_dbg_show(struct pinctrl_dev *pctrl_dev, struct seq_file *seq,
 				  unsigned int pin)
 {
@@ -303,9 +318,13 @@ static const struct pinctrl_ops mpfs_pinctrl_ops = {
 static int mpfs_pinctrl_set_pin_func(struct mpfs_pinctrl *pctrl, u8 pin, u8 function)
 {
 	struct device *dev = pctrl->dev;
-	int reg, offset;
+	int reg, offset, ret;
 	u32 func, mask;
 
+	ret = mpfs_pinctrl_check_lockdown(pctrl, pin);
+	if (ret)
+		return ret;
+
 	reg = mpfs_pinctrl_pin_to_iomux_reg(pin);
 	offset = mpfs_pinctrl_pin_to_iomux_offset(pin);
 
@@ -554,6 +573,10 @@ static int mpfs_pinctrl_pinconf_set(struct pinctrl_dev *pctrl_dev, unsigned int
 	u32 val, bank_voltage = 0;
 	int ret;
 
+	ret = mpfs_pinctrl_check_lockdown(pctrl, pin);
+	if (ret)
+		return ret;
+
 	ret = mpfs_pinctrl_pinconf_generate_config(pctrl, pin, configs, num_configs, &val,
 						   &bank_voltage);
 	if (ret)
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
