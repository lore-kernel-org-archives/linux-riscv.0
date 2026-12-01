Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB611606A327
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 18:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oIFwV/Rc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CwfGPZiB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bQXwRZGDm6NL0/0hHmdggmZYpwgF2UmyDzIL2eBiWx4=; b=oIFwV/RcKV01ajz4lA0Mek9v6z
	VivFBm3Ue6FFkCnw+1DXx5i10hEOFfnwOFDo/TzqpoFO0BWtDgVo4tkMEAL1sx0yPpdjbOt9UJ9nd
	1gbxO75035oZICC4PONe+/RkD2cv//aGXJdE2g8XKPgd9exZCgWHVIOo13cX2wD0Cf1fCa25GlTeU
	Vr4j+F0fXtk8TKv2UpOQK46hGEOv8hL/6Nw7WxMRZZ4wBjllIibtr3S6MbWm/0nCILQK8kNqZ+BGt
	w2gHX78YkqQBlyevzEXsH0Im0eK+QX4xQwG85LNZq0mf58avWZ6+Jd8U4N4wTnW5yZ3UyEpy4ZdvH
	AdFYcrdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYT3W-0000000988P-128f;
	Tue, 01 Dec 2026 18:58:22 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYT3U-0000000988I-1824
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 18:58:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8370F60E4D;
	Tue,  1 Dec 2026 18:58:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B03AF1F000C1;
	Tue,  1 Dec 2026 18:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151499;
	bh=U8p6owqpKfhfHoddTLBqvpMGgMt086BDtr0gV4m09us=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CwfGPZiBmQL1AG67lX6dbVik9Twkmy/g/zQ4UKfhkokLjx/BaTOuzuTa9XM4yDMWN
	 1TOtF+LBKi9Hz4sidwwagvzBhLPKUkKdK5lleMXqR5QqqE77RG9ja8tQ1E8ssjOz4W
	 OJCoFeLjXdIVNDoVl0SgFvBbdvD16ZXK1fSfOFX1TaRtjxLrNT/m4rTMSlnM/FbJk7
	 RFTMfxCGOx165h2zA2vpreG0voP5p8eIsRZo3FC9oFASjwR4k+4UfD1J1x9/PjkPLI
	 +1jHfBHfExM5Hbu8xyzolaOrW5gZPXWNt7hTO1awrOI55aGcCCIatQWLE0cuFbX1ST
	 CakfX88YhUZJw==
Date: Tue, 1 Dec 2026 18:58:15 +0000
From: Conor Dooley <conor@kernel.org>
To: Jiawen Liu <1298662399@qq.com>
Cc: Conor Dooley <conor.dooley@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	Andi Shyti <andi.shyti@kernel.org>, linux-riscv@lists.infradead.org,
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: microchip-corei2c: remove clients before disabling
 clock
Message-ID: <20261201-pastime-spectator-b8f82c0ab40d@spud>
References: <tencent_202F54A564BD43D13D24892EA0133020D806@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <tencent_202F54A564BD43D13D24892EA0133020D806@qq.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============6680923385850019459=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6680923385850019459==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="HAVNLkhwGOZRvivW"
Content-Disposition: inline

--HAVNLkhwGOZRvivW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 04:49:59PM +0400, Jiawen Liu wrote:
> mchp_corei2c_remove() disables the controller clock before removing the
> adapter. Adapter deletion synchronously invokes bound client remove
> callbacks, and those callbacks can issue transfers through their existing
> client handle.
>=20
> Keep the controller clock enabled while clients are removed, and disable
> it after client teardown has completed.
>=20
> Fixes: 64a6f1c4987e ("i2c: add support for microchip fpga i2c controllers=
")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>

Acked-by: Conor Dooley <conor.dooley@microchip.com>

Cheers,
Conor.

> ---
>  drivers/i2c/busses/i2c-microchip-corei2c.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/i2c/busses/i2c-microchip-corei2c.c b/drivers/i2c/bus=
ses/i2c-microchip-corei2c.c
> index e5fa28f20228c..7e772893f4a4b 100644
> --- a/drivers/i2c/busses/i2c-microchip-corei2c.c
> +++ b/drivers/i2c/busses/i2c-microchip-corei2c.c
> @@ -620,8 +620,8 @@ static void mchp_corei2c_remove(struct platform_devic=
e *pdev)
>  {
>  	struct mchp_corei2c_dev *idev =3D platform_get_drvdata(pdev);
> =20
> -	clk_disable_unprepare(idev->i2c_clk);
>  	i2c_del_adapter(&idev->adapter);
> +	clk_disable_unprepare(idev->i2c_clk);
>  }
> =20
>  static const struct of_device_id mchp_corei2c_of_match[] =3D {
> --=20
> 2.34.1
>=20

--HAVNLkhwGOZRvivW
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaw8YxwAKCRB4tDGHoIJi
0uO/AQDcN+c50lvi64pYTXok0BSUtHW3wPanqt9fUu0hNtW4OAEA5Jd5tXS1SoeH
b4TU3/NOuDMKBgeDrPsOvEFKffNJwgI=
=z1sl
-----END PGP SIGNATURE-----

--HAVNLkhwGOZRvivW--


--===============6680923385850019459==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============6680923385850019459==--

