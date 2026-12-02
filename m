Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4108B606A323
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 13:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J5U+LgE1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWteNeJF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=45xqzxmyA2bWHUDfFoOF6XoQSg27KJRkEOlGr/9jDiU=; b=J5U+LgE1RMgMICBNHyzXzx/AfG
	JuoqVi5zSDIF9LBB8eSjmvXUlBsBwzP2WsH23jTtnQvqRsJ71EtFVPix9R78tlZhtkvn48beemD2N
	/h9HoAerUIdqePv/bTmUVU2xBjuI/ZRZX0uOxB7RKEgi6ZwS8wC708flWItuY0WAQY9FM1zN4pnLI
	K6bJH92JeF2lIRByT1mDS8Zkn8U+oTWNscq+bvpWoBwjGm9xmuToAjOKG9NsjZIwqPoPOZJ58irZm
	RLMLztSTWNWy1bX49qQ4FLAi2gLwsp+guaPa+0whpOEhalBiJwqptcoyewhsUJvdkKD/GRJfyfzuM
	f4JJWZDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkiX-0000000BdyH-0GIn;
	Wed, 02 Dec 2026 13:49:53 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkiV-0000000Bdwk-1g4f;
	Wed, 02 Dec 2026 13:49:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D1EF1627EE;
	Wed,  2 Dec 2026 13:49:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E8731F0089A;
	Wed,  2 Dec 2026 13:49:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219390;
	bh=aUDIGNso2AzPXD0hnaPTP0bw6YoOYESG1ChshDKC6Z4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mWteNeJF9xG2NcazAgecb3e7s5fHqsROj6oLwlrTCA4uvBUuPmYOGVQ3HurJ8yICU
	 0s4dbaEYBXQPUCE0Hl07I7wJffs782hRD8UwHCKL9n1gEadvOq7p89v7MeG8OWst1B
	 0ZMsntMvQxATYG1u4kx4a7ZvjKvqcr63Qdz9nng3yEgbNYKUWYZrUnOq7B9UC75sUA
	 jiNpQTLzjTWJTCkg2/ZezYM4AoKDYsjM+5q0tBkfgpQIP1YrF9z+hKrjUF3gesxexH
	 Jw3ZvrgD+ltrVxGZocOE69qSFxlyr9Tnq+7+mFyG/RZxFJdDFsE3/lI6uHn9nv6DUe
	 zrUJITAWr5UOQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: song@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org, mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Date: Wed, 02 Dec 2026 22:49:41 +0900
Message-ID: <undine-1796219381766788557-2cd50063816d16a4@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261201042201.3199928-1-song@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Song,

On Mon, 30 Nov 2026 20:21:39 -0800
Song Liu <song@kernel.org> wrote:

> Since commit 45959ee7aa64 ("ftrace: Do not function trace inlined
> functions"), every function marked inline is also notrace. When the
> compiler does not inline such a function, the out-of-line copy cannot
> be traced with ftrace, cannot be a BPF fentry/fexit target, and cannot
> be livepatched. This series moves notrace from inline to
> __always_inline, so these copies become traceable. __always_inline
> functions, which are mostly low-level helpers, stay untraced.

I have fundamental concerns regarding making standard inline functions
traceable - specifically, the issue of recursion within the function tracer
and the function graph tracer.

In my view, ftrace operates on the following assumption: it is always
safe to call a standard `static inline` helper function from within a
function marked `notrace` (or from within the ftrace recursion-
protection path in code compiled for instrumentation).
If the `notrace` designation were removed from an inline function, that
function - should it be generated as standalone code rather than being
inlined - would become subject to tracing. This could trigger recursion
within ftrace or fgraph. If this occurs before the recursion-protection
flag is set, it could even lead to infinite recursion.

In v3, there are still some problems here:

- Patch 12 marks tracing_gen_ctx() and tracing_gen_ctx_flags() notrace,
  but arch_local_save_flags() and arch_irqs_disabled_flags() that they
  call remain plain static inline on arm, csky, loongarch, mips, and
  parisc.
- trace_test_and_set_recursion() reads current_thread_info() before
  setting current->trace_recursion, yet current_thread_info() in
  arch/microblaze/include/asm/thread_info.h is still plain static inline.
- Patch 14 marks is_kernel_text() notrace for core_kernel_text() (called
  by the MIPS function graph tracer), but in_gate_area_no_mm() that it
  calls remains plain static inline.

More importantly, there is a structural maintainability problem.
It is impossible to know in advance whether a `static inline` helper
function will actually be inlined or generated as standalone code.
Unlike `noinstr` on x86, there is no compile-time check tool
(such as objtool) detecting - across different architectures -
calls from a function marked `notrace` to a function that is
traceable.

So, I am opposed to making global semantic changes before such tools
are in place.

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
