Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D3E5606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 00:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GdKklT/l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sqi318f6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9uK1WbBr2f1NIklxSBVyUywX4ySdYeshXTr9ulgm7sY=; b=GdKklT/lFzbqlGlDo72Cmwn3dj
	4D0zE81KmKKlhzqgFfeXG//Ij5MmFolU3Bq8ySJAEOdupnw+fRaXrtjSIGzrSn/VPFBG1msIMrgUx
	3BOQarB5XjQz4xW7Kovv+YzbmDSbipbW6eJlJgfVJTIh1YOhpIaRatvt30RiRXPiYlvB8aC4bTdQT
	IVkpLqvpmLu/tWNlPNAoUnThjETPAsveWBqyccdFH8MmefzVA9XYu8dsbz2xaDJD2iDWQ7EReAol7
	r6w4+OEQaLzfpVwggYRsMB9VlR9H1gO7tc8W0NXOvKns3/FCPbSFsVdoW5NeCGzDiAWHtE3TKSv6U
	EI/X9bIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiKpV-00000003BwU-3AfF;
	Tue, 29 Dec 2026 00:12:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiKpU-00000003BwN-1ZKf
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 00:12:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 98EA542E54;
	Tue, 29 Dec 2026 00:12:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 565141F000D9;
	Tue, 29 Dec 2026 00:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798503159;
	bh=qZTAFh3fPNlN+Lj/Pka2kFjeWdsturaaj7YEzCvHuY0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Sqi318f6ljq480I039mQHsdc4JsnPRvKVGFAZ+/peIVscfEArFoeS9XapnApbXsia
	 qt7r6vGorgjVCDj1rxIbFGphjKyJZIaTaYEV1Mm7SasqLMwF7c+oZDfVRjFo7JeU70
	 q5yZzIB0iPqg0Vm8dEQJs7XnjS2D/vPl5K9R9KqSDnwqZh1ip49Km5BfaT/q6fEl1y
	 MhXaNma6sqYV4qIwclJ0/ca2l3Z4Oq7sDBGUC4kiFODj0b2q5DGpSzGswJue8IWwUP
	 rTA8cBrctCkUeN0UUABf0UWby5egsnm55AaUzFdXLCz15fRv2nYx44bNs2fYexMii5
	 xoSiSE2MQoV+A==
Date: Mon, 28 Dec 2026 16:12:37 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Arash Razban <arash.razban68@gmail.com>
Cc: Jason@zx2c4.com, ardb@kernel.org, linux-crypto@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH v2] lib/crypto: curve25519: Hide remaining secret masks
 from compilers
Message-ID: <20261229001237.GN2550@sol>
References: <6b32cb8d.877f6ce7.27b06c.6c17@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <6b32cb8d.877f6ce7.27b06c.6c17@mx.google.com>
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

On Mon, Dec 28, 2026 at 12:50:21PM -0800, Arash Razban wrote:
> Two more places in the generic X25519 code can get conditional branches
> that depend on the result of the scalar multiplication.  This happens
> when the compiler sees that a mask is either 0 or all ones, and has no
> conditional move instruction to use.
> 
> cmovznz32() in curve25519-fiat32.c turns the borrow of the last
> subtraction in fe_freeze() into a mask.  GCC 16.2.0 compiles it to
> branches on riscv32, 32-bit powerpc, big-endian ppc64 and s390x with
> -march=z10.  On riscv32 there are 2 branches at -O2 and 3 at -Os.  This
> is one of them at -O2, with one unrelated instruction left out:
> 
> 	srli	t2,a6,0x1f
> 	li	t4,0
> 	beqz	t2,1f
> 	lui	t4,0x2000
> 	addi	t4,t4,-1
> 1:
> 
> format_fcontract_trim() in curve25519-hacl64.c combines five masks from
> u64_gte_mask() and u64_eq_mask().  Clang 21.1.8 and 23.1.8 compile them
> to 3 branches on s390x with -march=z10.
> 
> Both places belong to the last reduction modulo p = 2^255 - 19.  For a
> random result, the chance that one of these branches changes direction
> is below 2^-46, so they go the same way for practically every key.
> 
> Use OPTIMIZER_HIDE_VAR() on the masks in cmovznz32(), u64_eq_mask() and
> u64_gte_mask().  Hiding only the combined mask in
> format_fcontract_trim() is not enough.  The compiler then still knows
> that each of the five masks is either 0 or all ones, and compiles the
> ANDs between them to the same 3 branches.
> 
> lib/crypto/x86/curve25519.h has copies of the two functions, eq_mask()
> and gte_mask(), which store_felem() uses in the same way.  None of the
> compilers tested creates branches there, but nothing prevents it.  Hide
> their return values as well.
> 
> With this change, no conditional branch in the three files depends on
> the scalar or the point in any build tested: riscv32, riscv64, arm64,
> x86_64 and s390x (z10), with GCC 13.4.0, 14.2.0, 15.2.0 and 16.2.0 and
> Clang 21.1.8 and 23.1.8.  An emulator tracked all values derived from
> them.  On powerpc only the machine code was inspected, and the branches
> are gone there too.  The curve25519 KUnit tests pass in QEMU on riscv32,
> riscv64, x86_64 (generic and BMI2/ADX code) and s390x.
> 
> Suggested-by: Eric Biggers <ebiggers@kernel.org>
> Signed-off-by: Arash Razban <arash.razban68@gmail.com>

Applied to libcrypto-fixes

- Eric

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
