Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95A6606A682
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 07:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zdv5dS7I;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=x14.nl header.i=@x14.nl header.a=rsa-sha256 header.s=zerosum header.b=Q/7uZYKw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o6JkzZ8MNrpJSNeHJGzp6yjIYKGqDZrnRRLI3eHCWFo=; b=Zdv5dS7IuJBi2VuiB31RAONCMe
	8z15cWEEZi21uyPIXBVweXos7GypLUXVlSNCh7M7ngFLgYH4v1S6Pz/mJzT6bhy/9Z/Ck+ysQJx7O
	zUQRCKeprXfqCehklEqiO9YEO8XY2Q+/BIsPuS5JqHXcUTzEmrLpwrSBnJPx9TIe4ko/ed1+PEWN3
	8vf8JshJYTVh5DhY+jy38ZwL+jPzTLdSRPTNIR+GZxLQFZq9aq8527TIxZ9x0X6Qy/ny4nziTK9mC
	x8Pn3VAk2aAmi00GROCxOiBdoZ0O7QyqyJ3N58pBgSiiOz1a0ZowghfX9xSCSWAubee7xTdG3sic4
	QA2b4i1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4mT-00000001jJG-1PuW;
	Mon, 28 Dec 2026 07:04:29 +0000
Received: from zerosum.x14.nl ([5.75.143.220])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4mQ-00000001jHW-0RRj;
	Mon, 28 Dec 2026 07:04:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=x14.nl; s=zerosum;
	t=1798441456; bh=fUscBNCtGgJAr/HbDS2xUFhusJMe3QBWXRNPxv1Bfc8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Q/7uZYKwoJutdACDaJ5MBeB9NkRKrNI9Vam+ceELbWIS2ee7LjT9QjNDCaWJERBdh
	 224wfWiMPcKLaYPZytctHkGSNBSQH7ETtiB3FgI5gtnUB/7SW8EWICwKjV/JnhOU73
	 aWxcBQGOeM0TOExcahb00Vwbq1YHX+KveuGV4Rf5OfumcZRKMcreWBVgG9/Zu5lDVb
	 6Pw3WjhG7BmodN64aFoFzZMxHhyfeoRQOkPqQncjReshqPsy0pNwgy0fOV9Mf+GFtu
	 FHmXImnCHVLHQZOgCRUpq02NNvoUrM7dMCBT0QccCYenlwo1Y5Uo0MA/kCefAJBi4c
	 QbCJnYrqorpzw==
Received: by zerosum.x14.nl (Postfix, from userid 0)
	id 7E48FDD9C1; Mon, 28 Dec 2026 07:04:16 +0000 (UTC)
From: "Michiel W. Beijen" <mb@x14.nl>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: "Michiel W. Beijen" <mb@x14.nl>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Hal Feng <hal.feng@starfivetech.com>,
	Owen O'Hehir <oo.hehir@gmail.com>,
	linux-phy@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] phy: starfive: jh7110-inno-hdmi: Fix fractional pixel clocks
Date: Mon, 28 Dec 2026 08:04:04 +0100
Message-ID: <20261228070406.3306097-2-mb@x14.nl>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_230426_293996_282C8D62 
X-CRM114-Status: GOOD (  12.73  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With 1920x1080@59.94 my monitor turns off and back on every five
seconds or so. That mode needs 148.352 MHz, one of the table entries
that runs the pre-PLL in fractional mode. Integer rates such as
148.5 MHz and 241.5 MHz are stable.

The StarFive vendor driver always sets bit 7 of the pre-PLL divider
register, which the Rockchip driver calls SPREAD_SPECTRUM_MOD_DOWN.
The common helper follows Rockchip and leaves it clear. Setting it
after the helper programs the pre-PLL fixes the problem, so I do that
here.

I don't know what the bit really does on this PHY: the name suggests
spread spectrum, but the helper keeps spread spectrum disabled with
bit 6. I kept it in the JH7110 driver, so the Rockchip PHY doesn't
change.

Signed-off-by: Michiel W. Beijen <mb@x14.nl>
---
 drivers/phy/starfive/phy-jh7110-inno-hdmi.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/phy/starfive/phy-jh7110-inno-hdmi.c b/drivers/phy/starfive/phy-jh7110-inno-hdmi.c
index dced35c5c884..43e1a79f11dc 100644
--- a/drivers/phy/starfive/phy-jh7110-inno-hdmi.c
+++ b/drivers/phy/starfive/phy-jh7110-inno-hdmi.c
@@ -36,6 +36,10 @@
  * StarFive (JH7110) Innosilicon HDMI PHY Register Definitions
  */
 
+/* REG: 0x1a2 */
+#define STF_INNO_PRE_PLL_DIV_2			0x1a2
+#define STF_INNO_SPREAD_SPECTRUM_MOD_DOWN	BIT(7)
+
 /* REG: 0x1aa */
 #define STF_INNO_POST_PLL_DIV_1		0x1aa
 #define STF_INNO_POST_PLL_POST_DIV_ENABLE	GENMASK(3, 2)
@@ -322,6 +326,14 @@ static int starfive_hdmi_phy_clk_set_rate(struct clk_hw *hw, unsigned long rate,
 
 	inno_hdmi_phy_pre_pll_power_down(&inno->pre_pll, true);
 	inno_hdmi_phy_pre_pll_configure(&inno->pre_pll, cfg);
+	/*
+	 * Without this bit the pre-PLL output wanders in fractional mode, and
+	 * the sink drops the link every few seconds. It is always set by
+	 * the vendor driver.
+	 */
+	inno_update_bits(inno, STF_INNO_PRE_PLL_DIV_2,
+			 STF_INNO_SPREAD_SPECTRUM_MOD_DOWN,
+			 STF_INNO_SPREAD_SPECTRUM_MOD_DOWN);
 	inno->pixclock = rate;
 
 	/* An unprepared clock stays powered down until .prepare. */
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
