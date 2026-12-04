Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A9CC606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 19:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nwqMZVpy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jBF7ZuS2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=SZHAAqo0eosS/+T8ZvAavk1nv1MENvkR+LPo+QqHdYA=; b=nwqMZVpyf2cIRn/u/C+ZShwMDb
	PU5WuWWP9KJjpSEx5egmqJVqjqldCrTLxNk8Vo68x3f2V/VSdvSAgpk+ngRqmuqZWi+oE/gX2Fc4X
	2GIg2rZlkHKmiDY6siDq8oOjeIG024LlLYYVr1ppo4tIATsTFoGApoX4fAe2RXqnVAPV89PurjCnC
	c81Z9A3TU0r80ZcPJbi3NTh4q2k8GDN66PTK8yusIXVBmRlw34TTYxyqRwjSVf4VgffLV7OIIN4yo
	0nkudTQRigwiR8ilaKi54D8/PeiOvXQDuruwo0i6UZdAhyxQXk6oWdfVjh5gUyPJ+FfdvTfFMEUd3
	ixLBtvLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYw8-00000001HfA-2ID1;
	Fri, 04 Dec 2026 19:27:16 +0000
Received: from mail-oo1-xc47.google.com ([2607:f8b0:4864:20::c47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYvj-00000001HZ4-0aFJ
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 19:27:11 +0000
Received: by mail-oo1-xc47.google.com with SMTP id 006d021491bc7-71be386bb06so1652525eaf.1
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 11:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796412364; x=1797017164; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HPPGpH/5fw6fnkXxGqM02iFTobIJXO9Xf4bRphmCi/8=;
        b=jBF7ZuS290PY65psF5Y1HIx8Cp9ipaFHEDL1Xw5gx8ki76g3vSn9nzmZFoWRT1um07
         2G4gpE+JqljKVZZjPWI6IzywM7MpasfkgeezNru/RFJkl8xn6eEfvUn2q2XKxJRQzGbe
         e4T5qJI4HGeR9Q3TVhHzkBD3iCSNbgTtdJsnE4PHYAtGvoEDVWgtktqpbkE9/p7IfbUe
         y1meMR5R8bsQfVb5rQAV/wU85Uz1ud2Wagv89sQHbRitH2pSfW+8mip1u0b08yAbD5/i
         hfsKW6R0y0Q6XWmfX0U//PaY3p5TwuR/Tz8WH1kvHTFnbWww1FFg3MA/rbDJNuX3cfD/
         yVCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796412364; x=1797017164;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HPPGpH/5fw6fnkXxGqM02iFTobIJXO9Xf4bRphmCi/8=;
        b=A0F2P4C5xfff0WJRQ9NmPJIherxAVM9Y46pnwauJS8Xhni/wNpUD3e2cG0xMn1j3IO
         x0VVuu9Zq4Mr7TLFscfCiZrWgQBZJBbP8ghK9DB9/rmzzJNHzu0EXvdi5x6nYZlQ6m9d
         SJJ0Psd4bKgUGFujdHK0zPoym2dvy3CuTXg3nJOmHNUHe8V7XOgHcHClwYFpYGbyprbK
         0GeabWA9qX/mVasnQvWIHmtndlnlk2xKNDTjDj/a4Ljk4u/mJTRe7SM6ZLk4Bd5bXxde
         vx17LdvYFicvRbv1CC5wGD39L59RtU60PicO42+IWEj+4MB5qSJgwUqRQb7YfG0lYyn+
         Q7sg==
X-Forwarded-Encrypted: i=1; AL+hErFjEfPdoC+gIDi84PrNNYNNB8R5+wZB0bmP7WabItFfOG/hBWWUISB0A+5wVTi5PwLmNpw8SB5JJal32w==@lists.infradead.org
X-Gm-Message-State: APuU4Z+MYNSbq0xA6GSWIKaCx5GLGOlubV5H5zkh+220Db/5/sYZe4lC
	VBSQ/soSzqhMhjbKp0sZZa4iULfpuigPJ+5KiWOhERtAqF53oCy2JOV/n+yJjvtMc0RJnrtzNXn
	RSVR7xKrhOPgNNrdJOx6wWkNcbA==
X-Received: from iobhd10.prod.google.com ([2002:a05:6602:680a:b0:9ea:3fb0:262])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c446:10b0:71a:e74b:f97e with SMTP id 006d021491bc7-71bf203aa78mr1896235eaf.23.1796412363659;
 Fri, 04 Dec 2026 11:26:03 -0800 (PST)
Date: Fri, 4 Dec 2026 11:26:03 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-4-2b0e4e8d9ea6@cressey.dev>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-4-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMTwh59WGgZs4wo@google.com>
Subject: Re: [PATCH 04/11] clk: sifive: prci: Assign .num before accessing .hws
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
X-CRM114-CacheID: sfid-20261204_112651_338018_F8E992F1 
X-CRM114-Status: GOOD (  18.66  )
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

On Thu, Dec 03, 2026 at 04:15:42PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but __prci_register_clocks()
> fills it before it sets num. The count is still zero with Clang 20 and
> 21, where devm_kzalloc_flex() does not set it, and on v6.6 to v7.3,
> which use devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS
> reports the accesses and CONFIG_UBSAN_TRAP makes the first one trap
> during probe.
> 
> Set num right after the allocation.
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/sifive/sifive-prci.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/clk/sifive/sifive-prci.c b/drivers/clk/sifive/sifive-prci.c
> index 402b905d010ed..b4544d024dd88 100644
> --- a/drivers/clk/sifive/sifive-prci.c
> +++ b/drivers/clk/sifive/sifive-prci.c
> @@ -540,8 +540,6 @@ static int __prci_register_clocks(struct device *dev, struct __prci_data *pd,
>  		pd->hw_clks.hws[i] = &pic->hw;
>  	}
>  
> -	pd->hw_clks.num = i;
> -
>  	r = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get,
>  					&pd->hw_clks);
>  	if (r) {
> @@ -571,6 +569,8 @@ static int sifive_prci_probe(struct platform_device *pdev)
>  	if (!pd)
>  		return -ENOMEM;
>  
> +	pd->hw_clks.num = desc->num_clks;
> +
>  	pd->va = devm_platform_ioremap_resource(pdev, 0);
>  	if (IS_ERR(pd->va))
>  		return PTR_ERR(pd->va);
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
