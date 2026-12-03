Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD71606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 05:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1wiClJ62;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=an84mj+Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wYBS3hDvo9V0/A5KJRmE0B4sSLkV6LffbVwBO3EeeFw=; b=1wiClJ62zxDN/ewZz30QY00stq
	VMC798ZHrVVlPd1Dw//4EnTTBMNYdwp74MjmsNMtcy2Ldz58O4OImqo9j1WDGOszVyFwWaJIVxaWm
	mlO5YR4pTXOFfFxjaPakNxk8d3Q7PiImNVOwiJpzmauOP2cdvTM1pxpSstGm1m6TBqI55VM7+otb3
	g23KxOKb9PWgfBywLg/5GmW1mSrjzkOTh7gKDb4U8XB6biZWNhfZikwg/tCkFU54rpXX7DsdgCfof
	yuOwOedjLt1ReDZ9rGGf/yyOaS51OCsdfC37WzrcOuJ0nnC/+Hx2vW0tZQXnKdeWR0h20f2l3AaBe
	zMYBih4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzYH-0000000Dc5T-0aTw;
	Thu, 03 Dec 2026 05:40:17 +0000
Received: from shelob.surriel.com ([96.67.55.147])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzYE-0000000Dc4s-2EDx;
	Thu, 03 Dec 2026 05:40:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=saVK/WuMEaIj7ZLYGc8PpGqccd8h6hL4NqA3n7emvX0=; b=an84mj
	+Y3iqqp+ZapHzQL9og0HZoNM8tysQyJjOIb0xWpKWbY9WZKWCHMjp01p8rVhiNwDPW6FFhjFcwPGb
	s5KjWW2xLLuGzX3obz/B/0hgegVF5lVoDqJ0MKElrBgEEQ1M5zUDQcyQ1yxqy5rk510V1nTnTCkgU
	+SMOhcF+u9B/oDMD0QGh+H/MU/6JDU/+xq4CRytv6J9sDRPrRw5D0S79xRe4xfyIFxD21moUJ/Hiq
	03xLABWCwsV3GV7KUZsTSCnApfDDKchKKBw6q9hEBxJiJp5OT2sgL4SNmZ3UOIXKNONOO7c6x/9az
	KD38J+FuLE5xllHgIqKfas0fU6lw==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xYzXX-000000022Ij-47GM;
	Thu, 03 Dec 2026 05:39:31 +0000
Message-ID: <9e2433f42c7282f4d666682bea4a76ad434fd2e5.camel@surriel.com>
Subject: Re: [PATCH RFC v2 03/54] s390/boot: parse boolean parameters like
 the kernel
From: Rik van Riel <riel@surriel.com>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>, linux-mm@kvack.org
Cc: Adrian =?UTF-8?Q?Barna=C5=9B?= <abarnas@google.com>, Alexander Gordeev	
 <agordeev@linux.ibm.com>, Andrew Morton <akpm@linux-foundation.org>, Andy
 Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Borislav
 Petkov <bp@alien8.de>, Brendan Jackman <brendan.jackman@linux.dev>, Catalin
 Marinas <catalin.marinas@arm.com>, Dave Hansen	
 <dave.hansen@linux.intel.com>, David Hildenbrand <david@kernel.org>, Gerald
 Schaefer <gerald.schaefer@linux.ibm.com>, Heiko Carstens
 <hca@linux.ibm.com>, Huacai Chen	 <chenhuacai@kernel.org>, Ingo Molnar
 <mingo@kernel.org>, Kevin Brodsky	 <kevin.brodsky@arm.com>, "Liam R.
 Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>, Madhavan
 Srinivasan <maddy@linux.ibm.com>, Michal Hocko <mhocko@suse.com>,  Palmer
 Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, Peter
 Zijlstra <peterz@infradead.org>,  Russell King <linux@armlinux.org.uk>,
 Suren Baghdasaryan <surenb@google.com>, Thomas Gleixner	 <tglx@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>, Vlastimil Babka	 <vbabka@kernel.org>,
 Will Deacon <will@kernel.org>, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, loongarch@lists.linux.dev, x86@kernel.org
Date: Thu, 03 Dec 2026 00:39:31 -0500
In-Reply-To: <c3c18ce909cc9c16101c073650a7a1c5b779bb79.camel@surriel.com>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
		 <20261126-generic-set-memory-v0-1-v2-3-723f1e33c3d8@kernel.org>
	 <c3c18ce909cc9c16101c073650a7a1c5b779bb79.camel@surriel.com>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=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
 0R1hfU577aXDc2c=
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_214014_580255_0563D1E8 
X-CRM114-Status: GOOD (  17.61  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-12-03 at 00:32 -0500, Rik van Riel wrote:
> On Thu, 2026-11-26 at 13:14 +0200, Mike Rapoport (Microsoft) wrote:
> > The decompressor has a copy of kstrtobool() that takes only y/n,
> > 1/0
> > and
> > on/off. The kernel's kstrtobool() also takes true/false since
> > 0d6ea3ac94ca
> > ("lib/kstrtox.c: add "false"/"true" support to kstrtobool()") and
> > enabled/disabled since ae5b3500856f ("kstrtox: add support for
> > enabled and
> > disabled in kstrtobool()").
> > 
> > The decompressor ignores these values, so "cmma=false" leaves CMMA
> > enabled
> > and "prot_virt=true" does not enable it.
> > 
> > Copy kstrtobool() from lib/kstrtox.c.
> 
> Wait, why does this need a copy?
> 
> Is there some reason it cannot use the one
> in lib/kstrtox.c?
> 
> If so, that reason should probably be documented.

arch/s390/boot/Makefile has the answer, the s390 boot
code is built for an older version of the CPU than
the rest of the kernel, so it can print an error when
booted on a system that is too old.

That explains the copied code.

Reviewed-by: Rik van Riel <riel@surriel.com>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
