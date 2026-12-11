Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F600606A325
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 20:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zi97vwTx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=O5CJM7hs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Mime-Version:
	Subject:From:To:Cc:Message-Id:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=06KGnuDzRIRk6byuCkI7XtQXX8kG+d3LGD/5ITU5lXU=; b=zi97vwTxcUKHmik9kUUv6ZO1Yt
	wlBwLRljs6bIBE6E2Z72oLuYEOvolrt4hxMV+bwVS0Wef5s3tWiJIHKsMpu/sdfiZO4ZzuVqVY/7R
	AUan83fvchb/MgnGsqVooVD+ISIoSmHHRysN8rtl4XQPEx2It8tcFBmydoQ/ZXToZdagMOJBTMKX9
	ti4WNWLIAQofTrSjRUznep+yj8YcEAmQ2hmt6xB7+CBHFcO/kCAllRg/8riq+xRdsYWxnIcNOuRFb
	yjoUaXhBWCxWtOujiiI+vr8GwQI8Kb4PO7YTQTNdoWZD/v7Lmu2MPYPyu9D/eZSQb4ucuuH+ecpC2
	/sYXQf2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7TD-00000001x52-3tev;
	Fri, 11 Dec 2026 20:43:59 +0000
Received: from mail-vk1-xa2a.google.com ([2607:f8b0:4864:20::a2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7TA-00000001x3p-3hNd
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 20:43:58 +0000
Received: by mail-vk1-xa2a.google.com with SMTP id 71dfb90a1353d-5f03b268ea7so611025e0c.1
        for <linux-riscv@lists.infradead.org>; Fri, 11 Dec 2026 12:43:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797021835; x=1797626635; darn=lists.infradead.org;
        h=in-reply-to:references:mime-version:content-transfer-encoding
         :subject:from:to:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=brbyI3cZZkYKQgyTABUWgqaCS42D1GecHKz2V0jQh2I=;
        b=O5CJM7hseja2yYt8lahy6Ney9ERz15r/FO3gaGwshfdm74YmtHmHJbT813m3VwEv6i
         23AufXYSONHqbt8bQhcDHqVgzK+2yXafaGTg6wY0JxXxgW+yq36YpOM+AYbKiCJfcjD3
         t/ukF01xra6NPI9FoQThOEMw4+4DRYVo7EjaV/M+iTH2ZN8LBw1hEzEJcG/uztsMbC3T
         +6jjaUStDcvFFewVVN5Fucw/2vsX0IOyqNRMuouKSH8iKPM2503YumflE0iT/GNCz3cC
         HsqA8H3m/UyUra3SK59lr+QqEUben3S2ity8KjRLU1ZJyhbJQOhk4JwGDBytXo12R8g7
         YLjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021835; x=1797626635;
        h=in-reply-to:references:mime-version:content-transfer-encoding
         :subject:from:to:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=brbyI3cZZkYKQgyTABUWgqaCS42D1GecHKz2V0jQh2I=;
        b=PxFkj1W7f7QPSYgD4lLuEn/NAeaH0J6PIfom9vWGO3PXBhgbjLkDJId+jDTZQ8uJ6p
         J1tD7JYkN927A2dD3RzV6qqG8gr4cYAKMlkykR8rERRtnjqoRmS6S+49l1s2CRrL7KLL
         RG5vp0x0ywLcZu+rxJyegbzrmyWDQ4VHztfz9jzxQJH3hK6pYijQZmZJUTTax9xJU1+9
         e03VC0sPkKl2UKTf8Q0HQliz1Cp3xb0HPviX66BSlXxBg2spoYj/+c2c/H0nTaXB/OYW
         Pd2vHzvH7LbgkFmzRpfhwLehi5aD2AW2fqTOg719stapZOwrrEy2mBmoHDePZObtZ0ti
         LoFg==
X-Forwarded-Encrypted: i=1; AL+hErGC4H9o1iRl7rmORRsDJBGAxPFB2gc8ycTPUQ5SU4ihCtPcsB8UzOn5UnKAHtsSgGpJzRAImPJxkjQ7jQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uG9XDgJDYzopC59SqKElhtfoDZxR2UnazckBfVPdb2FdaP0XaiC
	H/1CmxxZ4u+U6/m2E171flc4Y2tqNNTK7pVNfpg2p4P/I5RusmlIDiAnV2M+Jz2SYKM=
X-Gm-Gg: AZFdTZcJQL0TcS5UJfIcQxCox4evoQRVyWwNH0dI8C3dg+lQmG0HzMpHpXofMFVXxh+
	zTIp2SFqvGephM6OebTvBfgEyn/s9ae2L9XBx4noTY2rKfH915LtX52QhPVADpvP77cF2ZLCEqp
	GlOzM/NohVuZJIczmQqA8TXpDLx58XQjHJnmULbaKdgd1NHOf0mCrmgZxrY97wHIr85f1vLRlAU
	tbqVQ6sbxCLLbD9CxYuU24bheOuofpLnr4qXtqTTs1ktEOknGUFbNSFm7ZUoclIcS3cmIHbKUij
	Bl6hUd6juZlbY7SIJUXT42/b0BId4KYVig+pZGNURogUtC7zvLU8w7EvZzFGpA6Y8Ktsu46GFQ2
	nwAFJToG62WJObi1Pt1rbGgW41DUfmveuEaN1c/A71P3qpyUILLorZhzXRdW2oht0FRg1CZcBEu
	G0ErHeABAA6vuMvsmSxWMwiZjUn3l/Ucw76qyMnZSI6ShLLId7OUQlg1qKUEtOzHSuPGaxixMay
	5YsV/Anj1JVS9/CQTskqCfl3wr6JKHSDoe4U08vHmkpO3Y6gPYHs5klksrBFlElNVAQe5cKFPgp
	N0aEEQ0Jv45293SlauuEhaDGhANoHWsihA+YojRtGq2o3ZIMksW+uE5XizOZB2NU
X-Received: by 2002:a05:6122:468d:b0:5ea:c9ab:bd86 with SMTP id 71dfb90a1353d-5f0676a9482mr3364150e0c.21.1797021834991;
        Fri, 11 Dec 2026 12:43:54 -0800 (PST)
Received: from localhost ([2001:1970:3847:e000:1977:be2f:4a71:2892])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17c638f3csm186339e0c.13.2026.12.11.12.43.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:43:54 -0800 (PST)
Date: Fri, 11 Dec 2026 15:43:52 -0500
Message-Id: <DNI72P3YISBW.2D1T7ZMVF12PH@baylibre.com>
Cc: "Trevor Gamblin" <tgamblin@baylibre.com>, "Hung-Chun Tseng"
 <alan.tseng.cs@gmail.com>, <linux-mmc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Vincent Legoll" <legoll@online.fr>, "Long
 Wan" <long.wan@linux.spacemit.com>, "Troy Mitchell"
 <troy.mitchell@linux.spacemit.com>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>, "Iker Pedrosa" <ikerpedrosam@gmail.com>,
 "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
To: "Yixun Lan" <dlan@kernel.org>, "Adrian Hunter"
 <adrian.hunter@intel.com>, "Ulf Hansson" <ulfh@kernel.org>
From: "Trevor Gamblin" <tgamblin@baylibre.com>
Subject: Re: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning
 logic
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: aerc 0.22.0
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_124356_938728_D97E7D5B 
X-CRM114-Status: GOOD (  13.60  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 1, 2026 at 5:54 AM EST, Yixun Lan wrote:
> This series includes some bug fixes and improvement to
> SpacemiT SDHCI driver, which relate to pinctrl, PHY,
> clock, tuning logic. Most of them are quite independent,
> but put them together here for people to easy review.
>
> Reason for the RESEND:
>  Rebasing on top of "Introduce tx delay DT property" [1],
> it would make sashiko bot fail to apply [8/8], so decouple 
> the dependency and resend base on tag v7.4-rc1.

Hi,

Tested these changes against a v7.3.7 kernel built with Yocto, then booted on a
Muse Pi Pro and a K3 Pico-ITX. No issues seen.

For the series:

Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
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
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20260901-07-k3-sdhci-fix-ce577d1db7b6
>
> Best regards,
> --  
> Yixun Lan <dlan@kernel.org>
>
>
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
