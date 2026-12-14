Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA3B606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 22:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3OAa4VIj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gpk6UTmk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7gd0Xp8tsGLCm97R/2T+rHuprCVEk6oskOvhaxz2IU8=; b=3OAa4VIjrdshAPFaY0bTHbfrd2
	PxpeO9/wTDuRI8NhFM8e2seV41QGsk9w8fcOjaoNinTM8m3qhl8fWv1V2SPZXSkp+03+WQRWHuZQG
	zJXoLhM4JLTKFZ9IKVaLJIvvt3Xqvs47nC/DGO3JSxjKP0f3gV/31j38uTURYbsBMXYaZS0hZLpTI
	UmfmJMUsWcfOBqFVoIhT2XPd7/30vZEov5aOLUENKM/9MNQCNtTkRh3cQsuVoZSyBo3C+NLTj2yO4
	B7sRMBYWmR77zMAhHmWlrChbV6j7WJvI6z/NmkHN1DeRVtkmHGhV9NRxA0Tir2TXR/2F87SXpog1Y
	JRR1QliA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEnA-000000095EN-1pcM;
	Mon, 14 Dec 2026 22:45:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEn8-000000095E2-2tbA;
	Mon, 14 Dec 2026 22:45:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C84CE61DA3;
	Mon, 14 Dec 2026 22:45:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96C521F00936;
	Mon, 14 Dec 2026 22:45:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288309;
	bh=f5Ht1XW8bTYirImQgwVmYdb5RzlNebDlHMHBamYcK1o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Gpk6UTmkdBzr6vLOeKulls9JLiTx6W9sMcKucTYEzLBFgz1rmJyjunbyPnIr9drbv
	 Bu4TZn/UgaHx5HjuyuTEPiG9XKiPCKVRpEzJwa8wjdlbEi0JaDY214Hjijnp5yP+zn
	 8oIuiLv8096ZvypUd5GsagidmddXYG3YmwOXIt5q8v1/Onz9CJH1EyhvGH5OX8BVc2
	 G+xETMG/95EgvNO+kB/4jQQuUXlWNrHd+o8GU4W+/LCoULQ/9ePxSPe+s1TYZ1cWJW
	 s1Gk/kGHbyOdpcHs3fdzjBoPqXEQsI9G/dSr6ScekJ0fnkLlSfFE8pilGbofjwYe9Q
	 4nQNfdcHpJSog==
Date: Mon, 14 Dec 2026 23:45:03 +0100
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
Message-ID: <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
 <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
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

On Mon, Dec 14, 2026 at 02:26:43PM -0800, Linus Torvalds wrote:
> On Mon, 14 Dec 2026 at 12:53, Christian Brauner <brauner@kernel.org> wrote:
> >
> > It would be great if we could get this. But I have zero idea how likely
> > it is that this gets done in a workable state in a reasonable amount of
> > time and I'm swamped enough as it is.
> 
> I've wanted a "specialized cscope for the kernel that knows to follow
> indirect branches" anyway.
> 
> Something that is more of a text grepping tool than a compiler, so
> that it generates call chain graphs that are independent of
> architecture and config options.
> 
> I asked claude to prototype something, with your "user copies under
> namespace_sem" as a first hacky trial.
> 
> I'm expressly limiting it to our normal "operation structures" kind of
> model for indirect branches: not trying to do anything truly generic,
> but something that recognizes our common "VFS function pointer" kind
> of patterns.
> 
> No guarantees. But I feel this is the perfect kind of thing for our
> automated overlords to help with before they kill us all.

Great, if you're doing this I'm all here for it.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
