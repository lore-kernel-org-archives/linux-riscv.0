Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6871606A339
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 14:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mptV5RKe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxPqXelc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:Cc:To:From:Subject:
	References:In-Reply-To:Message-Id:MIME-Version:Content-Type:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R4rmW4kmDdORyUXXYyVD0Adge247BFgBnqNnfV234II=; b=mptV5RKerY+TxOHb2z0gjV3ybV
	HXp4FBo8Hd6BgUDk/s7I3RFI1uYQyDdpKzDbCxudOGC3N+pzIDdU/mzzmupDHTq/utrCNKC0wHb2n
	D29ss7IPdjn8vdTz+dSl4SVseYS1bLMYYp52Jc8S7FmLb9KnMxZ4OncMqCPIxlPQdci9wedMCfJNS
	UFzSbb8Oqc8+N0oRNWsJUYiCh5j+ql0PPLmdE/0lpVehLOACRJxRC7NaljbCT/wvXCzt1tN7jmQ+B
	QTGPw04yFdhM4XwkDc7yU0MOB0gPi8DJ757gf8/lOBe6ySJkRddjo0ueXr/2uli1cXbcSghunC5JG
	ivdg3JOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOhZ-00000008NAH-2wkZ;
	Tue, 01 Dec 2026 14:19:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOhZ-00000008N9z-0vWD
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 14:19:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E1312446F0;
	Tue,  1 Dec 2026 14:19:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEF881F00925;
	Tue,  1 Dec 2026 14:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134764;
	bh=c+eq0Xvy3SDU4PNxtw7TQZHfBd9Y+mJvRbQVj3K1ZIk=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=oxPqXelcMJL3Ah86e36/Zv/bhZtQrspFahqWPaXQ5xLediKRyjjWr2N0zB1x8P8iv
	 8qqA7pD+2TMMCeJOXjTUtRbjVj60QmJvE6wxxjjfIXkHqB7omhMV7q+TGLfoJIWATH
	 +h0aPfFEC95225wTtEo+eZQlfsGTKlDZGCFf/Bx+IqLaQlOpgicb8mKIkLP++v4HM9
	 Ky9BsXkp3D8XzigG8EtaJqCM9OaKpUJzr9XYx4NOYDTJEy9wbUiVyjgR/pgWsMI6T7
	 /w2VDv1wFGQYEZS57+68iiKPgTx35I0ghCaa7qxtFpZ1uvbf8kU5ffo2Q/2A6qctd4
	 bHesYKbGNAMHA==
Content-Type: multipart/mixed; boundary="===============7326159753600941627=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <e8fa643ec96c4ede6053d21139ee7a9ef4035b778464e8d753d6ccc4fecda8b5@mail.kernel.org>
In-Reply-To: <20261201133404.2227100-4-pulehui@huaweicloud.com>
References: <20261201133404.2227100-4-pulehui@huaweicloud.com>
Subject: Re: [PATCH bpf-next 3/4] riscv, bpf: Eliminate stop_machine in bpf_arch_text_poke with per-image PLT
From: bot+bpf-ci@kernel.org
To: pulehui@huaweicloud.com,bjorn@kernel.org,bpf@vger.kernel.org,linux-riscv@lists.infradead.org,linux-kernel@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,puranjay@kernel.org,pjw@kernel.org,palmer@dabbelt.com,alex@ghiti.fr,pulehui@huawei.com,pulehui@huaweicloud.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 14:19:21 +0000 (UTC)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7326159753600941627==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> riscv, bpf: Eliminate stop_machine in bpf_arch_text_poke with per-image PLT

TL;DR: Nit only: the fentry slot layout comment writes "jalr t1, %pcrel_lo",
but the code emits jalr with t0 as link register and t1 as base.

> diff --git a/arch/riscv/net/bpf_jit_comp64.c b/arch/riscv/net/bpf_jit_comp64.c
> --- a/arch/riscv/net/bpf_jit_comp64.c
> +++ b/arch/riscv/net/bpf_jit_comp64.c

[ ... ]

> +/*
> + * fentry slot layout:
> + *   +0: auipc t1, %pcrel_hi(plt)        (fixed at JIT compile time)
> + *   +4: nop | jal | jalr t1, %pcrel_lo  (atomically patched at RV_FENTRY_POKE_OFF)
> + */

This isn't a bug, but the long-jump form here reads as "jalr t1, ...", which
by the convention used in the rest of this comment would make t1 the link
register.

gen_poke_insn() actually emits:

    /* link t0 even for JUMP so PLT switches to CALL stay safe */
    *insn = rv_jalr(RV_REG_T0, RV_REG_T1, lower);

so rd is t0 and t1 is the base.  The trampoline saves t0 as the return
address of the traced function and returns through it.

Would something like "jalr t0, %pcrel_lo(t1)" match the code better?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46660875400
--===============7326159753600941627==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============7326159753600941627==--

