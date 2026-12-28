Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00D6606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 19:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lgTVm0QG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okKBDOPS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=671CmQUBLi9CZwX+z8CMUmcaNsfwb3RIE1cPY/mYa4I=; b=lgTVm0QGk5fXRmABSGL2AcQx7m
	asRnw7mawMdQeMqnSAxjOA9+hHuq4PHCt2GDJYqGSsFMYSH0CFw4H02VhcUGL5JtHbjoTOQ2Q3oqs
	JeTI8l7a8izzfKi8OwqjyTWN67poMJdPZE5GVf/hVkf8ItOWDEZHTilNtwL/qMRVHnBZKxNRJvEmR
	BMlkg5Jz8m5K/cPMLVLx9AikRF/WHrcfVbFiF5dfHxEQSmKiw7HFX9bwaX9o1nizFVUEBZR2/xd4Y
	dvwLPwi9RH4l8wfacyotrY2uua0Zu5RBpiTDqm2Lk73WFQjB867ybsWQjqh6cgGThg1FbRFWytjw+
	FFE2ZO1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiG96-00000002kye-3vDb;
	Mon, 28 Dec 2026 19:12:36 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiG95-00000002kyY-3iZK
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 19:12:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5B59C405A9;
	Mon, 28 Dec 2026 19:12:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15A691F000D9;
	Mon, 28 Dec 2026 19:12:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485155;
	bh=oU/U584/CTCiWsLNz0V0OuStObNf2GBp3aEK6ag/5gw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=okKBDOPSj54BVun/NDPIbncDTXNJNjJkymuc2oMOfRFAX/v0ZFS4nZLw1alKUB8Vc
	 W7gre8JjULFVpSGV99902LIbXmaOM/QFlku9D44zb9qQQF+s9aChgkMFSWHCYWqptu
	 p68J2BvfnIxrEfhGEVvsWBm93ZVtP3/afdCn4s3oszcVqHp8am3RlDSc/8NwNPuiUk
	 GaK+FsZEC09ilmi49aJgskFLfm2e4YCB7Nodn6a6UGIO6ljaxGAWca9NfUzHth6yWa
	 QPdOSSdDnxrZHWvQP7VJkewABTs704OTMHvKnsVY8YH6m3vn4XHRUvOR6Dj/BxO9gl
	 6OvDkxKMQ3mlQ==
Date: Mon, 28 Dec 2026 11:12:33 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Arash <arash.razban68@gmail.com>
Cc: Jason@zx2c4.com, ardb@kernel.org, linux-crypto@vger.kernel.org,
	linux-riscv@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH RESEND] lib/crypto: curve25519: Hide the swap mask from
 compilers
Message-ID: <20261228191233.GI2550@sol>
References: <20261228142707.1709-1-arash.razban68@gmail.com>
 <20261228182559.GE2550@sol>
 <CAN=8Me8HWQXsWnceCUSzmHXBop8cuN_QyGVJzSX+zm_7KinvJQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAN=8Me8HWQXsWnceCUSzmHXBop8cuN_QyGVJzSX+zm_7KinvJQ@mail.gmail.com>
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 08:00:57PM +0100, Arash wrote:
> > Did you also consider the other secret-dependent masks in the same
> > files?
> 
> Only partly.  I have now checked both with GCC 13.4.0, 14.2.0, 15.2.0
> and 16.2.0, and Clang 21.1.8 and 23.1.8, at -O2 and -Os, on v7.4 with
> the applied patch.
> 
> >   * lib/crypto/curve25519-fiat32.c:102-106: cmovznz32() computes t =
> >     -!!t; and (t&nz) | ((~t)&z) on the borrow bit x48 in fe_freeze().
> 
> This one is affected, but only with GCC 16.2.0.  fe_freeze() gets 2
> branches on the borrow bit at -O2 and 3 at -Os, on riscv32, 32-bit
> powerpc and big-endian ppc64.  On arm it emits conditional instructions,
> and on i386 it stays a mask.  On riscv32 (-O2):
> 
>     srli  t2,a6,0x1f
>     li    t4,0
>     beqz  t2,1f
>     lui   t4,0x2000
>     addi  t4,t4,-1
>   1:
> 
> Adding OPTIMIZER_HIDE_VAR(t) right after "t = -!!t;" removes these
> branches on all tested targets.
> 
> Because the borrow is 0 only when the value before the final subtraction
> is at least p, the branches go the same way for almost every key, so it
> looks like hardening rather than a practical key leak.  However, it does
> mean that "no conditional branch depends on the scalar any more" in my
> commit message does not hold for GCC 16.2.0 on riscv32 (I had only
> checked the 32-bit file with GCC 14.2.0).
> 
> >   * lib/crypto/curve25519-hacl64.c:694-716: format_fcontract_trim()
> >     builds mask from u64_gte_mask() and u64_eq_mask(), each returning
> >     bit - 1.
> 
> No branches here on riscv64, arm64 or x86_64 with any of the tested
> GCC or Clang versions.
> 
> Would you like a follow-up patch that adds OPTIMIZER_HIDE_VAR() to
> cmovznz32(), and to format_fcontract_trim() as a precaution?
> 
> Best regards,
> Arash

Yes, please go ahead.  Thanks!

- Eric

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
