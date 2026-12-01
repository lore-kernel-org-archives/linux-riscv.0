Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2DCF606A327
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 05:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uclRit+1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2tk3GSF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:Cc:To:From:Subject:
	References:In-Reply-To:Message-Id:MIME-Version:Content-Type:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p1CfItOSlpCSK1WqGnFndUDnL1P8uQ2D2xWgbX/vqc0=; b=uclRit+1hRUCzxwJQodlcfUQ57
	XSHTl7HCi/UPx8UnjSWJ0s0VGPmnYsfZWNDfjlb4PEPHHA1lZGqvDfO7lusCvvruXXnPUzIgoSCyA
	YpfyG18CKVzXpejXqAzPwj9ogsm9JhLPjuyt150wu+uA2pTdrkTnmDJPnES9O0xpsPAAAxraGmWNQ
	lK9makdOGb8iuZdhnB6+tW5+9KkpTQ31aHyvbebEnnLl9ZSI9ZYktdFIY8Ay5y9BPfQdlpx/oFNPG
	L8QhQLXcKjzQBtVWoskvIVffMxuuA3iejTJaIj/Ns8gFHZA/6fSVdWeISzR6vTLFsqP1tDH7XQJYO
	Cs74UwHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYG6E-00000006gJN-0vRy;
	Tue, 01 Dec 2026 05:08:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYG6C-00000006gJ9-27dA;
	Tue, 01 Dec 2026 05:08:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8B931613FD;
	Tue,  1 Dec 2026 05:08:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F7B41F000C1;
	Tue,  1 Dec 2026 05:08:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796101695;
	bh=fe/PCCGRv1HmD0PFjrAZXTDg3TWdqAD3CqFVeF3gD9w=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=h2tk3GSFmPBwe31po8j5FqLVG9u8jb+UGJG9eHlS77BmR0iW2IIs3rg35WJLIn8Nl
	 ROTH7I48kKsHlMYY6iCtYyQmm9hdmFjniLf02Gj0M86QTITCB22GE5zZCLpQbi3BTw
	 3Ic2PUBNXcDoSb+RsG9a8vSket8XIlv0r6EUg5gpkgukEBtKrh9JNMvzJ5/hZ3wbNt
	 wHA1bu3J8XpMDm7x5r9jyBCli+9HkA9dwnP+HEvizkhDcUET1IpQZyFBumspu2dNku
	 XU9O7X9FiBVJR7NRCnhdgA8bvo3h+dG2JTwJht31/8eK1afKGMV7cyEN6taG68ODcz
	 kD6RTOPGx9RZw==
Content-Type: multipart/mixed; boundary="===============6543000562624551542=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <df58688b80602d9a0bec24b41712d781c3673607217bb750fe9f13adbc94f756@mail.kernel.org>
In-Reply-To: <20261201042201.3199928-11-song@kernel.org>
References: <20261201042201.3199928-11-song@kernel.org>
Subject: Re: [PATCH v3 10/22] powerpc, csky, mips, sh: Mark the accessors behind current notrace
From: bot+bpf-ci@kernel.org
To: song@kernel.org,linux-kernel@vger.kernel.org,linux-trace-kernel@vger.kernel.org,live-patching@vger.kernel.org,linux-arch@vger.kernel.org,linux-arm-kernel@lists.infradead.org,linuxppc-dev@lists.ozlabs.org,linux-riscv@lists.infradead.org,bpf@vger.kernel.org
Cc: rostedt@goodmis.org,mhiramat@kernel.org,mark.rutland@arm.com,peterz@infradead.org,tglx@kernel.org,frederic@kernel.org,paulmck@kernel.org,catalin.marinas@arm.com,will@kernel.org,maddy@linux.ibm.com,mpe@ellerman.id.au,npiggin@gmail.com,chleroy@kernel.org,pjw@kernel.org,palmer@dabbelt.com,aou@eecs.berkeley.edu,alex@ghiti.fr,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,ojeda@kernel.org,kernel-team@meta.com,song@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:08:11 +0000 (UTC)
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

--===============6543000562624551542==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> powerpc, csky, mips, sh: Mark the accessors behind current notrace

TL;DR: Microblaze's current_thread_info() is not marked notrace; once inline
stops implying notrace, ftrace may possibly recurse without bound before the
recursion bit is set. Should it get the same annotation?

> diff --git a/arch/csky/include/asm/thread_info.h b/arch/csky/include/asm/thread_info.h
> --- a/arch/csky/include/asm/thread_info.h
> +++ b/arch/csky/include/asm/thread_info.h
> @@ -42,7 +42,7 @@ struct thread_info {
>  #define thread_saved_lr(tsk) \
>  	((unsigned long)(((struct switch_stack *)(tsk->thread.sp))->r15))
>  
> -static inline struct thread_info *current_thread_info(void)
> +static inline notrace struct thread_info *current_thread_info(void)
>  {
>  	unsigned long sp;
>  

[ ... ]

Microblaze also selects HAVE_FUNCTION_TRACER and does not select
THREAD_INFO_IN_TASK, and its current_thread_info() is still a plain inline:

arch/microblaze/include/asm/thread_info.h:
    static inline struct thread_info *current_thread_info(void)
    {
        register unsigned long sp asm("r1");

        return (struct thread_info *)(sp & ~(THREAD_SIZE-1));
    }

On microblaze, current is the r31 register variable, so this helper is not
behind current.  It is behind preempt_count() though, because microblaze
uses the generic include/asm-generic/preempt.h:

    static __always_inline int preempt_count(void)
    {
        return READ_ONCE(current_thread_info()->preempt_count);
    }

The recursion protection reaches it before the recursion bit is set:

function_trace_call()
  ftrace_test_recursion_trylock()
    trace_test_and_set_recursion()
      trace_get_context_bit()
        interrupt_context_level()
          preempt_count()
            current_thread_info()

preempt_disable_notrace() at the end of trace_test_and_set_recursion() also
reaches it through preempt_count_ptr().

Right now the helper is still notrace because inline implies notrace.  Once
a833438864c3 ("compiler_types: Move notrace from inline to __always_inline")
removes that, can an out-of-line copy of microblaze's current_thread_info()
get an mcount call, so that tracing it re-enters the callback before the
recursion bit is set and recurses without bound?

This is the same condition the patch handles on csky, mips and sh, where
current_thread_info() is behind both current and the generic
preempt_count().  The arm64 patch 4a65f9d5e118 says the generic preempt count
helpers are __always_inline, but they depend on the arch's
current_thread_info().

No commit in this series touches arch/microblaze.  m68k, nios2 and arc keep
a plain inline current_thread_info() but do not select HAVE_FUNCTION_TRACER.

Should arch/microblaze/include/asm/thread_info.h get the same notrace
annotation, here or in the preempt count patch?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46577721107
--===============6543000562624551542==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============6543000562624551542==--

