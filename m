Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33EBB606A335
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 19:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vjwPJQpy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsfYvoOe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MDLPVbd4LzGKLMpqlwgyv4wEQ9fVRnfjPg1ceMrsnIg=; b=vjwPJQpyHFiINcy5tlBDJU6hlB
	998pooA3ImfAXlzvUn9OqlmX6G5dNInYudMegs6XQbzIsZJPzMeuvQFIimGB1yOKzWtJQ+gwipoVW
	yctkgKLPPDrXQA3axAa30Yyh42xaEveU2foHmrXSkKe0f0ycnTgLvOhe2SFo3GhchOQd/iHSUyBxb
	XOhDuBXeNgwyv++7xUW7xNCee71xcRDNL4fNQAS8Q6CqQmJHorqjVqEC35F1XYcrCEm8QwBURraFt
	j6RgVyVtFfyjknEWFpOhVAUBJ05/W31aHSHp6nafTlszCSIZQXA1CGXzBj+shqJNeUW5ZKdKxf3Ta
	7PUhsQww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGKO-00000002lXJ-2jPD;
	Mon, 28 Dec 2026 19:24:16 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGKN-00000002lWY-0iJw
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 19:24:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7749760109;
	Mon, 28 Dec 2026 19:24:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEC151F000DA;
	Mon, 28 Dec 2026 19:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485854;
	bh=ys5YNOkEXn5XPm/gA8bgTrAUH4yhe8Wk1tAZqB9iYx8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CsfYvoOeZGM0lbIdJz8uFbkhHt4VarnmS7WQfYgbmubuunV44UYjgJB5ewoyvV+oG
	 h62cxaUuGXf2Np9K0a1GikIjRWa6dJSAiPTtaxo2asD6Heap4/NzNEhbB2aExHGd2e
	 8ENv6NbEqHlbhaaGfkZ7nK1Xlsl06kVkpM1FtUTgef2VTO5iwdqnK083QGpSXbv6jZ
	 YBHFX1GKqdE28AgMzACF1G32kHxqWOoSMBL7e//zP63k41MNXd8nBXiYcpfhmfS0YI
	 Prx5ASYH4LfzCq8J0a3IX//Rm+URpnso6hHomBl3X9ay52CQ1ico39PmTeZ5D4pG4H
	 OaFegk8HKa2+A==
Date: Mon, 28 Dec 2026 11:24:12 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-crypto@vger.kernel.org, Jason@zx2c4.com, ardb@kernel.org,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, tytso@mit.edu, herbert@gondor.apana.org.au,
	yuanzhu@bytedance.com, cuiyunhui@bytedance.com, davem@davemloft.net
Subject: Re: [RFC PATCH 2/5] lib/crypto: riscv/chacha: Use Zbb for
 single-block ChaCha20
Message-ID: <20261228192412.GJ2550@sol>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
 <20261228085016.2822-9-zhangzhanpeng.jasper@bytedance.com>
 <20261228184053.GG2550@sol>
 <20261228185941.GH2550@sol>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228185941.GH2550@sol>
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 10:59:41AM -0800, Eric Biggers wrote:
> On Mon, Dec 28, 2026 at 10:40:53AM -0800, Eric Biggers wrote:
> > On Mon, Dec 28, 2026 at 04:50:19PM +0800, Zhanpeng Zhang wrote:
> > > The kernel RNG calls chacha20_block() directly.  It bypasses the
> > > stream cipher implementation and needs the block function built in
> > > even when CRYPTO_LIB_CHACHA is disabled or built as a module.
> > > 
> > > Add CRYPTO_LIB_RISCV_ZBB as a hidden build condition independent of
> > > the stream cipher.  Enable it on RV64 when RISCV_ISA_ZBB and
> > > TOOLCHAIN_HAS_ZBB are set and KMSAN is disabled.
> > > 
> > > Compile the existing block code a second time with Zbb and a fixed
> > > count of 20 rounds so the compiler can use roriw.  Exclude this
> > > object from LTO and keep the dispatcher in the generic object.
> > > Use the generic path until alternatives enable both Zbb and Zkt.
> > > 
> > > Add a KUnit test that compares the output and final state with
> > > chacha_block_generic(), including counter wrap.  Offset the output
> > > by one byte from a four-byte boundary to exercise unaligned stores.
> > > 
> > > Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
> > 
> > None of the other architecture-optimized ChaCha20 code is wired up to
> > this function, so this feels out of place.
> > 
> 
> Also, this patch (and patches 4 and 5) are entirely because the kernel
> is being compiled for a target that does not have a rotate instruction.
> 
> This makes it broken compared to all the other common architectures.
> 
> I'm tired of this.  This has been going on for years and still isn't
> fixed.  Same with byte-reverals.
> 
> There's no excuse anymore.  It isn't a workable approach for the
> kernel's target instruction set to not include Zbb and then expect
> runtime code patching to paper over it.  It provides core functionality
> such as rotations and byte-reversals that are used nearly everywhere.
> 
> Provide a kconfig option that makes the kernel run only on processors
> with Zbb, and make that option enable Zbb in the compiler -march flag.
> Then all rotations and byte-reversals in the kernel will use the proper
> instructions, generated automatically by the compiler.  There is no need
> to change all kernel code to work around broken targets.

Looks like this is already being worked on at
https://lore.kernel.org/linux-riscv/20251210-profiles-v1-0-315a6ff2ca5a@gmail.com/
See patches 6 and 10 in particular.

Please help with that.  It is not worth considering temporary
workarounds.

- Eric

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
