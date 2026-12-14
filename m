Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD57A606A321
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 23:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gbzhBQo7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hh1yRao5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y/pNlpCJyHZ+Ygp/vGtoK4jaTQpzJ/M3VvTXoyrJPzc=; b=gbzhBQo7H83uT9/PAjeYfMj7xx
	+VOCJs7AOVix+Wg/snCgOVuuGL6nEYm468BVr4qslb1oXPGChCo5A8gNVnpitM1h+VRdQwQz+LL8B
	2yuqT3FfuGUigRpJ4bdORmm5MW6XSIzbeCCeeBbW6MpJX0TuL5wTiW9pv2pm451euLgTLzUrVze/z
	nDAKadzrmUdLTHKm1fbVIs6sC0rQr5Fq8ESB7M85jENEqBEc9wCd5Gcx6Kbj/IKdxM3IumtESdgHa
	4LX0eu24g6bQW5sJdwJGUzXfTpU4a5Wzh9eCN6LQcJiGpykhDAIFvYS9NN/yhroYRxKBUbDKld7O8
	F/I+2ctw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFe9-00000009DfI-0RIh;
	Mon, 14 Dec 2026 23:39:57 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFe6-00000009Dav-2q9H;
	Mon, 14 Dec 2026 23:39:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0B7AD414D1;
	Mon, 14 Dec 2026 23:39:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CD151F01805;
	Mon, 14 Dec 2026 23:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291593;
	bh=SqYMW8pGiaGUAcb6PzarBi31xW2IEEsW/XSYSdC0YdM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hh1yRao5iuxKbJcrN6+fI27hv3tCI6rkvfwYsbK2pIEBuyNjpOM4sjUxEBxRN6nHA
	 qAHEm2PQY61fdq03Atl/S+fWId1wicjCFaH64Xo1FASWZRKI8neOyTIel9SbhahU3M
	 r9qdh8ODpnSi7ckXBO2KmjEftXNsqHJIdtWt3F9IitRcu/IJ02Mxs+vuNZIa74X/ut
	 5027lePN/F2STsyJ4yNzkCnljZBjHwzrEi3gplFUSTPOcowERSQEMJtU4kQbCXgcGS
	 KmPyA0GYU+7QvdyTg7b9a8YUGoHhT++i50fqK7u65IRc4vhFOlUwPL8Jx+MTyPl4zN
	 EJqV66YOtzpXA==
Date: Tue, 15 Dec 2026 00:39:47 +0100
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
Message-ID: <20261215-degradieren-barrikaden-beflissen-1e23cab20140@brauner>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
 <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
 <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
 <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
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

On Mon, Dec 14, 2026 at 03:36:00PM -0800, Linus Torvalds wrote:
> On Mon, 14 Dec 2026 at 15:13, Christian Brauner <brauner@kernel.org> wrote:
> >
> > On Mon, Dec 14, 2026 at 03:08:56PM -0800, Linus Torvalds wrote:
> > > Look what it also points out based on reading your notes:
> > >
> > >  - exec_update_lock: proc_ns_readlink() copies the name out with
> > > readlink_copy() while holding the target's exec_update_lock. name[] is
> > > already a stack buffer, so the fix is to move one line after
> > > up_read(). Christian's planned lockdep marking of this lock would
> >
> > I already fixed that.
> 
> Yeah, the point was not that it was a bug - the point was that the
> tool ended up able to flag it.

Right, nice.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
