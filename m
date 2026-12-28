Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 719F2606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 18:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U+52RULW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwhEsSRj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vsv458jD2IlZjyVtg0CCnOtkOM7Q463KX3Rm9jk0nLw=; b=U+52RULWImoH5fjiiM4BA2XpUe
	o9cpomaN+ky5hBIbW5lt5ma0QeHKTix2n7A3H/wLrel5gch+z5UwS60OzLWF+CNHUP7sls0RSSK9G
	GJFIIHrfQ7Dl21zWG3Vs6apXgO6OAIqbQMydl8XceSaXjWksOZ5Rr3aat3vUNBItQO/yrjydgSnuJ
	jZ7Bwm/x6oGY6f9y0gpbSccg+D6x6RoAT1tfQmFmSQ6ayHmLkgPBzcGi16zJPlmnRx0OFabtzNjpi
	ig5FNGDbwR6myP0cvIWrARpRK/it1OR2a8K1yWVNqqLoOX1NGmpd8PxeiJqiDwtNvmvLMFXx7Ls4j
	dkQ8Zb4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFeT-00000002jhf-1mN3;
	Mon, 28 Dec 2026 18:40:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFeR-00000002jhX-3stX
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 18:40:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 55D9042223;
	Mon, 28 Dec 2026 18:40:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3F661F000D9;
	Mon, 28 Dec 2026 18:40:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798483255;
	bh=a9ySXWtc9Y394amu4fLO2viZ0P27b+kUXIkOChU3SOI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FwhEsSRjuckcuaieP6ieownIN+pJ+r3IvY+hyCvzlDXnwroTIBrGYYjGfLNsLYKae
	 8SFCiQxBEW9/wQ7qFUr3mYyn2D7SPztU/JuWNMxEfwdJSQqUNcUGwhyRnB1BvO30rC
	 iXRap+5lttP8ezaGq4KMJtIEvRjQIgF/LFtDxtJH+4azbo8HaiCTfCroa7i2je8k5n
	 1fkTo8S/JCpivP1A9rFlFGjd3iPVUaJhCfxq+Dm5OGitduQrAeo0zbhGA7dwT2d3d3
	 OY9HpursJIfRgqcgiXUtVu6DWIsC36Z1Sa4OQu6/K/fKyilDC9Uv9zfSMreZ6EUD6R
	 yJVgiI1JvPidw==
Date: Mon, 28 Dec 2026 10:40:53 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-crypto@vger.kernel.org, Jason@zx2c4.com, ardb@kernel.org,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, tytso@mit.edu, herbert@gondor.apana.org.au,
	yuanzhu@bytedance.com, cuiyunhui@bytedance.com, davem@davemloft.net
Subject: Re: [RFC PATCH 2/5] lib/crypto: riscv/chacha: Use Zbb for
 single-block ChaCha20
Message-ID: <20261228184053.GG2550@sol>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
 <20261228085016.2822-9-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228085016.2822-9-zhangzhanpeng.jasper@bytedance.com>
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

On Mon, Dec 28, 2026 at 04:50:19PM +0800, Zhanpeng Zhang wrote:
> The kernel RNG calls chacha20_block() directly.  It bypasses the
> stream cipher implementation and needs the block function built in
> even when CRYPTO_LIB_CHACHA is disabled or built as a module.
> 
> Add CRYPTO_LIB_RISCV_ZBB as a hidden build condition independent of
> the stream cipher.  Enable it on RV64 when RISCV_ISA_ZBB and
> TOOLCHAIN_HAS_ZBB are set and KMSAN is disabled.
> 
> Compile the existing block code a second time with Zbb and a fixed
> count of 20 rounds so the compiler can use roriw.  Exclude this
> object from LTO and keep the dispatcher in the generic object.
> Use the generic path until alternatives enable both Zbb and Zkt.
> 
> Add a KUnit test that compares the output and final state with
> chacha_block_generic(), including counter wrap.  Offset the output
> by one byte from a four-byte boundary to exercise unaligned stores.
> 
> Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>

None of the other architecture-optimized ChaCha20 code is wired up to
this function, so this feels out of place.

- Eric

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
