Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA73606A690
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 12:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dH8w+0uc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SinGjqYo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fADSIaQZ1PFhCByXwHWkg2+LEB3i23vH4A/24mGD20k=; b=dH8w+0uceq011Gv3ll/hgNaxDx
	bbqRlDWUu2KwvP5obVSZWQTU0u3RLecmPBDAS2ZMa/yM5kRRUlRNdyclqiviyyxQ/Hlf2/JJf+g4L
	QhY2dl5QNU/vFa0nERBVKQ9h34/zHdHD00kGaD0+on0Jr0aAzcbS0N8vd7+IKSn2eRFrRjSP7kI01
	qmFSbZpUGjqSok4e+GL5uj0fEqBgkof29F3KOJCadOMiobYzFNWEhp/mjTogCbaXkSuxcXYXFUaCn
	NbyK+nceVKksyfT/O2jqcgbWVZczupZ/rK7hn+DzTcRi9q6pVpficsemRe7zNMqO6sAa53aaVLPIX
	B2jW31dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoRf-0000000DlCG-2v19;
	Wed, 16 Dec 2026 12:49:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoRZ-0000000Dl6z-3DRK
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 12:49:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A204145A37;
	Wed, 16 Dec 2026 12:49:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797425357;
	b=2yvkw2GWMiNKMOAQswaP0Wyxsp0+SDoQ3ysbjy4Ctkg/dBiJLcXATD20zXyqn0ITZv18
	 5URZamvq0uborUYklZu5zvqj7cGcIYK4IU4CUpfLMZqa6dFu9bVqehlAwj5NN6FBoa3eo
	 fPtB3t/yK3YhGIrmPhDez1+XQioOvqmDLJXgo35Ij7n/LsfUFsVT9BgCJceOe37pxfh+p
	 3VIBwEMyOFpSZeTBg7JpVKf2rq+/rueIY1GU4UJLrG+PN1gyE326EUEysIBO+IJEmWVJM
	 5Tw1NKZzVK1AnxuM21uJaIzgwdlLprT9EESYC6fpO0CQDNWpklc80dR82ypz0a1AdHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425357;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jILHkLAhhjM1YOWcIZDy6t+V2o8B/O9kOHkMBDVUq6w=;
	b=lcTOJv7sfFKWv7Aoujv2yToGwHgEWecLEs5/kQDWGCXNGGR0Z4LPRHfeAi4Jz0CHw+xI
	 dAOdCSYprTjHZApfEsiZzVAc9zhfXEhbWXmj9QjOg/9hLFf/DCSb4w/wdFrwLEE0/yeE+
	 NaMLwx32Yt2R5S/d+N+895lDHOm4SEx2i+heYxN+c+aj0pT5NJc6GTM32fLlC3dHr8jLv
	 kAdeN2LgbMLiQAWEZOSYHmpe57k1Iud4wpuFEYoWEvGrI8ArAgkI+3bEc0AGyey4pSgto
	 jYhhAPVZWpMB/i8PsBNGXsZkHm5p0ijQaWtaDgqswhItnJdOnuuukEgft5XS7t0a/+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F9F81F00936;
	Wed, 16 Dec 2026 12:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425357;
	bh=jILHkLAhhjM1YOWcIZDy6t+V2o8B/O9kOHkMBDVUq6w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SinGjqYoWm8muE1ZDXsD/Pa49QJeTIGRn5NpaQ49QQYK7y46Xl+x0g5XVr7DrwjJg
	 7PzIZslMZ0v5E5zHHUUw0iR95N4LP0qCuGgWNMO/FNP3//cSEUiPwLmpq2XFIh9cNU
	 pqhYGVJi12QEMJaTKTUkK/odW1rJRqgKXe0Nn84t4KO/Cj+6GuDk2jQFoVIYOX3RU2
	 i03dymreUiDevh4GWsgrqxF68xAVBVTvOOra6mvnlP5gGkUOFJjatpgyDj+t6HT7FK
	 /li5W75GNb6C8NBnnRjQKBpnVEfd6oANNwmfLwJB/5kzXHxlL5Ki6+3TVZ/6mzx7t5
	 ozljaAj3xDm3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1B59A546B9;
	Wed, 16 Dec 2026 12:49:14 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Wed, 16 Dec 2026 20:45:38 +0800
Subject: [PATCH 05/12] clk: sophgo: sg2042: Keep registered clocks local to
 each controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-sg2042-pisces-v1-5-f0466c2bda53@iscas.ac.cn>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
In-Reply-To: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Chao Wei <chao.wei@sophgo.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Richard Cochran <richardcochran@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797425350; l=15882;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=xYMC1/e29DMeTe7lNDiZDH7gDb7g5EzDjX6VwEMCvt0=;
 b=ru92qJ+Pu409KCygfV9uOHPQUcMp3CL1OMoVD/WfitaZ18GEwRlOqEPMFHlZlQO7PumD9KcWx
 Xy9DGYiu3/dBwcEEJHNUtUkIvwBz5OoB7kluVzl40BWzUhgfHvdp/cb
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: gaohan@iscas.ac.cn
Cc: devicetree@vger.kernel.org, linux-pci@vger.kernel.org, Chen Wang <unicorn_wang@outlook.com>, Han Gao <rabenda.cn@gmail.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, sophgo@lists.linux.dev, Yao Zi <me@ziyao.cc>, Han Gao <gaohan@iscas.ac.cn>, linux-riscv@lists.infradead.org, linux-clk@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

The clock core clears hw->init at registration. Registering the static
PLL and divider clocks a second time therefore exposes a NULL init
pointer. Copy the templates for each device.

Resolve local parents in the provider's onecell array. This also
removes the shared parent pointers updated by probe. Keep firmware
inputs and the existing clock tables unchanged.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/clk/sophgo/clk-sg2042-clkgen.c | 171 ++++++++++++++++-----------------
 drivers/clk/sophgo/clk-sg2042-pll.c    |  23 +++--
 2 files changed, 96 insertions(+), 98 deletions(-)

diff --git a/drivers/clk/sophgo/clk-sg2042-clkgen.c b/drivers/clk/sophgo/clk-sg2042-clkgen.c
index 8a381dca24eadcf88c4d933e51967d9e13815249..31bb65274e701aa38c19f9d6ae78bd73e39a227b 100644
--- a/drivers/clk/sophgo/clk-sg2042-clkgen.c
+++ b/drivers/clk/sophgo/clk-sg2042-clkgen.c
@@ -72,6 +72,7 @@
  * struct sg2042_divider_clock - Divider clock
  * @hw:			clk_hw for initialization
  * @id:			used to map clk_onecell_data
+ * @parent_id:		local clock ID for a gate or mux parent
  * @reg:		used for readl/writel.
  *			**NOTE**: DIV registers are ALL in CLOCK!
  * @lock:		spinlock to protect register access, modification of
@@ -97,6 +98,7 @@ struct sg2042_divider_clock {
 	struct clk_hw hw;
 
 	unsigned int id;
+	unsigned int parent_id;
 
 	void __iomem *reg;
 	/* protect register access */
@@ -116,6 +118,7 @@ struct sg2042_divider_clock {
  * struct sg2042_gate_clock - Gate clock
  * @hw:			clk_hw for initialization
  * @id:			used to map clk_onecell_data
+ * @parent_id:		local clock ID for a gate or mux parent
  * @offset_enable:	offset of gate enable registers
  * @bit_idx:		which bit in the register controls gating of this clock
  */
@@ -123,6 +126,7 @@ struct sg2042_gate_clock {
 	struct clk_hw hw;
 
 	unsigned int id;
+	unsigned int parent_id;
 
 	u32 offset_enable;
 	u8 bit_idx;
@@ -265,8 +269,8 @@ static const struct clk_ops sg2042_clk_divider_ro_ops = {
 /*
  * Clock initialization macro naming rules:
  * FW: use CLK_HW_INIT_FW_NAME
- * HW: use CLK_HW_INIT_HW
- * HWS: use CLK_HW_INIT_HWS
+ * HW: the parent is a divider template
+ * HWS: use the parent ID in the local provider's hws array
  * RO: means Read-Only
  */
 #define SG2042_DIV_FW(_id, _name, _parent,				\
@@ -337,9 +341,9 @@ static const struct clk_ops sg2042_clk_divider_ro_ops = {
 		       _r_ctrl, _shift, _width,				\
 		       _div_flag, _initval) {				\
 		.id = _id,						\
-		.hw.init = CLK_HW_INIT_HWS(				\
+		.parent_id = _parent,					\
+		.hw.init = CLK_HW_INIT_NO_PARENT(			\
 				_name,					\
-				_parent,				\
 				&sg2042_clk_divider_ops,		\
 				0),					\
 		.offset_ctrl = _r_ctrl,					\
@@ -353,9 +357,9 @@ static const struct clk_ops sg2042_clk_divider_ro_ops = {
 			  _r_ctrl, _shift, _width,			\
 			  _div_flag, _initval) {			\
 		.id = _id,						\
-		.hw.init = CLK_HW_INIT_HWS(				\
+		.parent_id = _parent,					\
+		.hw.init = CLK_HW_INIT_NO_PARENT(			\
 				_name,					\
-				_parent,				\
 				&sg2042_clk_divider_ro_ops,		\
 				0),					\
 		.offset_ctrl = _r_ctrl,					\
@@ -368,9 +372,9 @@ static const struct clk_ops sg2042_clk_divider_ro_ops = {
 #define SG2042_GATE_HWS(_id, _name, _parent, _flags,	\
 			_r_enable, _bit_idx) {		\
 		.id = _id,				\
-		.hw.init = CLK_HW_INIT_HWS(		\
+		.parent_id = _parent,					\
+		.hw.init = CLK_HW_INIT_NO_PARENT(	\
 				_name,			\
-				_parent,		\
 				NULL,			\
 				_flags),		\
 		.offset_enable = _r_enable,		\
@@ -418,15 +422,15 @@ static const struct clk_ops sg2042_clk_divider_ro_ops = {
  * from top to bottom, from upstream to downstream. Read TRM for details.
  */
 
-/* updated during probe/registration */
-static const struct clk_hw *clk_gate_ddr01_div0[] = { NULL };
-static const struct clk_hw *clk_gate_ddr01_div1[] = { NULL };
-static const struct clk_hw *clk_gate_ddr23_div0[] = { NULL };
-static const struct clk_hw *clk_gate_ddr23_div1[] = { NULL };
-static const struct clk_hw *clk_gate_rp_cpu_normal_div0[] = { NULL };
-static const struct clk_hw *clk_gate_rp_cpu_normal_div1[] = { NULL };
-static const struct clk_hw *clk_gate_axi_ddr_div0[] = { NULL };
-static const struct clk_hw *clk_gate_axi_ddr_div1[] = { NULL };
+/* Local parent IDs */
+#define clk_gate_ddr01_div0		GATE_CLK_DDR01_DIV0
+#define clk_gate_ddr01_div1		GATE_CLK_DDR01_DIV1
+#define clk_gate_ddr23_div0		GATE_CLK_DDR23_DIV0
+#define clk_gate_ddr23_div1		GATE_CLK_DDR23_DIV1
+#define clk_gate_rp_cpu_normal_div0	GATE_CLK_RP_CPU_NORMAL_DIV0
+#define clk_gate_rp_cpu_normal_div1	GATE_CLK_RP_CPU_NORMAL_DIV1
+#define clk_gate_axi_ddr_div0		GATE_CLK_AXI_DDR_DIV0
+#define clk_gate_axi_ddr_div1		GATE_CLK_AXI_DDR_DIV1
 
 static const struct sg2042_gate_clock sg2042_gate_clks_level_1[] = {
 	SG2042_GATE_FW(GATE_CLK_DDR01_DIV0, "clk_gate_ddr01_div0", "dpll0",
@@ -462,7 +466,7 @@ static const struct sg2042_gate_clock sg2042_gate_clks_level_1[] = {
 
 #define DEF_DIVFLAG (CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_ALLOW_ZERO)
 
-static struct sg2042_divider_clock sg2042_div_clks_level_1[] = {
+static const struct sg2042_divider_clock sg2042_div_clks_level_1[] = {
 	SG2042_DIV_HWS_RO(DIV_CLK_DPLL0_DDR01_0,
 			  "clk_div_ddr01_0", clk_gate_ddr01_div0,
 			  R_CLKDIVREG27, 16, 5, DEF_DIVFLAG, 1),
@@ -543,11 +547,11 @@ static const struct clk_hw *clk_mux_axi_ddr_p[] = {
 	clk_div_axi_ddr_1,
 };
 
-/* Mux clocks to be updated during probe/registration */
-static const struct clk_hw *clk_mux_ddr01[] = { NULL };
-static const struct clk_hw *clk_mux_ddr23[] = { NULL };
-static const struct clk_hw *clk_mux_rp_cpu_normal[] = { NULL };
-static const struct clk_hw *clk_mux_axi_ddr[] = { NULL };
+/* Local parent IDs */
+#define clk_mux_ddr01			MUX_CLK_DDR01
+#define clk_mux_ddr23			MUX_CLK_DDR23
+#define clk_mux_rp_cpu_normal		MUX_CLK_RP_CPU_NORMAL
+#define clk_mux_axi_ddr			MUX_CLK_AXI_DDR
 
 static const struct sg2042_mux_clock sg2042_mux_clks[] = {
 	SG2042_MUX(MUX_CLK_DDR01, "clk_mux_ddr01", clk_mux_ddr01_p,
@@ -589,7 +593,7 @@ static const struct sg2042_mux_clock sg2042_mux_clks[] = {
 #define clk_div_gpio_db		(&sg2042_div_clks_level_2[21].hw)
 #define clk_div_top_axi_hsperi	(&sg2042_div_clks_level_2[22].hw)
 
-static struct sg2042_divider_clock sg2042_div_clks_level_2[] = {
+static const struct sg2042_divider_clock sg2042_div_clks_level_2[] = {
 	SG2042_DIV_HWS(DIV_CLK_FPLL_TOP_RP_CMN_DIV2,
 		       "clk_div_top_rp_cmn_div2", clk_mux_rp_cpu_normal,
 		       R_CLKDIVREG3, 16, 16, DEF_DIVFLAG, 2),
@@ -651,9 +655,9 @@ static struct sg2042_divider_clock sg2042_div_clks_level_2[] = {
 		      R_CLKDIVREG24, 16, 5, DEF_DIVFLAG, 4),
 };
 
-/* Gate clocks to be updated during probe/registration */
-static const struct clk_hw *clk_gate_rp_cpu_normal[] = { NULL };
-static const struct clk_hw *clk_gate_top_rp_cmn_div2[] = { NULL };
+/* Local parent IDs */
+#define clk_gate_rp_cpu_normal		GATE_CLK_RP_CPU_NORMAL
+#define clk_gate_top_rp_cmn_div2	GATE_CLK_TOP_RP_CMN_DIV2
 
 static const struct sg2042_gate_clock sg2042_gate_clks_level_2[] = {
 	SG2042_GATE_HWS(GATE_CLK_DDR01, "clk_gate_ddr01", clk_mux_ddr01,
@@ -803,17 +807,41 @@ static const struct sg2042_gate_clock sg2042_gate_clks_level_2[] = {
 
 static DEFINE_SPINLOCK(sg2042_clk_lock);
 
+/* Static parent_hws entries refer to divider templates. */
+static struct clk_hw *sg2042_div_hw(struct sg2042_clk_data *data, const struct clk_hw *hw)
+{
+	return data->onecell_data.hws[to_sg2042_clk_divider(hw)->id];
+}
+
 static int sg2042_clk_register_divs(struct device *dev,
 				    struct sg2042_clk_data *clk_data,
-				    struct sg2042_divider_clock div_clks[],
+				    const struct sg2042_divider_clock div_clks[],
 				    int num_div_clks)
 {
-	struct sg2042_divider_clock *div;
+	struct sg2042_divider_clock *divs, *div;
 	struct clk_hw *hw;
 	int i, ret = 0;
 
+	divs = devm_kmemdup_array(dev, div_clks, num_div_clks, sizeof(*div_clks), GFP_KERNEL);
+	if (!divs)
+		return -ENOMEM;
+
 	for (i = 0; i < num_div_clks; i++) {
-		div = &div_clks[i];
+		struct clk_init_data init = *div_clks[i].hw.init;
+		const struct clk_hw *parent;
+
+		div = &divs[i];
+		if (!init.parent_data) {
+			if (init.parent_hws)
+				parent = sg2042_div_hw(clk_data, init.parent_hws[0]);
+			else
+				parent = clk_data->onecell_data.hws[div->parent_id];
+			if (!parent)
+				return -EINVAL;
+			init.parent_hws = &parent;
+			init.num_parents = 1;
+		}
+		div->hw.init = &init;
 
 		if (div->div_flags & CLK_DIVIDER_HIWORD_MASK) {
 			if (div->width + div->shift > 16) {
@@ -829,7 +857,7 @@ static int sg2042_clk_register_divs(struct device *dev,
 		hw = &div->hw;
 		ret = devm_clk_hw_register(dev, hw);
 		if (ret) {
-			pr_err("failed to register clock %s\n", div->hw.init->name);
+			pr_err("failed to register clock %s\n", init.name);
 			break;
 		}
 
@@ -849,13 +877,22 @@ static int sg2042_clk_register_gates(struct device *dev,
 	int i, ret = 0;
 
 	for (i = 0; i < num_gate_clks; i++) {
+		const struct clk_hw *parent;
+
 		gate = &gate_clks[i];
+		if (gate->hw.init->parent_hws)
+			parent = sg2042_div_hw(clk_data, gate->hw.init->parent_hws[0]);
+		else
+			parent = clk_data->onecell_data.hws[gate->parent_id];
+		if (!parent)
+			return -EINVAL;
+
 		hw = __devm_clk_hw_register_gate
 			(dev,
 			 NULL,
 			 gate->hw.init->name,
 			 NULL,
-			 gate->hw.init->parent_hws[0],
+			 parent,
 			 NULL,
 			 gate->hw.init->flags,
 			 clk_data->iobase + gate->offset_enable,
@@ -869,16 +906,6 @@ static int sg2042_clk_register_gates(struct device *dev,
 		}
 
 		clk_data->onecell_data.hws[gate->id] = hw;
-
-		/* Updated some clocks which take the role of parent */
-		switch (gate->id) {
-		case GATE_CLK_RP_CPU_NORMAL:
-			*clk_gate_rp_cpu_normal = hw;
-			break;
-		case GATE_CLK_TOP_RP_CMN_DIV2:
-			*clk_gate_top_rp_cmn_div2 = hw;
-			break;
-		}
 	}
 
 	return ret;
@@ -911,34 +938,6 @@ static int sg2042_clk_register_gates_fw(struct device *dev,
 		}
 
 		clk_data->onecell_data.hws[gate->id] = hw;
-
-		/* Updated some clocks which take the role of parent */
-		switch (gate->id) {
-		case GATE_CLK_DDR01_DIV0:
-			*clk_gate_ddr01_div0 = hw;
-			break;
-		case GATE_CLK_DDR01_DIV1:
-			*clk_gate_ddr01_div1 = hw;
-			break;
-		case GATE_CLK_DDR23_DIV0:
-			*clk_gate_ddr23_div0 = hw;
-			break;
-		case GATE_CLK_DDR23_DIV1:
-			*clk_gate_ddr23_div1 = hw;
-			break;
-		case GATE_CLK_RP_CPU_NORMAL_DIV0:
-			*clk_gate_rp_cpu_normal_div0 = hw;
-			break;
-		case GATE_CLK_RP_CPU_NORMAL_DIV1:
-			*clk_gate_rp_cpu_normal_div1 = hw;
-			break;
-		case GATE_CLK_AXI_DDR_DIV0:
-			*clk_gate_axi_ddr_div0 = hw;
-			break;
-		case GATE_CLK_AXI_DDR_DIV1:
-			*clk_gate_axi_ddr_div1 = hw;
-			break;
-		}
 	}
 
 	return ret;
@@ -984,18 +983,27 @@ static int sg2042_clk_register_muxs(struct device *dev,
 	int i, ret = 0;
 
 	for (i = 0; i < num_mux_clks; i++) {
+		const struct clk_hw *parents[2];
 		unsigned long flags;
+		unsigned int j;
 
 		mux = &mux_clks[i];
+		if (mux->hw.init->num_parents != ARRAY_SIZE(parents))
+			return -EINVAL;
 		flags = mux->hw.init->flags;
+		for (j = 0; j < ARRAY_SIZE(parents); j++) {
+			parents[j] = sg2042_div_hw(clk_data, mux->hw.init->parent_hws[j]);
+			if (!parents[j])
+				return -EINVAL;
+		}
 
 		hw = __devm_clk_hw_register_mux
 			(dev,
 			 NULL,
 			 mux->hw.init->name,
-			 mux->hw.init->num_parents,
+			 ARRAY_SIZE(parents),
 			 NULL,
-			 mux->hw.init->parent_hws,
+			 parents,
 			 NULL,
 			 flags & ~CLK_MUX_READ_ONLY,
 			 clk_data->iobase + mux->offset_select,
@@ -1012,22 +1020,6 @@ static int sg2042_clk_register_muxs(struct device *dev,
 
 		clk_data->onecell_data.hws[mux->id] = hw;
 
-		/* Updated some clocks which takes the role of parent */
-		switch (mux->id) {
-		case MUX_CLK_DDR01:
-			*clk_mux_ddr01 = hw;
-			break;
-		case MUX_CLK_DDR23:
-			*clk_mux_ddr23 = hw;
-			break;
-		case MUX_CLK_RP_CPU_NORMAL:
-			*clk_mux_rp_cpu_normal = hw;
-			break;
-		case MUX_CLK_AXI_DDR:
-			*clk_mux_axi_ddr = hw;
-			break;
-		}
-
 		if (!(flags & CLK_MUX_READ_ONLY)) {
 			struct sg2042_mux_notifier *notifier;
 
@@ -1038,8 +1030,7 @@ static int sg2042_clk_register_muxs(struct device *dev,
 			/* Watch the divider so changing the mux parent stays independent. */
 			notifier->hw = hw;
 			notifier->nb.notifier_call = sg2042_mux_notifier_cb;
-			ret = devm_clk_notifier_register(dev, mux->hw.init->parent_hws[0]->clk,
-							 &notifier->nb);
+			ret = devm_clk_notifier_register(dev, parents[0]->clk, &notifier->nb);
 			if (ret) {
 				pr_err("failed to register clock notifier for %s\n",
 				       mux->hw.init->name);
diff --git a/drivers/clk/sophgo/clk-sg2042-pll.c b/drivers/clk/sophgo/clk-sg2042-pll.c
index 4f2eed02eb59fdb11e7dacf702b43a1cc0270110..9f4be81bb8cf98f96f24870305b90a361c233bab 100644
--- a/drivers/clk/sophgo/clk-sg2042-pll.c
+++ b/drivers/clk/sophgo/clk-sg2042-pll.c
@@ -114,7 +114,7 @@ static inline void sg2042_pll_enable(struct sg2042_pll_clock *pll, bool en)
 					      ((value >> pll->shift_status_lock) & 0x1),
 					      0,
 					      100000))
-			pr_warn("%s not locked\n", pll->hw.init->name);
+			pr_warn("%s not locked\n", clk_hw_get_name(&pll->hw));
 
 		/* wait pll updating */
 		if (readl_poll_timeout_atomic(pll->base + R_PLL_STAT,
@@ -122,7 +122,7 @@ static inline void sg2042_pll_enable(struct sg2042_pll_clock *pll, bool en)
 					      !((value >> pll->shift_status_updating) & 0x1),
 					      0,
 					      100000))
-			pr_warn("%s still updating\n", pll->hw.init->name);
+			pr_warn("%s still updating\n", clk_hw_get_name(&pll->hw));
 
 		/* enable pll */
 		value = readl(pll->base + R_PLL_CLKEN_CONTROL);
@@ -389,7 +389,7 @@ static int sg2042_clk_pll_set_rate(struct clk_hw *hw,
 
 	ret = sg2042_get_pll_ctl_setting(&pctrl_table, rate, parent_rate);
 	if (ret) {
-		pr_warn("%s: Can't find a proper pll setting\n", pll->hw.init->name);
+		pr_warn("%s: Can't find a proper pll setting\n", clk_hw_get_name(&pll->hw));
 		goto out;
 	}
 
@@ -452,7 +452,7 @@ static const struct clk_ops sg2042_clk_pll_ro_ops = {
 		.shift_enable = _shift,					\
 	}
 
-static struct sg2042_pll_clock sg2042_pll_clks[] = {
+static const struct sg2042_pll_clock sg2042_pll_clks[] = {
 	SG2042_PLL_FW(MPLL_CLK, "mpll_clock", "cgi_main", R_MPLL_CONTROL, 0),
 	SG2042_PLL_FW_RO(FPLL_CLK, "fpll_clock", "cgi_main", R_FPLL_CONTROL, 3),
 	SG2042_PLL_FW_RO(DPLL0_CLK, "dpll0_clock", "cgi_dpll0", R_DPLL0_CONTROL, 4),
@@ -463,15 +463,22 @@ static DEFINE_SPINLOCK(sg2042_clk_lock);
 
 static int sg2042_clk_register_plls(struct device *dev,
 				    struct sg2042_clk_data *clk_data,
-				    struct sg2042_pll_clock pll_clks[],
+				    const struct sg2042_pll_clock pll_clks[],
 				    int num_pll_clks)
 {
-	struct sg2042_pll_clock *pll;
+	struct sg2042_pll_clock *plls, *pll;
 	struct clk_hw *hw;
 	int i, ret = 0;
 
+	plls = devm_kmemdup_array(dev, pll_clks, num_pll_clks, sizeof(*pll_clks), GFP_KERNEL);
+	if (!plls)
+		return -ENOMEM;
+
 	for (i = 0; i < num_pll_clks; i++) {
-		pll = &pll_clks[i];
+		struct clk_init_data init = *pll_clks[i].hw.init;
+
+		pll = &plls[i];
+		pll->hw.init = &init;
 		/* assign these for ops usage during registration */
 		pll->base = clk_data->iobase;
 		pll->lock = &sg2042_clk_lock;
@@ -479,7 +486,7 @@ static int sg2042_clk_register_plls(struct device *dev,
 		hw = &pll->hw;
 		ret = devm_clk_hw_register(dev, hw);
 		if (ret) {
-			pr_err("failed to register clock %s\n", pll->hw.init->name);
+			pr_err("failed to register clock %s\n", init.name);
 			break;
 		}
 

-- 
2.47.3



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
