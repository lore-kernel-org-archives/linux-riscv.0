Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC26A606A325
	for <linux-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 13:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GZemAzHr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1TljaBZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R+Yd9d8JDDhC0fFwSGzIIJ+Wb/G74E6JhJuSyZyWvAY=; b=GZemAzHrVPy66gejkObwZXBw3w
	DiIuNbOwUeNyQs3AZ4PlYGMQXFfru7JG63sXQQwQp9VPJ23B+A/zx1F8Aqp1uRICX22FPrIrdKsOR
	gOG9E2fz0GLJuRSFm+C5/AAK6NaAgAT1NpkXwG8ty0Gg6yTuBNuO6+6GVCxdXIcnRNq890lAGOLvY
	KMRwc89SrBsSGbwep8L8LhoMiOcvwEnk6JDyuwBPw5hxn1yomQVfiO0EcWb3LN6uP292nLYSvjUF+
	44avjGnbP1V9SxW/Ezmwi1R1W/Dkh5y2f5ijrhBI8A8r9jdAexQE9Fu3xmaU288VQxkTLj8zPsqxU
	h5u+6qCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfH6M-00000006GBB-0aOE;
	Sun, 20 Dec 2026 13:37:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfH6L-00000006GAy-0C3A;
	Sun, 20 Dec 2026 13:37:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 38DF960D30;
	Sun, 20 Dec 2026 13:37:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB6BB1F000D9;
	Sun, 20 Dec 2026 13:37:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773843;
	bh=U644ya4RDiJ+FBAhBwLbVrwcmMYcSfcykps+H5SIbfk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e1TljaBZABEc5N2z9ZRtyFJCvQu58BeF9DAruQr1mGmzab65+zKsLejaYJbiZyraP
	 MAd7l0Mnm1pNAkbyNBzRDMWHc11VM0jqZSNK889gK4UZZMJXxEJfP785o3eFsdKlvI
	 hAnHY/dCyzGfMfwyvYBOb1nbz/JV+hqjJSs1wgt5ArKn1A9gg8EqWgaRYsqXH4Rr8N
	 oRpWoJTYHOZDkDXLUfkQ0Yhs/brXWsQ2X8maCGuV/GW5Y7E7FOcNQ0U80F1CSv8sJv
	 hod9z5Xio98EO8sgLbEH51Aw7rwkpoe4dbhZlm99kbPbBpo2ANHw3OsCLMaN8vWuwH
	 REd33+tKwRVfQ==
Date: Sun, 20 Dec 2026 14:37:16 +0100
From: Christian Brauner <brauner@kernel.org>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
	Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked
 locks
Message-ID: <20261220-allzeit-gastgewerbe-trugbild-02806702af73@brauner>
References: <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
 <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
 <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
 <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
 <20261215-degradieren-barrikaden-beflissen-1e23cab20140@brauner>
 <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
 <20261217120203.TVg4xz6O@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261217120203.TVg4xz6O@linutronix.de>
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

On Thu, Dec 17, 2026 at 01:02:03PM +0100, Sebastian Andrzej Siewior wrote:
> On 2026-12-16 17:07:32 [+0100], Christian Brauner wrote:
> > Fwiw, I've PoCed another approach that allows us to catch this at
> > compile time using clang 23's context analysis. It's quite obviously
> > limited to one compiler right now and a rather new one at that but it
> > does catch it during compilation which I find quite appealing. I guess
> > we could also do this via the script though.
> 
> I was about to suggest this while started to read the thread but you did
> already. I take this as we don't proceed the lockep approach any
> further.
> While context analysis is clang only it is a bit better than what sparse
> did and generally the preferred way.
> That lockdep suggestion would be probably limited to architectures
> supporting PREEMPT_RT (due to PROVE_RAW_LOCK_NESTING) while this
> (context analysis) does not have this limitation.

I'm fighting with myself on whether to push this forward or not because
context analysis is still limited.

The ideal is this:

I slap __might_fault onto copy_to_user() and then mark some function
high up the callchain as __cannot_take_fault foo_me_foo_you() (dumb
names for the sake of the argument). Then I want to be notified about
foo_me_foo_you() being held around copy_to_user() without having to
annotate all callers of copy_to_user() as well.

But we can't get this. So the only option is to annotate _every_
function that calls a __might_fault function which sucks ass.

If it's confined to a single file and doesn't have external callers then
it is feasible but if it's a helper available to multiple files it gets
ugly. So I'm not super enthusiastic about my current solution either...

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
