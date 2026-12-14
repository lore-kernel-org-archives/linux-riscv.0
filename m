Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADCE606A32E
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 20:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RepB28mP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6xj8BwH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NjGNwE6sNH5x/uqZNEXv1gFftYBjWmJDCpZo37eR7O8=; b=RepB28mPL/Qj4xyVPbikil1PAO
	0I1qO3i4g/FvPeFnD2HbiSbllzUE4xB9UqujmKCXyO17vH8ek/uBtjer9WXFmvYr4yEmESXXdvrs/
	7ZRGWqAR6oggn1D27diiQiGoKVq+sU5/s/hFHkHkos2Zv33qcSW2YNxEm+H2Ei56Z5CCmTDS5/4q9
	5GkDOx2y2Uy4/RIpynDdcoBhDvRcY2yU0SFBwHprzk+Hcb4xWAKGi1Thcvs9wjrX+95eGRyGNsfcf
	uVU3OT/6NoO8sQxbH68+IZVMhn3+X11I+WuWSlJe7wS+7zvh+QUv9c95k1ayBogsXCMDC0zS/X1s0
	q6xS2qpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdD2p-00000008un9-37VL;
	Mon, 14 Dec 2026 20:53:15 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdD2o-00000008umo-1AyW;
	Mon, 14 Dec 2026 20:53:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9C31460F34;
	Mon, 14 Dec 2026 20:53:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACEEC1F01565;
	Mon, 14 Dec 2026 20:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281593;
	bh=foTvaFFqBk53HoKXoQjNbEcDhWbrlSlY0Up572Zbb4E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G6xj8BwHsYOmvr8zwfU7oBjTT73LHuWM8TYA0g65xE6A/mgaza/ppGGyMmbYr9WN2
	 rXoZiQL8u0hEfIOdG9kYAHfKIGQDv0T0sjJFBjads33+AIk2npzCdKpKSe9r96u+o+
	 snw7hg68UQ25c/d0ZXHRyCoLhXwRPN1B4l8h7DTvSnIFqN5WId00dI/uIop5w3BiXa
	 dtjOAZrTNacrkT7qqIA+m8NfuQERPBZBBeGinLNy0rQv3DVkNGOH3ES+dX50MdpoXr
	 QQ15eQqz/Pl1Cir1DuJ3OVkYSx4NvoyWuftHS2+V6uI9OGdl1P68oJbPUjtBcxu2Pi
	 eKivZUEpFeurw==
Date: Mon, 14 Dec 2026 21:53:07 +0100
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
Message-ID: <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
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

On Mon, Dec 14, 2026 at 10:52:39AM -0800, Linus Torvalds wrote:
> On Mon, 14 Dec 2026 at 10:39, Christian Brauner <brauner@kernel.org> wrote:
> >
> > I'm not attached to how we solve this. This was the most obvious
> > approach to me but I'm not a lockdep expert. So guidance welcome.
> 
> Honestly, I'd prefer something that works on a source code level
> rather than with lockdep.
> 
> Don't get me wrong - lockdep has been an integral part to getting our
> lock ordering working at all, but at the same time the whole "test at
> runtime" has always been a source of serious holes in the coverage
> because it only gets those common paths that actually get test
> coverage.
> 
> So it would be really nice to have some *static* checks that don't
> depend on particular hardware or configurations.
> 
> The whole "lockdep didn't know about X" is just one random example of
> that kind of lack of coverage.
> 
> I wonder if we could have our automated friend simply build a full map
> of "this functions XYZZY calls functions A, B and C while holdsing
> locks X, Y and Z", and then just generate a complete lock map across
> all architectures (and all drivers).
> 
> And then statically see "look, function Q  does a user access, and it
> was called from P -> R, and P took lock X which you should *not* be
> holding over a user access".
> 
> It wouldn't have to cover all locks - you wanted to mark the
> particular locks you wanted checked anyway.
> 
> Hmm? Wouldn't it be nice to also catch those random ioctl calls that
> nobody actually tests because they are special cases that are only
> used for some odd thing that isn't run on the test servers?

It would be great if we could get this. But I have zero idea how likely
it is that this gets done in a workable state in a reasonable amount of
time and I'm swamped enough as it is.

So can we maybe do this in the interim? It's very painful to chase after
people introducing more of these issues. And syzbot and so on is pretty
good at excercising even rather odd cases. I would gladly take a
heuristic know and will happily git rm -rf it as soon as we have
something as pleasant as you describe.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
