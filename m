Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C605E606A31A
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 13:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G7AaEhfo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=gPAvwYq/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5JCY6bbq0gPm+DsliAgliIWdOSM8NP4CeaBnuT9P5ZY=; b=G7AaEhfoHbxG3cX4SwlA/+ipwp
	wNQ5cZY3RrkkFaZRI+6YIiRWtSQIzmkq6SNc8hOHmIfScrxbv8LtFBax4yQ+plI1BGc8fBFKB7Lpo
	6O+CKHymZH6VN2qEI3WpiTevS+05mVELFD2x+GzEaEsjFaOC7hH85+u82xasAraerObVlj4VkS9RO
	M3BJoHSIzES0LSzoeC24cI2Lxzoi/tz/hrMwv0svcbcOyAkyJQcSlP62HhSpkoO4VOc/cgGnYi+tF
	guN2hye1S2yFBxwqIU36GD26A7lOKdvmhEfggMgwZHnLjTFs2ec2fXmO22wNEY3X4brgMQ5XSqPbq
	fK7HfyKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdva-00000008Eqj-0kU7;
	Mon, 21 Dec 2026 13:59:50 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdvW-00000008EpT-3T3f
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 13:59:48 +0000
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3A724201A3F;
	Mon, 21 Dec 2026 14:59:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861584;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XhDK4K+P/dOFrIBbw87ipw8UiDD/s5EA5WPsplfIihs=;
	b=gPAvwYq/Q6sz/0VibOCC+hjCXCda0TUVTcdDjin+5jJ+KCQ/500dcGiICdOWJSQlpo/drT
	gPZW5l85oKLPjcemRWZ/NfdqdUTK+nEoTqBh3pP/dK/r9mW7eTXePXKkzeVEGupwO+DcEq
	q1bAW/vsgd7OcLWrxRYroZgdakoHnAdCgt2bzdDwNdAtkLDRGJxFpbQ66dWO9thTaFU9nu
	NJUOG2oIBRiRbVan2L83RsRkqRxc3qZ+nM2LYMKPp5NcZnnBN0uxk6IJwsCb8TYd0Bl8/h
	yAWBXw0YICljW7xMf6tqHetNeHWe0iG8l053QrteIXFLe3iBfHpK4eKj5xlZag==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797861584; a=rsa-sha256;
	cv=none;
	b=cCtMdrhAoGCIh1VkQfMkfGMzITOU8sterwktIVhkTSMsZ8T5JIqagOpBXt4RWZxGBZ7MKS
	6Xupuj2iGPG4HHMWzy7J8YowaZbOYP/SAFP+ytLkZUTDmCeD+FoRt/iolbVsVOX2sTfQ4n
	bD+TgCNMk47ALBvA4azFIYrJsLaC64xEeSKYQvjqzqiJIUjMMnXKfgrCNt863p0wUoSDB7
	Rum6oKD1F/ZASBl9SFWrGb+gOpv5+lUe9TzZ18stleN4/vB614pOJoayqwixmrDe/NTIW8
	7mu9g+93U/YskrcAf/RSyz49/GtzFAQHehbhMX7zryraI1ah3CQJ9JlPsXJfmg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861584;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XhDK4K+P/dOFrIBbw87ipw8UiDD/s5EA5WPsplfIihs=;
	b=AZhpeGBtp11cJpEeaG6o0i4fN0oscPIFXQhldTR24WeoKf9O+5nbfV7Rwir8Qw7H9YmAMF
	C2kX0NtKauJ7Jhgak8GunXInRHVnmIdqFi0RPGuYgpkhIv73qSmGwNz3nj9cmxEWv0VpNw
	W6GfwIrqnlzOvn712phBhmfCLFhbcXftq3pevjk9BSNLR5snfRAJNYdVf2vTTwFwKv4vSL
	NFiBjiL6YqS0s9CO4U36Qg47njfuWEuYtjxzG4clAdtyCPhDExsmpJkd6xlPw73xwf8ugz
	YY7FcclYagt7ZQGSo403tlmJRxxfAp0GphO0+6j/g+Btt9sUXPpmStJRAlhLXg==
Date: Mon, 21 Dec 2026 14:59:43 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: shun peng <pengshun2007@gmail.com>
Cc: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>, 
	Yixun Lan <dlan@kernel.org>, Vincent Mailhol <mailhol@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>, 
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v2 0/3] Add CAN support for SpacemiT K3
Message-ID: <20261221-fantastic-discreet-alligator-58728a-mkl@pengutronix.de>
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
 <20261221-fluffy-lilac-mantis-12720e-mkl@pengutronix.de>
 <CAAYdFTd-u3nDQ6nTn7qD8T=NctZcJ0uSD7zHgDQYCWwua4XoDQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CAAYdFTd-u3nDQ6nTn7qD8T=NctZcJ0uSD7zHgDQYCWwua4XoDQ@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_055947_015826_AE0C9E02 
X-CRM114-Status: GOOD (  21.75  )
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
Content-Type: multipart/mixed; boundary="===============1550084687101502383=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============1550084687101502383==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="qempoajzorn6syyj"
Content-Disposition: inline


--qempoajzorn6syyj
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 0/3] Add CAN support for SpacemiT K3
MIME-Version: 1.0

On 21.12.2026 21:09:34, shun peng wrote:
> Hi Marc,
>
> > When the CAN controller is not in loopback mode and connected to a bus,
> > you should get first an error warning and then a error passive IRQ. What
> > show the error counters when you start sending CAN frames?
>
> Both error counters stayed at zero, and INT1 never triggered in my
> previous test. However, I noticed that I hadn't configured pinctrl
> to mux the CAN pins to the controller, so I muxed GPIO45 to
> CAN0_RXD while leaving CAN0_TXD unmuxed and tried again.

:)

> Without an external CAN bus, I was able to trigger bit errors.
> The TX error counter increased and INT1 fired.

Nice!

> > Maybe the busoff and error interrupts are wired to INT1.
>
> You're right! I tested BOFF_MSK, ERR_MSK and TWRN_MSK individually.
> Each triggered INT1, while INT0 remained quiet.
>
> I then registered flexcan_irq() for INT1 as well. At 50 kbit/s,
> I saw the TEC reach 96 and then 128, followed by bus-off. The
> driver correctly reported all three state transitions. I also
> reproduced them at 500 kbit/s.
>
> I'm planning to add support for this two-IRQ layout in v3. Would
> a new quirk similar to FLEXCAN_QUIRK_NR_IRQ_3 make sense here,
> or would you prefer a different approach?

Can you re-base your patch to [1], which applied to current
net-next/main. I think the K3 needs FLEXCAN_QUIRK_IRQ_BERR. However the
series [1] still needs 1 or 2 tweaks.

[1] https://lore.kernel.org/all/20261221-flexcan-s32-v8-0-8c9c843df9ea@peng=
utronix.de/

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--qempoajzorn6syyj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaykwzQAKCRDMOmT6rpmt
0lDAAP4kS8Kf+eWnkcD47CuaxcMLdUUgpmohx0S53k9fWZ0DjgEArl4FGNNFT20r
L1anuXCnBRu5cqiZVhFnJf6AmxdrAgY=
=A4nq
-----END PGP SIGNATURE-----

--qempoajzorn6syyj--


--===============1550084687101502383==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============1550084687101502383==--

