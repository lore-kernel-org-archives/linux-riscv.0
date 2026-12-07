Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B83D606A321
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 13:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tab4Qva4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhuvLUhv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zVW6w5WS/wadiNX6FZSUiEhiVMgwM8wIwM7uxKBbb+Y=; b=Tab4Qva4Hio11yS8TB4mpP0M8c
	pQAaTInu+0+wyAaRl3bsZc7PRnRR36ii6MT93QRbWnhPkHB73jPGw1yIOUZ1EzuT0+h7RbE0Girfc
	rGEtV+bzQXwIwam2r20fg2yxTEQUwLRIWXooDVW+sc5EvjGhAmts3Us7VYitpr+gOT4dsHsZGRSn8
	SpAyf6TzKknq4PC6z/lY0qlMnW91A54vp1CC0kANUPL7mpuEG04UUP+TAm88HYguFilXFc610iRRy
	zLWYFOvL/b94pmXmFroUrwp6cvhf57U3ZU5ZJmliPTr7MeRyASE1jL+XAOmrveNALHmq+SkjbyA0L
	nTfU93RQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYtZ-00000005pB9-0YnV;
	Mon, 07 Dec 2026 13:36:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYtX-00000005pAz-3eB0
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 13:36:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4A18A60D43;
	Mon,  7 Dec 2026 13:36:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C5321F00936;
	Mon,  7 Dec 2026 13:36:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650602;
	bh=hNBzlONxjQdN1e9HhqApZs337uYDSe6o1jbvUGmhSds=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JhuvLUhv24r7WXjVIUS5PibTkwxw2Vt7pt4O2Nyiaip89/uZfJuX/vdtIQ0lRJFpq
	 CtL5abA9WjhLSuijPx/cjgU9BB7msb1yLTsy74VbSug+Lq37g5U10PzLxz8wT4z8F+
	 ppp+SORUW9f/rn5tFxUBMXLU7UJ19uMsQ28pw+q0VNeTB7q+Lc91WZeL/Fp43Dvv8H
	 0QrEusDQSLugF1+4ifRHiNQ/3KsJmocvEMxLCXOB8YPesLNJp0uQgjUUUwMd3/u8sZ
	 OyRLqXG152xAtRcvOg7ZjmeBSBN2D8nnknxhbHnE5WK+JPxoFrNjwUCEnXqGb03a0F
	 0Jo2B4GtlT5Uw==
Date: Mon, 7 Dec 2026 13:36:38 +0000
From: Conor Dooley <conor@kernel.org>
To: Ananth Jasty <ananth@openrv64.org>
Cc: linux-riscv@lists.infradead.org, Palmer Dabbelt <palmer@dabbelt.com>,
	Radim =?utf-8?B?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>,
	Guodong Xu <guodong.xu@oss.qualcomm.com>,
	Andy Chiu <tchiu@tenstorrent.com>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Subject: Re: [RFC PATCH 0/4] riscv: ELF affinity for asymmetric F+D systems
Message-ID: <20261207-thing-override-b86f5450b23b@spud>
References: <20261201-asymmetric-fpu-rfc-0-af15b40d06de@openrv64.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261201-asymmetric-fpu-rfc-0-af15b40d06de@openrv64.org>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============0132735175065747004=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0132735175065747004==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="QgwW5BCppsdsSW7z"
Content-Disposition: inline

--QgwW5BCppsdsSW7z
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 02, 2026 at 11:06:06AM +0000, Ananth Jasty wrote:
> This RFC enables hard-float userspace on machines where only a subset of
> CPUs implement F+D. It keeps the first policy small: with the explicit
> allow_mismatched_fpu boot option, a single- or double-float executable OR
> ELF interpreter selects the usable F+D CPUs before entering userspace.
> Fork inherits the requirement; exec recomputes it. A soft-float exec can
> restore the saved user affinity. A forbidden affinity request fails with
> EINVAL. Quad-float is rejected while this policy is active. The longer-term
> goal includes asymmetric RVV and other extension support.

FWIW, my vote on this is a no. I do not believe that this kind of
complication, especially for pretty fundamental extensions, is worth the
cost of maintaining it.

> The motivation is working two-core XC7K480T FPGA hardware: two OpenRV64 cores
> at 16 MHz, with F+D only on CPU 0.

This seems to be especially true when the purported user of it is
something on an FPGA. If you intend running Linux, and need two cores,
why can you not synthesise something that works out of the box?

--QgwW5BCppsdsSW7z
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxa2TAAKCRB4tDGHoIJi
0u7JAQCd9gWu5+IIs/5gvvgeaVUGgXf3eIUPunHd6N7oYPxSPAEA0XG7kTojQqKY
GK7wU9JflV2b6f0vyhxVp+D2cI1nAAw=
=soSm
-----END PGP SIGNATURE-----

--QgwW5BCppsdsSW7z--


--===============0132735175065747004==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============0132735175065747004==--

