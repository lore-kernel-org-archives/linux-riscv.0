Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA29606A321
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 16:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZbLRem63;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5ZHN/3R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VCvt34oIx6c4uAfDlrLjJEZ0hHPXGn9tkn/3h9NQgMA=; b=ZbLRem63gKYjIfDKRiM5okkY0m
	H3QsvzmEgJEgEqfWI7AheQTWdU+grzrtSzREwr3sA2pT5gTkXGmrANdkURK7ZQKZFeoupfwoCWkph
	D5bbrrM9N+Df/RS2aRskQAC3vynHf2y54+VWYUijv7/wmeRTdDjkEYZo6XBXfmbbJ7Eq2d+DG3HBF
	QmvLyZCByJUcXHbv15UFBVJ50qkuzS98iEbynnDFXyaijLLaP04c0nycyR09dbW/F8TTeeTMuG73r
	b/UdQ0P+ltm4u2gD8YqIol74g7U+e+N6Fp8/Sg59W1+HOKVBEGAHE2umIcWkKl3AiCKZZY0erYcTQ
	YRxq14XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabfh-00000006UYP-47m4;
	Mon, 07 Dec 2026 16:34:38 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabfg-00000006UYI-29Ul
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 16:34:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 90F4E621E0;
	Mon,  7 Dec 2026 16:34:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B1901F00936;
	Mon,  7 Dec 2026 16:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661275;
	bh=WC1F6VyDNFBWY5e2pSnHbKhTbdYvIU1efuHj2ToUsGk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V5ZHN/3REOdQyLAXOCBBqU2VukTy/prQT5aFNa2c0sgXLgh/zwrOXA3eLQFcOFT2Y
	 YtyKefa/IRODfKL4ceodufLlCsXci6kkz7wwRH2uXp9VrxQPRb24ZDFz2+0Eoz5AeO
	 o8h/uvOqkoqaG9BdeS4Ti2Jca0vxKIfB8Tpq+okVY7zdx6RJscrNuFLKnXGM9+Z3K3
	 LqB7fmRvT4LCUnYEQi+f82arqq32+tMZXYT0y1z0qGBJh4MVavFpK7N2lm0NzErMUh
	 WuZ7Hftw41ErroGehuE0OsikelSc7I+04xwPN6P3et4HKzKdQ51dV8LTc4p+bt/m7l
	 6ayazyhlkbd4g==
Date: Mon, 7 Dec 2026 11:34:33 -0500
From: Brian Masney <masneyb@kernel.org>
To: Drew Fustini <fustini@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [GIT PULL] clk: thead: Updates for v7.5
Message-ID: <axbgGVlGCe4gdNnG@x1g10>
References: <axKEOQGIKtiFiYW1@thelio>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axKEOQGIKtiFiYW1@thelio>
User-Agent: Mutt/2.4.3 (2026-10-09)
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
X-Spam-Status: No, score=-21.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 01:13:29AM -0800, Drew Fustini wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/fustini/linux.git tags/thead-clk-for-v7.5
> 
> for you to fetch changes up to 4f38d7bdaef4b1e2e0a6c69beab111fd2488b22e:
> 
>   clk: thead: th1520-ap: add support for MISC subsys clocks (2026-11-27 13:30:04 -0800)
> 
> ----------------------------------------------------------------
> T-HEAD clock changes for v7.5
> 
> Add the MISC subsystem clock controller of the TH1520 SoC:
> - Add the thead,th1520-clk-misc compatible and its clock IDs to the
>   binding
> - Add the USB clocks and the MMC/SD bus clocks to the th1520-ap driver
> 
> The binding change is shared with the T-HEAD device tree branch.
> 
> ----------------------------------------------------------------
> Icenowy Zheng (2):
>       dt-bindings: clock: thead: add TH1520 MISC subsys clock controller
>       clk: thead: th1520-ap: add support for MISC subsys clocks
> 
>  .../bindings/clock/thead,th1520-clk-ap.yaml        |  5 +-
>  drivers/clk/thead/clk-th1520-ap.c                  | 64 ++++++++++++++++++++++
>  include/dt-bindings/clock/thead,th1520-clk-ap.h    | 10 ++++
>  3 files changed, 77 insertions(+), 2 deletions(-)

Pulled into clk-next

Brian

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
