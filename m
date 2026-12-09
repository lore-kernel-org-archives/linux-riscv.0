Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04294606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 18:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LfqRt+XR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/retfh0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lblMSUHjKNvJDImLNa5cfBQuS6jx/1GWMeC3wnUlSuI=; b=LfqRt+XRoZ6dayl2rsBKVK15zn
	fn8chKXtMHd2giAk6EaE/klprSsS4nUy43ceZsCTU39IoHnSKWh5iwp/Wg+uH762chqiKbvK0+0QN
	FG5b1IiRyHpYt6MU5v0w5HemFadFQwA8rYvhQSWuBKbJz3/acmVVqz+SONtD2kUc+BmwcIAcYkXKv
	qF+gGDJw3V0YxPzk+Y8FVBOg4iypT77TdjMIlrwsvExJwnEK+B++7p/w6O9JzBRfAv3kDPMERPqF3
	NLPzz5qXdj09szykFvZI2qlS9yicQssqUBcrsXmWZbocu7Q7Q8CTCHXl25Tr+8EyYEkFRukL2SiH3
	MIhtn3TQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMMa-0000000CxnF-2ual;
	Wed, 09 Dec 2026 18:26:00 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMMY-0000000Cxmu-2bip
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 18:25:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 946786119F;
	Wed,  9 Dec 2026 18:25:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCBA41F0092B;
	Wed,  9 Dec 2026 18:25:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840757;
	bh=lfnrMl7/NaqQbymiDWvdCF0wDKtrfPlti5RlIjpq7mg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=U/retfh0cwsIUtAqrrpu8HmiIJXuNev4rcNy3YHsgIUVtiFtCdXX15njJytn6h8yo
	 haRifziz+SplkTJsSDQtwzIrRUbhZ67MNOwtLBbioq/czRU2nweoSGxAcMx8mpANSn
	 mI1NBckVxckktgFpfUcrDCy0+fZjRzUNdMAOgJcn4d/vi216QApdi4AW7YYZTuzasS
	 oicwmDMIkg5jHnhBYlltKtiky0ydFVdjUTWGphDlLwvepJd57YK/KLhb6v3kxOl/QO
	 o4IwoFtZejL9z+XzkvfCw09mEv2g+25llyW/f5VOqTBWS+SryKX6jxWb1uqucdOoSQ
	 eoCXh0C0FLVUw==
Date: Wed, 9 Dec 2026 18:25:51 +0000
From: Conor Dooley <conor@kernel.org>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Subject: Re: [PATCH v6 1/5] dt-bindings: timer: Add SpacemiT K1 timer
Message-ID: <20261209-vocally-arson-7227313d4f1e@spud>
References: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
 <20261209-spacemit-soc-timer-v6-1-88c540359468@linux.spacemit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261209-spacemit-soc-timer-v6-1-88c540359468@linux.spacemit.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, devicetree@vger.kernel.org, Daniel Lezcano <daniel.lezcano@kernel.org>, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, Palmer Dabbelt <palmer@dabbelt.com>, Thomas Gleixner <tglx@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, Yixun Lan <dlan@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, spacemit@lists.linux.dev, Paul Walmsley <pjw@kernel.org>, Iker Pedrosa <ikerpedrosam@gmail.com>
Content-Type: multipart/mixed; boundary="===============7017498138041807708=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7017498138041807708==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="lp1xlPk6FFbavRNY"
Content-Disposition: inline

--lp1xlPk6FFbavRNY
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 06:12:45AM +0000, Troy Mitchell wrote:
> The SpacemiT timer block provides three 32-bit counters with identical
> registers, each with three match comparators and an interrupt output.
> Describe its register range, counter selection, interrupt, functional
> and bus clocks, and reset.
>=20
> Each counter has its own interrupt output, and the three match
> comparators of a counter share it. Let a node select the counter it uses
> with spacemit,counter, so the node has exactly one interrupt. K1 and K3
> use counter 0.
>=20
> K3 uses the same register interface, so describe its timer with a
> SoC-specific compatible followed by the K1 fallback.
>=20
> Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
> Reviewed-by: Anand Moon <linux.amoon@gmail.com>
> Signed-off-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>

Sashiko comments seem to have merit?
pw-bot: changes-requested

--lp1xlPk6FFbavRNY
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmdLwAKCRB4tDGHoIJi
0uJPAQC0GEZL6NrOUewfny1NJgAmOO2oJABVYnJi0PdMsft4fwEAhd0R3Zc4ZHjk
LtNWrGMiYQYCvFNHdWqf2tuhz9rzgAg=
=YuW2
-----END PGP SIGNATURE-----

--lp1xlPk6FFbavRNY--


--===============7017498138041807708==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============7017498138041807708==--

