Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 351B3606A32C
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 14:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s6EDydmO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjFcDTgU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yIDesOK08TM8u1R0FRYPn/NiIhtCi30JvpGupAI1RWo=; b=s6EDydmO7E9fCvE2bp9FIQgqvN
	DyV28+RXQd2CSVRtCkRopusHC9J0ZPzkbiwElcoGGe2f9PrzhX7X3Xkf0EwGSj/0LNuj3lmNATJts
	XsNwUTUwlHUUYXxzIsuvmyD8S3YSBHF3SxtLJfJ4Gd4jcYEOTiXx6RMzqjPIqspvCN1j1G09osl5x
	88wt023zjhGcV9eAVEePtKeb0D2DUaswyPaKszTjDKQR5XoDEqLUNWfSKPjOH4eVkWS7m0eG6J20G
	y+AjpjLFg1Ad9Z2fZI5PCEmwVeeq18URwuRbDm6UeOf0y4EI2C2juKyFNdqWq5ATRXjEEbRT9DNRw
	2iCWHeMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7ez-0000000EuNu-3Fpd;
	Thu, 03 Dec 2026 14:19:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7ey-0000000EuNG-1pgq;
	Thu, 03 Dec 2026 14:19:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AFCCF61120;
	Thu,  3 Dec 2026 14:19:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FEFA1F00893;
	Thu,  3 Dec 2026 14:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307583;
	bh=WCOowS1wmFKSbLweqq2fO+drGE0kByxdV5srNLAUDwg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BjFcDTgUiNvIVX0YfR3WSQfPyO6CnDEchUdhYBW9I3zxWRqpViSv6DX6BEYY4569M
	 kaBp7wQKtTCfSSDWI3C96r1OyFecyYD3hNkPPU3fN5+lqCrv7WGN+OnvFuG3oD5OhL
	 X1gWrl9w1fIZpvVufW9vrvK6qt0NRJD7O6xEY2co5+ZMlTW0FKIIzQ+giOu7lnASwv
	 pv9NJoDPJMCPLfTrjj6jt+ALR9YgVn+3gu6L6Hl+XagS/YwzitkDZ3yF5SoCSTcAhP
	 sPQ7/YYGocUBQ8aO9rs9JdT35gW7jrmckVgrpmt5k2gzPklsiMf8kfYI98kh1fLvF7
	 qVPj6p8+JtSiQ==
Date: Thu, 3 Dec 2026 16:19:28 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: linux-mm@kvack.org, Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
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
Subject: Re: [PATCH RFC v2 00/54] arch, mm: create a generic
 set_memory/change_page_attr core
Message-ID: <axF6cBIo90Xpdbqr@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261203111354.77590C3c-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261203111354.77590C3c-hca@linux.ibm.com>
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

On Thu, Dec 03, 2026 at 12:13:54PM +0100, Heiko Carstens wrote:
> On Thu, Nov 26, 2026 at 01:14:13PM +0200, Mike Rapoport (Microsoft) wrote:
> > With the generic CPA core in place it would be possible to:
> > 
> ...
> > - enable collapse of large mappings on arm64 with BBML3 and on s390 and let
> >   them use EXECMEM_ROX_CACHE
> ...
> 
> I just sent a series, which (hopefully) adds all the missing bits and
> pieces so s390 can use EXECMEM_ROX_CACHE, and enabled that too.
> 
> As I understand it you will start (more or less) from scratch?

I'm waiting to (hopefully) hear from more people, but, yeah, I'm leaning
towards starting with a fresh core and moving architectures to it one by
one. 
 
> In any case I would pick up the s390 related patches from your series:
> 3, 4, 5, and 45.

Yeah, they are independent and 3-5 actualy fix some corner cases :)

> Depending on your feedback with respect to set_memory_rwnx() maybe 46
> too.

Let's keep set_memory_rwnx() for now. 

-- 
Sincerely yours,
Mike.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
