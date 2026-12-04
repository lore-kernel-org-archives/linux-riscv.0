Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8BD606A32D
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 00:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dVGEXyHV;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=tDoVe+HE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:Message-Id:Date:
	MIME-Version:Cc:To:Subject:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wmysUaqaOsh5TOHyNXg3iSJ623GoyeRLtqvH5omlHX0=; b=dVGEXyHV2M0VdNQEXsQ2REcf2G
	4X20qf+XQCuwVcdy+PsK18PfJhtF/0l28e0pTiXVI/B++WH8cRSlaUelz7Xj6iDG7jmlcuSjBSl4j
	GenxfEDWtUlNGAjbNKWH+GnJbgNV8SKjs8dJ85MZVGLGuo2//AxkFjp7Pw4FpbOpttdfC3kZX8g1u
	OvZxWNo8mkjVMkqYufr1nKOFltC/HfRdDxOGTN3GeIc9CKra+WGd23E03P0rms0JatnbX+cZvAVIJ
	NtMBcIvz2jBtylQzgP81cPn0u2MjHPKNcTbKXwqtYrc2go3Amo3cMWi1SVKoyifkDj04qnD2MKW7I
	LGIu5Pjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGzb-0000000GEET-25uW;
	Fri, 04 Dec 2026 00:17:42 +0000
Received: from out-29.mta1.migadu.com ([2001:41d0:203:375::1d] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGzV-0000000GE57-0NHn
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 00:17:38 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=yFAPeB+5AFkm0K4xbtFSnTSjDK5EnnzKR0ke9yqXooY=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343451; v=1; x=1796948251;
 b=tDoVe+HEYbvGJY2AZweySbz7DPTLQrNvSO+uvrdLKAJ/4fHAT6BCB1MWjQQi6HKsatyhS7o7
 d43ciGlfJVHMu+daRDjIYws48cVP+3+zrmULjSfGZAzsOMtBr2wcfAcw1VQ5wLMsNpOn6TpVZiY
 upjowFDjBwJFMeBoeHPMkVfdT2oWcgLDimDxdoQfs1Y277bCSeT4MXfRn4cVANiW0KLyYQJKrK8
 eeBQ4f2D5AOuYQBtHa+Cwy4r7ugcmNqi45Qxw6NM/pXK9N807FRiyOtekFz+Vu+3aHwqBHSwSYn
 PNKXFDD/DGm+qFvIIjhPkRs8cMBeH4G2cGiGUZX4YffiQ==
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id b10ec1d39e9f9b4c;
	Fri, 04 Dec 2026 00:17:31 +0000
X-Mizu-Trace-ID: b10ec1d39e9f9b4c
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 06/11] clk: clocking-wizard: Assign .num before accessing
 .hws
To: Junhui Liu <junhui.liu@pigmoral.tech>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
 Michal Simek <michal.simek@amd.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Emil Renner Berthing <kernel@esmil.dk>, 
 Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, 
 Kees Cook <kees@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
 linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, 
 Changhuang Liang <changhuang.liang@starfivetech.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 03 Dec 2026 16:15:44 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-6-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_161737_024006_6D1263E3 
X-CRM114-Status: UNSURE (   9.91  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hws[] is annotated with __counted_by(num), but
clk_wzrd_register_output_clocks() fills it before clk_wzrd_probe() sets
num. The count is still zero with Clang 20 and 21, where
devm_kzalloc_flex() does not set it, and on v6.13 to v7.3, which use
devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS reports
the accesses and CONFIG_UBSAN_TRAP makes the first one trap during
probe. Nodes with xlnx,static-config do not reach this code.

Set num right after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: bb487924b161 ("clk: clocking-wizard: use newer clk_hw API")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/xilinx/clk-xlnx-clock-wizard.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/xilinx/clk-xlnx-clock-wizard.c b/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
index 9f8830b40122a..d1e9b11da2011 100644
--- a/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
+++ b/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
@@ -1302,6 +1302,7 @@ static int clk_wzrd_probe(struct platform_device *pdev)
 				     nr_outputs);
 	if (!clk_wzrd)
 		return -ENOMEM;
+	clk_wzrd->clk_data.num = nr_outputs;
 	platform_set_drvdata(pdev, clk_wzrd);
 
 	clk_wzrd->base = devm_platform_ioremap_resource(pdev, 0);
@@ -1337,7 +1338,6 @@ static int clk_wzrd_probe(struct platform_device *pdev)
 		if (ret)
 			return ret;
 
-		clk_wzrd->clk_data.num = nr_outputs;
 		ret = devm_of_clk_add_hw_provider(&pdev->dev, of_clk_hw_onecell_get,
 						  &clk_wzrd->clk_data);
 		if (ret) {

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
