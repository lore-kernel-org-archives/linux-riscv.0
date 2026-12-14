Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D43B3606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 23:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pf9xHROW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UNqwtDdK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ywn75jnyuNxSs5b6072QMC31225s3piDr9OyTLwLlyU=; b=pf9xHROWdEhTbF8sasZemlIzb4
	doTeZi8dz4HDDm0UJJnNkPYJVWC/xxc0t0t2vwPY69pTg/VqskM8AwEdx1+9unZEJAUTlzqySuJaa
	rFz1i7ImL904pi2XKweQAL6YDyf5wbjWJ/lm8W6IdZmvNV0Ji30R9LzVbReu8jqIEepgDfA/dB5bv
	VNqDyqD7nLhfPBnsOyEO+/G8su864vskSl8ATsqcBKA4UeoEdQhQLD1rhc4caghP+DGLjGM4ea1x+
	imsnHcv11ym8Ok6D/ojLrvCTEsxo/h+RFwy98WJ6of/ZCulGcvUG3jxN7pO3WUqka8ogIo08XCYNx
	DOIzIj1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFEk-000000097rb-0Vrt;
	Mon, 14 Dec 2026 23:13:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFEh-000000097rJ-34m4;
	Mon, 14 Dec 2026 23:13:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0B936445D3;
	Mon, 14 Dec 2026 23:13:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D6081F01564;
	Mon, 14 Dec 2026 23:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290018;
	bh=new7Mr5YlLaFZi48RPU7NlyX6E3kpaBUhSgo6+ARIxc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UNqwtDdKvlziZtfcJhB6yRLEd512Jc0vneHiCfDFK4e0mUI6sOcHp4xml7/EOPYaj
	 cw+Z7SKDFXverGJ7eNJOrsqSM668GbKwsJnf379wNFlCd/AbWyfY3EC2S3lYyhxBZW
	 pe5upU9WOpKarOgMZ1urkbE4GjfmdS/yDYUx6gawskOCHz9nlNt7iJianfakXqva2u
	 /YXXXPvU/dhEJxrl6jGMTPHa6sbMJp5TBI19rWIJMHE5HID0Ol9pOdKd/OaZgQkjwS
	 VxcohWalCW9rFAKVThRHMsZHG9I4wUnCpuIPzJPfcBI+4FGS3Pxs3VRd+7biVxgS8m
	 Y1XZeHOwdmtTw==
Date: Tue, 15 Dec 2026 00:13:32 +0100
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
Message-ID: <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
 <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
 <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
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

On Mon, Dec 14, 2026 at 03:08:56PM -0800, Linus Torvalds wrote:
> Look what it also points out based on reading your notes:
> 
>  - exec_update_lock: proc_ns_readlink() copies the name out with
> readlink_copy() while holding the target's exec_update_lock. name[] is
> already a stack buffer, so the fix is to move one line after
> up_read(). Christian's planned lockdep marking of this lock would

I already fixed that. This is part of my ongoing big exec_update_lock
rework in https://patch.msgid.link/20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org
You're Cced there as well afaict. In any case, after my pull request for
v7.5 land and the exec_update_lock work linked above lands for v7.6
nothing holds exec_update_lock over anything anymore that involves page
faults or other unbounded fs work such as closing or revalidation of
files. I can also pick it for v7.6 up to you.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
