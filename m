Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10B2606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 01:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1v+AvqZ7;
	dkim=fail reason="signature verification failed" (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=fgEAvc6K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GHB3fbwwCC6Tv4RhmTWnKjJpEj+XffObRsOCR+Lb+YU=; b=1v+AvqZ7Iqohozpv+G+k/hui1K
	EdVKGPUdWoxjb81pAaDyzZF+/BzBu3gbin2znIyH4/b4IZmidTqSoqQOaLsWdmEZ2wfc1qV1VqCF8
	4ENtfzKVj6MMINNaFIysVLXOhcVgP97+EfpCQTwl6+uPIY97ijk62teYsj4IJnfqIKIU1Dw6dXVKe
	5/J5Te89lKjwfuu/huasMKWFiQ/3i4FEIT9FUHaNNvsfbV3HS9HRbYoiur4IGfmnZ+hA+LGsgwfik
	ELEVAjVXGUj4nkXrlX+DjKX6Ar4OEAkwZ81P5hQxD+yUztLHOH3HWMBG1Rx0baRm5wSvaag08Eauc
	l1+CMiXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSlB-0000000DcKE-2I4b;
	Thu, 10 Dec 2026 01:15:49 +0000
Received: from mail.alien8.de ([65.109.113.108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSl8-0000000DcJi-0LVE;
	Thu, 10 Dec 2026 01:15:47 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 3C2AC40E0279;
	Thu, 10 Dec 2026 01:15:43 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id jvSukwNeb4qO; Thu, 10 Dec 2026 01:15:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796865339; bh=rraA9oCv8vJlrBHchA9Y/7rYzrzNqY/mUzY15ohOy18=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=fgEAvc6K3z5DB9uKBYbit4M7IWIyt4SWYvOZU1ItpsNRj6LYvIFJbjjgw4DP5LXED
	 VIdItMwpqenyX1QfE6NHd+Yp/p6HecaEMpbbdAYyQxTSORBfgLDFRWAVJR60RQUGmQ
	 51PlqOZGwbsc+A4mxpUJTMI3W/T0Qbf6m6m1/f6DOJE7hyNBREsUNs1EMkQDAftGn2
	 Yp8uT0dZuGxdG3Pr11XCX97hdDNyjdTNlkZ2WJFnVHHGpexZUCiUb189bhZgK0awaQ
	 ED/kfA8icBTQIWsDCEHi7mAhwcRb001V3zR59vfG0XMecd347vzPTSifYlWADdnj3L
	 jcdDrRNFjkC2cuWtdE2S4sWsIKqNzDLxqROhbSSLT3KvuFn7HGpuh3wHUTzK42+YWH
	 8i4KpMA6YNc35+dv/91xy0m4Dy52MZ3u2oYorAB9xlTLje4YbMyxleTT3BLbgiU2Xq
	 NWkHCKq3TLfzmcnbeurvYh++kg2IdkSH/933qH3aYINiA+xHvTKD6ugQIkk4kx1dHh
	 daJuidm7cU05fPoMH4fPSGwLqjBbZ3dQLe1ipcm17y0F8oCOI098Q4ywVnlJTVe1C3
	 oUBYLo4o/8m0kpP51uF7LLARyz2V7I7xv39hikrr6tKxzq5YeDC/z+AGaHkcrZqW8S
	 70ed0xcOV2mVT6vsU6uYAbWs=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 89FE340E0222;
	Thu, 10 Dec 2026 01:14:38 +0000 (UTC)
Date: Wed, 9 Dec 2026 17:14:35 -0800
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
Message-ID: <20261210011435.GEaxn8-_6tQQ_eWdIa@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <axn7JSK4riZF-vUz@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axn7JSK4riZF-vUz@chrisdown.name>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_171546_288815_0B8D66E2 
X-CRM114-Status: GOOD (  11.18  )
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

On Wed, Dec 09, 2026 at 08:06:45PM -0500, Chris Down wrote:
> Hi Boris,
> 
> Borislav Petkov writes:
> >Please stop spamming!
> 
> Fair enough, sorry about that. v4 only changed one line in patch 1 after
> Oleg's review, and I should have held it back until v3 had been out for
> a week instead of resending two days later.
> 
> I'll leave v4 alone now and won't send anything else for this series
> until it has had at least a week of review.

Thanks!

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
