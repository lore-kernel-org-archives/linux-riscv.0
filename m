Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD7E606A322
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 21:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yyjgBtWr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biqcjAKf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:Cc:To:From:Subject:
	References:In-Reply-To:Message-Id:MIME-Version:Content-Type:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=L9rEJ/zTd+Ux1lu0x94kqe1+64OIMAqBBirpy799dVU=; b=yyjgBtWrgLH8EIYMefIX4CNxqt
	stHhbYNWZ6iKVKJAAsgAqOzeLwCaAacCu1irGCril9X0y/qAAioQoW3RPfL12XbnPjVDXX+cass7k
	shYbSD6WRkEr1HEf7bGF4edhLOfQkmU4Jb1saiFOb1rpe2USsxgJlVNbdClYGiJUQpQDcrayqPWl+
	en4aVnzbtkM4bzrztpKIAO3kxr0imgMBPkD+K4uoQBzGzkxEqeLc57+FWuL8pKI4aCNgjmVGfDzK1
	iV1ISvwpUCH2MvwQ6zSPRHWqFyRBztUNLkurAlwNooZdRsguYodw3/MCldRLGSIrRsvsRErnfxoPI
	dGpHebzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYViV-00000009UmC-1NXj;
	Tue, 01 Dec 2026 21:48:51 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYViU-00000009Ull-1bSG;
	Tue, 01 Dec 2026 21:48:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0EFFA42B80;
	Tue,  1 Dec 2026 21:48:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 941601F000C1;
	Tue,  1 Dec 2026 21:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796161729;
	bh=Lwaol2NdH9Ds2Rnw6djcib2i7nqlrFF8UY7flFsGfzw=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=biqcjAKfUyIlT+oJSVVviMOSXqZaCIDJRV1ndtnceqlUc/D4EVOa9upiaFyVf5Ggn
	 Az31kqkx/c8YRJSWz6axw01vVhPl6BIlxdcx8zyDxXPlceTU+Mtsosu/yJH4E1tm7s
	 g3jFe5yc8ppIdUqlVYHShl5D+zHs2joELN5mMsM36hhvZJk+KRbdUAWZxPf7JWwu2+
	 VLRkCNF1b0V6FWxxdy8UJhGmm0370HO8D4Rx+gqNtK1d42VHX8ehPZYwVyBNbzzwjE
	 cokDnLgdmgcpo79DrhCz1+l4LekNYCiQBUSkI+XbEhO7rHcvQeCIY/LdzJRv+tQrRT
	 dPsOTZJpIWeHQ==
Content-Type: multipart/mixed; boundary="===============4620686910326288090=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <0aab52f0c49692ab735e03b06e95cd138a85fc4ad37e76751d99d4cbbd517a46@mail.kernel.org>
In-Reply-To: <20261201042201.3199928-2-song@kernel.org>
References: <20261201042201.3199928-2-song@kernel.org>
Subject: Re: [PATCH v3 01/22] x86/paravirt: Mark native pv_ops helpers notrace
From: bot+bpf-ci@kernel.org
To: song@kernel.org,linux-kernel@vger.kernel.org,linux-trace-kernel@vger.kernel.org,live-patching@vger.kernel.org,linux-arch@vger.kernel.org,linux-arm-kernel@lists.infradead.org,linuxppc-dev@lists.ozlabs.org,linux-riscv@lists.infradead.org,bpf@vger.kernel.org
Cc: rostedt@goodmis.org,mhiramat@kernel.org,mark.rutland@arm.com,peterz@infradead.org,tglx@kernel.org,frederic@kernel.org,paulmck@kernel.org,catalin.marinas@arm.com,will@kernel.org,maddy@linux.ibm.com,mpe@ellerman.id.au,npiggin@gmail.com,chleroy@kernel.org,pjw@kernel.org,palmer@dabbelt.com,aou@eecs.berkeley.edu,alex@ghiti.fr,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,ojeda@kernel.org,kernel-team@meta.com,song@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 21:48:46 +0000 (UTC)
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

--===============4620686910326288090==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> x86/paravirt: Mark native pv_ops helpers notrace

TL;DR: Design question: Peter Zijlstra's v3 objection to sprinkling notrace on
native pv_ops helpers as unmaintainable looks unresolved; is there an
alternative, or was it settled elsewhere?

> diff --git a/arch/x86/include/asm/desc.h b/arch/x86/include/asm/desc.h
> --- a/arch/x86/include/asm/desc.h
> +++ b/arch/x86/include/asm/desc.h

[ ... ]

> -static inline void native_write_idt_entry(gate_desc *idt, int entry, const gate_desc *gate)
> +static inline void notrace native_write_idt_entry(gate_desc *idt, int entry, const gate_desc *gate)
>  {
>  	memcpy(&idt[entry], gate, sizeof(*gate));
>  }

In the v3 discussion, Peter Zijlstra objected to this approach:

  I must say.. I hate this with a passion. This is unmaintainable garbage.

Steven Rostedt asked for elaboration and defended the annotations as being
analogous to noinstr, but no further reply from Peter or the author is in
the thread.

Is there an alternative to sprinkling explicit notrace on each of these
native helpers that addresses that maintainability concern, or has the
objection been settled elsewhere?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46748297297
--===============4620686910326288090==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============4620686910326288090==--

