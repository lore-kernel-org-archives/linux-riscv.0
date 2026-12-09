Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B97606A33A
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 08:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sxgy5577;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cR0LGTa7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OeIIRcEjHWWvRRdGzpGhoOIED77mSapQpca1/SR0t24=; b=sxgy5577FRIY61mhGEfbImrbcv
	YSSunWwYakqmfd+zYejMMZIv2LpkS/tQEh6n6T0JfB5L8BxmSpCnGgJUBinn6+shYS1Sj9ilC5g9y
	lCUveqj8MmiEsuOW0+tbIw+Eow+abPPPVP4XT5XfC3A9bwokq2zcVIgK5sZ2qnehuiFQ3C5oAwyDj
	8i2YuEhGfpEnfpYgQxhUUFaqPiuwmqDhTYmHWH1GOO2xjlS2qu8v1FYDV1U3D0avaAKPckJbRVVIP
	HKBE2AArRwEKYdX8VyvWBRTNW1T4ioaaJZrojhBe2Pzimmd2gfOVAhdrVDc4rkg2iYuzJWsvs/EnU
	b0Hwx0+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbD4A-0000000BFT1-1qrW;
	Wed, 09 Dec 2026 08:30:22 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbD3w-0000000BFRI-1e8f;
	Wed, 09 Dec 2026 08:30:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7938361F99;
	Wed,  9 Dec 2026 08:30:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27C3F1F00936;
	Wed,  9 Dec 2026 08:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796805007;
	bh=P0Uxr8CViKEb8T7FpEpHZv5VUBQyJGT9V20S+8XQbfY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cR0LGTa7/6mE6vsXP7KWaAgzKBaML3avJti+tgAU8OAJeZGV+ikbI9aSJi6yXDbYK
	 YZb3+Tj6s/Yc9F8faswAYchxQsTWkyuEN26sUBUfpvG1YJH/OYVSMrWHMdPCIFhwiF
	 XJ931KmjYIVWDremL+TXB3x9yr5g94NL2rgaTwctazpXhLK5Bk0TOmiP69kDNfaWSL
	 kG+4KqaPKMipq9E2hoqi+5ZiDpJGbAjY+Nk+HDcOrdGD8ICubj5QREPAM5Hm5zhsbv
	 Hhsj8uhlva8v3CTltOdWcA3DnvRMYU880JoRb07I7vQi5s33KhIZfsMjKuRl0a/IEg
	 4BuM/9ul7KqPg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB313808236;
	Wed,  9 Dec 2026 08:30:07 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v9 00/20] Add Counter delegation ISA extension support
From: patchwork-bot+linux-riscv@kernel.org
Message-Id: <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 08:30:05 +0000
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
In-Reply-To: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
To: Atish Patra <atish.patra@linux.dev>
Cc: linux-riscv@lists.infradead.org, will@kernel.org, acme@kernel.org,
 anup@brainfault.org, irogers@google.com, robh@kernel.org, pjw@kernel.org,
 mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org,
 james.clark@linaro.org, namhyung@kernel.org,
 linux-arm-kernel@lists.infradead.org, conor@kernel.org,
 linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 devicetree@vger.kernel.org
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to riscv/linux.git (for-next)
by Paul Walmsley <pjw@kernel.org>:

On Fri, 07 Aug 2026 01:08:55 -0700 you wrote:
> This series adds the counter delegation extension support. It is based on
> very early PoC work done by Kevin Xue and mostly rewritten after that.
> The counter delegation ISA extension(Smcdeleg/Ssccfg) actually depends
> on multiple ISA extensions.
> 
> 1. S[m|s]csrind : The indirect CSR extension[1] which defines additional
>    5 ([M|S|VS]IREG2-[M|S|VS]IREG6) register to address size limitation of
>    RISC-V CSR address space.
> 2. Smstateen: The stateen bit[60] controls the access to the registers
>    indirectly via the above indirect registers.
> 3. Smcdeleg/Ssccfg: The counter delegation extensions[2]
> 
> [...]

Here is the summary with links:
  - [v9,01/20] RISC-V: perf: fix resource cleanup on driver probe failure
    (no matching commit)
  - [v9,02/20] RISC-V: Add Smcsrind and Sscsrind ISA extension CSR definitions
    (no matching commit)
  - [v9,03/20] RISC-V: Add Smcsrind and Sscsrind ISA extension definition and parsing
    (no matching commit)
  - [v9,04/20] dt-bindings: riscv: add Smcsrind and Sscsrind ISA extension descriptions
    (no matching commit)
  - [v9,05/20] RISC-V: Define indirect CSR access helpers
    (no matching commit)
  - [v9,06/20] RISC-V: Add Smcntrpmf extension parsing
    (no matching commit)
  - [v9,07/20] dt-bindings: riscv: add Smcntrpmf ISA extension description
    (no matching commit)
  - [v9,08/20] RISC-V: Add Ssccfg extension CSR definition
    (no matching commit)
  - [v9,09/20] RISC-V: Add Ssccfg/Smcdeleg ISA extension definition and parsing
    (no matching commit)
  - [v9,10/20] dt-bindings: riscv: add Counter delegation ISA extensions description
    (no matching commit)
  - [v9,11/20] RISC-V: perf: Restructure the SBI PMU code
    https://git.kernel.org/riscv/c/2d54bac9e935
  - [v9,12/20] RISC-V: perf: Modify the counter discovery mechanism
    https://git.kernel.org/riscv/c/d03059d2681d
  - [v9,13/20] RISC-V: perf: Add a mechanism to defined legacy event encoding
    https://git.kernel.org/riscv/c/e0cbd78868fe
  - [v9,14/20] RISC-V: perf: Implement supervisor counter delegation support
    https://git.kernel.org/riscv/c/14e7a76e9638
  - [v9,15/20] RISC-V: perf: Skip PMU SBI extension when not implemented
    https://git.kernel.org/riscv/c/0a44572cfe1f
  - [v9,16/20] RISC-V: perf: Use config2/vendor table for event to counter mapping
    https://git.kernel.org/riscv/c/9ef0496c5dfe
  - [v9,17/20] RISC-V: perf: Add legacy event encodings via sysfs
    https://git.kernel.org/riscv/c/b2fb86c9da47
  - [v9,18/20] RISC-V: perf: Add Qemu virt machine events
    https://git.kernel.org/riscv/c/8aed2e9fc76e
  - [v9,19/20] tools/perf: Support event code for arch standard events
    https://git.kernel.org/riscv/c/13c07cf38645
  - [v9,20/20] tools/perf: Add RISC-V CounterIDMask event field
    https://git.kernel.org/riscv/c/b06114f8e746

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
