Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D16EB606A326
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 13:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YlqCsyh5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HK035/Jm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FowsblPCM0I4GhXGfQ5ysqLbWAfANN/2fhp/c6yXtAM=; b=YlqCsyh5Gx87phtYKDBjgeaOze
	d2bh1pGl4MzpSWFipzbqyW/ySicQkIZmC8k4B1EpFglT+hmXG8TBnlIYe++o0k1HUyAXqO40yJpDf
	xZ+e41/W5v3RwKxhjU+MqTfAXEp33nhKrZGccJ/sqqLJoJOZOy9F4q4xDyUPGVylCw9jgJ2MjGv2x
	N6Uj21ZwruBvx2mGe4Od7irophyVGD8SR2WzDVmtE04ij+/RCahNZABfcUyJW/nJUpm9M+YpmS44O
	+R6IiHYshqTSLksth/sM8YNlCrBMeDXcmXk7IoXkgT8T+UbwVqS0UKwpJmrvdmwUroOeJM6KdBNyt
	oAnzpOgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYMP-00000005jCA-3ZVQ;
	Mon, 07 Dec 2026 13:02:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYMO-00000005jBq-0xJa;
	Mon, 07 Dec 2026 13:02:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 56801600E4;
	Mon,  7 Dec 2026 13:02:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B02A1F00936;
	Mon,  7 Dec 2026 13:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648547;
	bh=yD8++utmCY7bkuwQCF7dEDOqt+V2qeuxOuXuBQGIrhA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HK035/Jm9kHw1uprNyr4qsUD4vfbpLUghQ4/pk1p6Kq78yZ6w8z1EUZnhJW6kLYhS
	 cb3rry2tX90m4pLV1kKVdk6U+O4rWHanb3M8BwGN38J7WcCTP4qJB1M+fyBBhAPiav
	 7gtn2kMomqx0BztlwwTjKtADEvm1J8hh1Cr1nTV8i9APaA3A6re6Knc10L10A5fROO
	 aFuw8dmP0wM7A/O18DaqRUPriH7zkYa4XQenZ6hvcEcUxkQvXmm87H6DCzQ8tz+u+M
	 pNOF3jvG1XexO93mrfSBk1LYL/TNU0JGG/qDp4XcutlAKhXydiJOGPNE+uLtwsbJfv
	 MPVpDVax2aKeA==
Date: Mon, 7 Dec 2026 15:02:13 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Heiko Carstens <hca@linux.ibm.com>, linux-mm@kvack.org,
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
Subject: Re: [PATCH RFC v2 00/54] arch, mm: create a generic
 set_memory/change_page_attr core
Message-ID: <axauVQWMGjyCcgAb@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261203111354.77590C3c-hca@linux.ibm.com>
 <axF6cBIo90Xpdbqr@kernel.org>
 <803076cd-edbf-4690-bac0-8e4cf2a51ae5@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <803076cd-edbf-4690-bac0-8e4cf2a51ae5@intel.com>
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

On Thu, Dec 03, 2026 at 06:58:04AM -0800, Dave Hansen wrote:
> On 12/3/26 06:19, Mike Rapoport wrote:
> > I'm waiting to (hopefully) hear from more people, but, yeah, I'm leaning
> > towards starting with a fresh core and moving architectures to it one by
> > one. 
> 
> I know people <cough>Linus<cough> hate flag days where everything gets
> moved over at once. That's my main hesitation about doing something fresh.
> 
> But, maybe a nice set of unit tests *and* the x86 code as a reference
> implementation will make that viable.

There was a precedent with the generic entry that's based on x86
implementation but still was done from scratch, so We can try with
set_memory too :)

I'll experiment with a fresh core in the next few weeks to see if it's
cleaner/nicer than adopting x86 implementation.

-- 
Sincerely yours,
Mike.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
