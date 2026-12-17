Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E02606A329
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 12:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZLj+ID6B;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=v7Kyz/V5;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PhP4P+pV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EMMif7ED79Joog35cY2cSlVqvwvNJfIYJEoixYzWQZA=; b=ZLj+ID6BoeQ2gjZH9hgR0LGdN0
	Hw8/jEVo3EcOS2/IZcu/CaIN1hOgp22UyGlf0g5kQmfXwgcZyBDpUwz4zS0xJXn4SZU0ZTGOQlQMy
	kfFH6GG2/ChN1d3iUcaR8LaGULuIOqSpueTK4wVqhbYaatFHtAMtciLqIgdsiarETQEdpLlcZRF05
	O1G1EbPJhFgif22hvT87Yl/F0f9DeRfqjxX7jSd3qxa/YKZPs3dWKBfzdvNkssqUHItIiWA9nAm79
	k9kfD0hBTbhmyEfprR8RHVJZm7jGNwCFUIAIiP6pnPcBko564IJS2iETvHXC2yN79d+4ZeZRoI4UN
	nFNN8CgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeABa-0000000GfQ1-17DC;
	Thu, 17 Dec 2026 12:02:14 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeABV-0000000GfPO-47Cp;
	Thu, 17 Dec 2026 12:02:12 +0000
Date: Thu, 17 Dec 2026 13:02:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797508925;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ppKH1p486V6f9K7NWfWBDcCQKDgTI6xTZStex7HjUdk=;
	b=v7Kyz/V5pRbeNwk2fsV2amyFoj3X9NM+hTyG2xyELqRL2lHoXokPM0WU9SY5nEJ6fS6WTS
	NOGa9Ltmeuqh2zt+xkepyy3w6NTT1CyqseWAcm7UPK9J0L7VxdVYB1TRC3XCpQZ9Rcy3qg
	6Nm335VqEH7Qyi+/Ty1qla6RfXYjyx3tMUJJIXA0+qz8bq00quBP/+1Hlmhvn8L22pump4
	yrgUFr1uMELnI3r8x4NNgXvmCoG7+A+17dOxlAjDPZAPXrLFDI71erGN2uBLCkIg8RqbKa
	rKPipWDWdDUDKQIDIfC3EPIADO/5I0bSB+CC2pCSwoWIS0SiDZzt7Sj9cO/6OA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797508925;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ppKH1p486V6f9K7NWfWBDcCQKDgTI6xTZStex7HjUdk=;
	b=PhP4P+pVmj0mtozTjzlyk5ufqAYXS12LoAHXO4K3qebX7LazohsAnEIgcw1k88R+a/fs2L
	WW5ecn0UT487cVCg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Christian Brauner <brauner@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>,
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org, linux-mm@kvack.org,
	linux-rt-devel@lists.linux.dev,
	David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked
 locks
Message-ID: <20261217120203.TVg4xz6O@linutronix.de>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
 <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
 <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
 <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
 <20261215-degradieren-barrikaden-beflissen-1e23cab20140@brauner>
 <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_040211_312278_4D5AE316 
X-CRM114-Status: UNSURE (   8.24  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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

On 2026-12-16 17:07:32 [+0100], Christian Brauner wrote:
> Fwiw, I've PoCed another approach that allows us to catch this at
> compile time using clang 23's context analysis. It's quite obviously
> limited to one compiler right now and a rather new one at that but it
> does catch it during compilation which I find quite appealing. I guess
> we could also do this via the script though.

I was about to suggest this while started to read the thread but you did
already. I take this as we don't proceed the lockep approach any
further.
While context analysis is clang only it is a bit better than what sparse
did and generally the preferred way.
That lockdep suggestion would be probably limited to architectures
supporting PREEMPT_RT (due to PROVE_RAW_LOCK_NESTING) while this
(context analysis) does not have this limitation.

Sebastian

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
