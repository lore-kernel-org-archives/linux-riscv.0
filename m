Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF255606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 17:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dbSMRtpd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFN8YxTg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=woiZ0EpD4irywrWgtCKP1MOoLpu0EkWQY8IPFCT9Kx8=; b=dbSMRtpdlOxES/txJ01dgHT7XS
	DCM2ZevVcbjnM55aWLlZVbXiTACdZVjaxG+QWFw2YKw82o9/mAfGpfBz2rxR1GN3uCfkIGDqIgQGp
	EZ6RugXzu1FPAjJ74n6xO/j1MCQPdu9DW5JsXRUN1p/DxnzKesEitwbQcs5Qb+K6T1JKoa+uSS20Q
	XS3pn4LvA2WNS/rakHAKhHU4r2SlJ6d27oD2KfEOYqYOxeH122KlbZgX3PZuzgYgCv+P7tJog2S1k
	Vp0BrvCSZ2kA8eIyk4eYo/XtJVeRLE1o+vcs/XBbnykt/bIwTlGMhtrLmXB3qvP2qbbbAm5M9mKKt
	DP7mxZvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLlm-0000000CtyU-3nvM;
	Wed, 09 Dec 2026 17:47:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLlm-0000000Ctxq-0rM9
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 17:47:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7F9FA60DF8;
	Wed,  9 Dec 2026 17:47:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 939471F00936;
	Wed,  9 Dec 2026 17:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838477;
	bh=i2m+uUW+9i/xRZDusg16LZ0KXeHI7P15bmY8X468LPo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HFN8YxTgtLH0FJUaVULmLrHiZHnfRg8et8xNOxZS+lMobaPWoU2TSs1I0nlFvu8Bg
	 LdPSj8LfEUOUh0/ehmRQjJdYL+NSiNQ9imCfAMYg6KkA+HJ2gZUjPWCz+NRgEUAeKr
	 BNuHb0fuxWSbDkWUh/8huAj08yfGdDH0JofeQVoXwwYQVBgRlIE6P/N8QIKImytXQ0
	 cuYEuu1DI4U4JkthNJGhkFleHsTd9Y7Ii8Y3va61p966ZArQw6QP9uWsfUnIlYtYHF
	 b1bL/+yuYj2v4vVPgHZBwWieY/7Bw5ZT3Nz30BCMmpUmBLlW3iboIbnOCE54ClzX/w
	 MyTHH5f56lrcg==
Date: Wed, 9 Dec 2026 17:47:51 +0000
From: Conor Dooley <conor@kernel.org>
To: Rob Herring <robh@kernel.org>
Cc: Guo Ren <guoren@kernel.org>, Drew Fustini <fustini@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Inochi Amaoto <inochiama@outlook.com>,
	Inochi Amaoto <inochiama@gmail.com>,
	Samuel Holland <samuel.holland@sifive.com>,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	Chen Wang <chen.wang@linux.dev>, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-csky@vger.kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
Message-ID: <20261209-confound-outpost-bda8ab76b73c@spud>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
 <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
 <aw0W2Zi9XcDYZ4MP@thelio>
 <20261207201827.GA3027345-robh@kernel.org>
 <CAJF2gTSGT=2aZssJRr2FGZHdo9ewGd6AYxjLDFkdpMBUk_3RLA@mail.gmail.com>
 <20261209171009.GB2241606-robh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261209171009.GB2241606-robh@kernel.org>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============3998956984833140686=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3998956984833140686==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="n3MKVaAPtotbkk/b"
Content-Disposition: inline

--n3MKVaAPtotbkk/b
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 11:10:09AM -0600, Rob Herring wrote:
> On Wed, Dec 09, 2026 at 02:56:32PM +0800, Guo Ren wrote:
> > Hi Rob and Drew,
> >=20
> > Thanks for the review, and sorry for not explaining the rationale in
> > the commit message.
> >=20
> > The proposed csky,c900-aclint-sswi compatible is intended to reflect
> > the vendor attribution for the XuanTie IP. XuanTie is the RISC-V
> > processor brand of C-SKY Microsystems Co., Ltd. C-SKY and T-Head are
> > now separate companies, and the XuanTie brand and C9xx processor IP
> > are under C-SKY. The relevant company information is available on the
> > XuanTie website [1] [2].
>=20
> We generally try to avoid brands being a vendor prefix.
>=20
> > JEDEC JEP106AB also lists C-SKY Microsystems Co., Ltd. for
> > manufacturer ID 0x5b7. This is the basis for using the csky prefix.
> > See JEDEC JEP106AB [3].
> >=20
> > The motivation is therefore vendor attribution; the patch does not
> > describe a hardware change. By marking thead,c900-aclint-sswi as
> > deprecated, I intended to prefer the C-SKY name for new device trees
> > while retaining support for existing DTBs.
>=20
> If we tried to track *current* companies (and marketing part=20
> names/numbers), it would be a mess. So we don't. You are stuck with the=
=20
> existing names. The names are nothing more than a GUID. Don't read more=
=20
> meaning into them.

I think this has come up at least once already, and the same thing was
said then. Please actually heed the feedback this time.

>=20
> For new stuff, go ahead and use the current marketing names (or not).=20

--n3MKVaAPtotbkk/b
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmURwAKCRB4tDGHoIJi
0osHAQDrlFSos7ShInEnkzgr65Ac8JAn4yb9vZhRE12ZXP548QD/cVUV96cgSbE1
H/IKixBxk1QZR8ulxlFsylpqhCx1mA4=
=5W6f
-----END PGP SIGNATURE-----

--n3MKVaAPtotbkk/b--


--===============3998956984833140686==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============3998956984833140686==--

