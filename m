Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC629606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 17:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oL3WL8G1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFwJELMQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:Cc:To:From:Subject:
	References:In-Reply-To:Message-Id:MIME-Version:Content-Type:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NF+S4TXmxeiDcAlwz0nHWDMuzFM5gV41XBw/UUejFGw=; b=oL3WL8G150GJnNuqo9oAZFYueQ
	FCUl2g4Ncnapwh2W/mnraALg7iaFl8oWWICDybJar22YohDPpOjFC1FQ4K68Nb4THYuKWnJgvzHDb
	sOMqflGkPIXlTER/RJFI0zdwWe9ta2Yx8OeFc+tSuvYYCG9ROLPpf2o5o+MV9lHated6BhwhlBOZt
	yZgOAuZawmZeeXJlU7U1YKHU/y736dn+EzZGeY/dt5CM0pdVxJoPbbPlczJcf4HJxFT1SYWOOSgGu
	yieUSa3iZOJTCusUvmQkA1iY+mVPKWxbW/vkn92ZAg+ddKZeUe/LgLlr2v+oQL/8CxNnjULMTpyKV
	L3eDGjcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xibK4-00000004O2m-0t3j;
	Tue, 29 Dec 2026 17:49:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xibK2-00000004O2L-2yPp
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 17:49:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EF43061218;
	Tue, 29 Dec 2026 17:49:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE3761F000DD;
	Tue, 29 Dec 2026 17:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798566557;
	bh=eXnugT/oREdSyEymu/sE4v56tAjTw1Kb12O1ajRFGHc=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=YFwJELMQTxi6R5i2h4BVp2Ei4rFczDAes6wgQ6gnBBfeOrLZwxq6tvQurHKxlrdOw
	 aTaKOXSdIcHiFdMQxUnf94T8bFwuLjRr2PnVENfcf4fwSjzWwviMfg2IPUDcxX/JdQ
	 6XuVjLEWBJClbAeq5NrsXca2AiMtNETwBOqBxUAIP9/2VFE1TWXKzlM6A68sqD108i
	 dUEc4J+88+ACxBhwqnBkdhYsb6YsxkmNvVEt58uYykd93wNZ0k0Vlo+o3zRA+pcQ9B
	 2GDiCh9LMesomoXhFq4+y8BMuxuwm0qKCuPlt9C7OKFbh2rvRvha1T7/uBMWHoBsWL
	 lulDde35hWM1A==
Content-Type: multipart/mixed; boundary="===============5690910310820084182=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <0e80d4906c45575ed46e20bca3d29832c959ce59bfc30478ad36bced86ab0fce@mail.kernel.org>
In-Reply-To: <20261229170450.1029249-1-utkuerol71@gmail.com>
References: <20261229170450.1029249-1-utkuerol71@gmail.com>
Subject: Re: [PATCH bpf v2] riscv, bpf: Do not count a NULL-slot tail call in the RV32 JIT
From: bot+bpf-ci@kernel.org
To: utkuerol71@gmail.com,luke.r.nels@gmail.com,xi.wang@gmail.com,pulehui@huawei.com
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,bjorn@kernel.org,bpf@vger.kernel.org,linux-riscv@lists.infradead.org,utkuerol71@gmail.com,stable@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue, 29 Dec 2026 17:49:15 +0000 (UTC)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5690910310820084182==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> riscv, bpf: Do not count a NULL-slot tail call in the RV32 JIT

TL;DR: Nit only: in the RV32 tail call JIT, the comment "tcc = temp_tcc;"
below the new counter decrement looks stale and contradicts the new comment.
No functional issue is raised.

> diff --git a/arch/riscv/net/bpf_jit_comp32.c b/arch/riscv/net/bpf_jit_comp32.c
> --- a/arch/riscv/net/bpf_jit_comp32.c
> +++ b/arch/riscv/net/bpf_jit_comp32.c

[ ... ]

> @@ -823,6 +827,9 @@ static int emit_bpf_tail_call(int insn, struct rv_jit_context *ctx)
>  	off = ninsns_rvoff(tc_ninsn - (ctx->ninsns - start_insn));
>  	emit_bcc(BPF_JEQ, RV_REG_T0, RV_REG_ZERO, off, ctx);
>  
> +	/* The tail call will be taken, so consume one from the counter. */
> +	emit(rv_addi(RV_REG_TCC, RV_REG_TCC, -1), ctx);
> +
>  	/*
>  	 * tcc = temp_tcc;
>  	 * goto *(prog->bpf_func + 4);

This isn't a bug, but is the "tcc = temp_tcc;" line in the comment below
the new decrement still accurate?

There is no temp_tcc in this function any more, and the code under that
comment only loads prog->bpf_func and emits the epilogue.  The new
one-liner says the counter is consumed by the addi above, while the
following comment says it is done by "tcc = temp_tcc", so the two adjacent
comments describe the same update differently.

Could the stale "tcc = temp_tcc;" line be dropped or folded into the new
comment?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52575150334
--===============5690910310820084182==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============5690910310820084182==--

