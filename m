Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4278606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 19:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Vv9TqqJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nw7iq4D1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=Mnrso1bjvBo+Q9q93YpYTgLuc6X2M3uFsnyxCSlZQh4=; b=0Vv9TqqJBBLIcBU7zKcJPvq1dU
	IX0dbt/UIH8KcG2+yOZ+o+XduDu9Paqr/giTuPfuXafwKwBdb1qTeuQKLLTNq6kM1h0S77+JgGXuS
	wjcuyXlfRUBWrxQ7grqcs2T6PpJkCdoMMRfMgHTY3GlINNKe3cMiH1AIirVn+bBcftD6jLQus3pDK
	PgycQ2M+ulMVHLQ7GVYXVO6ZMol2+2NeHve+TR1U6R2MH7x+x3f2n5SfFN/5HcnM1tIx+dCKcIelt
	7T7fvySCGgh0Xm2QoASyu1zwyJ5sk0HerMpYURcAi02PwsZn5fRjuGNCs5tWMqcVwqVFxpu6plXdJ
	xU+hVF1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYn5-00000001GGY-49qS;
	Fri, 04 Dec 2026 19:17:55 +0000
Received: from mail-oo1-xc46.google.com ([2607:f8b0:4864:20::c46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYmX-00000001GD1-0tfp
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 19:17:33 +0000
Received: by mail-oo1-xc46.google.com with SMTP id 006d021491bc7-71addb06a78so1313813eaf.3
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 11:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796411836; x=1797016636; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AldPDQfblQd4VsoJTYFMr/jjf/yS1xd+pL5zt7re9ao=;
        b=Nw7iq4D1KuW7UcC12pfG8tQdbl6jVhwlnep5RLcHQGQY4bq/PCOA4ryGsjqrJ7s1wu
         w4LCHgdPB95Yu2x3uL2GEJz+ZvxJDtJSAW9jIJC2CCbOcOgNjUPny0aD/hIrcMfFIgtB
         X1bgjwDJ+w/AF9dT09cPLfFFYJamSMTVAzRYQ27NonCNPaWcoiQKCvl50IRklZS+TWwg
         wRYt2GFjSQKH50P1IUexy076LqYsRg8wIedGFYQ8GE5LoX8cmDoBMf4mOX9Z/SwRBrwh
         JISAGDatZu7Bfj+zX9zPUT6o2NXJ20dt05VRoucx5YhI2BI2q+w5kb0bvjcj9Npw6NdJ
         dZ6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411836; x=1797016636;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AldPDQfblQd4VsoJTYFMr/jjf/yS1xd+pL5zt7re9ao=;
        b=HRBRrPKbqVkDVl8Tahz+IKFIXkjfZqEXV46vtdzCDo6EIk2wVXo0vl5WBZGJzdv36b
         BBSjt/lZw9HW3zy+RRKlyAEKIVl3OjyyTM6X+8HetuvKtTPCh+PMw7Y7RBKJLUIHOBNx
         Cf3AMCohmoIPFKD5CJI44OhbnhSV3aFEB7kkKfXS0talplyHp/7VeGlxqQNVs1d0Hmp2
         2bGbyn8QKignC6EEPolGyqxW7AGmLHG/cZQh/POVmKLryumR1c815bnOi2DgIccjqR2F
         FtFfHwlC0sW1UysOEL0WtYCuO/VamTJgCya0I5qYDew8qwdLrqWhpo61uJJAU9dKkw41
         trfA==
X-Forwarded-Encrypted: i=1; AL+hErHaTdL0WmzG1nJ571Qj2T6XjOgPDlzYxUlxKUvfxoxqfupadoij/3V2H7Bd17890s1Zo91kfmWIoXnbCQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8pbV1JHt63ARCIGmNp/zEHXrsjAd1GK6fklPPICpBWGhJUDCZs
	jZ+DNkk/3ZkNvI/V1r6ZeVowpcpHq2R6Wdt0sITrWduouRI6osMxtGn1hSLgTy72UuPNS4sq+HF
	IJHspfO6By1CEsqF7Rt8XUc0Yvw==
X-Received: from jabdy34.prod.google.com ([2002:a05:6638:1d62:b0:61c:b9e6:7e1d])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1c85:b0:71b:8a74:fc20 with SMTP id 006d021491bc7-71bf2063655mr2902120eaf.39.1796411836320;
 Fri, 04 Dec 2026 11:17:16 -0800 (PST)
Date: Fri, 4 Dec 2026 11:17:15 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-1-2b0e4e8d9ea6@cressey.dev>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-1-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMRndsHnLlBs-le@google.com>
Subject: Re: [PATCH 01/11] clk: anlogic: Assign .num before accessing .hws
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
	Changhuang Liang <changhuang.liang@starfivetech.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_111721_268327_7171374E 
X-CRM114-Status: GOOD (  17.50  )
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

On Thu, Dec 03, 2026 at 04:15:39PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but dr1_cru_clk_register()
> fills it before it sets num. With Clang 20 and 21, devm_kzalloc_flex()
> leaves num at zero. CONFIG_UBSAN_BOUNDS then reports the accesses and
> CONFIG_UBSAN_TRAP makes the first one trap during probe.
> 
> Set num right after the allocation.
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: c4e2f5e69ba4 ("clk: anlogic: add cru support for Anlogic DR1V90 SoC")
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/anlogic/cru_dr1.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/clk/anlogic/cru_dr1.c b/drivers/clk/anlogic/cru_dr1.c
> index 478a52d5fa36c..b4ab385455e8b 100644
> --- a/drivers/clk/anlogic/cru_dr1.c
> +++ b/drivers/clk/anlogic/cru_dr1.c
> @@ -187,6 +187,8 @@ int dr1_cru_clk_register(struct device *dev, void __iomem *base,
>  	if (!priv)
>  		return -ENOMEM;
>  
> +	priv->num = nr_clks;
> +
>  	for (i = 0; i < nr_clks; i++) {
>  		const struct cru_clk *clk = &clks[i];
>  
> @@ -200,8 +202,6 @@ int dr1_cru_clk_register(struct device *dev, void __iomem *base,
>  		priv->hws[i] = clk->hw;
>  	}
>  
> -	priv->num = nr_clks;
> -
>  	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, priv);
>  	if (ret)
>  		dev_err(dev, "failed to add clock hardware provider\n");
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
