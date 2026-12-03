Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19507606A32C
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 04:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hoSqXC3f;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eATdWnfZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uNo+gPzTsjaGJM3xDRcKuEg9iVwVMZ7JS1LgNaoyYBs=; b=hoSqXC3fimHeZzYQ7qiyz5Eqew
	Cbtyt8u7oa2AbKTlEXRNSxC6WMiJ1O6SnuZBSGJGrvp9OkBkPSuNm66gNo4jJ+RX/ZFs/p8k3LQOb
	hHjvj8Gh95aKBW+8hGdMyaTeI3v+QDvfFc2ffBJ8HSZqICG380Fmemzw3R0Rlt6TMU3VUBMPu0ALj
	VWyx1CCzZfZxrbb9y2/jGMsGchW9BdH3bWCve5XbBnOe3d4baXth8mcODauZYk8GgvmC4xyNoDNHh
	E89uPhi3XhhWvmZt/7jEPRgMJOoHUO1yAyzUP0sU5IGHVj9caPqS/ktiYMwnpGw3Al8nO7plwYzVw
	pY5QTg3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxzN-0000000DSr9-3PIV;
	Thu, 03 Dec 2026 04:00:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxzN-0000000DSqo-1oox
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 04:00:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DFE1F436BE;
	Thu,  3 Dec 2026 04:00:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA9331F000C1;
	Thu,  3 Dec 2026 04:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796270408;
	bh=7NunC/ZT73AJzg4d0L8Q58O1xbzHyLG5wPq2KjIoD5A=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=eATdWnfZF4lpXYdX0yW5t92gH8xiySXKiPbvD0nkmEaSM6v/zb8p7N+DEStGvtVLc
	 TM/JnYI87SvunN2RT9WCsEQ/bZbfHYrDRi++i4OX8P1Jd0Ft+OuTGLVupjC3j7z3Ar
	 l5zjevIQUSIenQyWjv/fcPVVSOzo42kGv3Q0xByabyFYJVkcCaP+hXoJ0pyTEt7Jtg
	 siT6vBRqOEbPtRgrw9P/Zjx5Hj/neAn+oPXvU3qB7Pv5uVImmZZuBi07x5xNlNODeD
	 JL0hw/Bk6AD8Bo+sSNE4SlT+aly26RC2jCFlq1gmDY2UiQbPQuxIFxzlujGB7BiLnS
	 9W3HqUlcRTm5Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE8AC3808236;
	Thu,  3 Dec 2026 04:00:08 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH bpf-next v2 0/4] riscv,
 bpf: Miscellaneous JIT optimizations
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179627040724.2349450.3726702749123666897.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 04:00:07 +0000
References: <20261202023237.3775024-1-pulehui@huaweicloud.com>
In-Reply-To: <20261202023237.3775024-1-pulehui@huaweicloud.com>
To: Pu Lehui <pulehui@huaweicloud.com>
Cc: bjorn@kernel.org, bpf@vger.kernel.org, linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, puranjay@kernel.org,
 pjw@kernel.org, palmer@dabbelt.com, alex@ghiti.fr, pulehui@huawei.com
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Wed,  2 Dec 2026 02:32:33 +0000 you wrote:
> From: Pu Lehui <pulehui@huawei.com>
> 
> This series brings four improvements to the RISC-V BPF JIT:
> 
> - Patch 1 fixes forward jump offset calculation across JIT passes so
>   large programs (e.g. no_limits/dump) converge in 2 passes instead of
>   hitting NR_JIT_ITERATIONS.
> - Patch 2 reuses the tailcall epilogue across multiple bpf_tail_call()
>   sites on RV64 to shrink JIT image size.
> - Patch 3 introduces a per-image PLT on RV64 to eliminate stop_machine()
>   in bpf_arch_text_poke(), reducing trampoline attach/detach latency.
> - Patch 4 removes the now-redundant RV64 arch_bpf_trampoline_skip() and
>   4-byte-aligns the skip nop in invoke_bpf_prog().
> 
> [...]

Here is the summary with links:
  - [bpf-next,v2,1/4] riscv, bpf: Fix forward jump offset calculation during JIT passes
    https://git.kernel.org/bpf/bpf-next/c/98e822f5f824
  - [bpf-next,v2,2/4] riscv, bpf: Reuse tailcall epilogue across tailcall sites
    https://git.kernel.org/bpf/bpf-next/c/d8a32701ba53
  - [bpf-next,v2,3/4] riscv, bpf: Eliminate stop_machine in bpf_arch_text_poke with per-image PLT
    https://git.kernel.org/bpf/bpf-next/c/583227375d0e
  - [bpf-next,v2,4/4] riscv, bpf: Remove arch_bpf_trampoline_skip
    https://git.kernel.org/bpf/bpf-next/c/c3b1e2d1221e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
