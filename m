Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A316F606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 00:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3m3V8JaL;
	dkim=fail reason="signature verification failed" (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=iuTNGxZs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M5Ddcu+tI1/d/fYyOw5ypqLjX/ItuJzwTVf4SqgoVw4=; b=3m3V8JaLxnjxgXjkvfQ6xkaAR3
	Z5/CAGR5bLlW+HVOfS+8nl/CDLrC656Ox9E1ZbM1Xd8/6hxBbw4jvN6pum+/kqIcOWxcH2JdQL5xQ
	m0Nt6kJHdFC3xHXP4nZsWWw5RGMjgZtO7kblc+3Jp4TdJBxRYjzL+A5Gsu/UPX48ibELzNpqQx9DF
	Z6tSxQ3ZxJLVbcJ9tpUK8C0I1pd39R3F7zkkBCgUb32tE/utCOOfmIHD/MA3TM3DUU4y/y1EEqWNa
	OduMDe8UPTw8AasYRxsgLoI7Y9XLbv66GkhzsbUzYQEPBsOtRy8DLhBK0JPwk8ya3K1nxoKohduJh
	AXCcsUdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSJt-0000000DZwJ-245O;
	Thu, 10 Dec 2026 00:47:37 +0000
Received: from mail.alien8.de ([65.109.113.108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSJp-0000000DZvb-1Rjl;
	Thu, 10 Dec 2026 00:47:35 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id B00BA40E0277;
	Thu, 10 Dec 2026 00:47:29 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 7-9vC0cjG5FI; Thu, 10 Dec 2026 00:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796863645; bh=32r0KVg3yvnkWyyfXyGiMGNfCgpksdzQ8przn1vmvlI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=iuTNGxZsEkXY/Ir8WYSxWFdh8/vKxlo0v5qL42KqTzijm92CqS6HTaDtgR631qwup
	 dZgkcS1SWHXXHevREyvhopOBiOAAV2SxO25/+SaQJgrGKy39bmIDudz852uE0FU4Su
	 5ZQ1LoWFQt5LFWz2vZCrenRj7F9NhKETucX7DKObdGodG14ICivrxa9xGVSqL1aGvF
	 j1igv4SmWh/aLR+Rh2VLVr3zjNrZO9IZaJBtyOEb7AZjNv4/woPr5ChyZ5QO/HqgMk
	 nVKvruA3QnyRju+rk/Vai/q/6qtsNEoy9uQqXs+pXca3Xc3APw8LLmL5ooqILL4tw9
	 lEf2X1XXV12IDLIJjkRZKeSDDJlV27MI/ZWxSwDoYwsU8Q7VkA3t367sIjtamxv3+i
	 iYYnJikxVdj+C1cdVesFIhtkxJX9h5YnNPvOzSPbukqiQwXH1dzz/g6XGehXkJp6w4
	 YS3MkWwyp22kYEb1+ey2HdUiOHC99CwYYjKiieHx3vKqNsYJpFwzDwBwBAtZ+8Q1oz
	 3Ex/iEXjTcxK+TAu+DwTzdQDlGAbmVuPOucPCqsIiN/Ui/248gbPq4rjHnuGrsFNbz
	 SZZNz+IQkAG/0YCJ/qKBGkDTM6cMk8zDHu7EailNfZAIycCP/U8kSSbA9wnoQ3FUyW
	 GR2v8h2c2dTWNlOZWl2v64Jk=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 0E62040E0244;
	Thu, 10 Dec 2026 00:46:24 +0000 (UTC)
Date: Wed, 9 Dec 2026 16:46:20 -0800
From: Borislav Petkov <bp@alien8.de>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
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
Message-ID: <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_164733_882533_1C40FFE9 
X-CRM114-Status: GOOD (  11.41  )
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

On Wed, Dec 09, 2026 at 07:32:52PM -0500, Chris Down wrote:
> System mapping sealing is currently a build time choice. Hosts which
> want it and hosts which need to move or unmap these mappings therefore
> need separate kernels, which is not ideal. Let's allow the administrator
> to choose at boot time.

Nov 03 Chris Down [PATCH v2 0/8] mseal sysmap: Choose system mapping sealing at boot
Dec 07 Chris Down [PATCH v3 0/4] mseal sysmap: Choose system mapping sealing at boot
Dec 09 Chris Down [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at boot

Please stop spamming!

From: Documentation/process/submitting-patches.rst

Don't get discouraged - or impatient
------------------------------------

After you have submitted your change, be patient and wait.  Reviewers are
busy people and may not get to your patch right away.

Once upon a time, patches used to disappear into the void without comment,
but the development process works more smoothly than that now.  You should
receive comments within a week or so; if that does not happen, make sure
that you have sent your patches to the right place.  Wait for a minimum of
						     ^^^^^^^^^^^^^^^^^^^^^

one week before resubmitting or pinging reviewers - possibly longer during
^^^^^^^^

busy times like merge windows.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
