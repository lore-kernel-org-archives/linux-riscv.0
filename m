Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B7EB606A333
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 19:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JXvwOxtC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ieno9/ma
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0+LmnfyWFXDomnukdY83oVVvAMvOUIkGoeP6IazF9yk=; b=JXvwOxtCkmHOi3F7RzFqB5nWqH
	qcQXcn22F6b0pm1Cn4MjqFlZiETPxQ3TfLcI3c1+lkzC3Xqo9ouwyaANdX4SEQAfSIR/T8mx7aGBf
	OX82CmdtVbgQ/z9Jur4PdAPh3pKMkhvLtWeTxNvbVUyAr3NcD4ypxWxQWIX38xIcnM8j2lqGS6nZe
	OMf7+347xiVtFbhvHuV5mn/0fD2ZGv/1eXO7Eq1eb0JLEq2DDPW4wLvSNHAIUhoTcBMQw1EzyT7Dm
	ruJbI146XYCqvh3rYI+DY491+Q6uRVDerjeeWPHc/sblnLkgZcgiIax/kQlnrC92ccAaBbDQUAKz9
	16OWMCQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfioV-000000094zY-2MIE;
	Mon, 21 Dec 2026 19:12:51 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfioT-000000094zH-2KiS
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 19:12:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B105D623B9;
	Mon, 21 Dec 2026 19:12:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AD9B1F000DC;
	Mon, 21 Dec 2026 19:12:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797880368;
	bh=Ilo5ImKs1gotzob9A+NU/dcdDQS9p8SEwGsPhgM1Cy0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ieno9/maYafCAKsOHKhU8qYC0Yl4bW9yMKBcptohtwRQZllN1LS0eqvtvy3bQirva
	 68hyw55Nyj9fhZfBfNC0xARrDHP/HFtjk5hTsllLY+3vQIO03NMNDQ0zogaoo59acr
	 KNsHQQrEXy481OQDt9f33pi9dajG4B5rAjKg2AmgTWkBcMxX6Xjiqlj88pwyigumVb
	 DQ9/M0g/JBOY6tpS1fEXjujb0ZrtyElY5tO53pW35YPedYDksk5q29bJMrtyoleiKC
	 qeLFP5ix+DagTWohpfJoeJAfn1OQBU+BP+a1R8+NtRaQOCnN2uJWFPNw33JJAUoCMk
	 S0Zput0qdPsHA==
Date: Mon, 21 Dec 2026 19:12:43 +0000
From: Conor Dooley <conor@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Yu-Chien Peter Lin <peter.lin@sifive.com>, devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	pjw@kernel.org, samuel.holland@sifive.com, palmer@dabbelt.com,
	aou@eecs.berkeley.edu, alex@ghiti.fr, jim.shu@sifive.com,
	zong.li@sifive.com, greentime.hu@sifive.com,
	robin.randhawa@sifive.com, raymond.mao@riscstar.com,
	anup@brainfault.org
Subject: Re: [PATCH] dt-bindings: access-controllers: Add SiFive WorldGuard
 Checker
Message-ID: <20261221-surreal-rewash-154b2d5272ba@spud>
References: <20261209104031.190581-1-peter.lin@sifive.com>
 <20261221-inescapable-bipedal-boar-af7c92@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261221-inescapable-bipedal-boar-af7c92@quoll>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============7838420141011075845=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7838420141011075845==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="QGzXyjQWMV36ChbD"
Content-Disposition: inline

--QGzXyjQWMV36ChbD
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 11:37:23AM +0100, Krzysztof Kozlowski wrote:
> On Wed, Dec 09, 2026 at 06:40:31PM +0800, Yu-Chien Peter Lin wrote:
> > Add binding for the SiFive wgChecker, a programmable access controller
> > integrated in the interconnect fabric of RISC-V Worlds-capable SoCs.
> >=20
> > At this initial stage, the binding is designed for M-mode firmware
> > to configure wgChecker partitions during platform initialization.
> > Linux typically runs as an untrusted World and does not require a
> > wgChecker driver; instead, it operates within the constraints enforced
> > by firmware-configured partitions.
> >=20
> > wgChecker acts as an access-controllers provider, with consumers
> > (protected devices) referencing it via the standard access-controllers
> > phandle to declare their access requirements.
> >=20
> > Link: https://github.com/riscvarchive/security/blob/main/papers/worldgu=
ard%20proposal.pdf
> > Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
> > ---
> > Note: This patch is split from the RISC-V Worlds and SiFive WorldGuard =
DT
> > bindings series v3 [1]. It is submitted separately so that the pending
> > RV-Worlds ISA DT bindings do not block the review and integration of th=
is
> > SiFive wgChecker binding.
>=20
> Also, you did not respond to existing feedback, so anyway dropping from
> DT patchwork.

Some of my feedback from the original iteration about duplication of the
reg property has not been implemented. Dunno if that's specifically what
you're talking about, but figured it was worth calling out.

Cheers,
COnor.

--QGzXyjQWMV36ChbD
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayl6KgAKCRB4tDGHoIJi
0jjyAQCYecyhaBYuDhbqrz4j1yx0ULwE/atDKEC3h35DofoAKQD/XpJSS2Mag13K
bvNrNJxoSf3ZgC0b62SE4Bwe8KAGqgk=
=qRk8
-----END PGP SIGNATURE-----

--QGzXyjQWMV36ChbD--


--===============7838420141011075845==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============7838420141011075845==--

