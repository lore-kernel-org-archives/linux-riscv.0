Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87247606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 12:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fQ1qiV6C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eoYhAGHf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BPrHcmK37uYFNCOIO7Zp5sYOto9G+Rau7Z/enEnQB7o=; b=fQ1qiV6CRkIYJ+mfG2EG2wzxw5
	QU8bISyU5IrSGIpLxOBP+bfmLidP682nnMwFT0islabUQWgQ3dFXzDrHyqkbIY9VJKTD43TIwtOvw
	PtqJM2DsMQXCPgpIyHODqArxoZ8yweDUKAlA2OJfQghtCJnshOIdOsziw9HDVswxHgujIssCbhAzv
	jYkTi5StYni9EcANDU3SMR7gfd4L30/rWKh/04q99UXpunpw96Q7C26F0DCHbQagthRo5LU57hF46
	sN0wgqKf9j2kIhbDBHmEsOsB8M/EJ6oiXNZsOrg7AtAMqf3imBYPCi3NY1DrCbRVqJwzWL/wLEbcT
	8xVVovpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdS3Z-0000000AZ8w-006G;
	Tue, 15 Dec 2026 12:55:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdS3X-0000000AZ8S-3Foo;
	Tue, 15 Dec 2026 12:54:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CA0E8621AA;
	Tue, 15 Dec 2026 12:54:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DB051F00936;
	Tue, 15 Dec 2026 12:54:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797339298;
	bh=kqJNAiJDuQo1wV6GtnI8apa76VkjEWpq9aPwURZeSNY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eoYhAGHfjZ9avCIelh4rB+heZpWb3zwY0XGKSCJy+8pp/pkng36FKfkPjt1/V9K9u
	 DAb/kjaeuBeNUzpJL/BcuSLI+gmWn4tMSW8fbkKu3NZfm5KQJgYj7ZVIPtE2+72UxP
	 QNo1wfCRb4JbyQCIEP2Vbp1c5WCtEEofuz9VeJn/pM8wfjVAVMCy1SVCtoPe96vJr2
	 nI2sRJLymsM9cmWlLDxCMbwyXcR9zQXPzn6/J1uFMCS9JNe5WYzF74VGOkFJjqq4s8
	 h/KhnSvkiqng0RSAZ78wVCGm90qg0kNpZMQaukWG36Kfj3gZhofNLvzFV1J+CRlhNI
	 4K5Vv1NNtR50Q==
Date: Tue, 15 Dec 2026 12:54:50 +0000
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
Subject: Re: [PATCH RFC 08/10] mm: give mmap_lock the page fault wait type
Message-ID: <ayE141yVBHzTEt52@gremlin>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <20261214-work-lockdep-nofault-v1-8-0c9180dc78a5@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214-work-lockdep-nofault-v1-8-0c9180dc78a5@kernel.org>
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

On Mon, Dec 14, 2026 at 07:38:21PM +0100, Christian Brauner wrote:
> might_fault() takes mmap_lock for lockdep and so does everything else
> that may fault in user memory, e.g., gup. And whoever waits for

I think 'takes mmap_lock for lockdep' isn't really quite accurate, and you
_really_ have to mention VMA locks here, as it's what most modern systems are
using for userland page faults now.

might_fault() -> __might_fault() does:

	if (current->mm)
		might_lock_read(&current->mm->mmap_lock);

Which all the userland faulting should call ahead of taking _either_ the VMA
lock or mmap lock.

And slow GUP fallback for GUP-fast in gup_fast_fallback() does:

	if (!(gup_flags & FOLL_FAST_ONLY))
		might_lock_read(&current->mm->mmap_lock);

So really just needs clarifying that the mmap_lock covers both cases :)

Actually VMA locks do some lockdep stuff themselves, but the read locks are
all trylocks (and the canonical way of ENSURING a VMA read lock is to take
an mmap read lock first then drop it after acquiring the VMA lock, and VMA
write locks require mmap write lock, so I think the VMA lock-specific
lockdep stuff can be left alone here.

> mmap_lock may wait for as long as a page fault of another task takes.
>
> Give mmap_lock LD_WAIT_FAULT as its wait type. Lockdep now complains
> when mmap_lock is taken or might_fault() is called under a lock that
> was marked with lockdep_set_nofault().
>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
>  kernel/fork.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/kernel/fork.c b/kernel/fork.c
> index 8b108ed37152..4ddea7118c6e 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c
> @@ -1083,6 +1083,8 @@ static void mm_init_uprobes_state(struct mm_struct *mm)
>  static void mmap_init_lock(struct mm_struct *mm)
>  {
>  	init_rwsem(&mm->mmap_lock);
> +	/* Waiting for mmap_lock can take as long as a page fault. */
> +	lockdep_set_wait_type(&mm->mmap_lock, LD_WAIT_FAULT);
>  	mm_lock_seqcount_init(mm);
>  	rcuwait_init(&mm->vma_writer_wait);
>  }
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
