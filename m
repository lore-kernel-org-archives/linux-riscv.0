Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4D0606A33A
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 19:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eTSGbLhI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pHURWFN/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=/omr0XnlxU8Dg8mKZ2L8e6k//8490msAgWcPtZyEHaA=; b=eTSGbLhI2FYA12UNKRqLWZ+ZX1
	I9iA1fSipNs11/zGqStwaOc8tzUdK5CO8ydprCxQK1Rrsq8QUhd4d35s6CAZWGn4YOVVZqykvBl2/
	qEnbvwHYXkEy3lJRay8dtWhpWEBa8PpHTVX+B+2Tuk4JcT9oeG4mmDVJ2AnWXkTQh+5o0D7T3gZnY
	kaGwds32NZtYAd2smqZeA2wjROy/qcJSpMy/v4A4Eu4+dvQ8/sEgz8sRIhD1V19uEBexZQ2KtM5Qf
	wJXnmV3rXa/IG9hRuKWZ2VoWfsVqCdY0aT2BuF6Msxwd52dI3yrFC6alYaW+9tcXHwHcVpYEm/jHp
	cw0roHzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZ7O-00000001JjP-0iwC;
	Fri, 04 Dec 2026 19:38:54 +0000
Received: from mail-oo1-xc48.google.com ([2607:f8b0:4864:20::c48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZ6o-00000001Jgg-1qpB
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 19:38:53 +0000
Received: by mail-oo1-xc48.google.com with SMTP id 006d021491bc7-71be386bb06so1670581eaf.1
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 11:38:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796413094; x=1797017894; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OOX0KKXnEd5i6gOeEnOeIrpGhn1IrMdmC2gcu8tKbcE=;
        b=pHURWFN/+XH+QrSXKlu8VPchbIvX+f6f+0U2962pI6N9JYu5hIRcCviSTLilV3jBwL
         5ID2mqzYFtbghAuQyjRvTdap65fshYS/i3x0Dt6zf6RhYtYKQy3s20vBO0k1+387kLrr
         PbBwkQnUpx7kT0M2m8pZafsPEdXhLhSMSTCsWcFOQYGcAsZxryCfz2By2fiN8L7ikPXP
         SFtTGAnGrrSND40WMITjviA6vHcInngKhmQzVrzIISyyzaF0r0oD1NkWRIh2MBuL8qeC
         QSLACQL20kQgNONSjSepLwOHQSUaliqLFyPlnfJC+Cw54SGolUgNfmKoXb9/PU0mgbRQ
         CRRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413094; x=1797017894;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOX0KKXnEd5i6gOeEnOeIrpGhn1IrMdmC2gcu8tKbcE=;
        b=OaldaMdiMkygmZB0DM4JRzM0dZssQ1Ol6GP2VVrLuR/4qqgbvSrXBPRrnpBOvl5yYt
         SY3aLkowF5gBD3+yb45aK/yA8/n0E0dNGb56PAhYS3bgNB7oMIcrOeIEPZF0pTsHMKFX
         Zk+p0wJk8NSFpwVVg6IUtdCCMW9bNqCGbvjYhL97ILJU7LpRSbWWiBk78Fi6+HVAJp+P
         kQn8DWukzZQv8pi3hvvibwd3WaRTPKEQOb9RgWUuR7LjU+NDz+Fbdaf6ReIYCcrGYavL
         ul4AXcOanTp7AukXOW+JRtfghUJgbuwMuERA8TkvIlKjvA8VTcre32cOxoRSl5/hun5t
         qqAQ==
X-Forwarded-Encrypted: i=1; AL+hErECUCTtMZf4BeesziR3j8jOhcTzgO3dlQfw6fgpwn3ZvqJXbbti8oTktxz8eg9fLWszI9R2q4MleuOk5g==@lists.infradead.org
X-Gm-Message-State: APuU4Z+Qr7r3kGwbqsR///lIWqNRyAnkSvXF6poYBKhb3EWy0GfuZvmc
	edS/ZuczWcrwfRYgHrqjVJs+eaUZzzG7gyfCOUdXUB+XDSZgzz3vQMXh0jTkwhb135ddjM96Dfo
	ebaED+rZrtezEvNec93anYvIIUA==
X-Received: from iojj9.prod.google.com ([2002:a05:6602:8209:b0:9ea:3f2b:3781])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c74b:b0:71a:ee17:febc with SMTP id 006d021491bc7-71bf20a00b1mr2060632eaf.76.1796413093818;
 Fri, 04 Dec 2026 11:38:13 -0800 (PST)
Date: Fri, 4 Dec 2026 11:38:13 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-9-2b0e4e8d9ea6@cressey.dev>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-9-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMWnAbOaOtzf1YE@google.com>
Subject: Re: [PATCH 09/11] clk: bm1880: Size .hws by the highest clock id
From: Justin Stitt <justinstitt@google.com>
To: Ben Cressey <ben@cressey.dev>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, Manivannan Sadhasivam <mani@kernel.org>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Michal Simek <michal.simek@amd.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, 
	Samuel Holland <samuel.holland@sifive.com>, Emil Renner Berthing <kernel@esmil.dk>, 
	Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, 
	Kees Cook <kees@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
	linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, 
	Changhuang Liang <changhuang.liang@starfivetech.com>, stable@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_113852_362068_222BB458 
X-CRM114-Status: GOOD (  18.90  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, Dec 03, 2026 at 04:15:47PM -0800, Ben Cressey wrote:
> bm1880_clk_probe() sizes hws[] by the sum of the five clock tables, but
> the array is indexed by clock id. The sum is 68 while the ids in the
> tables run from 1 to 68. BM1880_CLK_AXI6 is stored one element past the
> end of hws[], which CONFIG_UBSAN_BOUNDS can report, and
> of_clk_hw_onecell_get() rejects its index.
> 
> Size hws[] by the highest clock id plus one. Keep that count in the
> driver rather than use BM1880_NR_CLKS from the binding header, as in
> commit 26ec588063d9 ("clk: nuvoton: ma35d1: Keep the clock count in the
> driver").
> 
> Found by an LLM-assisted review of __counted_by users.
> 
> Fixes: 1ab4601da55b ("clk: Add common clock driver for BM1880 SoC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/clk-bm1880.c | 8 +++-----
>  1 file changed, 3 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/clk/clk-bm1880.c b/drivers/clk/clk-bm1880.c
> index da8ff672ee0f9..dc13d90bdd919 100644
> --- a/drivers/clk/clk-bm1880.c
> +++ b/drivers/clk/clk-bm1880.c
> @@ -53,6 +53,8 @@
>  #define BM1880_CLK_DIV27	0xac
>  #define BM1880_CLK_DIV28	0xb0
>  
> +#define BM1880_CLK_COUNT	(BM1880_CLK_AXI6 + 1)
> +
>  #define to_bm1880_pll_clk(_hw) container_of(_hw, struct bm1880_pll_hw_clock, hw)
>  #define to_bm1880_div_clk(_hw) container_of(_hw, struct bm1880_div_hw_clock, hw)
>  
> @@ -883,11 +885,7 @@ static int bm1880_clk_probe(struct platform_device *pdev)
>  	if (IS_ERR(sys_base))
>  		return PTR_ERR(sys_base);
>  
> -	num_clks = ARRAY_SIZE(bm1880_pll_clks) +
> -		   ARRAY_SIZE(bm1880_div_clks) +
> -		   ARRAY_SIZE(bm1880_mux_clks) +
> -		   ARRAY_SIZE(bm1880_composite_clks) +
> -		   ARRAY_SIZE(bm1880_gate_clks);
> +	num_clks = BM1880_CLK_COUNT;
>  
>  	clk_data = devm_kzalloc_flex(dev, *clk_data, hw_data.hws, num_clks);
>  	if (!clk_data)
> 
> -- 
> 2.56.0
> 

Reviewed-by: Justin Stitt <justinstitt@google.com>

Justin

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
