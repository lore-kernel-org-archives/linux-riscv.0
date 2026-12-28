Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F57606A685
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 07:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c3rb24uc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=x14.nl header.i=@x14.nl header.a=rsa-sha256 header.s=zerosum header.b=AgB9lpdT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=db0krgGKyuYMpj6naqUmRFbADdfbd4VIdJ1qnWHCl9E=; b=c3rb24ucHZjoR6n9CgnS5l5imG
	ZjU0nMJLWPTIZtyb3jmMHHW45f9pRbVeuW6LSUmYVG/fp/VJWVaCV1P4lbkUQs8BvD6kypGoLpDxc
	HM8rGvd45A34eqwsGHdNyCm/Lrh9YCukZAWndDoX1l4JPXpjq1OqmH+zICorvyMLlSgs/tSMkYk+k
	4onwcWhzlGOD4EQwuRQXStGq+FVJyksqklbotFyNB3AZjAqr0M+PNx/4bDa5eGfeoxYMbA+hYR/y3
	ii11shrODspenYHineRD5D5QuJTAs+x++oLZMYHq9hMEpJsrvnJCp+udiYh8PzGUTT+gIa4YsoOO9
	QvCmLO8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4mY-00000001jLl-2Buy;
	Mon, 28 Dec 2026 07:04:34 +0000
Received: from zerosum.x14.nl ([5.75.143.220])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4mR-00000001jHZ-2Jax;
	Mon, 28 Dec 2026 07:04:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=x14.nl; s=zerosum;
	t=1798441458; bh=XMEVkXfkC1JT0Fp+JMH72VOWwEU07B2m0wFruYpXjgo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=AgB9lpdTRTPkfViPVzUpRypuD2rKW2bkRAz5jkuulhCYaGioeVF1N50mi58GvAlg5
	 DJoET8Mla0qf6zpBizCDd4+gOx9NX7oHqWsi/arOOujy8d9JS3fxLKs+NY89TQJtC1
	 V5Ym1lwgkWwVFli+f3bOpTRSWHo0ZPE8UXCoXLqMRr0J4PWljUV4LO0gDBWGhJBzvR
	 mgivvPAyLU2f4ys8caPXcW8hCYjBOciWmw1NlpvB8isqbYtsoOWuIbpThx/S1WiIR9
	 ms/qET2kZyb8m+BYTsJxhfR4kw0/jnjr67u0BE1hcAJ5zgLoWDHT/udztc3+v2DAZm
	 GHhAc+LlzcrIw==
Received: by zerosum.x14.nl (Postfix, from userid 0)
	id E1146DD9C3; Mon, 28 Dec 2026 07:04:18 +0000 (UTC)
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
Subject: [PATCH 2/2] phy: starfive: jh7110-inno-hdmi: Compute rates missing from the table
Date: Mon, 28 Dec 2026 08:04:05 +0100
Message-ID: <20261228070406.3306097-3-mb@x14.nl>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_230427_890313_0395FB72 
X-CRM114-Status: GOOD (  20.47  )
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

My 34" ultrawide runs at 3440x1440@50 with CVT reduced blanking, which
needs a 266.58 MHz pixel clock. That rate is not in the pre-PLL table,
so the PHY rejects it and X fails to set the mode:

    (EE) modeset(0): failed to set mode: Invalid argument

The monolithic StarFive driver computed the pre-PLL settings for any
rate, and this mode worked there. So I now compute the settings when
the table has no entry. I reuse the dividers of the 297 MHz and
148.5 MHz entries, which run the VCO at 8 and 16 times the pixel clock,
and let the fractional divider make up the rest. Both formulas give
exactly the table values for those entries.

My first try used the pattern of the fractional table entries, which
puts the feedback divider in MHz. That runs the VCO at 24 times the
pixel clock, 6.4 GHz here, and the pre-PLL never locked. So the
fallback only covers 87.5 to 297 MHz, where the VCO stays between 1.4
and 3.2 GHz. Lower rates still need a table entry.

Tested on a VisionFive 2 Lite at 3440x1440@50.

Signed-off-by: Michiel W. Beijen <mb@x14.nl>
---
 drivers/phy/starfive/phy-jh7110-inno-hdmi.c | 93 +++++++++++++++++----
 1 file changed, 79 insertions(+), 14 deletions(-)

diff --git a/drivers/phy/starfive/phy-jh7110-inno-hdmi.c b/drivers/phy/starfive/phy-jh7110-inno-hdmi.c
index 43e1a79f11dc..087e63f45306 100644
--- a/drivers/phy/starfive/phy-jh7110-inno-hdmi.c
+++ b/drivers/phy/starfive/phy-jh7110-inno-hdmi.c
@@ -31,6 +31,7 @@
 #include <linux/phy/inno-hdmi-phy.h>
 #include <linux/phy/phy.h>
 #include <linux/slab.h>
+#include <linux/units.h>
 
 /*
  * StarFive (JH7110) Innosilicon HDMI PHY Register Definitions
@@ -191,6 +192,16 @@ static const struct post_pll_config post_pll_cfg_table[] = {
 	{ 594000000, 4, 20, 0, 0 }, /* postpll_postdiv_en = 0 */
 };
 
+/*
+ * Rates outside the table reuse the dividers of the 297 MHz and 148.5 MHz
+ * entries, which run the VCO at 8 and 16 times the pixel clock, and make up
+ * the difference with the fractional divider. These limits keep the VCO
+ * inside its 1.4 to 3.2 GHz range.
+ */
+#define STF_INNO_FRAC_X16_MIN_RATE	(87500 * HZ_PER_KHZ)
+#define STF_INNO_FRAC_X8_MIN_RATE	(175 * HZ_PER_MHZ)
+#define STF_INNO_FRAC_MAX_RATE		(297 * HZ_PER_MHZ)
+
 struct starfive_hdmi_phy {
 	struct device *dev;
 	struct regmap *regmap;
@@ -224,6 +235,48 @@ static inline struct starfive_hdmi_phy *to_starfive_hdmi_phy(struct clk_hw *hw)
 	return container_of(hw, struct starfive_hdmi_phy, hw);
 }
 
+static int starfive_hdmi_phy_pre_pll_cfg(struct starfive_hdmi_phy *inno,
+					 unsigned long rate,
+					 unsigned long parent_rate,
+					 struct inno_hdmi_phy_pre_pll_config *cfg)
+{
+	const struct inno_hdmi_phy_pre_pll_config *table_cfg;
+	u64 vco, fbdiv, rem;
+	bool x8;
+
+	table_cfg = inno_hdmi_phy_pre_pll_lookup(&inno->pre_pll, rate, rate);
+	if (!IS_ERR(table_cfg)) {
+		*cfg = *table_cfg;
+		return 0;
+	}
+
+	if (!parent_rate || rate < STF_INNO_FRAC_X16_MIN_RATE ||
+	    rate > STF_INNO_FRAC_MAX_RATE)
+		return -EINVAL;
+
+	x8 = rate >= STF_INNO_FRAC_X8_MIN_RATE;
+	vco = (u64)rate * (x8 ? 8 : 16);
+	fbdiv = div64_u64_rem(vco, parent_rate, &rem);
+
+	*cfg = (struct inno_hdmi_phy_pre_pll_config) {
+		.pixclock = rate,
+		.tmdsclock = rate,
+		.prediv = 1,
+		.fbdiv = fbdiv,
+		.tmds_div_a = x8 ? 0 : 1,
+		.tmds_div_b = 1,
+		.tmds_div_c = 1,
+		.pclk_div_a = 1,
+		.pclk_div_b = x8 ? 0 : 2,
+		.pclk_div_c = 2,
+		.pclk_div_d = 2,
+		.fracdiv = min_t(u64, DIV_ROUND_CLOSEST_ULL(rem << 24, parent_rate),
+				 GENMASK(23, 0)),
+	};
+
+	return 0;
+}
+
 static int starfive_hdmi_phy_pre_pll_power_up(struct starfive_hdmi_phy *inno)
 {
 	int ret;
@@ -303,29 +356,40 @@ static int starfive_hdmi_phy_clk_determine_rate(struct clk_hw *hw,
 						struct clk_rate_request *req)
 {
 	struct starfive_hdmi_phy *inno = to_starfive_hdmi_phy(hw);
+	struct inno_hdmi_phy_pre_pll_config cfg;
+	unsigned long rate = rounddown(req->rate, 1000);
+	int ret;
 
-	return inno_hdmi_phy_pre_pll_determine_rate(&inno->pre_pll, req);
+	ret = starfive_hdmi_phy_pre_pll_cfg(inno, rate, req->best_parent_rate,
+					    &cfg);
+	if (ret)
+		return ret;
+
+	req->rate = rate;
+
+	return 0;
 }
 
 static int starfive_hdmi_phy_clk_set_rate(struct clk_hw *hw, unsigned long rate,
 					  unsigned long parent_rate)
 {
 	struct starfive_hdmi_phy *inno = to_starfive_hdmi_phy(hw);
-	const struct inno_hdmi_phy_pre_pll_config *cfg;
+	struct inno_hdmi_phy_pre_pll_config cfg;
+	int ret;
 
 	/*
 	 * The JH7110 only drives 8bpc, so the TMDS clock always matches the
 	 * pixel clock.
 	 */
-	cfg = inno_hdmi_phy_pre_pll_lookup(&inno->pre_pll, rate, rate);
-	if (IS_ERR(cfg))
-		return PTR_ERR(cfg);
+	ret = starfive_hdmi_phy_pre_pll_cfg(inno, rate, parent_rate, &cfg);
+	if (ret)
+		return ret;
 
-	dev_dbg(inno->dev, "%s rate %lu tmdsclk %lu\n",
-		__func__, rate, cfg->tmdsclock);
+	dev_dbg(inno->dev, "%s rate %lu tmdsclk %lu fracdiv %#x\n",
+		__func__, rate, cfg.tmdsclock, cfg.fracdiv);
 
 	inno_hdmi_phy_pre_pll_power_down(&inno->pre_pll, true);
-	inno_hdmi_phy_pre_pll_configure(&inno->pre_pll, cfg);
+	inno_hdmi_phy_pre_pll_configure(&inno->pre_pll, &cfg);
 	/*
 	 * Without this bit the pre-PLL output wanders in fractional mode, and
 	 * the sink drops the link every few seconds. It is always set by
@@ -367,7 +431,7 @@ static int starfive_hdmi_phy_power_on(struct phy *phy)
 {
 	struct starfive_hdmi_phy *inno = phy_get_drvdata(phy);
 	const struct post_pll_config *cfg = NULL;
-	const struct inno_hdmi_phy_pre_pll_config *pre_cfg;
+	struct inno_hdmi_phy_pre_pll_config pre_cfg;
 	unsigned long tmdsclock;
 	u8 reg_1ad_value;
 	u8 reg_1aa_value;
@@ -377,13 +441,14 @@ static int starfive_hdmi_phy_power_on(struct phy *phy)
 	int ret;
 
 	tmdsclock = clk_hw_get_rate(&inno->hw);
-	pre_cfg = inno_hdmi_phy_pre_pll_lookup(&inno->pre_pll, tmdsclock,
-					       tmdsclock);
-	if (IS_ERR(pre_cfg)) {
+	ret = starfive_hdmi_phy_pre_pll_cfg(inno, tmdsclock,
+					    clk_get_rate(inno->refoclk),
+					    &pre_cfg);
+	if (ret) {
 		dev_err(inno->dev, "no pre-PLL config for current pixel clock\n");
-		return PTR_ERR(pre_cfg);
+		return ret;
 	}
-	tmdsclock = pre_cfg->tmdsclock;
+	tmdsclock = pre_cfg.tmdsclock;
 
 	/* Find Post-PLL config */
 	for (i = 0; i < ARRAY_SIZE(post_pll_cfg_table); i++) {
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
