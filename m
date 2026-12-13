Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDED5606A31D
	for <linux-riscv@archiver.kernel.org>; Sun, 13 Dec 2026 11:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r0di0qYw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDbN0saY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qd5lPaOyvalVotBJeBJRbU2LjkrWoW/xqleVsoPgUFc=; b=r0di0qYw91APQGaJB93Fsypg+G
	8q43iAts6NIvspI/TZq4BLf6BNVK5tCM1nh8eQQRoSlb596QPhbyLYnc/tscLEj7KAwCH+4a0uwdB
	7KvtbsnpijR5DZT09zSW6j6DswZMjYDk1eoGzEYQGoBX7utg+56m+s7RXkNvjnjDrj/7SYcSsiDfI
	4FJtMFfREfrfa1zt6h3Jp4OpFhNmtSUY643/nkHaM4/vynXJNTNhLeyc4xqIQ/rFawv5wyoKB6g06
	V9fqfzo5ZsN1p0ZFlKz3wmAPXgNFsiTsKsdPhjgNyVchnhcwjVpN/V+ef1Bwjtaj+RA1u/vxJOBhR
	tGteZZgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchKt-00000004epn-12rN;
	Sun, 13 Dec 2026 11:01:47 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchKr-00000004epW-30l6
	for linux-riscv@lists.infradead.org;
	Sun, 13 Dec 2026 11:01:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 99B7F60CF0;
	Sun, 13 Dec 2026 11:01:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DF6A1F01562;
	Sun, 13 Dec 2026 11:01:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797159704;
	bh=jI1YE7mZ+S5a+i30frh3aBYLP4gmODccPkw6IFH+g9o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gDbN0saYggObrVpklR9maRnSwNNCZdOMaYexp/JYuL99WYFrH6ns7p+5miuAHgdVp
	 VtI3meEn3a46h6PRSIrDJ9ZDaRAK7sEEZc/H+fvZV3603lQBwmFrSkIglmCLDcggAP
	 CJdA6hQveAMa4Pt8lcrlUFToEDsxbsAg/OsBuq6hhqplVgbfu1W/m9MZ0P4jFyaLaM
	 FxU2+V41K/Oo9Y1MPs+6+bi868E0smPcTNRhsWHp/q8ntc7pTacMEEYBCg9SfCKtJj
	 CTiAsIIDFIVhbMTDxT33yNl2zoXthhxJUkvMh9NussBUw2d7rR2jrFx2o6I0Ua+XCP
	 GlNvDrZD8FDWA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, x86@kernel.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Huacai Chen <chenhuacai@kernel.org>, linux-trace-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] rethook: link the node before replacing the return address
Date: Sun, 13 Dec 2026 20:01:38 +0900
Message-ID: <undine-1797159698278533907-42e146e25637b123@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261211015502.55084-1-evanfengff@gmail.com>
References: <20261211015502.55084-1-evanfengff@gmail.com>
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

On Thu, 10 Dec 2026 17:55:00 -0800, Yifan Feng <evanfengff@gmail.com> wrote:
> rethook_hook() replaces the return address of the probed function with
> arch_rethook_trampoline before the node that holds the real address is
> on current->rethooks.  A stack unwinder that runs in between, from an
> interrupt or an NMI, finds the trampoline address but no node for it,
> and the stack trace ends at the probed function.
> 
> The fix follows the order that Masami Hiramatsu asked for [1]: save the
> real return address in the node, link the node with ordered stores, and
> only then replace the return address.
> 
>   Patch 1 adds __llist_add_local() to llist.h.
>   Patch 2 is the fix.  It moves the store of the trampoline address out
>           of arch_rethook_prepare() into a new arch_rethook_set_return(),
>           on the five architectures that have rethook, and links the
>           node between the two calls.
> 
> Testing, on v7.4-rc5 without and with the series:
> 
> x86-64 (KVM guest): return probes on 44 functions, call chains sampled
> by a cycles perf event for 60 seconds.  Chains cut short in
> rethook_hook(): 415 of 120527 without the series, 0 of 121677 with it.
> The kprobes KUnit test and the kprobe, dynevent and ftrace selftests
> give the same results without and with the series.  A KASAN and lockdep
> kernel with the series reports nothing under the same load.
> 
> riscv64, s390x, ppc64le: cross-built with gcc 12 and booted in QEMU
> (TCG).  The kprobes KUnit test passes without and with the series.
> riscv64 and ppc64le were booted with v2; kernel/trace/rethook.o,
> kprobes.o and the arch rethook.o compile to the same code with v3
> there.
> 
> loongarch64: build-tested only (gcc 14.2).  I could not boot it in the
> QEMU that I have.
> 
> Changes in v3:
> - Patch 1: the helper is renamed to __llist_add_local(), has a
>   kernel-doc comment that states its rules, and returns bool like
>   __llist_add() (Steven Rostedt, Masami Hiramatsu, Sashiko).
> - Patches 2 and 3 of v2 are one patch (Masami Hiramatsu).
> - __rethook_find_ret_addr() reads the list pointers with READ_ONCE(),
>   which the comment of the helper asks of a reader.

Looks good to me. Let me pick those to fixes branch.

Thank you!

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
