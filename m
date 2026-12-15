Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2E1606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 12:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UrILK+KD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLN/JC3V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mOUaWMnTYB4wydqQW/Ujy8/Otli4ZgDhSPWn/6kO9u8=; b=UrILK+KDyvkFQB0NDPaxZ5her1
	ywHlF1MV9Zq6VNqC6GwD75WTVxvpPEITY3+AOlxW94Yf4lq7mxKgLZxP2cOTld9mCIP0NjxY94/0F
	QP0RKsGanLudGnviFOfyuSKU2RhoVv7uirKwHdN9y6o/JPZ1MvtD3wPlip4q4cfAbsxhjkjDXVWDi
	x6YJ/R6U9ICevmVTzBjoE5eeHoAf2q9VB+ZJw+1Kh94y25cv4rsdss6gzcCdwem35wVWt6dN67yTy
	jzRVwpS5He+BeARPAG+V8mwqPtFidxr8GgV17CWbXzEvfkHJ30BGqZj0b6vBnE6YHiXb3UIRT8icX
	/UE6LFGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRs7-0000000AX0k-14Yu;
	Tue, 15 Dec 2026 12:43:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRs6-0000000AX0M-177m;
	Tue, 15 Dec 2026 12:43:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7A15C600F5;
	Tue, 15 Dec 2026 12:43:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C50A91F00936;
	Tue, 15 Dec 2026 12:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338589;
	bh=sfNsPwpYo1s9ciXmF/Y1C1FK/AUDHE8HRdfnzGR64q4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QLN/JC3VuvRzp1xAY7h2/Oj97bJ0QsOQ/zTm5QBeYcRumCYB9mqY5gAzltpILtUA/
	 qDp3n+uYT78yHnC+mDWEp4L80g7Oy3EGjmIYBzSrJfzjFsY7J02Wb8eWEK8iiXr9Ib
	 ZalBQJp3Rywd5Eit6AsNJab+xyHcXtE6clpTMnH83RGSt0Rq6hTfgdZfuTrcLkRfVf
	 Fdr92zpfFy3EbfE0HNOD/EH54uO4kUufnSDq+B4eOm4YhNkeGCPGXBshvJ3+TzrXUd
	 Nj0qvTniMMAh7PWVTkZOCIUI9SpqM7/MPieOKMYi0NugKRovTd8ePCy0lfUqleJDUb
	 Z30OQkmaJDlEA==
Date: Tue, 15 Dec 2026 12:43:00 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>, 
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH RFC 05/10] mm: tell lockdep about page faults in kernel
 mode
Message-ID: <ayEwt50fJJelS42B@gremlin>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <20261214-work-lockdep-nofault-v1-5-0c9180dc78a5@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214-work-lockdep-nofault-v1-5-0c9180dc78a5@kernel.org>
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 07:38:18PM +0100, Christian Brauner wrote:
> A page fault in kernel mode takes mmap_lock with mmap_read_trylock()
> and only sleeps on it when that fails. Lockdep doesn't record a
> dependency for a trylock. So it only learns that the locks of the
> faulting task are held across mmap_lock when the fault happens to race
> with a writer.
>
> Use might_lock_read() before the trylock. The fault may sleep on
> mmap_lock after all.

It's only really by convention that kernel-mode faults take the mmap lock
via get_mmap_lock_carefully() (though I don't imagine that's going to
change).

But if VMA locks were used this assumption would break, is worth saying so
in the commit msg in any case.

>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
>  mm/mmap_lock.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index 83b7d3ded0dc..9cf9706c872b 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c

This file has listed maintainers who weren't cc'd :)

> @@ -536,6 +536,10 @@ EXPORT_SYMBOL(__mm_reset_vma_seqcounts);
>
>  static inline bool get_mmap_lock_carefully(struct mm_struct *mm, struct pt_regs *regs)
>  {
> +	/* A fault in kernel mode sleeps on mmap_lock if the trylock fails. */

Only if there's an exception table entry.

> +	if (regs && !user_mode(regs))
> +		might_lock_read(&mm->mmap_lock);
> +

I think you should only do this if it's not a kernel bug i.e. only if
there's an exception table entry.

Because, otherwise, you get a confusing, spurious lockdep report ahead of
the oops every time that happens in a kernel with lockdep enabled.

Also obviously, you can't sleep in that situation:

>  	if (likely(mmap_read_trylock(mm)))
>  		return true;

	if (regs && !user_mode(regs)) {
		unsigned long ip = exception_ip(regs);
		if (!search_exception_tables(ip))
			return false;
	}

>
>
> --
> 2.53.0
>
>

--
Cheers, Lorenzo

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
