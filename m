Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAEB606A325
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 09:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=05SjESJ8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHHrTAgg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YbokO6QT88PInT564YDvsq1NFsko1e3IN8+5Nb4cVGo=; b=05SjESJ8R7Ha8w2QkYIj4NpWxa
	Hh8GhwhSqRjfyMDDQ5VQihjrKRUUJWiu07gQyezQGMlCHYg/Fbcnnc3RbhLQ1QlcEifySXbD1U/F3
	d3jGaWHP6ScKOjFexCKvjRdxCwWpH5gicWQK0oY/hihSXUdhJf7np3Zy2G2SkVpb1EOhiEJV5N0yz
	i1f8BiwPT3hj1oeIUTYMoVGk17Y43CNBaKhpCpm6RUJUXcK7jD+JOPtoxaAVxy0hRADMFpNicYg/J
	W12HPMY+VjLNEhZ1171LlkYLRckx+eeHSUueUfCiN72z4PUjrZr9TqyRsP46sdvq4bQvFy0zwXU9W
	zUiRAT4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx7L-00000000G6R-1cBC;
	Fri, 11 Dec 2026 09:40:43 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx7K-00000000G6G-15eY;
	Fri, 11 Dec 2026 09:40:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6563262774;
	Fri, 11 Dec 2026 09:40:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2E621F0093B;
	Fri, 11 Dec 2026 09:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796982041;
	bh=Ox0TB+M3U94OGXVkeGi1K0HxSz5h+728Wz/jdeHP/Ig=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FHHrTAgg3jsWyirf3ufMI3dodKEXBOjrYutAP+/pTTE36DpnTn0pmGXjhIFmR+Cnv
	 aKTUZqe7Ct3EWuTyDuDNmXYwIkggbYFoY/cBPqxnuUzjl5IPBGxhYDugcCO5h3HUBt
	 NlAX5g2Sg+Tzl27W1abMQuBKiTtYn96OhVEGNIGO+FrhE4DxOEc6I9QqZpvUBT0zme
	 Z8kk7MdzcTtjHJSUnfchyph3n6/b9ru8SXT+6S28lRJJw/mG2/1Ay7CR1zEJRm52a8
	 1U5HgWz0yeTojQ98rCKFXpvErm7DZ86Rgoc07g35aIm50fvv5wIxKpm64t42TEbKrK
	 azIN7Ia0mazuQ==
Date: Fri, 11 Dec 2026 09:40:23 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Chris Down <chris@chrisdown.name>, Steven Rostedt <rostedt@goodmis.org>, 
	Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Jeff Xu <jeffxu@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Jiri Olsa <jolsa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org, 
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, x86@kernel.org, 
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, linux-riscv@lists.infradead.org, 
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <axu-35HvSjG3AN4u@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <axoVBuk0ugHqkcgv@chrisdown.name>
 <20261210030614.GHaxoXJoH2ETOekCxf@fat_crate.local>
 <a54444b6-e156-4ff4-947e-3eadd78dffe6@kernel.org>
 <axqUSAgGO8BFUKu3@gremlin>
 <20261210180105.GAaxro4WjJ4CpZ7U30@fat_crate.local>
 <axrr8RUUPC7VEBL6@gremlin>
 <20261210201028.GBaxsHNNvTzeM9EWoP@fat_crate.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210201028.GBaxsHNNvTzeM9EWoP@fat_crate.local>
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

On Thu, Dec 10, 2026 at 12:10:28PM -0800, Borislav Petkov wrote:
> On Thu, Dec 10, 2026 at 06:15:55PM +0000, Lorenzo Stoakes (ARM) wrote:
> > I agree with you wholeheartedly, as somebody who does
> > disproportionately-more-review-than-most in mm, and who has been burned badly by
> > the AI slop wave, I'd like to see more of a balance.
>
> Agreed 100%.
>
> > But sloppers in general are not going to do that. They're not going to do
> > anything you want. They just need to be ignored, long-term, it's the only
> > solution.
>
> Yap, doing it already. IDGF if someone is pinging. People need to understand
> that this cannot work this way.
>
> > 'Write-only' developers need to step up though, especially now.
>
> Absolutely.
>
> > I already dropped my reviewerships because I simply don't have the bandwidth for
> > this any more,
>
> Yes, otherwise burnout. And no money or fame in the world is worth a burnout.

Yup :) I have stepped over this line too many times... not worth it :)

>
> > I know many people who've stepped back from review who used to it
> > more, it's really a time that people need to step up.
> >
> > The silently relying on the 'usual suspects' to do the work thanklessly is just
> > not working any more.
>
> The networking people are doing something like a scoring system: whoever does
> review, gets her patches reviewed first. I really like that approach. I am
> trying it in a poorman's way, on a piece of paper.

Yeah it's definitely interesting, but I fear such a system could be gamed or
somehow create perverse outcomes/discourage fixes/etc.

But broadly the idea of a balance obviously is something I agree with!

--
Cheers, Lorenzo

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
