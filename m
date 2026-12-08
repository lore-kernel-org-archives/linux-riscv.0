Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264D3606A31D
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 00:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PNtsvPFi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zs/72Vuu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sWwqDBQOdwE3hBcZKdHzKMzpy4bCDvYeIujrti5vZsE=; b=PNtsvPFighamwAu4dZ/9EL30w6
	EO6XcCWW+Qae7fdt7BxydccrYpHGqpoSl90mMET3kFWAsSECYeptRjeqWUO3pRRaPtfo2Km5K0ay4
	Ut/7x9FJU6w+ld/hbEx/rzn8Vzegf+GrmtEz191QwTb3fs/duRKn6zBr8rQ1lI/iZluhMe9050e2T
	e2mcN6SXAw10aYT5r9TPClWDVPrqUONTVuA1b4+eLcIZQMssEwDZJJ57RwBeLKnLCtBMzTaOH9/vm
	Sts5T9JrAhPuET+Yzdd4NmG6pvHXH9cjWzwclFNkjVtoY/4qu9RQ0onT4C3UhMTPbfcskhysyYQ/T
	Nny2aA6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajRI-00000007sS5-0e2p;
	Tue, 08 Dec 2026 00:52:16 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajRD-00000007sRU-2u2Y;
	Tue, 08 Dec 2026 00:52:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BC2D7600AD;
	Tue,  8 Dec 2026 00:52:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 083921F0092B;
	Tue,  8 Dec 2026 00:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796691130;
	bh=wwEsgke7vZiXqiVe4BLn0G02JpStVeEMMD3uX1D3XcE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zs/72Vuu3Y9bxhFHziv/O6wzOKTInDHYXLppQa23oxUTUCOaUWIAl8WpLSDOvGJ90
	 HGOWDhrYFhpeNmDNPtwfiIuK95YVQmQciYTjR+Y5Sb3D0tlUc2F7+0nH3mqKBTniSY
	 AEhnWp0b0YIq6Y2b/baTIlZert9dGJ+TdDXX0vJ5wdOYnxJS6PTN4nciq881ORyp1H
	 wnHs3KF2YvPdhaO5G8PdJ+KMbwmTYI7yNVHimjgej/juQK56+ubf9pctEOw1fIVEIR
	 rQtHevR5cCnmNDL2eIzn0clx6gQd23sgzXr/nV3wDGMHLKpgyegBsTJWIjnjsH1W9s
	 QawTnSiTV95og==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: song@kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Date: Tue, 08 Dec 2026 09:52:02 +0900
Message-ID: <undine-1796691122241716059-d89128f96377d57d@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <CAPhsuW4C2LuYhgx49xxc8simnX9tU8H_khE8c77rjEDQ5KEP0w@mail.gmail.com>
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local> <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local> <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com> <undine-1796351292985256604-4bff1b4983af2813@undined.local> <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com> <undine-1796398914565982910-3410a3bada702b0f@undined.local> <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com> <20261207150759.0c42485d@gandalf.local.home> <CAPhsuW4C2LuYhgx49xxc8simnX9tU8H_khE8c77rjEDQ5KEP0w@mail.gmail.com>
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

Hi Song,

On Mon, 7 Dec 2026 14:56:45 -0800
Song Liu <song@kernel.org> wrote:

> > You shouldn't need to look at the kernel/trace directory, as that's
> > something that shouldn't be bothered with it.
> 
> To confirm, we mostly need to look at ftrace.h and trace functions in
> arch/*. Is this correct?

Not only ftrace.h and arch/* trace functions: we also need to cover the
inline helpers in non-tracing headers that are called from notrace code
or before ftrace's recursion protection is acquired.

For example:
- tracing_gen_ctx() / tracing_gen_ctx_flags() (used before
  preempt_disable_notrace() and recursion checks) call
  arch_local_save_flags() and arch_irqs_disabled_flags() in
  arch/*/include/asm/irqflags.h.
- trace_test_and_set_recursion() uses current / current_thread_info()
  before setting current->trace_recursion.
- is_kernel_text() (called via core_kernel_text() in MIPS
  prepare_ftrace_return()) calls in_gate_area_no_mm().

> > Well, notrace shouldn't need to be part of __always_inline as an inlined
> > function is never traced ;-)
> 
> It appears to me that __always_inline doesn't guarantee there is no
> out-of-line version of the function. There are multiple reasons for this:
> 1. An __always_inline function can be called via a function pointer, for
>    example, tcp6_gro_receive.
> 2. An __always_inline function defined in .c file can be called from another
>    file, for example, current_obj_cgroup.
> 
> Therefore, I think we still need notrace in __always_inline. 22/22 of v2 here
> actually includes this change. WDYT?

Agreed. If that happens, keeping notrace on __always_inline preserves the
existing guarantee that those helpers stay untraced.

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
