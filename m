Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6890606A320
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 18:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X/yNgpBQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Th2X5nRh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NNxbzkQgqA2kA/am+VjAOHBFwfZCCZr0ta2j6JUfvlQ=; b=X/yNgpBQ5P5gX1l04C0KTmYJDW
	nC/syfr3bhEskiA3I9f2+rO8mj8tRSy1g8jpjK7XRR4n3loUSr0zGmqCKJqmJ7bAphYyKAy0HyiW9
	D4Ogb51QKFA5VWIwx5nb1x/cZ8GPYP+Wsk4HNH3H71ar2vNwDF2ITqQvND742PLSdKjAAcnEvVRVk
	GvvdBvJ+toFhqbKFDmGs06C3RtE8sHBnlhweuICLpARmfU7wO7Y1W2me3CRgxCwjHP6gJQYy4XHJd
	UmTCyK28uGfSUZABniWTjwPzLqv4U1qAogUqjHvEZYP43zJb9PeO1l3USiZGvbrXY91qn78FXMCeW
	IrSnqtDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtYn-0000000Ej6U-1msM;
	Wed, 16 Dec 2026 18:17:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtYl-0000000Ej6F-1qKO
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 18:17:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3331340B90;
	Wed, 16 Dec 2026 18:17:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 604FC1F00936;
	Wed, 16 Dec 2026 18:16:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797445023;
	bh=c67QXuS2bc4/9JXFm0zkEiMbBFFt3jK13K87wr4KdE4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Th2X5nRhJgBCBs9gtKhZsOS0Ohdqykucp/AkBPCd16RRrFcbo+Da32nlme4tjdY21
	 BwzvZ94JONHm2UObQZt+OysqhREXn6zXrx769vOSdczlpvLLUXgzaNXCZ5t10iexKw
	 pLK/W+wBEB+SyfMJYSHiqOsG/i8Pj0hNrP7+agoFhI0y8v7URIYuyPEeQykJrvxQgn
	 GbL84W37IZoHUFZIuXaX4IYAVnvUORRL6oiHIsl5hkhay9NOyOBZE2j9LVVa/B2efW
	 vvwefY4CspEnpOzTdLZVJ9Lt/xnxvo6Nz9UBFRbSPq/ICwsnm4wa81OhJhk/V71vgP
	 Wjp5ujsT2CzsQ==
Date: Wed, 16 Dec 2026 18:16:55 +0000
From: Conor Dooley <conor@kernel.org>
To: gaohan@iscas.ac.cn
Subject: Re: [PATCH 01/12] dt-bindings: soc: sophgo: Add the dual-socket
 SG2042 and the Pisces board
Message-ID: <20261216-skimmer-blanching-56ef0d77319d@spud>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-1-f0466c2bda53@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261216-sg2042-pisces-v1-1-f0466c2bda53@iscas.ac.cn>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: linux-pci@vger.kernel.org, Lorenzo Pieralisi <lpieralisi@kernel.org>, netdev@vger.kernel.org, linux-riscv@lists.infradead.org, linux-clk@vger.kernel.org, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Rob Herring <robh@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>, Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <unicorn_wang@outlook.com>, Yao Zi <me@ziyao.cc>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Manivannan Sadhasivam <mani@kernel.org>, Richard Cochran <richardcochran@gmail.com>, sophgo@lists.linux.dev, Daniel Lezcano <daniel.lezcano@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Brian Masney <bmasney+clk@redhat.com>, Paul Walmsley <pjw@kernel.org>, Stephen Boyd <sboyd@kernel.org>, Inochi Amaoto <inochiama@gmail.com>, Chao Wei <chao.wei@sophgo.com>, linux-kernel@vger.kernel.org, Palmer Dabbelt <palmer@dabbelt.com>, Chen Wang <chen.wang@linux.dev>, Han Gao <rabenda.cn@gmail.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>
Content-Type: multipart/mixed; boundary="===============8316474986260138414=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8316474986260138414==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="7xeK2OX5I5CUT2hF"
Content-Disposition: inline

--7xeK2OX5I5CUT2hF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 08:45:34PM +0800, Han Gao via B4 Relay wrote:
> From: Han Gao <gaohan@iscas.ac.cn>
>=20
> Add sophgo,sg2042-dual for systems with two SG2042 sockets. Pisces is
> a dual-socket SG2042 board from Sophgo.
>=20
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> ---
>  Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml | 6 ++++++
>  1 file changed, 6 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml b/D=
ocumentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> index 99194d8721efd9753506137812eb51f2aaffc3dd..9c6bc4b1d2f366222fedeeec4=
fcc367fa1e017d8 100644
> --- a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> +++ b/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> @@ -50,6 +50,12 @@ properties:
>                - sophgo,sg2042-evb-v1
>                - sophgo,sg2042-evb-v2
>            - const: sophgo,sg2042
> +      - description: Boards with two SG2042 sockets
> +        items:
> +          - enum:
> +              - sophgo,sg2042-pisces

> +          - const: sophgo,sg2042-dual

Does this actually serve a purpose? What will ever consume it?

> +          - const: sophgo,sg2042
>        - items:
>            - enum:
>                - sophgo,srd3-10
>=20
> --=20
> 2.47.3
>=20
>=20

--7xeK2OX5I5CUT2hF
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLVlwAKCRB4tDGHoIJi
0ngGAQCNst5Aoq4IeNhqt6VvkhaswFPLe2SrAzYhSPqted9ZrAEAm9/RSy8mS9qh
ntMeVYQgAlw5272QtzX1o9CokcIyBQY=
=S6H/
-----END PGP SIGNATURE-----

--7xeK2OX5I5CUT2hF--


--===============8316474986260138414==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============8316474986260138414==--

