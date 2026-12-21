Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC50606A31A
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 10:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q9EP3wXZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyX5wXEt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BvH4y7goPa0B9nbbneGx7qlher0HK8rrk8xQLqdMU4U=; b=Q9EP3wXZcdFX7UZsxutQx2HIvG
	gv3m1O67GWMsSHemYy/nowQ3zftH/BHsdrH7iZ3SFuFc/9PtIgtD9M2cXZkDipWNuTqbKNZpYzM35
	LmFiYrIrsh1EtMa6KBnKF25BYr8XXIUOS2oulMmCObAA4AZscokqwA3z59p2woGnLPR4zLdk2b/zV
	Gy8mbZowkuWiZ1/ODGJMWbGKE4T1GinR3A6ZkCVNpNpjm5HJI2rNDzcOWZlAgXmBVAWDqnzyVSvtc
	dOPq0SUk2oUxEhlHs2pxaayi3TXNfQOw3vU2a6XPeOQhiSJnC2m4IZtCOriRIJ4v0V5xZugRln2E4
	/KpvWSuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfalk-00000007jWW-2kID;
	Mon, 21 Dec 2026 10:37:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfalj-00000007jW4-1P9W
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 10:37:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C19C7611E7;
	Mon, 21 Dec 2026 10:37:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECD221F000D9;
	Mon, 21 Dec 2026 10:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849446;
	bh=XRKbUdeAJrA7K+ysYUqjwANo2v3x8yy9lw4TI1a3AsI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JyX5wXEtMF/MjGrt84rTMgrL7B9GAO/LW6tR7t1fMXpIn7blI30daNOgIYDqNnPQM
	 hjFsqn75x6ISelh2vk5EZYyBHIux23ipdP133rDtLO0yQXbB6o+xk2g4CFnr8tBTfS
	 i/EM1rg+YFh46Zyj2zw+ZI1Dtt77DXGtxX/547wUJWD7d9EMSSnqKcJRG2Aha45VZg
	 q7+nmi16vAxAaVO0q0aQ2wc0XOS+2hhYTG3YiDZCec23Q8XWCN8zY4JYqQeK6W+7ZU
	 zmf1lBLpuqQ8sZxeOKJNLyn3wFRtkEr1edrMc31mqgZYX+XxlsTsjHgDVBYcVUe46H
	 pACVt5LeI3Klw==
Date: Mon, 21 Dec 2026 11:37:23 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yu-Chien Peter Lin <peter.lin@sifive.com>
Cc: devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	pjw@kernel.org, samuel.holland@sifive.com, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, jim.shu@sifive.com, zong.li@sifive.com, 
	greentime.hu@sifive.com, robin.randhawa@sifive.com, raymond.mao@riscstar.com, 
	anup@brainfault.org
Subject: Re: [PATCH] dt-bindings: access-controllers: Add SiFive WorldGuard
 Checker
Message-ID: <20261221-inescapable-bipedal-boar-af7c92@quoll>
References: <20261209104031.190581-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209104031.190581-1-peter.lin@sifive.com>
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 06:40:31PM +0800, Yu-Chien Peter Lin wrote:
> Add binding for the SiFive wgChecker, a programmable access controller
> integrated in the interconnect fabric of RISC-V Worlds-capable SoCs.
> 
> At this initial stage, the binding is designed for M-mode firmware
> to configure wgChecker partitions during platform initialization.
> Linux typically runs as an untrusted World and does not require a
> wgChecker driver; instead, it operates within the constraints enforced
> by firmware-configured partitions.
> 
> wgChecker acts as an access-controllers provider, with consumers
> (protected devices) referencing it via the standard access-controllers
> phandle to declare their access requirements.
> 
> Link: https://github.com/riscvarchive/security/blob/main/papers/worldguard%20proposal.pdf
> Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
> ---
> Note: This patch is split from the RISC-V Worlds and SiFive WorldGuard DT
> bindings series v3 [1]. It is submitted separately so that the pending
> RV-Worlds ISA DT bindings do not block the review and integration of this
> SiFive wgChecker binding.

Also, you did not respond to existing feedback, so anyway dropping from
DT patchwork.

Best regards,
Krzysztof


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
