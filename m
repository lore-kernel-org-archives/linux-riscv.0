Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A3D7606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 16:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s+uLoF3h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NutkyiCc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mtJ5QfXh2BRv0/bL7f1Dl+zXFGq+1RnrIwl1cN4tfLc=; b=s+uLoF3haxlXJCsW+TB6scpcHT
	NGieb/7b7H2BG9VDiUn4TZfmrrh2ja76KVFV0WtPEkef5yTqGAOIiqfD6UsRyRKNB88t7tAMl4tBH
	TPJGFaHhlyWjEKR4xsUPuidkLeE0rOvYmOW9Nt+UK+pZ6IIebCiFuJAElXQ6BoXcE492gYT/OVoHQ
	TAnVuZRRvB3kKGPYTMHKGpUGFRxjB+W8WcdbQupnycawh2ad3WX1FI2Oacfj73VtAPrzy505QP8gS
	JN2+IhwGxRTXsTyJ6i6hEu3mtX8/hOiYH4JxUssC2vOF4Zs94Cn9sXw4d9PZ21jM+JFBh0xUuYHs9
	5IndL/pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVKk-0000000B9to-0BPY;
	Tue, 15 Dec 2026 16:24:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVKi-0000000B9ta-1g7R
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 16:24:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C018343422;
	Tue, 15 Dec 2026 16:24:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D7841F00936;
	Tue, 15 Dec 2026 16:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351895;
	bh=cxlGoule0LeDy+Lns/2rve8sMfB6YkrGjwApLM3M7Sg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NutkyiCcAJ/3Elhk8YWAZk4MfogrqqXQ/NEfI70kyYQflPd7F1E1k360O/kEcfigb
	 LT9u2FVy3kmQWssBl0L8ER01bt2a4jq9Kd5xgW9mOTLeCP+8N65Yr+5dqYyTuqU3Zt
	 U1EjYzLyc/V7UJQFUMXMhq9NM9+mjVRrGxQkEm8krMJstFIXk9inHcs9G1yLNNkKg8
	 xbZdPKmGAU5LhNIKQEzRjVouhLRjCJ8U1p6aPki1iPdUGPyydG2VgCGgw5OKzhAXGT
	 vYRZDvj1k/nW4cJKum93GapqXfbTWsQRHiareCIm3MDIap1kwFUXMoF5joF+Q1Xq/a
	 XJK9DdMhqfp3Q==
Date: Tue, 15 Dec 2026 16:24:51 +0000
From: Conor Dooley <conor@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Conor Dooley <conor.dooley@microchip.com>, Jamie.Gibbons@microchip.com,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	linux-riscv@lists.infradead.org, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 0/3] more mpfs-mssio pinctrl fixes
Message-ID: <20261215-drank-villain-3425d548a9e7@spud>
References: <20261209165355.3775544-6-conor@kernel.org>
 <CAD++jLn0p+6w-x3jXxqP0MRYqsBcYRyKr5taywFS2OC1DMhzkg@mail.gmail.com>
 <20261211-showoff-whiny-eb1339f566f5@wendy>
 <CAD++jLmeFKcM8DcZEyoK8xzcAv7nm80-Vc0h3A1RW5AGTj=5yg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CAD++jLmeFKcM8DcZEyoK8xzcAv7nm80-Vc0h3A1RW5AGTj=5yg@mail.gmail.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============6403350023682924054=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6403350023682924054==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="1VS5grb8Ed/SkSTi"
Content-Disposition: inline

--1VS5grb8Ed/SkSTi
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 11:21:01AM +0100, Linus Walleij wrote:
> On Fri, Dec 11, 2026 at 5:24=E2=80=AFPM Conor Dooley <conor.dooley@microc=
hip.com> wrote:
>=20
> > Hmm, there's some plausible stuff from Sashiko, want to drop and I'll
> > clean them up or is it a follow-on job?
>=20
> Just do follow-ups if you think it's worth it.
>=20
> My stance on Sashiko moanings is that when developers see them
> perfect becomes the enemy of good, patch series are iterated forever
> and just swell out to dozens of patches. It's better to merge first
> and fix up later.

Right. I sent some follow ups, and seemingly one of those doesn't pass
muster either. It probably don't matter at all because I doubt people
are going to care about software misreporting a pinctrl config change
as a success when it wasn't when their device no longer functions because
it went into lockdown, but I can't abide knowing there's a problem and not
fixing it.. I'm going to send a rapid v2.

--1VS5grb8Ed/SkSTi
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayFp0wAKCRB4tDGHoIJi
0oFTAQDaBb8uk9MfSOwUlGoZpLJy7jOcSZPIrP2r1+Vu+lossQD8DVfbOx6WYg8l
5fOsHRWHGgECCxWArFXonuO+zf9zJAQ=
=q+y8
-----END PGP SIGNATURE-----

--1VS5grb8Ed/SkSTi--


--===============6403350023682924054==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============6403350023682924054==--

