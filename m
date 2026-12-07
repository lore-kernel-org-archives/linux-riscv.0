Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50604606A321
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 12:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xmgh2Xay;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T/UXCChL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W22B74wAFgE4Bn6rBzv8XepKWibUMXY69Z0WDvEiseM=; b=Xmgh2XayE9JQ+AaC7DdBmy+g74
	356ZNzKprLUJEp2sHKHu7AdYFnu41Zw+FI98WyJ3JS5gR/ByA/nD07iwWkc6kvAcIT9CdgHpwS5XW
	fb/GoX/fninoTKH3GbUav9mfg7L2gw2zldeHmWJpyIGQhitqvMy5eM57FIc4DFMYdm8gFTFkKyc4y
	yAWGAMFEsLoO00NRxq6WTdvIHXlaWDGGmxx0dqJDd006LgSjJaVEooHQa+8y+E7GisuKFNjf4P8b5
	UyjMlUXer06iu1rw1mIDfav2aLxfbmgNu5VVTTI8kGQdiAQEc+UepBQJuTMVl/0JgxWHbFxkpkQGs
	bNX8fKjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYE4-00000005hfO-19jg;
	Mon, 07 Dec 2026 12:53:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYE2-00000005hf3-3U87;
	Mon, 07 Dec 2026 12:53:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 60EEB437E6;
	Mon,  7 Dec 2026 12:53:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB75D1F00936;
	Mon,  7 Dec 2026 12:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648030;
	bh=N1yvt2XwzLooWXpasoPIiBYS32Rw4BOTmln4ifftet0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T/UXCChL4jeahfNgAjnBZ9NMXLGAQ5rhJbD6+Dm7ysVFqnyMEGTw1do5S/8twWCgi
	 Nsb+g9Ese7ilsgcHO5vAU8JBYvtZtjtdxjkOk6QiXHW3SEmLq+YMf69iM29013uPBy
	 nKa7MoXqozFliJji2Tgtx+wpDVwAtNB/w9cs0QtDfFM/xO/l7flOrPFbwlE5Y4gTp+
	 DQlgxVPR+DTPqRBT9L/sWwkwHIet98a3dKQOndDlYkXJ+1B+UeyH1Y7QgypWuufcQk
	 AfzFB55Cq1109MjP+lKxi10sDLf0XZfs6sle3xR51Vtu+487Q9Nc9TBZz9VroqTvhN
	 nI6fKYo4ZbpFg==
Date: Mon, 7 Dec 2026 14:53:36 +0200
From: Mike Rapoport <rppt@kernel.org>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>, linux-mm@kvack.org,
	Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Borislav Petkov <bp@alien8.de>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	David Hildenbrand <david@kernel.org>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michal Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Russell King <linux@armlinux.org.uk>,
	Suren Baghdasaryan <surenb@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
Message-ID: <axasUJOknSdOWZfc@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
 <20261203104925.77590A0b-hca@linux.ibm.com>
 <axF9BESVLl_aMnLm@kernel.org>
 <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:
> =

> =

> Le 03/12/2026 =E0 15:30, Mike Rapoport a =E9crit=A0:
> > On Thu, Dec 03, 2026 at 11:49:25AM +0100, Heiko Carstens wrote:
> > > On Thu, Nov 26, 2026 at 01:14:59PM +0200, Mike Rapoport (Microsoft) w=
rote:
> > > > set_memory_rwnx() has no users since commit 33bd8d153c33 ("s390: Ke=
ep
> > > > inittext section writable").
> > > > =

> > > > Remove it.
> > > > =

> > > > Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> > > > ---
> > > >   arch/s390/include/asm/set_memory.h | 1 -
> > > >   1 file changed, 1 deletion(-)
> > > =

> > > I'd rather keep it, since it would be useful for execmem_force_rw(), =
which
> > > is doing set_memory_nx() + set_memory_rw(), which could be replaced w=
ith
> > > set_memory_rwnx().
> > > =

> > > set_memory*() calls are quite expensive on s390 (I guess that's true =
for all
> > > architectures). Collapsing calls doesn't seem to be the worst idea.
> > =

> > I agree that it makes sense. riscv also has set_memory_rwnx() and it ca=
n be
> > added on x86 and maybe others as well.
> > =

> > Since the rework is going to be slow, I can take it from here and post
> > a more general patch that updates other architectures too.
> =

> RISCV names it set_memory_rw_nx() not set_memory_rwnx().

True, but the essence is the same :)
And I like RISCV name better.
 =

> > > Something like the below maybe?
> =

> Yes would be nice to just do like for set_memory_rox(), with a fallback in
> include/linux/set_memory.h

I'm rather thinking that all architectures that support set_memory should
have one-step set_memory_rox() and set_memory_rw_nx() and the stub in
include/linux/set_memory.h will be empty.
 =

> Christophe

-- =

Sincerely yours,
Mike.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
