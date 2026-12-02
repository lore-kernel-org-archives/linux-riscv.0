Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E86C360A2603
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 16:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KQwKNgvX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=i3gDurf0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=pjOyLUC7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:To:In-Reply-To:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ci9CFwMyDni8+DTBT6sDFV66hi1PgUyCed6dmdVniPU=; b=KQwKNgvXHFG3jeygyZffPvdNH+
	yclNH9opU/AJzjxKTkiRcLDDzOKBNUcVLGruwTVLPfK5chG89buYAWUIraofKcYW1+JvGTWK2RS6I
	CpWj6muQtcYSABwX8kdfFUeXBEt3tBdWoQrpP4KZOhiJpFITXhKBBu/0Qqper+tRHz/gQlrIERvVj
	pydYKohp47nB8kDOm2IAQ8TfUa3cK6iBowayFHDeT+uxTr52wVnEAMTD5MDt6xFLbznQbsqVt57kR
	RbCJ6siXNx4y+jhVfSFGcBA1/v1q4Vk3asPx3RkHFVjneHE9VW+SL035gIGMV2VkHHohpU8YazmHu
	wmyy5iqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnCB-0000000CABC-3UBj;
	Wed, 02 Dec 2026 16:28:39 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnC6-0000000C9uT-1eS3;
	Wed, 02 Dec 2026 16:28:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=References:Content-Type:Cc:To:
	In-Reply-To:Message-Id:Content-Transfer-Encoding:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=2xhiz92OwjGpB0hmh7PfcOvsEeG/uxzHqSGuS5qTRcI=; b=i3gDurf0WFZimBW5grk472Rqq0
	5AYB5vXlZSW0UoLq+tdgeRi2uTs4f1Hzp8EaalQIUVCd6iYYjwJgkrFIGx7Jom1BxO4TIuMNI9OOV
	4Tfr4qzSeihmz0lQvZ/pO3X1/KKwNxo/8D6SLK0Ag/LunGD1miuGfsxnan9c37OWF63og52JlCKGY
	d7bB7HFQ4rsPDkQk4mH71D67QS8n0o+6KQhL6FH5+tXAD2+ppnIc3HitP3qzHGXmXeCKnlFCjGlxo
	XuOhSi4d05r0CWGanT12Hi6NC5KrIxEbnO09n+ddOjMp+PsJnR+i7J3tLP4iUGzsy20wJyZSf764t
	XGJR9cmQ==;
Received: from mailout2.w1.samsung.com ([210.118.77.12])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnC1-0000000CUFq-0bIK;
	Wed, 02 Dec 2026 16:28:31 +0000
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261202162828euoutp026528ecc4c47fbd4b45023224585c842e~tfKzQ18jk3015530155euoutp02b;
	Wed,  2 Dec 2026 16:28:28 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261202162828euoutp026528ecc4c47fbd4b45023224585c842e~tfKzQ18jk3015530155euoutp02b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796228908;
	bh=2xhiz92OwjGpB0hmh7PfcOvsEeG/uxzHqSGuS5qTRcI=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=pjOyLUC7YOCR3t3LCC/Gg/JyGVf80+MLlrnLwgHClNPLMh3rIMSD3nVsGK0FEtTPL
	 +jRObVoRgaj3omDg05xj/DcdmD2UYCWHlsKHPmpFeFzqkBZfRrwbbKxKeSiCOCKuuR
	 qG+s+ZfYEijHJlfdFhlMaU39X6/G8aGWq8Grs6TU=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202162827eucas1p21db7ed0b30a922f56a02db5876cabc5f~tfKy4pCGy2380423804eucas1p2R;
	Wed,  2 Dec 2026 16:28:27 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202162825eusmtip262482d66110bd68f371f456e87341ebd~tfKxLhWo61198511985eusmtip2s;
	Wed,  2 Dec 2026 16:28:25 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 17:28:07 +0100
Subject: [PATCH v9 09/16] drm/bridge: inno-hdmi: Make the PHY configuration
 table optional
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-jh7110-clean-send-v9-9-6e546abf0ee8@samsung.com>
In-Reply-To: <20261202-jh7110-clean-send-v9-0-6e546abf0ee8@samsung.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,  Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,  Robert Foss
	<rfoss@kernel.org>,  Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>,  Luca Ceresoli
	<luca.ceresoli@bootlin.com>,  Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>,  Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,  Philipp Zabel
	<p.zabel@pengutronix.de>,  Emil Renner Berthing <kernel@esmil.dk>,  Hal Feng
	<hal.feng@starfivetech.com>, Heiko Stuebner <heiko@sntech.de>,  Paul
	Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,  Albert Ou
	<aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,  Dominique
	Belhachemi <db@domibel.de>, Andy Yan <andyshrk@163.com>,  David Airlie
	<airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,  Yakir Yang
	<kuankuan.y@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>,  Michal
	Wilczynski <m.wilczynski@samsung.com>,  Conor Dooley <conor@kernel.org>,
	William Qiu <william.qiu@starfivetech.com>,  Xingyu Wu
	<xingyu.wu@starfivetech.com>, Sandy Huang <hjc@rock-chips.com>,  Manivannan
	Sadhasivam <mani@kernel.org>
X-Mailer: b4 0.15-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3000;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=NIaQ+gK2cgY3xwWIT7mwCzzJ7kEphKdhIjJ5xx/z8eY=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLuIuf8Ge/7i5W4nv/67buj5OP/dwvWf9BZ+pcm3tdH
	XqTTze/6ihlYRDjYJAVU2Q5uzHaSPIfw9Py449/wcxhZQIZwsDFKQATEShkZFhjZjpve1rriTfi
	jlFCkcp17/UDf5onZtw+yfnj1eZV1eWMDDdNJr27kXJz5pb1S+snnFBVPKi4o1G4x2nOAzlOFyb
	vOi4A
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202162827eucas1p21db7ed0b30a922f56a02db5876cabc5f
X-Msg-Generator: CA
X-RootMTR: 20261202162827eucas1p21db7ed0b30a922f56a02db5876cabc5f
X-EPHeader: CA
X-CMS-RootMailID: 20261202162827eucas1p21db7ed0b30a922f56a02db5876cabc5f
References: <20261202-jh7110-clean-send-v9-0-6e546abf0ee8@samsung.com>
	<CGME20261202162827eucas1p21db7ed0b30a922f56a02db5876cabc5f@eucas1p2.samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_162829_840638_68160BC1 
X-CRM114-Status: GOOD (  16.48  )
X-Spam-Score: -0.9 (/)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Joshua Peisach <jpeisach@ubuntu.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, Chaoyi Chen <chaoyi.chen@rock-chips.com>, Maud Spierings <maud_spierings@murena.io>, linux-rockchip@lists.infradead.org, Icenowy Zheng <zhengxingda@iscas.ac.cn>, Byron Stanoszek <gandalf@winds.org>, =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, linux-riscv@lists.infradead.org, Graham Markall <hello@big-grey.co.uk>, Owen O'Hehir <oo.hehir@gmail.com>, linux-arm-kernel@lists.infradead.org, Marek Szyprowski <m.szyprowski@samsung.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pre-emphasis and drive-strength values in inno_hdmi_phy_config, and
the registers they are written to, belong to the PHY integrated into the
controller. A platform whose PHY is a separate device has neither, and
its own .mode_valid already validates the pixel clock against the real
PHY, so the table only bounds the generic check.

Let such a platform omit the table: skip the table-driven pre-emphasis
and drive-strength writes in the power-up path and the table lookup in
.mode_valid when it is absent. Platforms that supply one are unaffected.

Tested-by: Byron Stanoszek <gandalf@winds.org>
Tested-by: Owen O'Hehir <oo.hehir@gmail.com>
Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 drivers/gpu/drm/bridge/inno-hdmi.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/bridge/inno-hdmi.c b/drivers/gpu/drm/bridge/inno-hdmi.c
index da6f8f693c58b66348e020a79943be55a8ee9fb4..70766dff23b5e557d68dcb369ae5a469a4945e8a 100644
--- a/drivers/gpu/drm/bridge/inno-hdmi.c
+++ b/drivers/gpu/drm/bridge/inno-hdmi.c
@@ -533,8 +533,14 @@ static void inno_hdmi_power_up(struct inno_hdmi *hdmi,
 			       unsigned long mpixelclock)
 {
 	struct inno_hdmi_phy_config *phy_config;
-	int ret = inno_hdmi_find_phy_config(hdmi, mpixelclock);
+	int ret;
+
+	inno_hdmi_sys_power(hdmi, false);
+
+	if (!hdmi->plat_data->phy_configs)
+		goto out;
 
+	ret = inno_hdmi_find_phy_config(hdmi, mpixelclock);
 	if (ret < 0) {
 		phy_config = hdmi->plat_data->default_phy_config;
 		DRM_DEV_ERROR(hdmi->dev,
@@ -544,8 +550,6 @@ static void inno_hdmi_power_up(struct inno_hdmi *hdmi,
 		phy_config = &hdmi->plat_data->phy_configs[ret];
 	}
 
-	inno_hdmi_sys_power(hdmi, false);
-
 	hdmi_writeb(hdmi, HDMI_PHY_PRE_EMPHASIS, phy_config->pre_emphasis);
 	hdmi_writeb(hdmi, HDMI_PHY_DRIVER, phy_config->voltage_level_control);
 	hdmi_writeb(hdmi, HDMI_PHY_SYS_CTL, 0x15);
@@ -555,6 +559,7 @@ static void inno_hdmi_power_up(struct inno_hdmi *hdmi,
 	hdmi_writeb(hdmi, HDMI_PHY_SYNC, 0x00);
 	hdmi_writeb(hdmi, HDMI_PHY_SYNC, 0x01);
 
+out:
 	inno_hdmi_sys_power(hdmi, true);
 };
 
@@ -831,7 +836,8 @@ static enum drm_mode_status inno_hdmi_bridge_mode_valid(struct drm_bridge *bridg
 	if (mpixelclk < HDMI_TMDS_CHAR_RATE_MIN_HZ)
 		return MODE_CLOCK_LOW;
 
-	if (inno_hdmi_find_phy_config(hdmi, mpixelclk) < 0)
+	if (hdmi->plat_data->phy_configs &&
+	    inno_hdmi_find_phy_config(hdmi, mpixelclk) < 0)
 		return MODE_CLOCK_HIGH;
 
 	if (plat_ops && plat_ops->mode_valid) {
@@ -1107,11 +1113,6 @@ struct inno_hdmi *inno_hdmi_probe(struct platform_device *pdev,
 	int irq;
 	int ret;
 
-	if (!plat_data->phy_configs || !plat_data->default_phy_config) {
-		dev_err(dev, "Missing platform PHY ops\n");
-		return ERR_PTR(-ENODEV);
-	}
-
 	hdmi = devm_drm_bridge_alloc(dev, struct inno_hdmi, bridge, &inno_hdmi_bridge_funcs);
 	if (IS_ERR(hdmi))
 		return ERR_CAST(hdmi);

-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
