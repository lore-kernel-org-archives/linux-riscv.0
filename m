Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F1A606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 20:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HW5uFger;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khyljEYg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TKZWDKzpl7mtgy0nQEscjV2PJbxIORVLtiD1muA+JuY=; b=HW5uFgerl6pmhZDBxUWjjtNCco
	kRLmyWHbuEx2p3iLTjlIc4Bp63LCpqLhZvuAccDyycvUzuICzy3mT99TtoE7RUnrhd0mFxlWgRlfB
	kk3V98UoplJjBEZI5nXtd+GLb/lzPDKOUEe1dx6RHi59wvm9w6YtNXVVx4/vXP3DBIwM5CR7izpSB
	mA2S3eLFSpH11WC+ogbEvYQQ+0j4VVz51nS2hwbz5U/xnQg46FrFjHGdkM6ug6jMch2hngI26OTdf
	0+PyPPRrBL4MrSRgOQhUfXK0vAmvzKuFjKksCpxBbu0yhg7ArbzaUA21i+fjvDJnVxfLJu2LgVg6u
	bTzFe8Ng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiH5M-00000002oHI-0HmP;
	Mon, 28 Dec 2026 20:12:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiH5K-00000002oHC-34M8
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 20:12:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 24AF3436AC;
	Mon, 28 Dec 2026 20:12:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7B801F000D9;
	Mon, 28 Dec 2026 20:12:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798488766;
	bh=IKDUzSaiWNpaDlIndJ7n+xwIUl7GGra+crAS3Vto4Ds=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=khyljEYgxpUhMp3RYIPIn5sT7sh+4MKZxepDsHhDMhWEtmykLi0F/HVNkL2bLE+1N
	 9uWmG2X74E+qMb3i8S0AZ6pKe2zI9FpzqUh92/2LiVQPZQp8CjcNqMNCI1kV/uMHEw
	 vmsKciiLkQN41sW0H48PwQ4Rm09vhExEQ4K4n3vWgdCZq+tehnAjfr9n4+3peJVZdH
	 Yx3ZuvBL6/z+l9DeLXmK1KrSNdQk30a12xjKtibP97HG8u16keGOkiS0oSm7EqeOCl
	 RS7cgcw92HJaR5+YerFolR9/fm1qcgayhL6aUqT03rOL1evs6fWMKTn5ALPOUIQXfG
	 EonsZzsv2mL9A==
Date: Mon, 28 Dec 2026 12:12:44 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Arash Razban <arash.razban68@gmail.com>
Cc: Jason@zx2c4.com, ardb@kernel.org, linux-crypto@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH] lib/crypto: curve25519: Hide remaining secret masks from
 compilers
Message-ID: <20261228201244.GK2550@sol>
References: <6b32bab3.41e00365.2c7bc2.63fb@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <6b32bab3.41e00365.2c7bc2.63fb@mx.google.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 11:38:27AM -0800, Arash Razban wrote:
> GCC 16.2.0 turns cmovznz32() in fe_freeze() (curve25519-fiat32.c) into 2
> conditional branches at -O2 and 3 at -Os, on riscv32, 32-bit powerpc and
> big-endian ppc64.  They depend on the borrow of the last subtraction,
> and so on the result of the scalar multiplication.  For example, on
> riscv32 at -O2, with one unrelated instruction left out:
> 
> 	srli	t2,a6,0x1f
> 	li	t4,0
> 	beqz	t2,1f
> 	lui	t4,0x2000
> 	addi	t4,t4,-1
> 1:
> 
> GCC sees that the mask -!!t is either 0 or all ones, and simplifies
> "mask & C" to "borrow ? C : 0".  GCC 13.4.0, 14.2.0 and 15.2.0 and
> Clang 21.1.8 and 23.1.8 do not generate these branches.
> 
> This is hardening.  The borrow is 0 only when the value is at least
> p = 2^255 - 19, which practically never happens, so the branches go the
> same way for practically every key.
> 
> format_fcontract_trim() in curve25519-hacl64.c also applies a secret
> mask in the last reduction.  None of the compilers above turns it into a
> branch on riscv64, arm64 or x86_64.  Hide it as well, as a precaution
> against future compiler optimizations.

format_fcontract_trim() compiles to branches with Clang on s390x z10, so
this is not purely precautionary.

> diff --git a/lib/crypto/curve25519-hacl64.c b/lib/crypto/curve25519-hacl64.c
> index de820a5..40afcb5 100644
> --- a/lib/crypto/curve25519-hacl64.c
> +++ b/lib/crypto/curve25519-hacl64.c
> @@ -703,11 +703,14 @@ static __always_inline void format_fcontract_trim(u64 *input)
>  	u64 mask3 = u64_eq_mask(a3, 0x7ffffffffffffLLU);
>  	u64 mask4 = u64_eq_mask(a4, 0x7ffffffffffffLLU);
>  	u64 mask = (((mask0 & mask1) & mask2) & mask3) & mask4;
> -	u64 a0_ = a0 - (0x7ffffffffffedLLU & mask);
> -	u64 a1_ = a1 - (0x7ffffffffffffLLU & mask);
> -	u64 a2_ = a2 - (0x7ffffffffffffLLU & mask);
> -	u64 a3_ = a3 - (0x7ffffffffffffLLU & mask);
> -	u64 a4_ = a4 - (0x7ffffffffffffLLU & mask);
> +	u64 a0_, a1_, a2_, a3_, a4_;
> +
> +	OPTIMIZER_HIDE_VAR(mask);
> +	a0_ = a0 - (0x7ffffffffffedLLU & mask);
> +	a1_ = a1 - (0x7ffffffffffffLLU & mask);
> +	a2_ = a2 - (0x7ffffffffffffLLU & mask);
> +	a3_ = a3 - (0x7ffffffffffffLLU & mask);
> +	a4_ = a4 - (0x7ffffffffffffLLU & mask);

mask0 through mask4 are not themselves hidden, so the compiler knows
each is all 0's or all 1's and can optimize '(((mask0 & mask1) & mask2)
& mask3) & mask4'.  Shouldn't the OPTIMIZER_HIDE_VAR() go in
u64_eq_mask() and u64_gte_mask(), at least on the return value?

Also, lib/crypto/x86/curve25519.h has identical copies of this code.

- Eric

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
