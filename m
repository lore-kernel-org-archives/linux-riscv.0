Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA441606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 18:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OVazle6D;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbjgaERQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6YVcIdUEalJFp1Echy2sFj5XAFczcfg2HYKMm08Eu7E=; b=OVazle6Dkfw3S+f01ZlcRS1j3E
	Bgco9itBjupGhv0zGw8A3rXauLfqJmdVGXvGHCpgK41uRuGPkRIm6kpL9aYRzB3c2N7R7V/fArVpT
	h8lOBfdF1BpI5I+XApLqxkoRkshvGH98Xx+yuNj4UjrkZ5ZA5cOHRx3AC6gTzMFRhuXQ4/NY5quaC
	OV0p0003D4OBgTdpk8/SYBVzgJ6RgpfLhkn6hQk15qY7ACO+Zm2ZqFU2jRfZXvyHtdVnf4nQNK9Wc
	Bw2AMCZ3zajHL/NX0lRhTyweVq1pmjc2CxNa91AAszHKkmxv3pYq7vEq//v8IPRh+rkusXGgDYT5k
	0CnAQmxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFwf-00000002kYW-2xG9;
	Mon, 28 Dec 2026 18:59:45 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFwe-00000002kYP-1TBj
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 18:59:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B9D0660FA1;
	Mon, 28 Dec 2026 18:59:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D13C1F000D9;
	Mon, 28 Dec 2026 18:59:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798484383;
	bh=1b3eDS7Lga5MzlhoXqUoCgkMKGPUHS0E2WMOrZvgV2k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AbjgaERQHZWbjzgksbCR3AcRlbG+xxnU3Da3J8moKlUMfDNlpZsF8mHFT4u0ZxaM5
	 tfcFOiSqqR3p+GskgojIGKCiO3QIuzD0cuqEuABZMV7VXKb4XDOfH2X+YHB/YgVp1E
	 A0dMR9jRVHTFwX9sFIrnVrlD5PnP+YkBpMA1EtanJ+GkeE5xlb6cRPly9YpkRfup6G
	 sjzk0Ta3ItGMVYQ6fdZdhVcmukTJpJRrF0CtdggkGCHSLYyBsY6iTG4QMsABA+rR08
	 E7+zOaLm4P1+k7NPujTSWIZ/aC75l87kqsh4EeAdHuAbVKOk9IX1emLgJd5FKbBfnU
	 IhYCZQtQaEhOQ==
Date: Mon, 28 Dec 2026 10:59:41 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-crypto@vger.kernel.org, Jason@zx2c4.com, ardb@kernel.org,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, tytso@mit.edu, herbert@gondor.apana.org.au,
	yuanzhu@bytedance.com, cuiyunhui@bytedance.com, davem@davemloft.net
Subject: Re: [RFC PATCH 2/5] lib/crypto: riscv/chacha: Use Zbb for
 single-block ChaCha20
Message-ID: <20261228185941.GH2550@sol>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
 <20261228085016.2822-9-zhangzhanpeng.jasper@bytedance.com>
 <20261228184053.GG2550@sol>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228184053.GG2550@sol>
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

On Mon, Dec 28, 2026 at 10:40:53AM -0800, Eric Biggers wrote:
> On Mon, Dec 28, 2026 at 04:50:19PM +0800, Zhanpeng Zhang wrote:
> > The kernel RNG calls chacha20_block() directly.  It bypasses the
> > stream cipher implementation and needs the block function built in
> > even when CRYPTO_LIB_CHACHA is disabled or built as a module.
> > 
> > Add CRYPTO_LIB_RISCV_ZBB as a hidden build condition independent of
> > the stream cipher.  Enable it on RV64 when RISCV_ISA_ZBB and
> > TOOLCHAIN_HAS_ZBB are set and KMSAN is disabled.
> > 
> > Compile the existing block code a second time with Zbb and a fixed
> > count of 20 rounds so the compiler can use roriw.  Exclude this
> > object from LTO and keep the dispatcher in the generic object.
> > Use the generic path until alternatives enable both Zbb and Zkt.
> > 
> > Add a KUnit test that compares the output and final state with
> > chacha_block_generic(), including counter wrap.  Offset the output
> > by one byte from a four-byte boundary to exercise unaligned stores.
> > 
> > Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
> 
> None of the other architecture-optimized ChaCha20 code is wired up to
> this function, so this feels out of place.
> 

Also, this patch (and patches 4 and 5) are entirely because the kernel
is being compiled for a target that does not have a rotate instruction.

This makes it broken compared to all the other common architectures.

I'm tired of this.  This has been going on for years and still isn't
fixed.  Same with byte-reverals.

There's no excuse anymore.  It isn't a workable approach for the
kernel's target instruction set to not include Zbb and then expect
runtime code patching to paper over it.  It provides core functionality
such as rotations and byte-reversals that are used nearly everywhere.

Provide a kconfig option that makes the kernel run only on processors
with Zbb, and make that option enable Zbb in the compiler -march flag.
Then all rotations and byte-reversals in the kernel will use the proper
instructions, generated automatically by the compiler.  There is no need
to change all kernel code to work around broken targets.

- Eric

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
