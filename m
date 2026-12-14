Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44251606A32C
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 23:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z8iIndqt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/DRDLTF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gricyGImkIYetcWzPZOM9BKy+P1wvlA3xAzJMrHIBnI=; b=Z8iIndqtQ81OeBux0XaNDibZC1
	Nyp2khe4S5GGT6BEhBjZrq3H1OQPqI0pWuYkUrDo5jE/F/rSGqnuPIDzJ549T11mJeZcyEB2rgkpK
	ctUPA0s3JZ+BcM4jIqsrkIoGMZJCJhQM21+MRVulz9H7/NYVb9kavz9rYRiLcRyS2FB5+VhRffAvu
	a5u2luASpsRuNmgg3qyxnwINthtBhssJCgzLOLzcA2qMds8peFDep+L9f1W7sjzzVvaepFexH4n42
	c2YcOzM8sQLktx5nce/3SUTOzIPrEWM5f7trp/XowfYeQYWZUM2yT0WHS92swfcdvZhsBtentvkBy
	ynojXWkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFJ8-000000098GX-3p8j;
	Mon, 14 Dec 2026 23:18:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFJ6-000000098FW-0SQ8;
	Mon, 14 Dec 2026 23:18:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8DEC64423A;
	Mon, 14 Dec 2026 23:18:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C888E1F00936;
	Mon, 14 Dec 2026 23:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290291;
	bh=beOfE+VYEH9K6E9onpur8dNTGowFX3QtaKCbNowoF4o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O/DRDLTFV8rJrtgBwntUU+CoWQex3zgLeIb/QP62n7stOYkG/R5XspR4W7F2I8HNh
	 OJljT+CEB485u0pywf5kICX63tsK/yN17fHDZSvQ3sWQ/Kx04/oMqNVH2CGWH1TPVP
	 vV5oxcKSO/X+RgG+rMrtG4vKiQ0zmduRBfhqzdcBcTP0iTGuAG9OxypjEw4Ct7mF+q
	 4BmAT3inppEVppuhyJxRdrx3Qa2/RvuzOQr8IdqwLp1+e5NT70CrVCdbd8akL66obR
	 Qn9LtikjTBfX5fpSiNePpBRJAyvI+S94VXaKUJJ5wOHTNgFSmSLzlqmu88qCSD72Rd
	 Zow7Tzv+g92NQ==
Date: Tue, 15 Dec 2026 00:18:05 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>, 
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked
 locks
Message-ID: <20261215-decken-erzwingen-schmolzen-924408a3e1da@brauner>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
 <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
 <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 12:13:32AM +0100, Christian Brauner wrote:
> On Mon, Dec 14, 2026 at 03:08:56PM -0800, Linus Torvalds wrote:
> > Look what it also points out based on reading your notes:
> > 
> >  - exec_update_lock: proc_ns_readlink() copies the name out with
> > readlink_copy() while holding the target's exec_update_lock. name[] is
> > already a stack buffer, so the fix is to move one line after
> > up_read(). Christian's planned lockdep marking of this lock would
> 
> I already fixed that. This is part of my ongoing big exec_update_lock
> rework in https://patch.msgid.link/20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org
> You're Cced there as well afaict. In any case, after my pull request for
> v7.5 land and the exec_update_lock work linked above lands for v7.6
> nothing holds exec_update_lock over anything anymore that involves page
> faults or other unbounded fs work such as closing or revalidation of
> files. I can also pick it for v7.6 up to you.

Oh, forgot:

> >  - cred_guard_mutex, a regression from this year: 4a9b16541ad3 ("lsm:
> > hold cred_guard_mutex for lsm_set_self_attr()", May 2026, Cc stable)
> > wraps security_setselfattr() in the mutex "just as
> > proc_pid_attr_write() already does". But security_setselfattr() does
> > memdup_user() internally, while proc_pid_attr_write() copies before
> > taking the mutex. So the locking was copied but not the order. This is
> > exactly the "people keep reintroducing these" problem.

That's a whole different beast. Basically we still hold cred_guard_mutex
for ptrace around all of exec. It is the worst offender of all locks
that exist in the kernel. It basically spleeps completely unbounded over
everything including closing of files. It's not salvagable short of
removing it and it has deadlocks with ptrace(). But the fact that it got
new users is a cardinal sin.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
