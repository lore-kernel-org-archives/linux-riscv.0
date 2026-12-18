Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 909D2606A32D
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 17:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CVuYApnm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZqHBrKrV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fLICAdsik8xsQxBCGghP0iqPhIMA21hiXIoRYZysC4k=; b=CVuYApnm+/A4alM3c2UNKIZ7XR
	NNeSy1F+18gk6kQiCm5EKwoMArvAMWSadJjJy6coOT9piZS90HyYGbt3ZcU9TRweE09zLaTO9armw
	5/PPFIkpC01a6I0qZyqsDwkTomjmbXDG3hzv9sSZDja575EvSXL9zWOFEFd0FH3aRGCnhXgsweUGc
	L0531eBOB3gfVhu5UEmN4Xqzl4O29svkQwCd9JdOA/2FuVzo15qlK3sUMfQm0KB27+p5W6mekWhPE
	+KMrUMniwT2X67C+VduaGFPxMVkOmO4sEDHmhh8oEttH8V78aLhtDe6ViaDsp/1higo9YaIbsTFyJ
	xfEG6R/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xec92-00000003JjC-3oMz;
	Fri, 18 Dec 2026 17:53:28 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xec8z-00000003JiV-2lBi
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 17:53:27 +0000
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 330BF205BC5;
	Fri, 18 Dec 2026 18:53:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797616397;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6OYwowDEA6IFsvxI1SM0RizwhkGT+7g8OEwgMoNbAD8=;
	b=ZqHBrKrVsK6aTYi1iqG5eY6QtUFcXoEnwdP6bzphkGEPgsmSJjpOaXqqehLSXLjn7vgKrd
	poIqwYeuVAkHnGKokCbXw+GHdocVBDg8qDoq5Z8VccokLUTh1M5XW8HYCcYvN63iQ+rcjR
	JYIRU/GbBMgpsbyiUmUk1ce5t6z5LExw2y0iK8llloiZJ1G033KfbeU9mc+hxEz++rR3ww
	rHEi7N72qxXa3Ldh2F0w/UWuoLYVIvCJtrtu7i7e2rXm864c22X/GSTyC14XNxQoUsfTop
	4h9Kv0KdN+3JOjyW7OTcwc9vZmcV5EZ4rupNJEke/h49LzxBRCS7XS/z7TwJzA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797616397; a=rsa-sha256;
	cv=none;
	b=UFZFK2bpzHbGn7J3T16Qqph38bjJO8XU00bADkbA1nY3DVRA4W88aRI+qve/BnOiGNt/2a
	6da8uec9REou1PS/4NAqVy2fw7ZsUGMhiHX56ab6zVf1LTPW2AesLZbctoFaxbdlTx9VdB
	13Gny9g/MI4/VNvVRk09Uv8FAiJt2ijAWJqqtTgH5o9C3cLFYsa0/FBpP3Z+MFwDUQCXxL
	Utrv1SGC04SyjYqkP9PeT3wK0OHrX8h9t0sznrztpiaYeY5dFo4VXpIirDEmVeOcZdjyHf
	7xR2NeR0llJ5CJMljNbVxOTiaOkGXfyw9e2vw1lLveIBg6koXjw/htyguLQjDg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797616397;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6OYwowDEA6IFsvxI1SM0RizwhkGT+7g8OEwgMoNbAD8=;
	b=d9ddE6jlI34QASMROOxlAtrgoKKcPPTDfnIrXVEimKWsR0HXprbjnTjZSzr3JisOaSL0CD
	TgcI9/7fMNZjrEZ4A8jhzyS9xSLDqMZ7w4iUM/pQi0raKM4Uzf3O1Gw4B89LKPhfyQuI7D
	QIsDfzOUXOQyuvnWdqp4cjT2cPOzDdw4RsJIk4dbOyRRdcgkBb2qza+MNJ8U/h3Zro2lxM
	1oNpNMb1D6Tvjz/FiYkXFWrFv9rBDzviDri08Eq+j9tmdDg2qP4aC2p2qfnfY/d//iIuBQ
	xNAkw39uBc8SeiRZJfS3dnBMRAMdHvqiezNpGXF75rjrK4eJdNqk6+ROGYBQdw==
Date: Fri, 18 Dec 2026 18:53:16 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>
Cc: Yixun Lan <dlan@kernel.org>, Vincent Mailhol <mailhol@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>, 
	Peng Shun <pengshun2007@gmail.com>
Subject: Re: [PATCH 0/2] Add CAN support for SpacemiT K3
Message-ID: <20261218-admirable-loutish-coucal-7df181-mkl@pengutronix.de>
References: <20261219-k3-flexcan-v1-0-420f5025a676@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261219-k3-flexcan-v1-0-420f5025a676@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_095325_853059_DA274118 
X-CRM114-Status: GOOD (  18.52  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============8572612291837899845=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============8572612291837899845==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="3upvby7mboh7o5u4"
Content-Disposition: inline


--3upvby7mboh7o5u4
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 0/2] Add CAN support for SpacemiT K3
MIME-Version: 1.0

On 19.12.2026 01:38:46, Peng Shun via B4 Relay wrote:
> Add the five FlexCAN controllers in the application processor domain
> of the SpacemiT K3. The separate RCPU controllers are out of scope.
>
> The binding builds on Liu Changjie's K1 series [1] in Marc's
> flexcan-spacemit branch (3e4f6134a287). The DTS change is against
> SpacemiT for-next (88a521f887ab). Please take the binding through
> the CAN tree and the DTS through the SpacemiT tree once the binding
> dependency is in place.
>
> I booted a K3 BS01DCMA with a 7.4-rc1 based kernel combining the
> SpacemiT tree, the FlexCAN driver and binding from [1], and these
> changes. I enabled all five controllers in a test copy of the RV2768
> DTB and ran internal loopback on each in turn. With SocketCAN local
> echo disabled, each port passed 100 Classical CAN frames, 100 CAN FD
> frames without BRS and 100 with BRS (500 kbit/s nominal, 2 Mbit/s
> data). No RX/TX errors or drops were reported. I had no external bus.
>
> The K3 interrupt table [2] lists INT0 and INT1 per port. The vendor
> DTS uses INT0, and all five INT0 lines delivered interrupts in the
> test. I couldn't find the event mapping for INT1. Does anyone have
> documentation on that line?

> Checks: dt_binding_check for fsl,flexcan.yaml and riscv dtbs_check.
>
> I used OpenAI Codex to compare the BSP with the K1 series, draft the
> binding, DTS and commit messages, and build and run the tests over
> SSH and serial.

Please document SpacemiT K3 hardware features like in:

| https://lore.kernel.org/all/CH5PR19MB997156B61660E31688E1F05772AC4C2@CH5P=
R19MB997156.namprd19.prod.outlook.com/

Hopefully you figure out what INT1 means, so that you can add it to the
table as well.

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--3upvby7mboh7o5u4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCayVzCgAKCRDMOmT6rpmt
0hiGAP9wc6fSJWahhj6Nda6ckaaPjkdu/Y2ruw/mO061A6IhSgEA27yEtVst9wBJ
3r2knbwbuAicgwjv2xytLfV1JUcUAws=
=+c/2
-----END PGP SIGNATURE-----

--3upvby7mboh7o5u4--


--===============8572612291837899845==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============8572612291837899845==--

