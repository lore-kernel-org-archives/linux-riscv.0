Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9523606A329
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 08:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HY1Ci3NG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BWZOrK2A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z7R/CQb6X8Hf/BR3hA+fB19lFysi50JJXmS8JmNNFts=; b=HY1Ci3NGmFMbxdgvFeMmRGwIvs
	XSMORmbVPCL+yyjYiQCFXMu365hvlXoT4jE1XKW8uJ/YGmTW/mcsJ1yzPPoXqSXMYcziVmqj9juBZ
	1DrtABrSY/SFtn3h34LaVQpteiBpkatzu4I+Z/C7Vp/IomqTvTkH82e4sC2XBnRGtK4mCDryyBw3D
	Z+7poTO2Ews1UMu8h8kNkuVFj2bkH10hWgXY/64vspUvg76M48QL+9MCDB7nC44HzVIM+DQERDzym
	Tr11f6AOm5wqueL0cfr+481R9Y6E2/L+iV1sCu44+WzWbOTNhibG9ogtBg2Te3I1gNIaMXLaGPLbj
	NWF+cNFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwj6-00000003k6S-0y4Z;
	Mon, 30 Nov 2026 08:27:08 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwj3-00000003k2w-1ede
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 08:27:07 +0000
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id EB131200037;
	Mon, 30 Nov 2026 09:27:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796027223;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=guWOb7yR5xDB8kwOzwouhhaUEmoJkc1WOLdHGJmNrAU=;
	b=BWZOrK2AuysNYbEzIHbcks9vsPW9xj5zbr4eTqoeQeJji8JRiHdBar0lTHQx86q5yHMqYz
	SMWzyUVPHiZdsHg+yEkyuaH0ti4Zvb36/Jj3rt7UNbDeYujfUaPyy1kg8Yzd22Alkpxyk8
	qdYAxiVFARONO+M5mUpbnGgNYiNqELFxfJY+NbppWUafgGWI7pOFYeHUXwEDbgGwoGzARz
	LLbWJMSIxh1AxirWjZwiG4M7aok/wuuoVNH4TZHbyxVlB3KAjpRkUlomreUyFjglxGMD9n
	LQdJLWV4nKxh2XB+NgCeAVoQ9s5NwAZuY1CuyxiXD3M47Rce/8TbpAY1kpIc7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796027223;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=guWOb7yR5xDB8kwOzwouhhaUEmoJkc1WOLdHGJmNrAU=;
	b=FmSSklN7aYsSLPCXCHvhoAoBIgCXoiCp79qKJYmGNUyVMNso2jzXZBnIhOLRJzX1VGHRbZ
	R5tQetkmfzsZ8J4v+Psw0FgKpPoQJp5E/TeEUnSadtnzPJuJLLFR2DEfmqaprgXKG8dGCr
	ih0f6m5vVKpEX/YE5oZlqMFgH1H0tecxjzzhkoD3mtoYhJuvCpdbiVD2poE4aO6IuIRKWZ
	7xAzmaUN0L0U3W15bo+/s2B6K5v7B+QmCJ2HX9l5c1+eeMDPKTjGd7Q7L7xhU7pR0P7Q5d
	9IjMSDO+kDj1Aa3/MVqWN/QvCNOWgNqL8C1mrkAljzLx4Qkz82MG4SDx8QhIEw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796027223; a=rsa-sha256;
	cv=none;
	b=M+LcWlrvhgzWZqt7dk6lJOFMx00gw8stOv4PlULf+pFuZ4GW1g1p701Jti7JuQeAtjkeBf
	yS9xwdrFEIfKOIQnGtQzvkwPXUEK9PLF/5G1YGETSaDjHDq3T2OV0humFxaKX4My+gNhQK
	AmUnaiw8K6aNcbciOXxxWvm0GOG1Yt8LM/WZPdmG12KSAUk7jj6nmdmXy2ntdW41ZJux4d
	5VuRA5BbWyxPAoUzgVGWvXx9FK/o0DL0Ix+fO7Po95BPC7UBF1EMX59anulLmM1UYawmU1
	obxda8zneTEQDxBsGG0TYW7gvuR8b9mf+G7L/IRyBA+mth8YIxWLxAAqleIh8A==
Date: Mon, 30 Nov 2026 09:27:02 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Liu Changjie <liucj1228@outlook.com>
Cc: Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-can@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, spacemit@lists.linux.dev, 
	linux-riscv@lists.infradead.org, Yixun Lan <dlan@kernel.org>
Subject: Re: [PATCH can-next v1 0/3] Add support for the SpacemiT K1 CAN0
 controller
Message-ID: <20261130-witty-casual-mastiff-6e73a5-mkl@pengutronix.de>
References: <CH5PR19MB9971562362288E6AE5F4F4B596AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CH5PR19MB9971562362288E6AE5F4F4B596AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_002705_730356_F5AF24B9 
X-CRM114-Status: GOOD (  12.96  )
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
Content-Type: multipart/mixed; boundary="===============8402111948818859807=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============8402111948818859807==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="4geqfytrsvpdzchq"
Content-Disposition: inline


--4geqfytrsvpdzchq
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next v1 0/3] Add support for the SpacemiT K1 CAN0
 controller
MIME-Version: 1.0

On 29.11.2026 21:53:58, Liu Changjie wrote:
> This series adds the interrupt-driven application processor CAN0 on
> SpacemiT K1. The binding describes its clocks and reset. The driver
> initializes the ECC RAM with 32-bit writes and uses FlexCAN's existing
> CAN FD mailbox and interrupt paths. The SoC DTS change is separate.
>
> An earlier version of the CAN0 path on Orange Pi RV2 received
> 4,617,536 of 4,617,536 frames from a ZLG USBCANFD-200U during a
> 900-second run at 1 Mbit/s arbitration and 5 Mbit/s data rate with
> 64-byte BRS frames. This measurement predates the present can-next
> rebase and the change making reset acquisition mandatory for K1.

Can you also update the "FLEXCAN hardware feature flags" table in
flexcan.h in a separate patch?

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--4geqfytrsvpdzchq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaw0zUwAKCRDMOmT6rpmt
0swlAQD2Ly2xnK+uoKLUrdYzbIzvxvEBZeyhyRJlTQTh4dJTrQD/WIs2KMDiWrau
P6Z9og+FAtB2gbtwvkUmaj7qI5dMNAo=
=GfqO
-----END PGP SIGNATURE-----

--4geqfytrsvpdzchq--


--===============8402111948818859807==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============8402111948818859807==--

