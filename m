Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9797606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 22:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uw4PJ4cr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kh0UXSJC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qEkQ/vXtrFoAWvtpQKBHXIGXgM6eW4ei114cxa20S0g=; b=uw4PJ4crvNzx8yesf64xXqINxx
	g8Ydenk30gHSee1iyOpMdnZv6MssdQsgsQqDp8ZzMS4eNj+8BV4lPee4B9oCGM2P8JetNhOKMmJTd
	P21Emr/CwOzCxDqq3bJqyyORShthQ17L3lJkM8ghyHcBBDJCRVL/wI/9NLDuxuTwz8GSFy4NKt1rj
	TawYrjjozUOoqc8b7etAjguJK+VajfQcVsglUvwk6dESWBblwQ/S7TMpMfy8WGCeUgJu+qEihIMgd
	cDzYQPDfdIJ4YjHWbU4Ggjn6GFgO0lamX2cMWlE2YuU9mtExCiwygn5sU2tOpYRHTmluPJLpnokht
	aCU/r6oA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgVCU-0000000EAYL-1CxY;
	Wed, 23 Dec 2026 22:52:50 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgVCS-0000000EAY0-1W21
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 22:52:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C4665412AD;
	Wed, 23 Dec 2026 22:52:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B3DC1F000D9;
	Wed, 23 Dec 2026 22:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798066367;
	bh=rzc27wDK8cdxv/Bwm/8MBUfJmCbUu62sO88Qa/vPGf0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kh0UXSJCt1CNP+9/jtIn66kD5LuREzDTUOO1FMQnQTuRUcRsmL7AjNXTRP102Hb7u
	 onKtQTPaMsLnLQDCHsDhX4LDMSet5qWtFW4qjh4OwDUgstBC6txRT0sdU+RnHesAtm
	 t2di8oFKxNqVqFWxv/DEXDMntK1UtR8MpFGoy2b9cr+qHgWAEBQ5+fny8Dpb2EyyrF
	 wC3OryV3LEF6S0unCPIEqKQzc2kNu8j6ZtRMTmo8bakn0OaJxJON7JVHr8QumitMP7
	 f028+SAbAxofRGDni6F+HOp2cZg4YIyQ3dxtx8En1TRiGMQ5DVcNoTkXayXSDAJ2+M
	 lehp94XMPdbJA==
Date: Wed, 23 Dec 2026 22:52:43 +0000
From: Conor Dooley <conor@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Shravan Chippa <shravan.chippa@microchip.com>,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Rob Herring <robh@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Conor Dooley <conor.dooley@microchip.com>,
	Alexandre Ghiti <alex@ghiti.fr>, devicetree@vger.kernel.org,
	Albert Ou <aou@eecs.berkeley.edu>, linux-riscv@lists.infradead.org,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Daire McNamara <daire.mcnamara@microchip.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: riscv: microchip: document Motor
 Control Kit
Message-ID: <20261223-translate-dreadlock-a6a43ecc6154@spud>
References: <20261221060409.1448973-1-shravan.chippa@microchip.com>
 <20261221060409.1448973-2-shravan.chippa@microchip.com>
 <20261223-skinny-golden-leopard-dcfb12@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261223-skinny-golden-leopard-dcfb12@quoll>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============1300128589257740387=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1300128589257740387==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="FPPbULttv8pffghH"
Content-Disposition: inline

--FPPbULttv8pffghH
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 09:47:57AM +0100, Krzysztof Kozlowski wrote:
>=20
> On Mon, 21 Dec 2026 11:34:08 +0530, Shravan Chippa wrote:
> > Document the PolarFire SoC Motor Control Kit base board (RTL v2601)
> > with the "microchip,mpfs-motor-control-kit-base-rtl-v2601" compatible,
> > built on the MPFS095 SoM ("microchip,mpfs095-som").
> >=20
> > Signed-off-by: Shravan Chippa <shravan.chippa@microchip.com>
> > ---
> >  Documentation/devicetree/bindings/riscv/microchip.yaml | 6 ++++++
> >  1 file changed, 6 insertions(+)
> >=20
>=20
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

FWIW, you can just ignore anything for this file, since I am the
applicator. I just don't provide acks cos then b4 picks them up and it
looks wrong to have me ack and apply something.

--FPPbULttv8pffghH
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayxQuwAKCRB4tDGHoIJi
0jJQAQCIUJtmnWzJRD6SxhMjoD9mbyQMZa+MmwOM9UG/aju/lQD8CJZ+6yTxTUNm
hYPxuA8nzUHffoTb/rTckHBlQH+6RgA=
=rE3S
-----END PGP SIGNATURE-----

--FPPbULttv8pffghH--


--===============1300128589257740387==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============1300128589257740387==--

