Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEEB606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 02:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VJtj1Qkb;
	dkim=fail reason="signature verification failed" (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Omj/fguL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yf078/87u+VMwnvCNRFpusw0RWr/w5EFOnzcjGXCoUM=; b=VJtj1QkbzxF3zZJAAwlGU+ZVI6
	y6RODCXNrB0c9Xa5ZgV1vjOtO6c6M3nBiifppJsH5PbWi3Gvj0ajOIzg6cmm5TOYWFrhO+I3kCAx2
	qgy+KvjGrZoym4uByG4iatPaN8T88k/YTiFekKHQcyfDFHxytTLxFi6XejGyDGSUUmohYI0gd7J/J
	L/PAtG4JHjUkIvH+fpYl6F6Rx4xjugJcn9l4wtSbf+Pg9wtVoympJt+b/fnLwsbS919hpKw7QY+ni
	7sN6C2zn6XcWyhJiRr2LD4mAb8BeZoLng7QFBqXyjE9d7pVfYP7GMTkYcKmu0kCTN8uii5l7Cn6o5
	Oto/ZQtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTSW-0000000DfPP-2RVs;
	Thu, 10 Dec 2026 02:00:36 +0000
Received: from mail.alien8.de ([65.109.113.108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTSS-0000000DfOn-1wAq;
	Thu, 10 Dec 2026 02:00:33 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 2B50240E0290;
	Thu, 10 Dec 2026 02:00:29 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id jlzfFwHBYTG5; Thu, 10 Dec 2026 02:00:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796868025; bh=fzvx4obztd4Mk+pHHLISwhuLNOZ4XxKZAbNWx4dJKA4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Omj/fguL4g3HB7rfkEjLZ500yaH9oHhjMY7aEOinLdBFzxVa9wFYs5edWzztVZ37G
	 75z2IbTLzCsw9jly2OZLAnLnah1P5lXGOnD4RnANrXI6Gz44dtRNSC7miijG/J8ZOz
	 FAi4rUGmawIDK+J2SdjTKhAuTx1UKYZwQk7G+AFPKI9qMw/fKdzBw8Z1eLiQkrn/u5
	 +15sH9CaMamP92Jl8AQG+WWJHErH1pSo8BlgzxQRIhkCzWDDSpmO0uyPxUrNBqwRtt
	 r0mDIfi4OBwHxyc39xNWs+hcx9F6+pEyAONsyLggS+4uKUvh6DTwcIWt1UeZvdiicY
	 TTIZWpUX2ANfp7PDtaghpRYEP+tSPGADZD0ifLMVeIJ3XXeL2BDPTIz0UhEF+wrM6a
	 ANFf4chWGI6T4Yk2xD1dYhAe7qDPfjh+JZb+1vhPsIGGQUNwczUT1SBp0tTWmscf7h
	 7TlYtPHy7uIAQiyVj+YEKfATuBUMqlU/O4VZyGN1+NYaksKx/XMHeGb3gS8xH+WF1Q
	 4oGRR8Uvu9x5oQ/0VfPf1RPEGrouCV6iK2IqlAzN8F4i6UpJEiWUlySNSq4y6pwk1o
	 ShzpsTzX66kshJqImIoTqhOowKGr4nwXuUJbXT+cesf4McjlRxS5k2aNnNCgeHtECr
	 MzMRDA8x6OrRXdVqBZgcVlmI=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id AB51B40E026E;
	Thu, 10 Dec 2026 01:59:23 +0000 (UTC)
Date: Wed, 9 Dec 2026 17:59:21 -0800
From: Borislav Petkov <bp@alien8.de>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209203133.6942f991@robin>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_180032_692358_3E05EFFB 
X-CRM114-Status: GOOD (  21.44  )
X-Spam-Score: -2.1 (--)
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

On Wed, Dec 09, 2026 at 08:31:33PM -0500, Steven Rostedt wrote:
> I swear with the age of AI and Sashiko reviews, the new policy is wait
> for a minimum of one hour before resubmitting. But there's no more
> "pinging reviewers" as you just need to wait a few minutes for the next
> Sashiko review! After it comes in, you just submit the next series to
> get the next update from Sashiko. :-p
> 
> When I was training for nationals in karate competition for doing kata,
> my Sensei would make it a point to only correct 3 things in my
> performance. After I fixed them, he would give me another 3 things to
> fix.

That's because he didn't want to discourage you too much for you to give up
too quickly. Your Sensei sounds like a wise teacher who knows how to work
people just the right amount... not that you would give up, the way I know
you. :-P

> I feel like Sashiko is doing exactly that. It gives you 3 things
> to correct and after you fixed them, it will give you another 3 things
> to correct, even though they could have been corrected from the first
> version!

People have gone nuts with that LLM gunk and trust it almost blindly. Yeah,
yeah, it does find a lot of sh*t but sometimes it is just way off.

No matter what, the only thing that holds true is that a human needs to look
over. So yeah, it sure does help with review but at the end, one needs to
review the review. I am sorry but this is the experience I'm making in recent
months.

Because even if it says "all good", it still doesn't have the creative
thinking to actually even question a patch and say: why are you even doing
this?!? This is a totally stupid thing to do, you should do it this way
instead, or, no, don't bother doing this at all, this is not going to happen.

Unless we decide to relinquish control and we all can go shopping and let AI
do everything. I pity the humans who would do that...

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
