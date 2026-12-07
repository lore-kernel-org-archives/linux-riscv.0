Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B7E4606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 18:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VoPUXrSI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpFiblnh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BZbQQnM4xbANsFS/enfRUnVx/gZrSGjH71jOiGPlfaQ=; b=VoPUXrSIzyxFb1Qcb4Gg7XBlM/
	Fl90Y5rDq28zqUzzlCG5FLaSnXM9UFUqZm9HL/fcK63o3Qz6SpkRkgC1UvOxdeLKNXBDwcunCdUsW
	FdeLgEZhc2xLJ5wuz5XtKDlITjwxwsxZeQuaIEXcb23cQpg4NolyLNalCBKmYmEj2Vb60hmosF3Vf
	ExrODi2luKrrxrk0ztP73940SK7xiUY3015v0GUzWm1dvaEWJlz5UFkRQUlA0dGHhkuN7+bX05ByZ
	A4JiCJDsxkPE9wd3y1kWTrgWrR2un3BVzMWzIhl4xrlmb5yleZC5e0pZqvSg6zVbB0xpaGESMP/Z/
	T7iKFjRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadwG-00000006yW2-3JkF;
	Mon, 07 Dec 2026 18:59:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadwF-00000006yVw-2XYZ
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 18:59:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5D2A143EC9;
	Mon,  7 Dec 2026 18:59:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAF3E1F00936;
	Mon,  7 Dec 2026 18:59:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669991;
	bh=M6vfeAwrYevyaEQodMfvO6kxYocgsvgFlV7myaVP7wE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EpFiblnhjY/T7ZmHFGAxsB7GutGDeUeoxaXDLcpdvIH5c4p3RIrW77rKP6gMBPgJ4
	 2PjtjzUFz/9cygN6muSfK/J5UkEA2M0OZEstiQts6a6EgweTvOEoTeL7FNO6p/HGJj
	 rOTgtIZfg2lj++w/tqf2nKuQDlOGCJmUSGyXi0TIoYzkF5KRe5Mv+e+oHFYlF9Ef5H
	 pa6n0D/0SoLIz7OoqrTyBogfExF9E4TGavQKKqO1eEzRWiCsspdQwt6hQpgtA3Zh3F
	 iiSaum3Or4xZiIP185R2nzhNvCO5siaCALs9wqT+VWIJ2Q8f2sG8neyJ7336sFvTT7
	 3krVMlxA8FP/g==
Date: Mon, 7 Dec 2026 18:59:45 +0000
From: Conor Dooley <conor@kernel.org>
To: gaohan@iscas.ac.cn
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Inochi Amaoto <inochiama@outlook.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Han Gao <rabenda.cn@gmail.com>, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [PATCH 2/4] dt-bindings: interrupt-controller:
 thead,c900-aclint-sswi: Add T-HEAD TH1520
Message-ID: <20261207-smirk-amigo-e06a4eaef447@spud>
References: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
 <20261207-th1520-aclint-v1-2-44c738580a61@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261207-th1520-aclint-v1-2-44c738580a61@iscas.ac.cn>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============6334073339534862383=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6334073339534862383==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="U0vUA6Wtd6FmwP/q"
Content-Disposition: inline

--U0vUA6Wtd6FmwP/q
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 12:44:21AM +0800, Han Gao via B4 Relay wrote:
> From: Han Gao <gaohan@iscas.ac.cn>
>=20
> The T-HEAD TH1520 CLINT uses the C900 ACLINT layout. Its SSWI is at
> offset 0xc000. The SSWI raises supervisor software interrupts when
> firmware sets MXSTATUS.CLINTEE. Add a TH1520 compatible.

FWIW, most of this information is not helpful as it sounds like
differences. Only the first and last sentences really are needed.

> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

Cheers,
Conor.

> ---
>  .../devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml=
 | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/Documentation/devicetree/bindings/interrupt-controller/thead=
,c900-aclint-sswi.yaml b/Documentation/devicetree/bindings/interrupt-contro=
ller/thead,c900-aclint-sswi.yaml
> index 0b34ed5b4639..fab444437d6a 100644
> --- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-a=
clint-sswi.yaml
> +++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-a=
clint-sswi.yaml
> @@ -30,6 +30,7 @@ properties:
>        - items:
>            - enum:
>                - sophgo,sg2044-aclint-sswi
> +              - thead,th1520-aclint-sswi
>            - const: thead,c900-aclint-sswi
>        - items:
>            - enum:
>=20
> --=20
> 2.55.0
>=20
>=20

--U0vUA6Wtd6FmwP/q
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcCIQAKCRB4tDGHoIJi
0iLZAP9DFRkNDU3JtQ+DrfrckzQtJciY09uI+FKRPTEgJQx+XQD8Dt4uLiIqRRjj
k7t1f7e5hNq++SO0bf3/xJeThabMjwE=
=qeiO
-----END PGP SIGNATURE-----

--U0vUA6Wtd6FmwP/q--


--===============6334073339534862383==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============6334073339534862383==--

