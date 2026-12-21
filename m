Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C6CE606A332
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 09:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UfAZvLMu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=H5OOkxOo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7HJqoeGdyYisCi8rwa0o287r3K6GCvaUOcHgzXXNUg8=; b=UfAZvLMuq3Sr3NN9s82xXBfcAa
	GvLHdXXusdvRqMDLb02k2/jtSrSZ9rh1Q+Pz0OIuiG3ghZlkNGraGoRlh/P4pvFEW71F6R0li5BW7
	2rU112ByTJ++N9/kIxsEvtbL7W53LGpBDgFs4quUqglEOIsEM0evey44GKpmUsEOwEWx6BUmJkTqC
	zmzVFP9ENUz9GorWpLV1PNOdTcBbK74v4OqPZWTMNOl4Hlj/SiA5wWVmA6DpWT1OgadAnu1cPzPWk
	u9gq6doqiSbqQk/X/2jmEpIAujNRMiJe8CKPlBPit8NACPzLj4F45Ks+KZdWjSCjvq8AvMHOAKyLG
	WyZ/RPXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZvX-00000007eZ1-0OVD;
	Mon, 21 Dec 2026 09:43:31 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZvS-00000007eYT-2teR
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 09:43:29 +0000
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id AE49C202000;
	Mon, 21 Dec 2026 10:43:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797846202;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rmA/PO81PJgHToNMyLuOqF+tch7CyPY4ePisvhDCd4U=;
	b=H5OOkxOoNb40xYuPeGERte16lpOQ0wwK3/BYb+QHv2sCzDcisw0qStZAjhpt5PqDIHc7+d
	WhD3el2Jgi48AePwoSmQziVv5y0dYnomdE8tWEmHTBaz7DI4wmL5rZaC/STsLjJS4slRq0
	rrlZNvpvXPArhmG1lwgmpcZhD4kPvYuKG314ObJ0JwQkevTfVhnz/JNZ5uJeJSGXruEjWf
	6gwzRyW3BDMleWmVL2q7rksxGAS1YhD25KS+SShmfa5ln0jZ8cPeBbb45shPWP6IWhEMmN
	6VOPhhVYLu97TMMn+qEmjwx5jxte0EcFjHq0o19FtS39wTeqvlnFPtcjzXTDFw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797846202; a=rsa-sha256;
	cv=none;
	b=VOt8n9Tnji5jQeHep3kzs5qzQmxf/i9Dq7pCcyQmRnpO24DYjVthiCv6ZoFbO7oD82pNX3
	5gy3zIBOa+fdyHhn+1stdOvg9CHWNsq5Lu98YwanxW08H/ktkrCfRimJU7QQn/jTvybV+3
	eltOhWNu7SpBBQ/0RVv6JsZcXYygUi/KK46+HzGOInXIKByOFwA6r132F4+bSRpxusHI1P
	QZDo/0Sww0U4K/i6fu7PjcpO2BINGip5O8hTF9jAWEy5hRxFifeL0mXR5KUMxg5HLd2P8i
	izYGmVqUI3BP8pIvysx9kDLWjrTUqMjjViUe0H3q8V4HVFk7bg0wKRnJ5NHe+g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797846202;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rmA/PO81PJgHToNMyLuOqF+tch7CyPY4ePisvhDCd4U=;
	b=eTXzW9MNpCNgGeoKPKj75L8E+LeGXyz569gJzFLMXFFUkJbP8Qwb0NcMh+7cudVbFVx0P7
	CNjeRmsN2+lDhhMhf0JAoLqO7A2lvxmkKXzUKMvfi9bs09fJVprV5n80dekJIiNgTr7cpt
	UtKSPsbvuLY0xX3xSnHCH2V4nSuPfu3bBNvB5IknnpJWFIwtowTIaCOtQVZ650JhsdkT3d
	ZXWR6ED8T6psW4sRJ3l1FSnsBR8ZvAf5wT8woHK7rKrpjudyPJ4OawYu+PHPntvqNcG5r7
	iM6cOHfHBQIFMjSOTF9nQ7ImSM6YAnDUz6F8XeUTO3nbm1NrnbA8jK+I+hWtpw==
Date: Mon, 21 Dec 2026 10:43:21 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>
Cc: Yixun Lan <dlan@kernel.org>, Vincent Mailhol <mailhol@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>, 
	Peng Shun <pengshun2007@gmail.com>, Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v2 0/3] Add CAN support for SpacemiT K3
Message-ID: <20261221-fluffy-lilac-mantis-12720e-mkl@pengutronix.de>
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_014327_211285_041123CF 
X-CRM114-Status: GOOD (  21.39  )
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
Content-Type: multipart/mixed; boundary="===============6804356793519563481=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============6804356793519563481==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="aau2dtgdyhjhuzav"
Content-Disposition: inline


--aau2dtgdyhjhuzav
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 0/3] Add CAN support for SpacemiT K3
MIME-Version: 1.0

On 21.12.2026 16:34:59, Peng Shun via B4 Relay wrote:
> Add the five FlexCAN controllers in the application processor domain
> of the SpacemiT K3. The separate RCPU controllers are out of scope.
>
> Patches 1 and 2 are based on the K1 series [1] in Marc's
> flexcan-spacemit branch (3e4f6134a287). Please take them through
> the CAN tree. Patch 3 also applies to SpacemiT for-next
> (88a521f887ab) and can go through the SpacemiT tree once the
> binding is in place.
>
> I tested the unchanged binding and DTS on a K3 BS01DCMA with a
> 7.4-rc1 based kernel and the K1 driver. I enabled all five ports
> in a test copy of the RV2768 DTB and ran internal loopback on each
> in turn. With SocketCAN local echo disabled, each port passed 100
> Classical CAN frames, 100 CAN FD frames without BRS and 100 with
> BRS (500 kbit/s nominal, 2 Mbit/s data). No RX/TX errors or drops
> were reported. I had no external bus.
>
> I also tested CAN0 on the vendor kernel with an instrumented
> FlexCAN module. With local echo disabled, the RX mailbox received
> 100 standard and 100 extended RTR frames in internal loopback.
>
> The K3 interrupt table [2] lists INT0 and INT1 for each port.
> Only INT0 fired during CAN0 loopback. I couldn't trigger a warning
> or error-passive transition with the pins disconnected, so I left
> both interrupt columns as '?' and asked SpacemiT about INT1.

When the CAN controller is not in loopback mode and connected to a bus,
you should get first an error warning and then a error passive IRQ. What
show the error counters when you start sending CAN frames?

Maybe the busoff and error interrupts are wired to INT1.

> The binding and DTS passed dt_binding_check for fsl,flexcan.yaml
> and riscv dtbs_check in v1.

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--aau2dtgdyhjhuzav
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCayj0sgAKCRDMOmT6rpmt
0iB9AQDR6pJlhan+jfB0Jw02rsCZpkPRjqqpL3Z3lys9xO3UgwD/SLeFoMtmlFHG
h/ONuOzacLKbHlHvDBmtNQ3CNVg6wAA=
=P9ET
-----END PGP SIGNATURE-----

--aau2dtgdyhjhuzav--


--===============6804356793519563481==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============6804356793519563481==--

