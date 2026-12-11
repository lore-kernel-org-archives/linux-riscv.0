Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A529A606A32E
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 14:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RUvJrTxe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=a7xgTVru
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:CC:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P8lNP+nu13KIEjhzsPRjkc8DWde7AORalw1nfsCZwZs=; b=RUvJrTxexT/18/aMV8H65QTrAC
	F/fArpU7zPt0bdeE/9wUOdaXnHQmIpDgrIJZG9oixv+/s9hn0/7sdgx/xsjdRYKD+G71LYeSS/Q1J
	JRDpC1rbviimDwmxcuh1Gyrttlj3g9gkSzkpo7p9v2CTIk3OFJd9CKVWbm2gxBz0gLqqfQSzReI3v
	PkgC/ZGsrY82G93jIbnL5dXKu39SZ88gW30bCyZjFruSnidcbLft7AuCeHmgBkkFKAQ6NowiTxThr
	AlRJg+Isf0I9UyrPS4hD0OR2DwfcH92LUEWkM/PkgMNU2y7Q2t/HOAGgvMninGwD0iSln3Ay2Yjqq
	+q+IoZ9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1LH-00000000vP5-2NOw;
	Fri, 11 Dec 2026 14:11:23 +0000
Received: from esa.microchip.iphmx.com ([68.232.154.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1LF-00000000vOj-2D5m
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 14:11:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796998281; x=1828534281;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=zvLTQJBnNRh1p8AmN1tEkxN1XC9sT0Yu/or3UXXmRUY=;
  b=a7xgTVruLjaIc38xYd4myej8qLu4bQkRPIA1GuL0Y7Fuh9nuV74ud5To
   qAtEFFigyu6xrWG0qErnFyEYSEsL9iJ/ABanRs4B8WynRZhsVMhRDX9KW
   +PkqoXNA38DzEt9CKw9D9Vps+A4Ctp492kM/rcd2ZLFDRnm9ftAwcU8RZ
   MvKpImErOOPBqaPSCJHiD2pnw8ncImySk3yHiIewIOtBp+N+6hky72MVT
   PzPqzuKekRjJ01bia+9olxGc12NJuAB//Jy9PWvvyV3ahOwE3dJNHHjNU
   Uh+x11gQPUQIS6YF0RDSHgL6Cl2zUzXcvZZX+/tsa1C+HXZWO8okkGkyQ
   w==;
X-CSE-ConnectionGUID: pHbWNHxFTBiBpdlhQw+Hrw==
X-CSE-MsgGUID: IxBlEu4DRx2P5fBCORwHLQ==
X-IronPort-AV: E=Sophos;i="6.29,93,1794898800"; 
   d="asc'?scan'208";a="67986125"
X-Amp-Result: UNKNOWN
X-Amp-Original-Verdict: FILE UNKNOWN
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 11 Dec 2026 07:11:21 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Fri, 11 Dec 2026 07:11:20 -0700
Received: from wendy (10.10.85.11) by chn-vm-ex04.mchp-main.com (10.10.85.152)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Fri, 11 Dec 2026 07:11:17 -0700
Date: Fri, 11 Dec 2026 14:11:08 +0000
From: Conor Dooley <conor.dooley@microchip.com>
To: Ze Huang <huang.ze@linux.dev>
CC: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
	Conor Dooley <conor@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, Palmer
 Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre
 Ghiti <alex@ghiti.fr>, <linux-gpio@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
	<devicetree@vger.kernel.org>
Subject: Re: [PATCH 2/3] riscv: dts: canaan: add GPIO controllers for K230
Message-ID: <20261211-justice-afford-360cb953ca81@wendy>
References: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
 <20261209-zehuang-k230-b4-gpio-v1-2-f9689c56d2f2@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261209-zehuang-k230-b4-gpio-v1-2-f9689c56d2f2@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_061121_621488_711637BC 
X-CRM114-Status: GOOD (  13.78  )
X-Spam-Score: -5.2 (-----)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============5503302965025738641=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5503302965025738641==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="2Ym+wZa1Bs2CIY5a"
Content-Disposition: inline

--2Ym+wZa1Bs2CIY5a
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 03:07:39AM +0800, Ze Huang wrote:
> The K230 SoC contains two Synopsys DesignWare APB GPIO controllers,
> GPIO0 at 0x9140b000 and GPIO1 at 0x9140c000, with 32 lines each.
>=20
> Map the lines to the pinctrl pins with gpio-ranges, so that requesting a
> GPIO switches the pad to its GPIO function through the pinctrl driver.
>=20
> Signed-off-by: Ze Huang <huang.ze@linux.dev>
> ---
>  arch/riscv/boot/dts/canaan/k230.dtsi | 110 +++++++++++++++++++++++++++++=
++++++
>  1 file changed, 110 insertions(+)
>=20
> diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dts/c=
anaan/k230.dtsi
> index 6dcb628a960b..d797f3a90921 100644
> --- a/arch/riscv/boot/dts/canaan/k230.dtsi
> +++ b/arch/riscv/boot/dts/canaan/k230.dtsi
> @@ -109,6 +109,116 @@ sysclk: clock-controller@91102000 {
>  			#clock-cells =3D <1>;
>  		};
> =20
> +		gpio0: gpio@9140b000 {
> +			compatible =3D "snps,dw-apb-gpio";

Please add a soc-specific compatible for this integration.

Thanks,
Conor.

--2Ym+wZa1Bs2CIY5a
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxwEfAAKCRB4tDGHoIJi
0gIqAPsGqjD5WvzAIaeyXLQT//4O6vRP2viqNZR8syFuWoJUmAEAqdoAhvnWZRKv
OUYkVBCxg4NNjOMrV4NfxEsJwdCVUwE=
=Xn8a
-----END PGP SIGNATURE-----

--2Ym+wZa1Bs2CIY5a--


--===============5503302965025738641==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============5503302965025738641==--

