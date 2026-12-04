Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AD0606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 00:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AIU1V92y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=PBVZkPWy;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=qmeAdf1I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:Message-Id:Date:
	MIME-Version:Cc:To:Subject:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=haCu4yrmk03ZAsQSwO+1wRIGwdoyjsOsrgRlumbtz7Q=; b=AIU1V92yPolEB1alD4RPAuv0nH
	WGU98NQABBumchLnlRXgJlmxkV8/h0D8VctoBIZj9BvqhvRQ9C1gItjBNGxSEPYG7ewIbGzd7mVo1
	LHDX5xK0AfuyO3YHyFMkO83mpAQHpEcr70d0ll78EzFqXqxXLEyh0yuKOqnKsWaGIs/uSY+7WEDdr
	xRShfdwnuafNCDFvnb9hkvR1IWR1/BNqATEZxvBsxFzGL7y6fYS0T5ycNF0OiIfIM5ScZrr33nG03
	AH3QnT4BUPblwuRIdWA1jFoDdGHnZade3EZ3AGpB6Gqx/HuMlGJi3IMHKuqSDx0FOIW6ZNiY/dmPx
	k2hFIK7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZH01-0000000GEbA-3Bk1;
	Fri, 04 Dec 2026 00:18:05 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGzk-0000000GEMT-2mPK
	for linux-riscv@bombadil.infradead.org;
	Fri, 04 Dec 2026 00:17:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=References:In-Reply-To:Message-Id:Date
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Cc:To:Subject:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=au+n+/YsqqjXM9RH5oxhe/9z0bvoIcND9LmxWsKfd38=; b=PBVZkPWyvRQN03Y//7Nva0aICs
	ffPMnv/RXaEwnbLyhIdfCgUxUY0Z5eK3KV8KK99mRTIu45xuU2MLbjERyaygns5Tgz3U/u/nTL6HZ
	la2rFH5kb0gwmfOzRNoxAvslx8qutO1L04DSqWaIy/unz32Ks6P9qYSOtVxRp/6bz8E8osal+DRBN
	Mu7i1QT4V3+68bDpC54Ri69DAM2pOqlg8sYazCKrpzxizV9gGME1JTcuq7LYyEkhtDc8FE96fXhNO
	WE6NUlXXZDLJKep4pXstJniqmTMKmfMOVl7d5QVcIug+mU8TSPUPcSlvRHgJSTxjkYfbAqNFEmXW+
	iIVhAzCA==;
Received: from out-39.mta1.migadu.com ([2001:41d0:203:375::27] helo=mta1.migadu.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGzg-0000000Dmh7-0n7B
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 00:17:47 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=zyuby3buE3YpVUuVZzkZac0YYLmQp9ovXqqhH857DLI=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343460; v=1; x=1796948260;
 b=qmeAdf1Ix8ZhnqPYK1UFru2xRChQCoz1Qq0HZwKBbyjhgkaAp/UU7z6XAik4lGRooqBFaMTB
 cO4TYiOW08SSyd5npG1emDiV01cuvbjxiKwHxZmOpeYfg92/pStEZH47PCg2JcOwhVMuARPeHaq
 HklfdS0CVXpIHLPVvwjNWqy4VUMPtplZmpypwkYmCJ592zKWZMyfLH+lSIdQkkwJzz+QqzX8lFC
 1Fc2Mq9M/5u5R/ADqmGMpX+qZlzPTnvoNQjOZW4DxW4BfDOJ8ivEtI4P4eqtA2V1qn0IMaLUOiQ
 KijXPClsBwolE1gaabyatrOKe/Xo0cHnfXmkK0rwyWTOA==
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id a02a8daa7a84db39;
	Fri, 04 Dec 2026 00:17:40 +0000
X-Mizu-Trace-ID: a02a8daa7a84db39
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 07/11] clk: clps711x: Assign .num before accessing .hws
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
Date: Thu, 03 Dec 2026 16:15:45 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-7-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_001744_317224_FA68F607 
X-CRM114-Status: GOOD (  10.23  )
X-Spam-Score: -0.2 (/)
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

hws[] is annotated with __counted_by(num), but clps711x_clk_init_dt()
fills it before it sets num. The count is still zero with Clang 20 and
21, where kzalloc_flex() does not set it, and on v6.6 to v6.19, which
use kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS reports
the accesses and CONFIG_UBSAN_TRAP makes the first one trap during boot.

Set num right after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/clk-clps711x.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/clk-clps711x.c b/drivers/clk/clk-clps711x.c
index 27a57a9b3cb34..e2185b3daac99 100644
--- a/drivers/clk/clk-clps711x.c
+++ b/drivers/clk/clk-clps711x.c
@@ -57,6 +57,7 @@ static void __init clps711x_clk_init_dt(struct device_node *np)
 				    CLPS711X_CLK_MAX);
 	BUG_ON(!clps711x_clk);
 
+	clps711x_clk->clk_data.num = CLPS711X_CLK_MAX;
 	spin_lock_init(&clps711x_clk->lock);
 
 	/* Read PLL multiplier value and sanity check */
@@ -139,7 +140,6 @@ static void __init clps711x_clk_init_dt(struct device_node *np)
 			pr_err("clk %i: register failed with %ld\n",
 			       tmp, PTR_ERR(clps711x_clk->clk_data.hws[tmp]));
 
-	clps711x_clk->clk_data.num = CLPS711X_CLK_MAX;
 	of_clk_add_hw_provider(np, of_clk_hw_onecell_get,
 			       &clps711x_clk->clk_data);
 }

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
