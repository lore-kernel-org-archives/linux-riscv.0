Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5073606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 17:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=snhZimSz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxPPFewG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ALn1lq0Y/xQbU7z2yRgjMTmJGD2IXiXQul2sWE+eSSw=; b=snhZimSzY6iAuoS9w1h8eXo07N
	h5gOLyF5LUoTKW9ub63/YE3lpMbVt8zLU8PHfALk5IJxIlpbr2G/nXBRtTRjdcJH14S5QZ1Ziew/I
	PbLaOGg4lAYAh/e7MF50hKIl8irMsGnd0shK5uk+BBoT6UeLYwJmORrjl7Y/LgHta2nm9819e51X+
	Oz9HgwInVCLrpEeOZnYfXKQapVaQYB256pS+giHuci/sz1I3tDL3pvJXoVQitYNFwvRw7V4m3mBAH
	AFqf1RTiuxmhDDNRs1canmAeu1miC3DVPjH4mLHonYyVMfr3ZEW2fIRhSiq19nAGsT3gebWlan8mG
	r5+ljuAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmfp-0000000FY38-2XOq;
	Thu, 24 Dec 2026 17:32:17 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmfn-0000000FY2z-3WFL
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 17:32:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0562D600D6;
	Thu, 24 Dec 2026 17:32:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E811B1F000D9;
	Thu, 24 Dec 2026 17:32:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798133534;
	bh=wgiU12nCwUUApciCbube7frPUdE3fmB/S1/YuTBPTWY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AxPPFewG/h6nbitx4jBdf6S6CAXiDff8jJLK8FTbEIM0AwakeBg00aL5Qg1P2Mys+
	 aAw6TBGSpPFt6N93BnjAgOpp3JwnbLndxrOeGCYopp9UOCChsPIlm41h3Zo3UTZVkr
	 hDc1YB90ogQTcmcJtoaiUpgrwCKzhYIAABJqQmZOzdKtSbbJmc7I9oXLxgiP2kxF7n
	 /NF9TA4BjkO03lvcTjw7s5uB2z1prGx9pownnuJDZvINUxmwI1tz7uz/+TMQyPj37L
	 Q/Wbl2/43ZepyPsOD9uXpSNhvIYc5NLAOrHXx66n2cYG8rgc24HYrtUc/2zlp7ZNFj
	 yfKdUUFy9qGRQ==
Date: Thu, 24 Dec 2026 17:32:10 +0000
From: Conor Dooley <conor@kernel.org>
To: l1za0.sec@gmail.com
Cc: conor.dooley@microchip.com, daire.mcnamara@microchip.com,
	broonie@kernel.org, linux-riscv@lists.infradead.org,
	linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org,
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] spi: microchip-core-qspi: honor chip select level
Message-ID: <20261224-mouth-unmolded-93e34ef34d6f@spud>
References: <20261219131959.2165831-1-l1za0.sec@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261219131959.2165831-1-l1za0.sec@gmail.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============4808545368740043127=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4808545368740043127==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ho4lBHKEHufNfZxc"
Content-Disposition: inline

--ho4lBHKEHufNfZxc
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 09:19:59PM +0800, l1za0.sec@gmail.com wrote:
> From: Haocheng Yu <l1za0.sec@gmail.com>
>=20
> The SPI core passes a line level to set_cs(). Inverting it leaves the
> built-in chip select inactive during transfers and asserted at idle.
> Use the requested level and adjust the spi-mem callers accordingly.
>=20
> This issue was identified by a tool developed by our research group,
> which combines static analysis with LLM-based analysis to identify
> potential bugs in the Linux kernel.
>=20
> The issue was identified through analysis only and has not been
> triggered or reproduced at runtime. The described failure scenario
> and impact are theoretical; we have no observed runtime symptoms or
> corresponding kernel logs to report.
>=20
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 7672749e1496 ("spi: microchip-core-qspi: control built-in cs manua=
lly")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>

I'll test this after my xmas holidays.

Thanks.,
Conor.

> ---
>=20
> diff --git a/drivers/spi/spi-microchip-core-qspi.c b/drivers/spi/spi-micr=
ochip-core-qspi.c
> --- a/drivers/spi/spi-microchip-core-qspi.c
> +++ b/drivers/spi/spi-microchip-core-qspi.c
> @@ -164,7 +164,7 @@
>  	return 0;
>  }
> =20
> -static void mchp_coreqspi_set_cs(struct spi_device *spi, bool enable)
> +static void mchp_coreqspi_set_cs(struct spi_device *spi, bool level)
>  {
>  	struct mchp_coreqspi *qspi =3D spi_controller_get_devdata(spi->controll=
er);
>  	u32 val;
> @@ -172,7 +172,7 @@
>  	val =3D readl(qspi->regs + REG_DIRECT_ACCESS);
> =20
>  	val &=3D ~DIRECT_ACCESS_OP_SSEL;
> -	val |=3D !enable << DIRECT_ACCESS_OP_SSEL_SHIFT;
> +	val |=3D level << DIRECT_ACCESS_OP_SSEL_SHIFT;
> =20
>  	writel(val, qspi->regs + REG_DIRECT_ACCESS);
>  }
> @@ -508,7 +508,7 @@
> =20
>  	reinit_completion(&qspi->data_completion);
>  	mchp_coreqspi_config_op(qspi, op);
> -	mchp_coreqspi_set_cs(mem->spi, true);
> +	mchp_coreqspi_set_cs(mem->spi, false);
>  	if (op->cmd.opcode) {
>  		qspi->txbuf =3D &opcode;
>  		qspi->rxbuf =3D NULL;
> @@ -549,7 +549,7 @@
>  		err =3D -ETIMEDOUT;
> =20
>  error:
> -	mchp_coreqspi_set_cs(mem->spi, false);
> +	mchp_coreqspi_set_cs(mem->spi, true);
>  	mutex_unlock(&qspi->op_lock);
>  	mchp_coreqspi_disable_ints(qspi);
> =20
>=20
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --=20
> 2.43.0

--ho4lBHKEHufNfZxc
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCay1W/QAKCRB4tDGHoIJi
0icNAQCV9tFHbs6ajRe5oJYkdddDb4iChtxBLZE1YvV+L/4PhAD/eNLmbIMEG5o6
eAatOyx4NtsfLRh83/7jXmMHxjdFeQU=
=195f
-----END PGP SIGNATURE-----

--ho4lBHKEHufNfZxc--


--===============4808545368740043127==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============4808545368740043127==--

