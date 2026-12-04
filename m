Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DBA606A32C
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 00:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WC4LqQoA;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=IR+OcPVz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:Message-Id:Date:
	MIME-Version:Cc:To:Subject:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wBQhkDXRC1iZCVdSw89ulBxCgjEoV91sa2ydBLQHPXo=; b=WC4LqQoAEl4ub0sWGCvjFBIoig
	5cpXdv78heLNryy1QQqF71pgQMWp0Y+mMBat3ZiTNR/TaSWAlu072JsydrOJE4jL9UwVjjOvSMHpj
	3mO/Doe99RenTr2+HCkqrzE3q8jHBLYs6V9jWaAEKBTaU5Tm5YEZm58ZDBwwvsQQoHnxoJDg4aaqY
	Yu3uatA4EKzVJc0c1M5Ng+62arJc/5PysNJqihAhJPNXfdHUl8kQhckIVCiSj54f6faRIgw5BqSb5
	dvWCD+3qb5RJfUwbYNtoP0WWdo8jkYwydpbQybbMA6NXFnsOxJdbsb3WW+ixMMphEjfnIYp8iUXI+
	zqn9HIyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZH0a-0000000GEx4-1DEH;
	Fri, 04 Dec 2026 00:18:40 +0000
Received: from out-52.mta1.migadu.com ([95.215.58.52] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGzx-0000000GEWn-3CUu
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 00:18:06 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=yWPjGqK6by/9xduL1Bx+Br/dtCg1VI+8REo/r3pYBOE=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343479; v=1; x=1796948279;
 b=IR+OcPVz+YN10ht5hS7cHutFULu+BW8E4IxPZfvQamJZjF7YuA/AVuaZ3+oB35faXwjQFnaQ
 D1LN3IppRBKmUD6C/wtXnbr/5KRgX3H20G1u49NchSLnQpvwpvdtEVhrpruhKq/embJLzOPhRVa
 t7UkgD9oJXtuq2tnVSiJKDxfGxDglbEA/hBF68sIPA/hcFFbCiI+NUs2TQ2YjjJRfIb4mIXj5zh
 z7/YJnk1VfoSm8lE6PVGaFwDBHUjC8juLXr5CpDxEf9o7i1nv46qGSrmb2CnC3AYCa1XQfigjL/
 uxaul0htDXWjhvcJOu2BrMnreDlfu1PQQbRGuyfKPNjXg==
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id c609a6034af4ef88;
	Fri, 04 Dec 2026 00:17:59 +0000
X-Mizu-Trace-ID: c609a6034af4ef88
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 10/11] clk: bm1880: Assign .num before accessing .hws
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
Date: Thu, 03 Dec 2026 16:15:48 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-10-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_161805_000253_E007EB2F 
X-CRM114-Status: UNSURE (   9.39  )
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

hws[] is annotated with __counted_by(num), but bm1880_clk_probe() fills
it before it sets num. The count is still zero with Clang 20 and 21,
where devm_kzalloc_flex() does not set it, and on v6.6 to v7.3, which
use devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS
reports the accesses and CONFIG_UBSAN_TRAP makes the first one trap
during probe.

Set num before the loop that fills hws[].

Found by an LLM-assisted check of __counted_by users.

Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/clk-bm1880.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/clk/clk-bm1880.c b/drivers/clk/clk-bm1880.c
index dc13d90bdd919..e2511991eeea2 100644
--- a/drivers/clk/clk-bm1880.c
+++ b/drivers/clk/clk-bm1880.c
@@ -893,12 +893,11 @@ static int bm1880_clk_probe(struct platform_device *pdev)
 
 	clk_data->pll_base = pll_base;
 	clk_data->sys_base = sys_base;
+	clk_data->hw_data.num = num_clks;
 
 	for (i = 0; i < num_clks; i++)
 		clk_data->hw_data.hws[i] = ERR_PTR(-ENOENT);
 
-	clk_data->hw_data.num = num_clks;
-
 	bm1880_clk_register_plls(bm1880_pll_clks,
 				 ARRAY_SIZE(bm1880_pll_clks),
 				 clk_data);

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
