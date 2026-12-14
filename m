Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A473F606A338
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 23:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OdO+ZK3q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qse9v16W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TovbdhYFdmX+9dbeczW4ZVC03eI7wlzjWmffGzQEgHU=; b=OdO+ZK3qja4dbhJc15klf0BhT+
	MJaVCzhNHScysZP9OkorlkmM/fkEAWotxqDNeLlv0B4V0f4P7uDix2OYHF03gx7wg8ehKBx00hthQ
	VFWR1IO0WqJYkYB95qTr3cBLsjlGqsgnquYr6soAgJxlV5eNxX+vPgrB5LZcgTmZ6kMwxSqQe9X6O
	cPCpQzX7u61JmjqIqeHCFZANqGOpEraJt5XXWJ+gKRKJihnidfxdgaliaE47gjk14pssAbNlntGBv
	9IAz+9qrUBPwAKVi6PWUN+oADjfmeLeshFowDJkr7EugHphasrjGLjtbEGbrfzyGxlrHtEiVppC7f
	8ZXXgK+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFLz-000000098b8-0Bxx;
	Mon, 14 Dec 2026 23:21:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFLy-000000098ar-21kv
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 23:21:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8188361DFF;
	Mon, 14 Dec 2026 23:21:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3E3F1F01565;
	Mon, 14 Dec 2026 23:21:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290469;
	bh=bqIYzR/nQjpilt55MIVKT/PZxor8g0r90VYn0Mza4j4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Qse9v16WK0PVgpRSy3daA2JmrM+xQOk5ADt/6xrYxZN7V8xdLsOcnbbvM063uCmZD
	 V8VZNvmrxwCeU9LAvZWzWf/XMnM7FgYcE6l/BeutROymVjElmrkGImJI9BWe72WcDX
	 99dm8w7G4jP64WdqTK0e2XKaD/p/P1/XfRF5TuCR3lYaHCS2Pz0dAfXbIxnCXAxfiM
	 kNr42DLA7FTWWFAOVcA0VqA8Jyj/W89RJ/Scl3u7xwS6aBJ9mcEOTywXgzw/M6y+wD
	 Rx4lmV7/AOIafosYJKnPHhi6YhIw9mowcUpsEDqI227E0r40xCwiuhWMM/2smN4bL4
	 vyJEGaLEl/dPQ==
Date: Mon, 14 Dec 2026 23:21:06 +0000
From: Yixun Lan <dlan@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning
 logic
Message-ID: <20261214232106-GKB253862@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Trevor Gamblin <tgamblin@baylibre.com>, Hung-Chun Tseng <alan.tseng.cs@gmail.com>, linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, Vincent Legoll <legoll@online.fr>, Long Wan <long.wan@linux.spacemit.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, Iker Pedrosa <ikerpedrosam@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ulf Hansson,

On 10:54 Tue 01 Dec     , Yixun Lan wrote:
> This series includes some bug fixes and improvement to
> SpacemiT SDHCI driver, which relate to pinctrl, PHY,
> clock, tuning logic. Most of them are quite independent,
> but put them together here for people to easy review.
> 

Could you also take patch 1, 2 for v7.5 cycle? They are quite
independent and should be really safe to merge.

Due to I was unable to find enough time to iterate and test,
so probably will respin other patches later..

> Reason for the RESEND:
>  Rebasing on top of "Introduce tx delay DT property" [1],
> it would make sashiko bot fail to apply [8/8], so decouple 
> the dependency and resend base on tag v7.4-rc1.
>  
> 
> Link: https://patch.msgid.link/20261125-07-k3-sdhci-dts-v2-0-a069659ba025@kernel.org [1]
> Signed-off-by: Yixun Lan <dlan@kernel.org>
> ---
> Changes in v2:
> - Fix clock defer probe error
> - Fix pinctrl state check
> - Add macro for tx_tuning window limit
> - Link to v1: https://patch.msgid.link/20260902-07-k3-sdhci-fix-v1-0-b15c5d0f64fd@kernel.org
> 
> ---
> Long Wan (6):
>       mmc: sdhci-of-k1: No pinctrl state switching
>       mmc: sdhci-of-k1: Improve power control
>       mmc: sdhci-of-k1: Configure PHY mode
>       mmc: sdhci-of-k1: Use finest delay granularity for RX tuning
>       mmc: sdhci-of-k1: Improve RX tuning window
>       mmc: sdhci-of-k1: Implement SD clock gating for voltage switch
> 
> Yixun Lan (2):
>       mmc: sdhci-of-k1: Handle clock probe deferral
>       mmc: sdhci-of-k1: Drop duplicated voltage settings
> 
>  drivers/mmc/host/sdhci-of-k1.c | 84 +++++++++++++++++++++++++++++++++---------
>  1 file changed, 66 insertions(+), 18 deletions(-)

-- 
Yixun Lan (dlan)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
