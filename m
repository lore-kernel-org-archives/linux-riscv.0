Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202DE606A33F
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 20:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gch7dGvt;
	dkim=fail reason="signature verification failed" (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=bcNPE8vp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZHYRKUpghjqk0hfTGiAYjBSN0icId5y+QDZEJBwoNnE=; b=Gch7dGvtkH5NoOwJ1KGXcLZPoI
	1PhY/Lz7S8ctSENF/ErpXADNmrBgxTpq25nWWlK8/iEjjZUXukQTd97UReQyrGCXUnykWWE/3OTf7
	hOx1r91igVmOt9y6PGPD3nJLJNOMBviluq8ShlnpCUvvifmUp59fdwySPfKR4XsYC0sRQ0BGFRSJ4
	7kMheDTJrxWb5clPN6fTKoj0/5sewceiY+Tb/ScavJQwl3qNBRemxGRVmToXwhnmn9STxqsLGYRfX
	ZmGcQUSp+wzI2+BwnYfspqTNAECyAzzcpU2F12bG7dZddMjmfna5KVZTHxPYwBjrYymZzf+ENgese
	o328h5Bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkUU-0000000GUVk-46mA;
	Thu, 10 Dec 2026 20:11:47 +0000
Received: from mail.alien8.de ([65.109.113.108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkUO-0000000GUMr-0pY1;
	Thu, 10 Dec 2026 20:11:42 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 3643540E0277;
	Thu, 10 Dec 2026 20:11:37 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id LKOBAIDS8KpO; Thu, 10 Dec 2026 20:11:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796933494; bh=0MNW1PTU3eu6HqJtprI/qdJcK/i7M+HEgkV+FonGUG0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bcNPE8vprUqicvlU4qsAOzHfxFplXJTRb/GBe4dA4AzYmqP8oRrBxxUy+448OKr1B
	 ZCer9qUFiQffC7hKeNEnC9++3fk8vABuwR3McZGBj5pg+NXQsKj4CAo1dmAN2nL1Rb
	 IxfignI6drmuq/x0850hnjEKJw+6/xszU9iQg+F+jlkWA8FZYjQqHNGn2eUIDveeuJ
	 GubxeqBgKR+VtitfDwX+KBhRnUbgZInSyjR2qGP/EWc9tTggISamfkaduhNp6n8UIM
	 REXRVYn/hB7hNA1yHnZ57J3UyDDqkTfsAA0WRJxsOzCjshN2Mq+h1JgJ/JGCHUcl4l
	 oqVMLXxLiGYbR1rWHWCede2Q3OUXDKOcxi7kYq1mmILWB0Amr3mJZqoq4AVguTvVJ0
	 5nX/ms9PUWrKA5dMMi52gqa7rYdP/odbAtvWtCTtjnlCuT6yicVyAzkwuw1TAWACS3
	 kETOQR3TvKci6RwLx3Hz9tz/ts4UwSCWTpDMjxzmOmO0tCdFZETiIS6VYucuZT4PIO
	 2zvJKO2zxVwddkobwDQHGv2QP7cZ0iosP7R2Yt+GwM2Nja2I/+J9jyGT287kHlrJ17
	 uKamPCbu+8BL0dTSUYCO4TGHQEDvVGmQNPTBZIXUN/lQTyoL9WdtJ9r4+4rbHnSKFx
	 IYb/10AZQNcwQOUWgZt4J2KI=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id E2D2F40E0222;
	Thu, 10 Dec 2026 20:10:31 +0000 (UTC)
Date: Thu, 10 Dec 2026 12:10:28 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	Steven Rostedt <rostedt@goodmis.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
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
Message-ID: <20261210201028.GBaxsHNNvTzeM9EWoP@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <axoVBuk0ugHqkcgv@chrisdown.name>
 <20261210030614.GHaxoXJoH2ETOekCxf@fat_crate.local>
 <a54444b6-e156-4ff4-947e-3eadd78dffe6@kernel.org>
 <axqUSAgGO8BFUKu3@gremlin>
 <20261210180105.GAaxro4WjJ4CpZ7U30@fat_crate.local>
 <axrr8RUUPC7VEBL6@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axrr8RUUPC7VEBL6@gremlin>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_121140_408551_461560F9 
X-CRM114-Status: GOOD (  14.99  )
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

On Thu, Dec 10, 2026 at 06:15:55PM +0000, Lorenzo Stoakes (ARM) wrote:
> I agree with you wholeheartedly, as somebody who does
> disproportionately-more-review-than-most in mm, and who has been burned badly by
> the AI slop wave, I'd like to see more of a balance.

Agreed 100%.
 
> But sloppers in general are not going to do that. They're not going to do
> anything you want. They just need to be ignored, long-term, it's the only
> solution.

Yap, doing it already. IDGF if someone is pinging. People need to understand
that this cannot work this way.

> 'Write-only' developers need to step up though, especially now.

Absolutely.

> I already dropped my reviewerships because I simply don't have the bandwidth for
> this any more,

Yes, otherwise burnout. And no money or fame in the world is worth a burnout.

> I know many people who've stepped back from review who used to it
> more, it's really a time that people need to step up.
> 
> The silently relying on the 'usual suspects' to do the work thanklessly is just
> not working any more.

The networking people are doing something like a scoring system: whoever does
review, gets her patches reviewed first. I really like that approach. I am
trying it in a poorman's way, on a piece of paper.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
