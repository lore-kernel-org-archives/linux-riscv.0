Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1500606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 18:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pfz/zgLn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVUMVryR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qHCDgV+bXh6/VGIpzujBxYHKKWuu99Jc8Lxp0zIxhJA=; b=pfz/zgLnVk/yS556AeABWZQ0Lp
	Z5bdF265FFsqylfwM2YulD/zcUMs2ysEqOneCCZIHQikoT8MkVH3t66++keijegRmU19rIYVNLiqk
	zJwwWHbACDw7uJXc+zQje7IyLwcbHcPvkCziAY4kIDvcCxVn++kUXkmxH0P1S4bROaPDQusn42sy1
	/7CzBYZurz9/NpL4ARgXrLIlZDZgXDqXbBusXZgqiBpJmcu7wkokeFp5ZfddOCrxupt0ypQyfAkLM
	5kwHwpUpNKqo2xgTYFKBC9BRl1O/ESZvhfPaEdvGOb8JPmMVCH0vpRsuDTbX7WWyPoDetdkJx5wn6
	QFs4M/rA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFQ3-00000002iQc-36Tu;
	Mon, 28 Dec 2026 18:26:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFQ3-00000002iQS-0Dy8
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 18:26:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9753161215;
	Mon, 28 Dec 2026 18:26:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 233F91F000DA;
	Mon, 28 Dec 2026 18:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482361;
	bh=IA3zLBBjg2mcpU3j32xpk5278nuN2qVMOLA5UU4j7WQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jVUMVryRjM932TYE71ngV+3uS8bnlIZQy4Urwol6zwf/Bx5PiZ+HHUpL4OBCFTmAP
	 oHT8RhwPX5U0UEKoNk7xa3gR7Ka0ouZgPuJFFJGLmdqgE4EGYeTI7QN8i21R36TlB4
	 2661RlYQ+I4sIyLzudGa191JvlJRVTr89Eg0XilC0RS+M6IqBuPycQTFc31LJcojzy
	 bvPxiJv3Umb+sA4qd0xr43ye6S+a0mPgUD1KxWunjzG25SnvHo5eilOPCuYuyWjsLY
	 am7vNtcintI7B4jttjEjwfpEDnxDKLTqZJ/7Mehy0DCGCU1ky2MbjHQ6IyyamxRxwV
	 34medQvSr0Phw==
Date: Mon, 28 Dec 2026 10:25:59 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Arash Razban <arash.razban68@gmail.com>
Cc: Jason@zx2c4.com, ardb@kernel.org, linux-crypto@vger.kernel.org,
	linux-riscv@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH RESEND] lib/crypto: curve25519: Hide the swap mask from
 compilers
Message-ID: <20261228182559.GE2550@sol>
References: <20261228142707.1709-1-arash.razban68@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228142707.1709-1-arash.razban68@gmail.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 03:27:07PM +0100, Arash Razban wrote:
> When GCC 14 or later has no conditional move instruction to use, it
> compiles the conditional swap in the generic X25519 code to branches
> that depend on the private key, so the run time depends on the key too.
> WireGuard uses this code on riscv64 when a private key is set and in
> every handshake.
> 
> point_swap_conditional() in curve25519-hacl64.c and fe_cswap() in
> curve25519-fiat32.c compute a mask from one bit of the scalar,
> mask = 0 - bit, and swap with a ^= (a ^ b) & mask.  GCC 14 extended the
> simplification "X & -Y -> X * Y", for Y in {0, 1}, to unsigned types
> (GCC r14-1654-g7ceed7e3e29c).  An older rule then turns
> A ^ ((A ^ B) * Y) into Y ? B : A.
> 
> On riscv64 (v7.4 defconfig with WireGuard), ladder_cmult() has 29
> conditional branches with GCC 14.2.0 and 15.2.0, and 26 of them depend
> on the scalar.  With GCC 13.4.0 it has 3, and none depends on the
> scalar.  This was found by comparing builds with different compilers and
> the number of instructions that they execute in QEMU for different
> scalars.
> 
> The effect on time was measured on a 64-bit Rocket core in an FPGA,
> without an operating system.  Built with GCC 15.2.0,
> curve25519_generic() takes between 7394702 and 7396781 cycles, depending
> on the scalar.  Built with GCC 13.4.0, it always takes 7494797 cycles.
> No key recovery was attempted.
> 
> With GCC 14.2.0, fe_cswap() has the same problem on riscv32, 32-bit
> powerpc and big-endian ppc64.  This was only checked in the machine
> code.
> 
> Use OPTIMIZER_HIDE_VAR(), so that the compiler cannot see that the mask
> is either 0 or all ones.  Commit d1c7fb53ac6d ("lib/crypto: poly1305:
> Hide the mask value from compilers") did the same for Poly1305 as a
> precaution.  With this change no conditional branch depends on the
> scalar any more, and the measurement with GCC 15.2.0 gives 7362729
> cycles for every scalar.  The curve25519 KUnit tests pass on riscv64 and
> riscv32 in QEMU (GCC 14.2.0).
> 
> An AI assistant (Claude) helped to find and analyze this problem, and
> with the test programs and this patch.
> 
> Fixes: 0ed42a6f431e ("crypto: curve25519 - generic C library implementations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arash Razban <arash.razban68@gmail.com>
> ---
>  lib/crypto/curve25519-fiat32.c | 1 +
>  lib/crypto/curve25519-hacl64.c | 2 ++
>  2 files changed, 3 insertions(+)

Applied to libcrypto-fixes.  Thanks.

Did you also consider the other secret-dependent masks in the same
files?

  * lib/crypto/curve25519-fiat32.c:102-106: cmovznz32() computes t =
    -!!t; and (t&nz) | ((~t)&z) on the borrow bit x48 in fe_freeze().

  * lib/crypto/curve25519-hacl64.c:694-716: format_fcontract_trim()
    builds mask from u64_gte_mask() and u64_eq_mask(), each returning
    bit - 1.

- Eric

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
