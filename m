Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6938606A333
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 13:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fLCpjxtj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=a7c66ran
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NAWN2eOk62RvTTE+VSVtwWKML53t6ExBRk3GnHZs+pc=; b=fLCpjxtjajEhDNMVlezIgGqmEq
	xA0oK7JioKYYGNWVzdIHvHSMd7F5oA9wpMXK5/U6Pob/gNnStAL+/r1IsfTkTVxDwqi7q3BPENcGh
	LqXIaYyYSo+xJWMTHitNg6CLZy6GTu5PuDKavbZTIpSvMk9JFBHYsLtiXohyiE5h1hdEyCFxHpvGs
	6aCCzW5RAMlDAqCMqSzw+EbKLJHcv013Ehjev5loN1ye+841ZlDW4fx67g0ZcBHfahMhQDKmVNLGR
	+I3mKft+EJg4uz8HCzmOyM9oKrVA5sgI8kQGbbjfBlZQzx0mwzIQ3/eSMh+LkDEm2FRRigRLPiIIC
	9e27rk3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdtI-00000008Dol-0nP5;
	Mon, 21 Dec 2026 13:57:28 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdtE-00000008Do6-2bmx
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 13:57:26 +0000
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9FF8F2010AE;
	Mon, 21 Dec 2026 14:57:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861442;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XBHHGsYNgC1swY/1VMelGM2yWVJAK+I8UBSpn2O7+fk=;
	b=a7c66ranatSzFCZk7dKBU81kOSLzLlGrlTH/F+mzBFHC4PrO4893Lmyck12W3fED9O09xQ
	FoxBW+7zyLgGpygmJ1XxA4Qv4lMlQcek8COTNgpciXDtURBtlAKaxdI93Fc3avt6mOkTld
	jOeligFNIIXQTUaSSPFlLABANakAVnKkEPG0NaKwBCUjw7kmTzPMjFV6oMsxSxszvCQLfU
	D1m8doxn5lPU4OhLDvoyOazvW4Y2zlEfmA9b889ioQL7ZANq4VDUZoP95xoDrIJCLAo6RA
	A7nALegX1hHXnm60DCFAJwyzEvaFV6Nwj/UkDZr/JN9ZDHfHKKN7Lx7Tmf9mEA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797861442; a=rsa-sha256;
	cv=none;
	b=QBnwu21IkyMk+4rxsje83ioHxkXkJ+DjvMLuhIMI+kczpK1FttCTZs1cLLRyHhjJhGMFsU
	k6rC1YPkC1gYwyyMu4zBswgpSpX7VMX8RtuejCOO9ns1nz4+0FjygKJCkMQ0gzgdSCHWo0
	oXuj1mAnAUk7FQ5ImNOzD0mbTOSxoEpxkocaYXBm+WDEc6WxQz//KazwVhDI9llMqw9gCC
	clqMnOHM+RF6pJlkQ4a4M/FrGBgm8Bt+IkFzgl7/g3eyKYxpsAEKdkRCycMV0vFxy9CzFE
	OXkVPYE5XgG/nRID/iNzELyYAtwDxi49Fg3iIxomjRXTZ6VCLPYvrRTbFj/X9A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861442;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XBHHGsYNgC1swY/1VMelGM2yWVJAK+I8UBSpn2O7+fk=;
	b=Rk0C15gBcHm9lqrNMGPVI1sPR3hjIXgsgoz52SxfRIAcuMsZDbJmmA079RoC4akaGJilta
	LJnuaeM70IJIgQ53DLpVZH3xNAIsCZK1Gs66fAqQsrfrI4Nid9TUoBioTHTdrXg6x/4ZTg
	9J3zOUYxzfU5ZdNrGsN5bGYsYrHnBVHgZ9P2sA8yZN4Zef0LuOC/UXMqlb7FWQ+g6pYCce
	OZwpA7vHd06ne8+TXNqR+P0BmMdP2zAJp2JFQ6KrrrPMEI9RQFqfr1JtIPRdTvMmx73lpL
	wDxzSqIwh8eBrarL/JpM4IsVqJu4lLlsrPWkMI/tDxMci6TZ2XoJnd9pQK+vkw==
Date: Mon, 21 Dec 2026 14:57:21 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: shun peng <pengshun2007@gmail.com>
Cc: Yixun Lan <dlan@kernel.org>, Vincent Mailhol <mailhol@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP
 CAN controllers
Message-ID: <20261221-orthodox-stirring-mammoth-e0e648-mkl@pengutronix.de>
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
 <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com>
 <20261221105315-GKA342804@kernel.org>
 <CAAYdFTckfJZfJuduRduNd+iZ9qB9ePZc+XvSVQDFKFiJkGe-AQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CAAYdFTckfJZfJuduRduNd+iZ9qB9ePZc+XvSVQDFKFiJkGe-AQ@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_055724_809526_2415BD6B 
X-CRM114-Status: GOOD (  16.42  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============2356235690256681053=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============2356235690256681053==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="jaitmiqjmkjg3bcl"
Content-Disposition: inline


--jaitmiqjmkjg3bcl
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP
 CAN controllers
MIME-Version: 1.0

On 21.12.2026 21:26:10, shun peng wrote:
> Hi Yixun,
>
> > Could you clarify the actual reason behind to choose clock source 0,
> > or what the register bit FLEXCAN_CTRL_CLK_SRC means for SpacemiT IP?
>
> I did some experiments on CAN0 to check this:
>
> I switched the functional clock between 20, 40 and 80 MHz and tested
> both CLKSRC settings, keeping the same number of clock cycles per
> nominal bit. I also verified the CLKSRC bit by reading back CTRL1.
>
> The FlexCAN TIMER counted at approximately 250 kHz, 500 kHz and
> 1 MHz respectively with either setting.
>
> I also removed fsl,clk-source from the live DT and verified that
> Classical CAN, CAN FD and CAN FD with BRS all passed internal
> loopback with the driver's default clock source.

Please discuss with Liu Changjie why they chose the fsl,clk-source
setting.

> I haven't confirmed how the two inputs are wired internally, but
> I couldn't find a reason to override the default. I'll drop
> fsl,clk-source in v3.

Note: with loopback only testing you'll not find most of the clocking
problems, as you don't have an external reference to check if your clock
is correct.

regards,
Marc

--
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--jaitmiqjmkjg3bcl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaykwPgAKCRDMOmT6rpmt
0oM+AP91x3PM7EhTmJQWcmfwolMKsHG92YqJKjZUZ+jXsMNqIwD+OQaEy/9XGfwJ
su5s4M8wRNiK+PYbnz9nmo0NLciregE=
=jQPN
-----END PGP SIGNATURE-----

--jaitmiqjmkjg3bcl--


--===============2356235690256681053==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============2356235690256681053==--

