Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5076F606A31D
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 17:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kf1SM9QD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCFepsSU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oUkAlMrDhBlhZH6ddcJxLHEWZVj6meHX/j33ZoZ/dpw=; b=Kf1SM9QDGsfJfa/mtLj0i3z5Tt
	bswitsZImFD4hf+T9BFKXY0bgZfsHisHaVKDnuIhSjGxdHgLu0BTUX7/qLN+TNPwU+0cbTE2x7sZ2
	ZoWeJJPXiScU9a3Oe6tuhbBWEQLNz29s36aXW2KbZkB+KReFD8KLL4hCsmGpSq16zFQwro7wLMiCg
	7R0kvHAKuzjX83bves5KvMHd24fb6LQzVVUt7rWuAyCv5F6dhoHQUVrxmEzZyEf9kiYMmTRkr+U6e
	unhWTeu+eBJ+AzXDWuMPCtdW+BickZ9WpHp+tzPmJ9AnIL76q179cn4MexeQVpF4+hvwbh1hSXiKm
	0xw0+AWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazP5-00000009u9B-3YC9;
	Tue, 08 Dec 2026 17:55:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazP4-00000009u8x-2tCw
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 17:55:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C1A9D6187A;
	Tue,  8 Dec 2026 17:55:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAEC81F0092B;
	Tue,  8 Dec 2026 17:54:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752501;
	bh=+5eubRXxDsO+oh3FkrQiV8VYHnjruJV6RS7NcGELhxk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dCFepsSUPKLobuNLpVCcgZ83dOrlnbu41ODk5aebSXpiLZoQULP3/TiRy+hKteSrc
	 C0mZl4Wzi52EsDOzNyCxCAjCC95/o1u6+oBKnqb9Tg2x3/bhtKcYiHhQeMKWU2KM8E
	 CdfkNeh2ZOhymmDV6hsqPmoPUnLg/430TVwCLAsu/CSNZRmTgLL+onF/E3LpFAt0/u
	 yigDtJ0HdMiDoxVUiSHb80VB6plz9LwxtrTsZIBzYR0czQ2FW67Z8kNwlsPK3+T8cN
	 jbzatm3tAIU66piyLya+EN9XyJxhxOIpI9AclU0MsfswV1APCdgdnO4EhyCfkGpNW/
	 qpmjZ+Ns0XpEA==
Date: Tue, 8 Dec 2026 17:54:54 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Nick Desaulniers <ndesaulniers@google.com>
Cc: David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
	Andrii Nakryiko <andrii.nakryiko@gmail.com>
Subject: Re: [PATCH 1/2] mm/vma: fix mk_vma_flags() failing to constant-fold
Message-ID: <axhEHcYdmyoaUDS9@gremlin>
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
 <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
 <CAKwvOd=4jkM46z+=xG2g8XRjq+au3eUuyX-__2hvRsqBOK5bXw@mail.gmail.com>
 <axfPeEoRWCmwMRpN@gremlin>
 <CAKwvOdnSdkdMS9+V3h8KVoe-9XeUWiuo2Kii6x_tPxu2Z+xJ0g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAKwvOdnSdkdMS9+V3h8KVoe-9XeUWiuo2Kii6x_tPxu2Z+xJ0g@mail.gmail.com>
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 09:28:59AM -0800, Nick Desaulniers wrote:
> > This does fix that, and I don't think it's really worth adding additional
> > complexity here just to optimise an unusual runtime edge case.
>
> I'm talking about x86 arch___set_bit().  If there a further callers of
> that, likely their constant folding is getting pessimized.

Right OK, yeah, sure.

I think that's a follow-up though, I want to address the proximate issue here
without having to modify the broader framework as I expect there's more to it
there than this and I really have absolutely no time for it :)

--
Cheers, Lorenzo

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
