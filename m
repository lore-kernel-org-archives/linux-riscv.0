Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA77606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 01:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nlZC0zjE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVB+jBxj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IUz8cuDU/OGncQl+cFDF+ckXvd7c8qMTvUqZijFrsy0=; b=nlZC0zjEKk57J2uTnOBYYrGvIq
	r+S9y6ZD/o+c6+TDw8JiLDwdERhngi8qgdg6VMHoeMTaMmq4DfrmegGfUwQE4+iNjkpBAT99mzn6I
	JLys6/AiQr52tAXMS046DcqcKU0jGet88d2grMITTRRIA3avFJgYX7yr3dGpT+YEjlC72gfpWrkxm
	itapu+ljgE5NUWKQbGX+ANMegiGd6aB7dZ5JBd9NI8CJnW/5m43QkPmQF69rqH7TqGtJgaDHQEWmE
	FKjWrdtOsrZgFusqr8EFi8HEyarHI3SsR8mG5Dww+3l50ivDVo9wENFJzxIomDrO36CwZvP3LMOw4
	m/hOIuZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpEN-0000000GzE1-3R1e;
	Fri, 11 Dec 2026 01:15:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpEM-0000000GzDv-2GQh
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 01:15:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A45F461203;
	Fri, 11 Dec 2026 01:15:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DDD11F0092B;
	Fri, 11 Dec 2026 01:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951725;
	bh=FPaVf96sJeQJGkE4qnp1d5oxT836T3+ri/0KNCaomFU=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=WVB+jBxjOUvvRSfGmydBbVEOjWi9SrmojVa/xdcrjMbpd9iSnBaE10GD9rK5LiMm1
	 nI/aI9kRWVxyqHhTRBRpBU7dwwVbUsHKois44GLb9BDbOTkNByXpT30Wam9vd1qRcz
	 yyuxCjMI6M5Ju/a1lms1H5Lnh5BC2ph1lWwXneXUjwm+tYnkUkDr2kl+866HT5joDn
	 FGrlNmQEMdDwFZwDqxNixGpaYjJ/7jaSUE8o8dbqsEBXtI/1Fcwlq8aWaWxWlzKKH0
	 RZ1hyTubDPsso2Nh667YUmbslcgSHTTwt47z8NEduLXv/++ar7BQGQ3pgbWk3fIUqm
	 +s0kr270KHSbg==
Date: Thu, 10 Dec 2026 18:15:21 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Guodong Xu <guodong.xu@oss.qualcomm.com>
cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
    Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
    Yixun Lan <dlan@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
    Frank Li <Frank.Li@kernel.org>, 
    "Vincent Mailhol (Arm)" <mailhol@kernel.org>, 
    Krzysztof Kozlowski <krzk@kernel.org>, Guo Ren <guoren@kernel.org>, 
    linux-riscv@lists.infradead.org, dmaengine@vger.kernel.org, 
    Guodong Xu <guodong.xu@linux.dev>
Subject: Re: [PATCH 0/8] riscv: defconfig: refresh with savedefconfig
In-Reply-To: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
Message-ID: <035cd249-5211-0bd3-94b3-879328ba532c@kernel.org>
References: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026, Guodong Xu wrote:

> While bringing the RISC-V defconfig back in line with what
> 'make savedefconfig' writes, I found several entries that need more
> than a move. This series is for that work. It is grouped by them:
> 
> 1) Patches 1 and 2: entries without effect, the legacy netfilter
>    options and NFS_V4_1. Vincent Mailhol posted both removals in March
>    as part of a treewide cleanup [1], and Paul Walmsley acked them for
>    arch/riscv. Krzysztof Kozlowski asked for the series to be split per
>    architecture [2]; it was not posted again, and Vincent has since
>    said that anyone may pick up or rework its patches [3]. arm64 has
>    dropped both since: the netfilter entries through Krzysztof's
>    series [4], NFS_V4_1 through a patch in the soc tree, branch
>    soc/defconfig [5]. These two patches are the RISC-V part, each the
>    arch/riscv hunk Paul acked, with his Acked-by carried over. They
>    also carry Vincent's Co-developed-by and Signed-off-by from the
>    originals, under a new commit message. Vincent, please say so if
>    you would rather not have your tags on them.
> 
> 2) Patches 3 and 4: MMP_PDMA. It is enabled only through an imply in
>    the Kconfig entry of the SpacemiT SPI driver, although I2S uses the
>    DMA controller too. Patch 3 (drivers/dma) gives it a default of its
>    own, and patch 4 drops the defconfig entry.
> 
> 3) Patches 5 to 8: the rest of what a savedefconfig run changes, one
>    kind of change per patch.
> 
> Patch 3 is for the dmaengine tree. The defconfig patches do not depend
> on it for the result.
> 
> No patch changes the resulting .config. After patch 8 the file is what
> savedefconfig writes, except for the THEAD_C900_ACLINT_SSWI entry, which
> is not touched here.
> 
> Replacing that entry with the current name, ACLINT_SSWI, switches the
> irqchip driver on, and on a SpacemiT K3 board I saw errors from that
> driver at boot. Guo Ren posted a series for the same driver on
> 2026-11-29 [6]. I will touch the entry in a separate series after more
> analysis.
> 
> Based on riscv/for-next.

Thanks, queued for v7.5.


- Paul


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
