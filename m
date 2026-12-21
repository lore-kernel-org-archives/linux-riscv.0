Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9645E606A31A
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 23:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2SFmBq21;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfUUwXLX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9yRyoC/D1kvMeP3MVyLd6OjcUOGFSExS+WUP+nA2oPY=; b=2SFmBq211+wtqPgCnGLf0wR41j
	qm66J3lGESIbhSOYvrmKNzTpOIFEs2QZvYbBxzETLglQ/brea5OAMdfbJJBmahtrpQQtuLNJu6gmD
	CWsh89vzEEg3X/ltsk0nBSEBm+JdPdx0lmbtJGbhqt9LuqteMFWOVOsLf+ad/2qdk5BAe94Nbb34s
	hEsoUPOA7SQW2SauO2icAhsv4c5v4lFORg88tRqpKvyREHY5SeyA/W+NvPAjQ1tFgjJqupBPKBsTj
	cFlZtK8YZq3ZQFOIPsOoshErVGfqrCpvi7uwNsbgNoseWkdg49F1Mqs7AHMFzo3p4xLsrxgonVSCC
	Lo19100g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfmMR-00000009KHO-3n2X;
	Mon, 21 Dec 2026 23:00:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfmMQ-00000009KHF-2vwQ
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 23:00:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D2D8E6023A;
	Mon, 21 Dec 2026 23:00:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4D6F1F000D9;
	Mon, 21 Dec 2026 23:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797894005;
	bh=X4cgfI7tNHx08FWNTEelmK0R+6u+Wqw9xtklf/Ud5rI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WfUUwXLXydTRn4f6P9QX4W9rYgi9seQYIjfFFpu6NUJbOyJB80Povt7gVr79AlMUg
	 BovfC75w6C9grsZAGELXe1taSodgc5KvBpJdttgJj5aIpZVoUTFyqGSbMX2y+M402N
	 WLAPDEQHBn4Jcl+REduTy19u2z4pxp7oMMWRzP4f1hs3uGHbAljm1oZfAhZcmvKDjN
	 SMocb1CNopJAgS0Svg6tAQuDvl/yzrT76xtx5lFJbewZh6vSnkxtfZ1hC2d9gTxwbL
	 eLf7EU7uxSo2A+7MYG4OdY+mXPysgOqqged6vQfsYB08DpZ84Hsh1RJ+InhtXctkt6
	 7S6AML8S25TjQ==
Date: Mon, 21 Dec 2026 23:00:01 +0000
From: Conor Dooley <conor@kernel.org>
To: Mateusz =?utf-8?Q?Trzesi=C5=84ski?= <matjss3346@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, guoren@kernel.org, qingfang.deng@linux.dev,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] riscv: errata: use the T-Head cache operations on the
 C908
Message-ID: <20261221-imprint-pasty-8ac577d2c6a0@spud>
References: <20261221121140.36526-1-matjss3346@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261221121140.36526-1-matjss3346@gmail.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============4937833000078743946=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4937833000078743946==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="LKxiSziWpmImVm/j"
Content-Disposition: inline

--LKxiSziWpmImVm/j
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 01:11:40PM +0100, Mateusz Trzesi=C5=84ski wrote:
> The C908 implements Zicbom, so the kernel uses cbo.clean and friends for
> devices that do not snoop the caches. But on this core the data of a
> clean can still be on its way to the memory after a fence, and even
> after the write to a device register that follows it. The device then
> reads what was in the memory before.
>=20
> On a Siflower SF21H8898 about one of 140,000 packets sent by the CPU
> left the Ethernet port with 16 to 200 bytes of old memory contents.
>=20
> In floods of 200-byte packets, with this between dma_map_single() and
> the write of the descriptor:
>=20
>   nothing     23 bad packets of 3.4 million
>   dma_wmb()   13 of 1.4 million
>   mb()         8 of 1.4 million
>   th.sync.s    0 of 2.0 million
>=20
> The cache operations for the older T-Head cores end with th.sync.s. The
> C908 has the same instructions, so use these operations there too. They
> take precedence over the Zicbom ones. With this patch there was no bad
> packet in 3.5 million.
>=20
> An AI assistant (Claude) helped to find the bug, write the patch and
> test it.

No adverts in commit messages.


>=20
> Suggested-by: Qingfang Deng <qingfang.deng@linux.dev>
> Signed-off-by: Mateusz Trzesi=C5=84ski <matjss3346@gmail.com>
> ---
> v3:
> - write the id of the C908 so that it fits into unsigned long on 32-bit
>   kernels too, no other change (warning from the kernel test robot).
> - v2: https://lore.kernel.org/linux-riscv/20261219133601.1600094-1-matjss=
3346@gmail.com/
>=20
> v2:
> - use the existing T-Head cache operations instead of a new erratum that
>   adds th.sync.s after the Zicbom ones, as suggested by Qingfang Deng.
> - v1: https://lore.kernel.org/linux-riscv/20261218194613.2895424-1-matjss=
3346@gmail.com/
>=20
> I found this with IPsec: the bad packets failed the integrity check, and
> a capture showed old plaintext, or parts of older packets, where the
> ciphertext should be.
>=20
> Tested on 6.18.68 on a Banana Pi BPI-RV2, with CONFIG_RISCV_ISA_ZICBOM
> enabled too. The speed of NAT and IPsec did not change. On for-next I
> only built it, because the SoC is not supported in mainline. I have no
> other board with a C908 (such as the K230) and no errata document from
> T-Head, so the description is based on the tests.
>=20
>  arch/riscv/errata/thead/errata.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>=20
> diff --git a/arch/riscv/errata/thead/errata.c b/arch/riscv/errata/thead/e=
rrata.c
> index 6f1c683f0ec0..5e5984b8225b 100644
> --- a/arch/riscv/errata/thead/errata.c
> +++ b/arch/riscv/errata/thead/errata.c
> @@ -24,6 +24,8 @@
>  #define CSR_TH_SXSTATUS		0x5c0
>  #define SXSTATUS_MAEE		_AC(0x200000, UL)
> =20
> +#define THEAD_C908_ARCH_ID	(BIT(BITS_PER_LONG - 1) | 0x09140d00)
> +
>  static bool errata_probe_mae(unsigned int stage,
>  			     unsigned long arch_id, unsigned long impid)
>  {
> @@ -112,7 +114,11 @@ static bool errata_probe_cmo(unsigned int stage,
>  	if (!IS_ENABLED(CONFIG_ERRATA_THEAD_CMO))
>  		return false;
> =20
> -	if (arch_id !=3D 0 || impid !=3D 0)
> +	/*
> +	 * The C908 also has Zicbom, but a fence does not wait until the data
> +	 * of a cache clean has reached the memory. th.sync.s does.

If Zicbom isn't usable here, do we need to force disable it so that
checks for it return false?

> +	 */
> +	if (arch_id !=3D THEAD_C908_ARCH_ID && (arch_id !=3D 0 || impid !=3D 0))
>  		return false;
> =20
>  	if (stage =3D=3D RISCV_ALTERNATIVES_EARLY_BOOT)
>=20
> base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
> --=20
> 2.47.3
>=20

--LKxiSziWpmImVm/j
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymvcQAKCRB4tDGHoIJi
0hbrAQCSQdBst5PsujiY2GhOBRwJzPEYMSqTf1RKgrmIoP2y4gD9EeTlavaIv+MM
Cqq2c+dEMx4oZDz6LZTxwaw2lJM9iQA=
=IkPa
-----END PGP SIGNATURE-----

--LKxiSziWpmImVm/j--


--===============4937833000078743946==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============4937833000078743946==--

