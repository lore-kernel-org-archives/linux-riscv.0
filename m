Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0415606A323
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 15:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S5wv1H+t;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TR3P1+a5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1PXoDCUFqenFqTg79OXcx0+iCc7xq29yJF8yUfe4FS8=; b=S5wv1H+tPD18ZRK/618lTMKGpE
	ISBWhJGZklQ8ewACgkgjJzayy+7RY01ubYap6TBjHAHoE8n9RI8IR9APc++BodQU4HWn7cAO8eaPR
	qKev9Xhl7JvpGhZxqak2BHIUnzdefNlLJwHaUP3On84rXM4WfJ2pRofLDi2WXuyZBTHiW2uWwsTRb
	+wu5USCdVN8KN7p8+VrIsuaR/JYrXRuXJfL0noIIf7X2DVBA+GiwnQgnZg5XyzwjUs/CydLCclP6q
	J7RyCkgVd1lvyYp7+EjMmcmyprihbSRc3/ui91t/k1X+URcj4naHcktUIIHPeAmZtxQ3IRx2MZLHH
	WpV/9jcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXgvk-00000002BfM-06ZE;
	Sun, 29 Nov 2026 15:35:08 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXgvh-00000002BeY-0RgS
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 15:35:07 +0000
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 50308201010;
	Sun, 29 Nov 2026 16:35:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1795966500;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+uWlTyQFFMK1Ks7OVgLtUROVMVQZzT86KG0Gyqv4IW4=;
	b=TR3P1+a5h/8c83OYi4Uudsxu1ndDBbKTw+A4/VAmks46DE5vTAhys+uSDUCpyUJ1Jrannj
	RH2qUJNjWE0Xwz7FF4RMQWr5ZfRhxXjI8XDP1HhEu8I2yz6VdCKrCKd95lZkVVq6kznrED
	2jUDlGcaEwMa6MTOklNjvtcLBgQ0ExZItUJllSn+0hsM+kSCzAA5hfYNkWqsSHCK2dDae3
	AsOq+Ama1TuDU5xHTQjiFKUao29OLSD6UQOgaL1m40gpa5eOMu6jes6fL6WXSO4f3Ptqbu
	c3BVc7HnUj78ZoznnFXgdMnaw/DxFFet1ogvd2Y6sNtFzPCLcZVy/h3eOZ9Njg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1795966500;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+uWlTyQFFMK1Ks7OVgLtUROVMVQZzT86KG0Gyqv4IW4=;
	b=LnDDfreBPvx7nISRtlwRjgP+dsUW2bv5cbOtj+z4qgMJsu9Fl2iPiGzAZQY1Gufzpph7rn
	ks8FogsmXuSJs+agHUYJ3WMIN65gZa1EFMnjiGoF3EyemBxFJCbb23H6FSuKDxdXpHlJ/A
	nBD79qQvjPyCi7cObmjOcKf4xojfAAmNLl305nVDdzN2dnh3ErKQavzl2Fo4NNYl3vmw/z
	xK5irQFVvdGD6G6rp5b38ZDsa37sBsh2SmRbAovIVZHNwbOR85o+38Xl0MLso94lgZD6Fd
	QFaZjA6m9FBsLIc1Yh3wjFIdTr+EiOxjzfD4tATuLJUJkSylp71S/jqseCATig==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1795966500; a=rsa-sha256;
	cv=none;
	b=SbB0RB59IE/Nh6X4l4C0cFI1z1sMYbVML1XHsf5rwA52Ng3sQge/+iKuboZluaf07QsCaE
	Er2ljOc2nV0lqi0YtoZ3J/qEJJZ0tvnwzQQOgYrPEsVF1MwxtLy51RMyZFQBwWa9UagOwL
	wr0ID8RWh5Sl2/YFN1WIh/WCSyiy1ES9e9ajT1wuB9aDqOSIFsBtI+dEZsv0zqymqfF1Xb
	nqhYVV7HFT+IrpDLIHQKRR39bBPH1jbY9W64noIL1S30/175uXhiUc+g1hUdh4KNnabKzj
	UXgg0IyDqT6BbL3lnvZjX9OnaNHbe+/eHLWGJ57tADVmk44mAnF6m9si4m0+vg==
Date: Sun, 29 Nov 2026 16:35:00 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Liu Changjie <liucj1228@outlook.com>
Cc: Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-can@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, spacemit@lists.linux.dev, 
	linux-riscv@lists.infradead.org, Yixun Lan <dlan@kernel.org>
Subject: Re: [PATCH can-next v1 2/3] can: flexcan: support 32-bit writes when
 initializing ECC RAM
Message-ID: <20261129-unique-pumpkin-numbat-f19971-mkl@pengutronix.de>
References: <CH5PR19MB9971562362288E6AE5F4F4B596AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>
 <CH5PR19MB9971564087135CA94233D2ECDBAC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CH5PR19MB9971564087135CA94233D2ECDBAC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_073505_592171_9008FAEF 
X-CRM114-Status: GOOD (  21.07  )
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
Content-Type: multipart/mixed; boundary="===============5028189799490492543=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============5028189799490492543==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="duten55tugwfb5e6"
Content-Disposition: inline


--duten55tugwfb5e6
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next v1 2/3] can: flexcan: support 32-bit writes when
 initializing ECC RAM
MIME-Version: 1.0

On 29.11.2026 21:20:28, Liu Changjie wrote:
> On RV64, memset_io() uses 64-bit stores for aligned I/O ranges. The vendor
> driver for the SpacemiT X1 initializes FlexCAN ECC RAM with 32-bit writes,
> including the second RAM window when CAN FD is enabled.
>
> Select the access width per device so FlexCAN can use its 32-bit register
> accessor on this hardware and retain memset_io() elsewhere.

As the flexcan IP core is 32 bit, it's probably a good idea to use 32
bit register access unconditionally.

> Link: https://github.com/orangepi-xunlong/linux-orangepi/blob/ae9e974d3e1=
9f460b6397bfe8f0f1417a073ce05/drivers/net/can/flexcan/flexcan-core.c#L1382
> Signed-off-by: Liu Changjie <liucj1228@outlook.com>
> ---
>  drivers/net/can/flexcan/flexcan-core.c | 18 ++++++++++++++++--
>  drivers/net/can/flexcan/flexcan.h      |  3 +++
>  2 files changed, 19 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/fle=
xcan/flexcan-core.c
> index 86b40abe9..a05928d5e 100644
> --- a/drivers/net/can/flexcan/flexcan-core.c
> +++ b/drivers/net/can/flexcan/flexcan-core.c
> @@ -292,6 +292,8 @@ struct flexcan_regs {
>  };
>
>  static_assert(sizeof(struct flexcan_regs) =3D=3D  0x4 * 18 + 0xfb8);
> +static_assert(IS_ALIGNED(sizeof_field(struct flexcan_regs, init), sizeof=
(u32)));
> +static_assert(IS_ALIGNED(sizeof_field(struct flexcan_regs, init_fd), siz=
eof(u32)));
>
>  static const struct flexcan_devtype_data fsl_mcf5441x_devtype_data =3D {
>  	.quirks =3D FLEXCAN_QUIRK_BROKEN_PERR_STATE |
> @@ -1354,6 +1356,18 @@ static void flexcan_set_bittiming(struct net_devic=
e *dev)
>  		return flexcan_set_bittiming_ctrl(dev);
>  }
>
> +static void flexcan_clear_ram(const struct flexcan_priv *priv, void __io=
mem *addr,
> +			      size_t size)
> +{
> +	if (!(priv->devtype_data.quirks & FLEXCAN_QUIRK_ECC_WRITE32)) {
> +		memset_io(addr, 0, size);
> +		return;
> +	}

remove the memset_io unconditionally.

> +
> +	for (size_t offset =3D 0; offset < size; offset +=3D sizeof(u32))
> +		priv->write(0, addr + offset);
> +}
> +
>  static void flexcan_ram_init(struct net_device *dev)
>  {
>  	struct flexcan_priv *priv =3D netdev_priv(dev);
> @@ -1372,10 +1386,10 @@ static void flexcan_ram_init(struct net_device *d=
ev)
>  	reg_ctrl2 |=3D FLEXCAN_CTRL2_WRMFRZ;
>  	priv->write(reg_ctrl2, &regs->ctrl2);
>
> -	memset_io(&regs->init, 0, sizeof(regs->init));
> +	flexcan_clear_ram(priv, &regs->init, sizeof(regs->init));

rename this function into flexcan_memset()

Marc

--
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--duten55tugwfb5e6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCawxGIQAKCRDMOmT6rpmt
0l6dAP9jnJ6wpMS6g74/s4bkkuRjGERUst0OnXOdNiipn7QG1AEA3U62oxcKdQJ9
9CUI8Dm/yYBB7fayrThTFEx2hpJYhQ0=
=7P/Y
-----END PGP SIGNATURE-----

--duten55tugwfb5e6--


--===============5028189799490492543==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============5028189799490492543==--

