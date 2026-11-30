Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A4B5606A320
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 16:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yPWvLIoN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQYy+FX5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1cE2z9CMp7BNZtuDGgpral12V7RcFid8gT1SEjYla7M=; b=yPWvLIoNR171hRBfKsh6zbWN2Y
	M8SAfjS2f85Ohpa+EMSXxQ8cwXR498Te4e57KE+XeYfHc4POEEAmcMjhnDtjCYtC334xMeiSTfS/L
	tKSW2Oh8OamtcmP4jCQSn0qswJx92mmvQzqjAOY+ljkulUOt0/P53da6QGe9S1QTOtxlvu8ZxFX1d
	9+iFEE2jGwwWk+Cvx+ao5/QoeGE+zbtcFm3t8r4VG3FeswG3tHIWoySnS4oF+BsN7j4BPLDKHvZ9D
	xVrEsfYK0WdZAFPPXGQeDT0lHYiF4/FUR2cFlHQrj5kd54Z9uRfxrV3XL5dPwDofI+4QcTgacc1XT
	8icPWKDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3rt-00000005BAa-1lky;
	Mon, 30 Nov 2026 16:04:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3oA-00000005ALX-2Yef
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 16:00:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 396294135B;
	Mon, 30 Nov 2026 16:00:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 308A61F000C1;
	Mon, 30 Nov 2026 16:00:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054450;
	bh=s0AKTdJpDG0q0zWX9H5NR3KRQ5Jnjmuf7r/Pcx5Zwxc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VQYy+FX5INVQfN4tryCLSDDDxXhrPCZaWKQTNZNhaDRGHHVSlFXxCtw8w2btZ+iLg
	 0Clo6rn5l/6XGJOxT3QhAzYy9hqCv2pZAORiJxwU1q/0vS/3xnCIGzs5dKkNe6vlxI
	 eHqMHl8FZlOFSascDzZl3aULzmFe453hfbN1YsIn5n/4J/noL6PWvESf+u68ugLuiV
	 ltrYACaXHRYTtv9SVhSP6XCGu8gKnYGNSfq1bHZosKNuYC7k8obGLBrypYoTlzMdM9
	 BzWhEac57DCX9336dBhNmdTn9VbL0fr06XwJtfYqrkg7qnRGkKqRsTgh/Tst9WgFD9
	 pJSv5exWExT8Q==
Date: Mon, 30 Nov 2026 11:00:48 -0500
From: Brian Masney <masneyb@kernel.org>
To: Yixun Lan <dlan@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>, linux-clk@vger.kernel.org,
	spacemit@lists.linux.dev, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [GIT PULL] clk: spacemit: Updates for v7.5
Message-ID: <aw2dsMThVEsIAlaP@x1g10>
References: <20261130105353-GKA66602@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130105353-GKA66602@kernel.org>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:53:53AM +0000, Yixun Lan wrote:
> Hi Brian,
> 
>    Please pull SpacemiT's clock changes for v7.5. It adds support
> for registering pmdomain auxiliary driver via spacemit ccu framework.
> 
> Yixun Lan
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git/ tags/spacemit-clk-for-7.5-1
> 
> for you to fetch changes up to a2aa2b526090cad0199bda2fcf713f25cb15dd18:
> 
>   clk: spacemit: register pm domain auxiliary driver (2026-11-18 22:22:01 +0000)
> 
> ----------------------------------------------------------------
> RISC-V SpacemiT clock changes for 7.5
> 
> - Support register aux power domain driver
> 
> ----------------------------------------------------------------
> Yixun Lan (2):
>       clk: spacemit: rename to generic ccu aux register function
>       clk: spacemit: register pm domain auxiliary driver

Pulled into clk-next

Brian

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
