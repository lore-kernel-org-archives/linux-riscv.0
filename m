Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8249E606A32C
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 00:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qY1iXfgS;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=FkgzVGo/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:Message-Id:Date:
	MIME-Version:Cc:To:Subject:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ebf+0t+hhZqpQk5kAQLEB2Qw56gAYKMjfIS+GXWik9M=; b=qY1iXfgSMzHkc1ZAzT9XkJ/AZS
	XoAoR2kTOIlK2tCcV/YtPvPCOKukMT8CSCXewJIK6vk0eewQVDEEQd71RHcAeg25lhWNo1yIU54I9
	nq3jddKcgM87TPKQZat2QlbJi7fbbCIhTa71aMOdlKAkROaufbR73r58JJ9sPujDYlr9tBVomhHeF
	BGmJ5VDh/41+0UP3kROTmGE/HhHvMIaLY+o9wgng10dZ7bAKwHulr6Dov001hqbf1M13eexbXJRSC
	AUNi15MWMq4Yn32v4YeJ6dCNUTQjONet26msB80T04wHimEzqQsrL9CNWtM/yH1jaQhOZ23XYupFK
	cfwZIyGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZH08-0000000GEj5-2Zdb;
	Fri, 04 Dec 2026 00:18:31 +0000
Received: from out-138.mta0.migadu.com ([2001:41d0:1004:224b::8a] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGzo-0000000GEPZ-1BPL
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 00:17:56 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=/pHEUlL2foNjNj9wgzBoEUFJPgxzMyMm8VoOIVSJ3rk=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343470; v=1; x=1796948270;
 b=FkgzVGo/CJP6KNEsZlkuhaIHpxVhW21tCnr7ywmbxEwmzDQcUR+njuDxK1oYMCu4yb9ToZpc
 8bAyFe9TjZxwSkBgJ217Z1M048bEERZ6/aph85ZrnISiuwlI0TmH4mxnu2AZTjsr1DQcvqw09aC
 aRYCKeOC6BmDA4TxvlM86dzEYunTyxOkEH3hp2CmMNROsx2oUek7hOKyanEcslAo0UwZqsJQrvT
 BsxCY0kdQOeAPfhYtXnlOLpOA4DDcInTzZ0XGOZVfFXP/FOmXwSBcHrYoilLDQM+4fJQhjIfqwx
 iD5kQd9lnMtld9GDbiuL/EDw2GdSfnULZqcpY3qSADooA==
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id c68dabab95fe6c64;
	Fri, 04 Dec 2026 00:17:50 +0000
X-Mizu-Trace-ID: c68dabab95fe6c64
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 09/11] clk: bm1880: Size .hws by the highest clock id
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
Date: Thu, 03 Dec 2026 16:15:47 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-9-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_161754_995152_1FC87EA2 
X-CRM114-Status: UNSURE (   9.48  )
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

bm1880_clk_probe() sizes hws[] by the sum of the five clock tables, but
the array is indexed by clock id. The sum is 68 while the ids in the
tables run from 1 to 68. BM1880_CLK_AXI6 is stored one element past the
end of hws[], which CONFIG_UBSAN_BOUNDS can report, and
of_clk_hw_onecell_get() rejects its index.

Size hws[] by the highest clock id plus one. Keep that count in the
driver rather than use BM1880_NR_CLKS from the binding header, as in
commit 26ec588063d9 ("clk: nuvoton: ma35d1: Keep the clock count in the
driver").

Found by an LLM-assisted review of __counted_by users.

Fixes: 1ab4601da55b ("clk: Add common clock driver for BM1880 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/clk-bm1880.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/clk-bm1880.c b/drivers/clk/clk-bm1880.c
index da8ff672ee0f9..dc13d90bdd919 100644
--- a/drivers/clk/clk-bm1880.c
+++ b/drivers/clk/clk-bm1880.c
@@ -53,6 +53,8 @@
 #define BM1880_CLK_DIV27	0xac
 #define BM1880_CLK_DIV28	0xb0
 
+#define BM1880_CLK_COUNT	(BM1880_CLK_AXI6 + 1)
+
 #define to_bm1880_pll_clk(_hw) container_of(_hw, struct bm1880_pll_hw_clock, hw)
 #define to_bm1880_div_clk(_hw) container_of(_hw, struct bm1880_div_hw_clock, hw)
 
@@ -883,11 +885,7 @@ static int bm1880_clk_probe(struct platform_device *pdev)
 	if (IS_ERR(sys_base))
 		return PTR_ERR(sys_base);
 
-	num_clks = ARRAY_SIZE(bm1880_pll_clks) +
-		   ARRAY_SIZE(bm1880_div_clks) +
-		   ARRAY_SIZE(bm1880_mux_clks) +
-		   ARRAY_SIZE(bm1880_composite_clks) +
-		   ARRAY_SIZE(bm1880_gate_clks);
+	num_clks = BM1880_CLK_COUNT;
 
 	clk_data = devm_kzalloc_flex(dev, *clk_data, hw_data.hws, num_clks);
 	if (!clk_data)

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
