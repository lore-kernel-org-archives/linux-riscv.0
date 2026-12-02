Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C4F606A681
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 13:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EO/WbEUj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=bv3rnLNc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sH1yPExKswJfOS7X7G+lKKpr+kGH1HFt7rwod2Pfons=; b=EO/WbEUjT5fiIYdLdlyx+ypjhN
	/BAkELJb/FFh4HUtB5XWbkY7/d/HmWoaKcf87ofb223gXe6nrZUMd853OQqrcYhYQeDnYY5uNtRug
	l1swMKJaOjEL47+XVRdjgIXkYcSv/uKibwiiYcveARZ4vbZwkUbtxZcPBxU0uVqs4NpA8zI8Lw78g
	WfsGFEO6D0o3QURqkrzeSwaFtpG3Wy75e3GWx19iQTWcCLnmGidXox6/x5R/DvKWPVYGlRzC2RKf0
	cuwYc2n/CxEQZQ7ZP66E7Cf2vRmJEdDeH3sjqoZqfulnWwjWpSDgoWpK3gZRW6hEC3Dtr7b4ix5xf
	wByPSx0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYknm-0000000BezI-4ANF;
	Wed, 02 Dec 2026 13:55:19 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYknl-0000000BeyQ-3ME0;
	Wed, 02 Dec 2026 13:55:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=D/8pkoOwCDsRx1rMQiVkKBPHQ7nmWFDXof2gw5rd9M4=; b=bv3rnLNc4+rdr9XdBJrPXuZWZB
	PYOa2wsVBonwirnCaGfTETqkaVaMlOi4DYLVYrCbu7iw2Zom68aCvVv0i4YM+gztrfFRDlpdCjdx5
	by3JTuBgW+k4cIVd8otMjokMnMK6NeGvLZt+8CTIAu+nt5keal0mvci3t2Nio4TTIYnrr00Lkh0zs
	dBIXu4N8eU2x+FXwC3WngwhDq+dUpLrZeR5j/gN223LtV7nJU/ONmen197/JXfsmgosW5R9f6+p8j
	O3rKpaWLV2OqqYMvoQXXt3ZBCQ4vrnBegK0XGJvQdDk52h/2z8zNpniPqZIpGCV8Bv1yNGyKJmqoI
	5IoV/eiA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYknh-0000000GRtr-17EA;
	Wed, 02 Dec 2026 13:55:13 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id B3EF6300428; Wed, 02 Dec 2026 14:55:12 +0100 (CET)
Date: Wed, 2 Dec 2026 14:55:12 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Song Liu <song@kernel.org>, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
	bpf@vger.kernel.org, mhiramat@kernel.org, mark.rutland@arm.com,
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org,
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 01/22] x86/paravirt: Mark native pv_ops helpers notrace
Message-ID: <20261202135512.GB677025@noisy.programming.kicks-ass.net>
References: <20261201042201.3199928-1-song@kernel.org>
 <20261201042201.3199928-2-song@kernel.org>
 <20261201074353.GB2883950@noisy.programming.kicks-ass.net>
 <20261201093642.57ab2300@gandalf.local.home>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201093642.57ab2300@gandalf.local.home>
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 09:36:42AM -0500, Steven Rostedt wrote:
> On Tue, 1 Dec 2026 08:43:53 +0100
> Peter Zijlstra <peterz@infradead.org> wrote:
> 
> > On Mon, Nov 30, 2026 at 08:21:40PM -0800, Song Liu wrote:
> > > The native implementations of several pv_ops are static inline functions
> > > in headers. pv_ops stores their address, so with CONFIG_PARAVIRT_XXL the
> > > compiler emits an out-of-line copy of each one, and pv_ops calls go to
> > > that copy. Today these copies are not traced only because the inline
> > > macro implies notrace.
> > > 
> > > Some callers of these helpers must not be traced:
> > > restore_processor_state() is notrace and runs during resume,
> > > __switch_to() is __notrace_funcgraph, and arch/x86/kernel/cpu/common.c
> > > and arch/x86/kernel/tsc.c, which call several of them, are built
> > > without -pg.
> > > 
> > > Mark these helpers notrace explicitly, like native_write_msr() and
> > > native_write_msr_safe() already are, so they stay untraced if inline no
> > > longer implies notrace. No functional change.  
> > 
> > I must say.. I hate this with a passion. This is unmaintainable garbage.
> 
> Can you elaborate more? What exactly do you hate? It's not much different
> than the noinstr code. That is, basically everything that should be noinstr
> should also be notrace. notrace may have a little bigger scope than noinstr
> but not by much.
> 
> Note, if you really want something inlined, use "__always_inline" which
> will never be traced. But "inline" itself is leaving it up to the compiler
> to decide. Like noinstr, this means if you really do not want something
> traced, you need to use __always_inline or explicitly state notrace.

noinstr is validated by objtool. Nothing tells me if notrace is correct
or not.

This patch adds a gazillion non-obvious notrace annotations that *will*
get lost/broken/etc. as code changes.

There is no correctness guarantee anywhere near here.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
