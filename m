Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E757606A337
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 17:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=trMVLbbY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Ezf7voQo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FC7eEgb6+C+lZUAFa8B1neW0lJQTvZ87oNvlZS9OfqA=; b=trMVLbbYyxaiUSxg79s9wiBjK8
	bvq/YGBzGmtkD4ZXaQx9GgraOHKlHy76aysee+X9/pVjb8j1OHJGk4+CIldrE1PxsaqoaVOxZuarw
	HOZWduROcBhHinMdY7qtjp63fr42Sk2HjtmX2lF6ZVMt4HW9pS+cuDbWj1KYzSS2T83n+t9NVfmKY
	K/uikMsB4/iYAE7Ljjm1MXHvhDFrcyQBXFWkIr+UtkKWjhT7MPxO3DbjmDNr8kT4uDIL+lGQoBPv5
	HhI3KhsHpeY1VV8WFu0rZrN+ZHtEpZq/3z2/RwWYmdV76iNmp6mEDSvMMYvy9+GC67pVeNG/8TsUy
	Ifn8LyfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPmy-0000000DsLE-1RKy;
	Wed, 23 Dec 2026 17:06:08 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPmv-0000000DsJo-1QoP
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 17:06:08 +0000
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 24EB42003A3;
	Wed, 23 Dec 2026 18:06:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798045560;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gQGKXdk0N8HQq+K1tgoTuBWysmUbR+uhVYIrqWi/df0=;
	b=Ezf7voQoIrGWAnX2ulbYNjUVJQadH4G/4wu6BApo7l990eB8WMl5+cNWQW1GFGveumBLV/
	dCS1t6cV+SnMl+aUn2XJis43gL4lsogtCQU9GbDZTtyiKzlNg6hIhC5mVf5h7CWwShMKjx
	cofzZyJg+QwamFDtKejunQgeURSibJ9ewNuKJeGb7mmGTRlxcKeGGKaqUndRxU3TSvgIwe
	PnVlSy5+YX+CQsUvIH5oWm/h1G+f+gnEaFWlZ+mByz5evH++6oHz6ohlslIrjeoOXMY+oE
	iR8bXN2BOMz7QZAC8f2OF8te5X7vgSoImd0iXP5KxmBOg+/gwuLHuud+Lo7fwQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1798045560; a=rsa-sha256;
	cv=none;
	b=OCUWqYvUCaSdEBd2v8s+VWIlS9/gbvFpUy1zIQhUCrZj0O7wNuYTjOf/B4KV8CtYzGi1po
	Gu9xz6rotT/CxjtKLpIAQ27imjwSCHkIQI7dux/aoK0DqcrZ2GfcXPFsmBgfCtvRvra6Md
	v/qeV7lMxl0SmNOkmn7GuVzzPNoNhqAxNPDx/gAgNw6iKVfOMlap71yQ/peJHTWqtymzoc
	OnZXpShmHAzO2i6x3QaIxCnWpb77g58/qrVmXG1g+4BwsNdsuWeEQA0RpXxwAFQUVi0p95
	WQ4CHbrgb/WOVrSVqiHHlc9EMy6tPcJPrAKLplqPI7h+3osLjxhiDBwI5TjyAw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798045560;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gQGKXdk0N8HQq+K1tgoTuBWysmUbR+uhVYIrqWi/df0=;
	b=Pqyw9rNT3jNB09lIJ+2l8gOKswyR7TcMpJjj2emiI9dI7+RyUVQopxJb4uuzR5QJT+vTq4
	9xEYGKQb2nt/7uJ3qKWYreuBGsM3dfUYP7tbzks9aNEch8D/gg/3I26S/t8/jobJPezkRk
	/sxuyRvvC4z7Aq+Y/I69GXJb/5tRmakcL8vnmrn2Q33y2OsAsrno9o8g6XQxAw9RTed18w
	R2GTXzq7qWL7lWXYI/s6C2ZcQtwyux71TLzHeOExJtopEEqojV7PyWVVR1t59cpyJZ1Jcf
	DOoaNj+4z9wsdV8F6z9bh2GPU6Ng9YwyBuwr6xgXdZLiozyvCcannFEeU3Pl9Q==
Date: Wed, 23 Dec 2026 18:05:59 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Liu Changjie <liuchangjie1228@gmail.com>
Cc: hal.feng@starfivetech.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, mailhol.vincent@wanadoo.fr, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, p.zabel@pengutronix.de, 
	palmer@dabbelt.com, paul.walmsley@sifive.com, aou@eecs.berkeley.edu, 
	emil.renner.berthing@canonical.com, william.qiu@starfivetech.com, devicetree@vger.kernel.org, 
	linux-can@vger.kernel.org, netdev@vger.kernel.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] CAST Controller Area Network driver support
Message-ID: <20261223-admirable-sloth-of-courage-bff103-mkl@pengutronix.de>
References: <20240922145151.130999-1-hal.feng@starfivetech.com>
 <20261223153550.192528-1-liuchangjie1228@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261223153550.192528-1-liuchangjie1228@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_090605_972053_D08C1FBF 
X-CRM114-Status: GOOD (  23.63  )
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
Content-Type: multipart/mixed; boundary="===============0875824302114656747=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============0875824302114656747==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="x6vba3ih2x73dqcy"
Content-Disposition: inline


--x6vba3ih2x73dqcy
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 0/4] CAST Controller Area Network driver support
MIME-Version: 1.0

On 23.12.2026 23:35:50, Liu Changjie wrote:
> Hi Hal,
>
> On Sun, 22 Sep 2024 at 22:51:46 +0800, Hal Feng wrote:
> > Note that the CAN FD license for JH7110 has expired, so JH7110 only
> > supports CAN CC now.
>
> Which license expired, and when? Does that affect the use of CAN FD on
> JH7110 chips already shipped? Can we enable CAN FD for the JH7110 in the
> upstream driver?

IANAL, but if CAN-FD is working, I don't see any problem enabling it in
the driver.

> The JH7110 datasheet revision history [1] mentions partial CAN FD
> support. Are there any hardware limitations or errata affecting CAN FD
> or bit rate switching (BRS)?
>
> I tested a modified version of the v2 driver on a VisionFive 2 using a
> test DTB with 100 MHz CAN clocks. I connected CAN0 and CAN1 to separate
> channels of a ZLG USBCANFD-200U.

The CAN clock is usually a multiple of 40 MHz, so that you get best
results in CAN-FD data bitiming.

> Both controllers sent and received CAN FD frames at a nominal bit rate
> of 500 kbit/s and data bit rates of 1, 2 and 4 Mbit/s. When I alternated
> BRS on and off, the receiver reported the correct flag in both
> directions. I didn't measure bit widths on the wire.
>
> All 200,000 frames matched across five concurrent tests, including one
> with both data bit rates set to 4 Mbit/s.
>
> Separately, CAN1 stalled when sending back-to-back Classical CAN frames.
> Writing TSNEXT and TSONE separately fixed the stall in my driver.
>
> Are you or William working on v3? If so, I can test it. If not, may I
> pick up the series, address the review comments and post v3 to
> linux-can? I'd retain William's authorship and limit JH7110 support to
> Classical CAN until these questions are resolved.

There was no progress since 2 years, so IMHO feel free to rebase against
net-next/main and post a v3. This way you'll get LLM based review
feedback before you put a lot of work into the driver.

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--x6vba3ih2x73dqcy
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCayv/dQAKCRDMOmT6rpmt
0nttAP9qU6FvZqzhPZeVTAWADp6aA48EUrZIF13wFr7jF5D+7QD/dHCOct41fHzD
LJSNLSrZLjDqcTzxDbB+WpXw8BLImg8=
=vkh1
-----END PGP SIGNATURE-----

--x6vba3ih2x73dqcy--


--===============0875824302114656747==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============0875824302114656747==--

