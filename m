Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B92AD606A31A
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 08:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rByVO5/U;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CIK4UCem
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zmByeXLo0VZ5CT+Bok3uYBsAKJJzYfcI2OOVTjORoFU=; b=rByVO5/U9Il2KIF7OqLXg6ZOpl
	QmG5g6WI8bRMpF+9Llem0c5rzpxgwAK8u8QbVzRUb8JiGs8qX84bfkMfHnAShRncZh2DS+vyInTzy
	2SFbOD9BQ8UHBRhUhTg/MdJyZl5FJlFOc6uvhXYFr06HOiNMRCnjFuIt9gITEK/AHmTuCsa5ecE41
	1fW7l9plo/ZkhG3KgMDeyokIErbk7lcpPmmBSuBBn0L36pTbsfwCbtVckI0Q++HuLFOc3MZSLIy3L
	Zs1hFFRWbSE3CsjCxYUjU3B3xYWEXRqCilvJLTkXVitvxS5z5jVgnpxZGrh8R6WWaFoC1q43YAQr+
	tvF/MLgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYUV-00000007R0S-1zRX;
	Mon, 21 Dec 2026 08:11:31 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYUU-00000007QzO-1xwW;
	Mon, 21 Dec 2026 08:11:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 29B1843C86;
	Mon, 21 Dec 2026 08:11:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2F061F000D9;
	Mon, 21 Dec 2026 08:11:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840690;
	bh=l3uMrC6wZPrJjxPb2BLzUt2bvTHY607/n01MDiykeY8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CIK4UCemCMevu/F9eniGbzjvyYfYqxuOZXaWpuvrNhJ42xsUoXHpjihq0wdX7hvMo
	 sy88E2BFnovlY4AEkPaK7i3hfTURVfprTJi8cpiooGhTBRCtvQ8PKi3n1k/U6SpOBn
	 HyvCFk6X5vQR/yhDRJWYV3+g8+6mFjjNlLd4Q/DdgImA+hZ2elLeEn8ZD7q83Ionrp
	 j5OkW97PllvDAK2iXaNoVASC8OlbvdkQEPE/FYb4E589MC13ljVNPreZOumyvvm+YV
	 tIPbMgIkqwl3UR0bOzkmKeWn7eF1WkK3Kxi6H89c+ug6vJVoujItnwnzGKEQw1Zsu+
	 OBIpiVwkMFfdQ==
Date: Mon, 21 Dec 2026 09:11:14 +0100
From: Christian Brauner <brauner@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>, 
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH RFC 08/10] mm: give mmap_lock the page fault wait type
Message-ID: <20261221-spielplatz-letztendlich-boxkampf-03e9bed143b3@brauner>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <20261214-work-lockdep-nofault-v1-8-0c9180dc78a5@kernel.org>
 <ayE141yVBHzTEt52@gremlin>
 <ayE53ie-R8kvX1Sq@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ayE53ie-R8kvX1Sq@gremlin>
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 01:41:49PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Tue, Dec 15, 2026 at 12:54:50PM +0000, Lorenzo Stoakes (ARM) wrote:
> > On Mon, Dec 14, 2026 at 07:38:21PM +0100, Christian Brauner wrote:
> > > might_fault() takes mmap_lock for lockdep and so does everything else
> > > that may fault in user memory, e.g., gup. And whoever waits for
> >
> > I think 'takes mmap_lock for lockdep' isn't really quite accurate, and you
> > _really_ have to mention VMA locks here, as it's what most modern systems are
> > using for userland page faults now.
> >
> > might_fault() -> __might_fault() does:
> >
> > 	if (current->mm)
> > 		might_lock_read(&current->mm->mmap_lock);
> >
> > Which all the userland faulting should call ahead of taking _either_ the VMA
> > lock or mmap lock.
> 
> Oops, no, wrong :) my fault for not checking, only for the kernel.

I'm still wresting with the precise semantics of all of this.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
