Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CB4606A684
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 13:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b2pu08zj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsMzmJoh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KRzmBrs3zVi/ohgWzi+TtIgTVKWp+lfeo6dhxBBXxAo=; b=b2pu08zjCXvWrbOaurVKasc8JY
	l78uP1SJvPSDmYhbLxN51feFQUUn3DdiX2LQFFTgNOFGoNxYqRE3wXWGacbOU3KbQBiCYLPpUYKYi
	lwRvKS2hf3PQxLwhPV4GIP3iCJkiqqie3oCLqLO19pOUfOouTW5iRFnIXIpBY7WEVmtvPGOYOPEZy
	+HBJRYQ5BKg/xgCbAwKh/RjbLRYqBQV1z9lP5/yfKuqh1+3HGFubBr69CEz8SDt9YpH6oY0h3bfz+
	pOB5vwT9ynaJScUyqvkkupTjqXmYUqqEMM49gg8F4kShdOsg+DJu1CpvAR5jenXjojQoWGo2Uw8D7
	jOyDYy2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiALP-00000002GnV-39F3;
	Mon, 28 Dec 2026 13:00:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiALO-00000002GnN-2P1A
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 13:00:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ECCC341A3A;
	Mon, 28 Dec 2026 13:00:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52AA81F000DB;
	Mon, 28 Dec 2026 13:00:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798462853;
	bh=WMlo/1DHYxaVdt2ZCM79IiT7YGFh4CUF+sTGRJ7/a8I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SsMzmJoh7lb+fHmlRWsAAElv7bN63C2/Q/mUV6ncdvwgndg3URmXlaAWM2jPoOsRL
	 hdu+H0h8ApvqssR0etAP5x81zavB+DQlRXfCaYmvxJqJqBZGiLeZgdatXmEEWhfE1F
	 wnO47HTXcjXBfp+oIUOMPcP125wvuCHhIVPQOx6VyJchlvn0kRSTEZKoi4wtfW/J0A
	 MR6mVe+c4XpdrM+6mowtpQoFJb1EZd4wPuEwLWybw9Ht7SCvY4STzxS50SF4SEvm2G
	 RsYOJIY9LLtP7MzuY1g7Rhlqk4GI31Q87c719ekiOFcYzMbQ+phT7R5brf1f44PlgW
	 CIw26NFnT6xNg==
Date: Mon, 28 Dec 2026 13:00:48 +0000
From: Daniel Thompson <danielt@kernel.org>
To: Xionggui Chen <evers_chen@163.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Jason Wessel <jason.wessel@windriver.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Douglas Anderson <dianders@chromium.org>,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	kgdb-bugreport@lists.sourceforge.net,
	Xionggui Chen <chenxionggui@lanxincomputing.com>
Subject: Re: [RFC PATCH 0/2] riscv: kgdb: Coordinate I-cache synchronization
 on parked CPUs
Message-ID: <azJdgAZ2z_tkXRKE@aspen.lan>
References: <20261215120829.744277-1-evers_chen@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215120829.744277-1-evers_chen@163.com>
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 08:08:27PM +0800, Xionggui Chen wrote:
> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
>
> Hi all,
>
> Can KGDB use the debugger wait loop to synchronize instruction caches
> when a synchronous IPI cannot reach a CPU parked with interrupts off?
>
> On RISC-V, the CPU writing a software breakpoint may wait for an IPI
> to complete while the target waits for the debugger to release it.
> This is a possible circular wait. I have not established that it
> caused the original hang.
>
> Patch 1 gives KGDB its own flush interface and preserves the default
> behavior. Patch 2 lets parked CPUs execute a local fence.i and
> acknowledge a request. It synchronizes the next KDB CPU before a
> handover and the parked CPUs before release. An incomplete roundup
> restricts debugger operations that could modify instructions.
>
> Two questions for reviewers:
>
>   - Is the restricted GDB command set appropriate when some CPUs
>     have not entered the debugger?
>   - How should KGDB handle a CPU that stops acknowledging requests
>     after parking? The wait is currently unbounded. Simply timing
>     out and resuming could expose stale instructions.

kgdb/kdb are "stop the world" debuggers so I wonder if this problem can
be solved purely in the RISC-V code. We could avoid the IPI entirely if
in_dbg_master() providing there is an unconditional fence.i on the
debug resume path (which is also arch code). This approach is safe since
kgdb/kdb shouldn't be modifying it's own code.

Breakpoints are cleared and resumed on each debug enter/exit already so
it should be fine to make the fence.i unconditional (since it will be
needed).


Daniel.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
