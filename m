Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B40606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 03:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ldLZYlfj;
	dkim=fail reason="signature verification failed" (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=fOcV+svE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A1+hQHjneT+VDQflgmsDLxV+XLoAtyP46/e1s/pGnNw=; b=ldLZYlfjl0ifxHhfiq1gtnFTA3
	jkdOHp07Y2RnWzP2XSC0KNe1yCu7YCRTQs+S7J1vdKcUhRQknQLuxq8pS0LZukVtMVrCeNWhNz9w9
	MDpxbBGgecM+BCXcW9+K0zhOOqY5PfgeXF46KgCvUbXfZ5vIMycHjOXvX80DDC69quw4wq20AUPY6
	2SXY8uokM5OFf8qqqsYZvKXGbW+kWjtu85BCx9dk7j5VLBaScorZLwhu5MyOVoGR3noTAN3jc5gv8
	766NdJNxpKncg/BBwX+R4qq93jsQdqgbm6B1GGNHTHZlrYzZocN4U4ePkgkmF11pzaSDHTC8uvSbP
	UL6DVyGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUVJ-0000000DkOj-3xqs;
	Thu, 10 Dec 2026 03:07:33 +0000
Received: from mail.alien8.de ([65.109.113.108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUVF-0000000DkNW-3HkB;
	Thu, 10 Dec 2026 03:07:31 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 5319940E0284;
	Thu, 10 Dec 2026 03:07:23 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id Xt1QMlhyzgai; Thu, 10 Dec 2026 03:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796872039; bh=jmW8QclylOHNzPMe5j8igmxWcnorXxjGoC9uEoxgWxs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=fOcV+svE00JBF54my4t+jNSrl01Syb5nSUtdvdOW7mhWE+v2sPtGPRn+Hlb9N36ap
	 uJit21QNZJWLxDfQI2GNAH09rZnXV2hvbMIyGZQUvGOdndyHaJA6Z9lbOX5vkgcL/4
	 2oPyDuqu6SPhuYezm/+0Q2a737HgAfiOqzQe4AUrYFmdPFRz+G3wtIW4YG9uadAXUe
	 kml+fQ5lffgChIpLL+rGM0Qr7EAPsojwZIudv5lzrNmFRaBRUiod7n4ageqdPkeHXq
	 JEefoWGxKalmw7HpQD+0pexBGW4qo7LipxbliQZl3GXGuCTm+ZK/kDgO5VeUpTPZLU
	 F3eJCjWNUVeN5vqxm3LAFdJXQKxR5CJIAyibdy4Skp9xuABoJf11BL9aw7cp6CY4kY
	 BXqnUqL3cMmabr3RK/ZNvgNXnflqqbs/E/aMMg4vM99rTs+BwuAHqL0XGwu9ugfO/h
	 hinWFXnFdY9S3rNoFChbgIAf/mrtQEG5TTbvJszAQ1mhgq4eTjoUb1xui2whX8ClEu
	 sXQ0uoxMlvN+6itjyAemmw4Q3QZWNEU6mPPMVt6eZtKnpDHZFudeKpQ81AwpWJ+VnL
	 fSJSimF+dHTPsRfNFyVNDnflgCrfkPEbkbTOf8tYbZgYcMkXrcLwBWbwzLCuTyT6qN
	 BJ7Wge07TYxXNEeR5PA3nqPw=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id A9BE140E0222;
	Thu, 10 Dec 2026 03:06:17 +0000 (UTC)
Date: Wed, 9 Dec 2026 19:06:14 -0800
From: Borislav Petkov <bp@alien8.de>
To: Chris Down <chris@chrisdown.name>
Cc: Steven Rostedt <rostedt@goodmis.org>,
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
Message-ID: <20261210030614.GHaxoXJoH2ETOekCxf@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <axoVBuk0ugHqkcgv@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axoVBuk0ugHqkcgv@chrisdown.name>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_190729_992715_96C6542B 
X-CRM114-Status: GOOD (  11.22  )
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

On Wed, Dec 09, 2026 at 09:57:10PM -0500, Chris Down wrote:
> Anyway I think I've found my first kata, and it mostly involves sitting on
> my hands for a week and staying away from the send button :-P

Oh, look, someone is sitting on his hands. How about you do some code review?

Just find a patchset on lkml - there's no shortage of them.

Good code review is the rarest thing to get in the community, the most valued
one by maintainers who are drowning in patches and the most unthankful and
most important work at the same time.

But maintainers appreciate it a lot and reviewers learn a lot while doing so.

I wonder why no one wants to do it but they all send patches and constantly
ping when the handful of drowning maintainers will review theirs.

Now imagine if all submitters would review too...

One can dream...

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
