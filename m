Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D754606A325
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 01:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HiokeuIQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jORNdWVw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QYqoFye0IB8htPKv+KxEGFGFUZnSdKT1/mcxjMxLWC0=; b=HiokeuIQ24ocZcKGGA/IiA+T4B
	ApORqj2B9QpmiB3O8ZWbsYbFryxbEoVMWvgrKHBx/aEYnmujQXWpOTIrcaj9+cat2RFCkIAV37wJW
	dbqo192/Pvs0bOhlpbxBpWNl3xIgRr8hDlUjSCtW7Am/uGgpf30bMTouQ+0818jFItrf1zLZB1+/6
	6d9JZ1lfNJouRmmRvYFT7ajyca6eR0VhJdThXNzKzArlMjhKPMz7vEDwurWkUi0e4MD+sN2o4m6C5
	3b17Dib8315kE8/ZFC5xoZFnNagyRlINPb5Xc7IL96qcbiaaEg2Hxo3QgQYtQbLrVKOs03dWS7dxC
	+xXKNrTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqbM-00000002s4Z-1jyQ;
	Mon, 30 Nov 2026 01:54:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqbL-00000002s4K-0jfI
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 01:54:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AC259441E9;
	Mon, 30 Nov 2026 01:54:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 544A91F00896;
	Mon, 30 Nov 2026 01:54:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796003682;
	bh=c6CwHP5WeVY1AoIa+WAmcjEhOEh5HZYE/ZZ+2vqtoZQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jORNdWVwZqgDV6p/sv7yIb4wgkiiT1Kt+f2QNEjPOBMTLWBoHO1VGUta/PxHbV66Q
	 mB/5s2h7L9W+9cxP2HgG0dhUljfJF7Vbugeic4NhLWkI7ehJ81noL/CyxsmraHsF8q
	 P/AYb6g9JzxRgfErEOg6GNSmyNkAibP3jXpxE+qYF8UQDM+9m/WTvoOmwhM3n6GoA+
	 B1STXYn4GTDr1Z28iqitTiKjcgRxE9UInKUp6wTKUxMLYWFOT+Ovp+ikA1v9MIiPk/
	 pkR5zrr+rKewaS1xmgDg9O5GIs4iBSeuLpJcWNAqb6LiiTjt+2nbA2voHEOLp3vQzR
	 p8uNQXGe0Tl+A==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Oleg Nesterov <oleg@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Guo Ren <guoren@kernel.org>, Pekka Enberg <penberg@kernel.org>, =?utf-8?q?Patrick_St=C3=A4hlin?= <me@packi.ch>, linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, Palmer Dabbelt <palmerdabbelt@google.com>, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v6 1/3] riscv: kprobes: fix out-of-bounds read in riscv_probe_decode_insn
Date: Mon, 30 Nov 2026 10:54:37 +0900
Message-ID: <undine-1796003677244375951-a71b6d049d6715b9@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261129-probes-in-lrsc-v6-1-f97e90cf07cf@mobileye.com>
References: <20261129-probes-in-lrsc-v6-0-f97e90cf07cf@mobileye.com> <20261129-probes-in-lrsc-v6-1-f97e90cf07cf@mobileye.com>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 13:09:15 +0200, Vladimir Kondratiev <vladimir.kondratiev@mobileye.com> wrote:
> riscv_probe_decode_insn() can trigger an out-of-bounds page fault
> when probing a 16-bit compressed instruction at the end of a page.
> 
> arch_prepare_kprobe() safely reads 16-bit parcels into p->opcode, but then
> passes p->addr to riscv_probe_decode_insn(), which unconditionally
> dereferences *addr as a 32-bit probe_opcode_t
> 
> If a 16-bit instruction sits in the last two bytes of a mapped page next
> to an unmapped page, the 32-bit read of *addr crosses the page boundary
> and faults.
> 
> Passing &p->opcode instead of p->addr to riscv_probe_decode_insn()
> (as arch_uprobe_analyze_insn() already does) avoid reading past the
> instruction.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-812af091-20d1-4915-97a6-741f51e07022
> Fixes: c22b0bcb1dd0 ("riscv: Add kprobes supported")
> Reviewed-by: GUO Ren (XuanTie) <guoren@kernel.org>
> Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>

Looks good to me.

Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

Thanks,

> ---
>  arch/riscv/kernel/probes/kprobes.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/riscv/kernel/probes/kprobes.c b/arch/riscv/kernel/probes/kprobes.c
> index 9e2afabf94e8..63ee5066def5 100644
> --- a/arch/riscv/kernel/probes/kprobes.c
> +++ b/arch/riscv/kernel/probes/kprobes.c
> @@ -85,7 +85,7 @@ int __kprobes arch_prepare_kprobe(struct kprobe *p)
>  		p->opcode |= (kprobe_opcode_t)(*insn) << 16;
>  
>  	/* decode instruction */
> -	switch (riscv_probe_decode_insn(p->addr, &p->ainsn.api)) {
> +	switch (riscv_probe_decode_insn(&p->opcode, &p->ainsn.api)) {
>  	case INSN_REJECTED:	/* insn not supported */
>  		return -EINVAL;
>  
> 
> -- 
> 2.43.0
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
