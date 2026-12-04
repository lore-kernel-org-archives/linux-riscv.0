Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70327606A32D
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 00:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H18MTyz7;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=G9xTRM7u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:Message-Id:Date:
	MIME-Version:Cc:To:Subject:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HD6BBUmoeQIciA+Gr5VB0d4AniqDxrFk+VhHEIqb4eQ=; b=H18MTyz7jwW3P7r4O4KgeYB6S0
	reFLC/OcAOyXYZkJQ82jQ3cQbYrkZtdAKfG4709vwnr6Al3QOD/+OZiIhJTLA97efppTWtawB717U
	ZtcuMS5izDZM1VzLuRSf9jng32mLCA8TFrix+VeGuTKjny2ClD2Kqd9pcQXTzrjdMaQR/xtDEvY6B
	8rvUI1WkIWpRVxDas5u5YJNJIjaXGB7dgFREui/u47lDcCoJdR7fQG8UQ3wfNVZybsIJP99415TSP
	nkl2NHQKx+6DaN1mPWBQ2ITb7zQQ+uIEgZ1lZVgt6TQmJc4SWsdqM3B/XKWUjE/4A9UzIooaRq1O3
	5qEuZL0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGz3-0000000GDnq-2qrx;
	Fri, 04 Dec 2026 00:17:09 +0000
Received: from out-100.mta0.migadu.com ([2001:41d0:1004:224b::64] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGyx-0000000GDm4-0NPy
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 00:17:03 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=n8fAEwU/+V0+M4oOQiC6AP5vWDMrNoYiY/0fH+eOEuY=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343416; v=1; x=1796948216;
 b=G9xTRM7uTDUn/AISk2qpP1cgSaoSPjqnnC99hB8hi8F6xQHwaLLbFdpBTeRRCHcpo0W0bZwe
 QADVyo5VGc+JPwQAoycRL8CZq8dK3E610qakPK8nlv1I8Fti5bWMQBNxoBJsPqyFMg4LVxT7WPu
 kl46MbPSLhOHM7tAn1/YsxaNYV5FCKI1GJgwDwAKGxN4lUy9ir0Z6+n2wxh0NTINLiIOLjdgLMw
 B4O7awbUgmbBiFQESFSCUx+Njjl9VD1QFh+Ixj+spnhW9bwCn7CLfE2V6W+KE3aLfomfz2YSBm7
 yo+rKKszRDjP1gkalce6D2QGOh0p6tbkxph87tuYh9fsQ==
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 1b67959b15b3f755;
	Fri, 04 Dec 2026 00:16:56 +0000
X-Mizu-Trace-ID: 1b67959b15b3f755
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 01/11] clk: anlogic: Assign .num before accessing .hws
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
 Changhuang Liang <changhuang.liang@starfivetech.com>
X-Mailer: b4 0.15.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 03 Dec 2026 16:15:39 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-1-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_161701_213645_09870650 
X-CRM114-Status: GOOD (  10.17  )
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

hws[] is annotated with __counted_by(num), but dr1_cru_clk_register()
fills it before it sets num. With Clang 20 and 21, devm_kzalloc_flex()
leaves num at zero. CONFIG_UBSAN_BOUNDS then reports the accesses and
CONFIG_UBSAN_TRAP makes the first one trap during probe.

Set num right after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: c4e2f5e69ba4 ("clk: anlogic: add cru support for Anlogic DR1V90 SoC")
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/anlogic/cru_dr1.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/anlogic/cru_dr1.c b/drivers/clk/anlogic/cru_dr1.c
index 478a52d5fa36c..b4ab385455e8b 100644
--- a/drivers/clk/anlogic/cru_dr1.c
+++ b/drivers/clk/anlogic/cru_dr1.c
@@ -187,6 +187,8 @@ int dr1_cru_clk_register(struct device *dev, void __iomem *base,
 	if (!priv)
 		return -ENOMEM;
 
+	priv->num = nr_clks;
+
 	for (i = 0; i < nr_clks; i++) {
 		const struct cru_clk *clk = &clks[i];
 
@@ -200,8 +202,6 @@ int dr1_cru_clk_register(struct device *dev, void __iomem *base,
 		priv->hws[i] = clk->hw;
 	}
 
-	priv->num = nr_clks;
-
 	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, priv);
 	if (ret)
 		dev_err(dev, "failed to add clock hardware provider\n");

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
