Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEA4606A322
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 16:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=doEIJBUY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cqdl9vbB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6jMT7cyCEkW2jagQrzAcHqOSA3IzQL7DaqgJTWyvURk=; b=doEIJBUY/LQMPCRLcBVBuPbnwT
	lHJ+xlWe5F/icGcKTo9J7eqT/r/SBVOP46yhpOKSbVe3YuU+q3WV5N83CtxtxF500TxdRMlw8y/0T
	McNSK/IySPsge1+1d+kXSZGKjQiXXxgsTp9xibIV/C4jwswPOAz5jqwDDM3l6/hoAnD6o9qc9tRnX
	n9h+QUJQHT7AtQ1wEEoRM7+Yr85l/1SeFhQIR/kdOPNmtvnDQrNbxemLplS7BqVa2zTzgW06yZGak
	q0SOIGzKzykA3pyjmhU0eVz6RoqdQ0HK4tWm4MhI4nJLEMSk/3rGpzYTugWmbEopKfGiY8wuKRuzl
	Xmb3VWcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabRg-00000006RqZ-1Z5O;
	Mon, 07 Dec 2026 16:20:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabRf-00000006RqF-1fks;
	Mon, 07 Dec 2026 16:20:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ACD0541AAC;
	Mon,  7 Dec 2026 16:20:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68B641F00936;
	Mon,  7 Dec 2026 16:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660406;
	bh=Xiv3IFU76m2g2YP311kSvAU8+JpJsTzU3zxrt3yruos=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Cqdl9vbBzFSQxPtC35R0a5AGD0rWhNVfCkpVCb70WpwzzOMuyuolW8ifDR5cCIFjT
	 PvUqu8a+6ac4yACDz3EBUA9tapOIsDvCq6XV9LD1q2IGu3vA8hN/Tt1z1I+q37tDzE
	 OgtzdpkVxrKW5w5RkkOvtKvqccQScV2shK1w5JAlsXLbft4EmPqONDu5eV6KD7nIc7
	 9pW5zHvKYwsfJvqAl85EzMSrjv1+u9H37zQdp2e/xL1l+H6EFAkPIiVzzfNhFwDnJt
	 xt7hIp9AUM5zfzcKW9Bd9TZgv3/0jsJl8sAvhjC7ojdqpbQCcu3nhu8kINu5/AvvmS
	 2qt4HV0Avk2VA==
Date: Mon, 7 Dec 2026 18:19:50 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, linux-mm@kvack.org,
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
Message-ID: <axbcpoFlFd0Rrliv@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
 <20261203104925.77590A0b-hca@linux.ibm.com>
 <axF9BESVLl_aMnLm@kernel.org>
 <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
 <axasUJOknSdOWZfc@kernel.org>
 <20261207154905.27838Ecc-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207154905.27838Ecc-hca@linux.ibm.com>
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

On Mon, Dec 07, 2026 at 04:49:05PM +0100, Heiko Carstens wrote:
> On Mon, Dec 07, 2026 at 02:53:36PM +0200, Mike Rapoport wrote:
> > On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:
> > > RISCV names it set_memory_rw_nx() not set_memory_rwnx().
> > 
> > True, but the essence is the same :)
> > And I like RISCV name better.
> 
> s390 would have named it also set_memory_rw_nx() iff set_memory_rox()
> would have been named set_memory_ro_x().

> But maybe it is only me who sees some inconsisteny here :)

It's inconsistent indeed, but unlike rwnx, rox can be pronounced as a
single syllable :) 

Do we want to vote? :)

-- 
Sincerely yours,
Mike.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
