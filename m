Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87286606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 18:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yqU8vDYy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3VTbnXE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hUH/AKo3RMLi8iq2n6TBcXEEc/9hQkBFY8uxFDhI1O8=; b=yqU8vDYyDfkRcWvqhE4wDwYkRY
	WLZlpVraBKtyAoeqxS457KngG+ej39ATOMtkajrZQO5wYV7UK24Orj7SRVNMrj1tYsWhbQVxTIXmb
	58TDx8+vzWQ4P0x7paPPs++wT5jgBbJKG7DxATa+ZFKUE83UdBsUnOtqV5o+Lip9Ngo7DtGJH9Wwk
	0jObF7acZHKslAXMjvrzeQ8V3YS9DIHUD6CQr6gGLaG2PhKIX+fUnnDah4+eC3E/sGqkI2r1F7Oow
	XOMOMwebkY7Pzcrccb2NXlfUkFrTa2Q1eKWmz+5Z3FAgpwIgz5uwBQlx7+YFa+dtwIkAvzIYpe2Lc
	bJa4U2Gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xic3n-00000004QpM-0Y1c;
	Tue, 29 Dec 2026 18:36:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xic3l-00000004Qp2-3mbf
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 18:36:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3F98741479;
	Tue, 29 Dec 2026 18:36:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 525671F000DA;
	Tue, 29 Dec 2026 18:36:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798569393;
	bh=9GqYjP+//lU/5tUV9JnJs1aaA6wQvLvDo+64QygKaJk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K3VTbnXEMPjzZLJaRnsvsS+/ANBegr1imldqrm8+3PtVGtJYzlnEKlICsaSTwUZRm
	 HRQM9I7hSFH9Hy/D0wj/SS5o4HP6HqIh9pIhhO4U6CdTltz5uRYysiPyqBdQ7oSqTM
	 eixYgG/iVXAfjxOmyuEXbn180WBeJlwn7gUo+C316m/yEqIOWcL71D/PiMab/RSMpK
	 T/n00y0Dau1V01cOeUTQ2c3+do6glsRUH9yqWJ7L/yZ6CRO/t3z5zqxXAnkoKRg0Kz
	 qFYDndLG7k8ezZhaEmtg1CMW/NDg2HJuyY7XwCQ2aimF5cqWjY1AZgiAN67H42/KVn
	 9Ri7wFMfxxuuw==
Date: Tue, 29 Dec 2026 18:36:26 +0000
From: Conor Dooley <conor@kernel.org>
To: Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Andi Shyti <andi.shyti@kernel.org>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Mervyn Pretorius <mervynpretorius.oss@gmail.com>,
	"linux-i2c@vger.kernel.org" <linux-i2c@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>,
	Min Lin <linmin@eswincomputing.com>, Arnd Bergmann <arnd@arndb.de>,
	Yulin Lu <luyulin@eswincomputing.com>,
	"samuel.holland" <samuel.holland@sifive.com>,
	Darshan Prajapati <darshan.prajapati@einfochips.com>,
	Pritesh Patel <pritesh.patel@einfochips.com>
Subject: Re: [PATCH v6 0/7] riscv: eswin: eic7700: Add support for clocks,
 resets, pinctrl, HSP bus, I2C and watchdog
Message-ID: <20261229-versus-eligible-eed8aedd65c4@spud>
References: <20261201112641.493136-1-pinkesh.vaghela@einfochips.com>
 <BY5PR04MB70257E7C60C64FA0D2A77F598321A@BY5PR04MB7025.namprd04.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <BY5PR04MB70257E7C60C64FA0D2A77F598321A@BY5PR04MB7025.namprd04.prod.outlook.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============2185722942723840644=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2185722942723840644==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="rEpb+5jd0xqQdyMU"
Content-Disposition: inline

--rEpb+5jd0xqQdyMU
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 10:46:00AM +0000, Pinkesh Vaghela wrote:
> Hi Arnd, Conor,
>=20
> We have not received any further review comments on v6.
> The only cross-subsystem patch (5/7, I2C binding) carries Acks from
> Conor, Mika and Andi; the remaining patches touch only
> arch/riscv/boot/dts/eswin/, which we maintain per MAINTAINERS.
>=20
> Since this would be our first pull request, could you please clarify:
> 1. Is anything else required from our side before sending it?

Not that I can think of.
I think we are still in the merge window (xmas has me addled) so you
can send a PR, but it won't be dealt with until after the window has
closed.

> 2. Should our tree be added to linux-next first?

Please!

> 3. Any requirements for the signing key (kernel.org keyring / web of
>     trust) we should sort out beforehand?

I don't think so, but Arnd would know more.

> 4. Whom should we submit the pull request?

It says ARM and ARM64, but also covers RISC-V and some other stuff too:

ARM AND ARM64 SoC SUB-ARCHITECTURES (COMMON PARTS)
M:	Arnd Bergmann <arnd@arndb.de>
M:	Krzysztof Kozlowski <krzk@kernel.org>
M:	Alexandre Belloni <alexandre.belloni@bootlin.com>
M:	Linus Walleij <linus.walleij@linaro.org>
R:	Drew Fustini <fustini@kernel.org>

L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)

But I never CC linux-arm-kernel, just the soc list.

L:	soc@lists.linux.dev
S:	Maintained
P:	Documentation/process/maintainer-soc.rst
C:	irc://irc.libera.chat/armlinux
T:	git git://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git
F:	Documentation/process/maintainer-soc*.rst
F:	arch/arm/boot/dts/Makefile
F:	arch/arm64/boot/dts/Makefile

Hope that helps,
Conor.

>=20
> Regards,
> Pinkesh
>=20
> > -----Original Message-----
> > From: Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>
> > Sent: Tuesday, December 1, 2026 4:57 PM
> > To: Rob Herring <robh@kernel.org>; Krzysztof Kozlowski
> > <krzk+dt@kernel.org>; Conor Dooley <conor+dt@kernel.org>; Paul Walmsley
> > <pjw@kernel.org>; Palmer Dabbelt <palmer@dabbelt.com>; Albert Ou
> > <aou@eecs.berkeley.edu>; Alexandre Ghiti <alex@ghiti.fr>; Andi Shyti
> > <andi.shyti@kernel.org>; Mika Westerberg
> > <mika.westerberg@linux.intel.com>; Mervyn Pretorius
> > <mervynpretorius.oss@gmail.com>; linux-i2c@vger.kernel.org;
> > devicetree@vger.kernel.org; linux-kernel@vger.kernel.org; linux-
> > riscv@lists.infradead.org; Min Lin <linmin@eswincomputing.com>
> > Cc: Yulin Lu <luyulin@eswincomputing.com>; samuel.holland
> > <samuel.holland@sifive.com>; Darshan Prajapati
> > <darshan.prajapati@einfochips.com>; Pinkesh Vaghela
> > <pinkesh.vaghela@einfochips.com>; Pritesh Patel
> > <pritesh.patel@einfochips.com>
> > Subject: [PATCH v6 0/7] riscv: eswin: eic7700: Add support for clocks, =
resets,
> > pinctrl, HSP bus, I2C and watchdog
> >
> > Changes in v6:
> > - Rebased the patches to master branch of linux-next tree having
> >   latest tag: next-20261130.
> > - Patch 3/7: include eic7700-pinctrl.dtsi from eic7700.dtsi (instead of
> >   from the board dts) so the SoC dtsi is self-contained, since the I2C
> >   nodes reference pin states defined there. Also remove
> >   eic7700-pinctrl.dtsi from board dts file.
> > - Removed stray new line after aon_i2c1 node in SoC dtsi file.
> > - Added "Tested-by" tag of "Mervyn Pretorius" for Patch 1, 2, 4 and 7.
> > - Link to v5:
> > https://lore.k/
> > ernel.org%2Fall%2F20261015125454.1381941-1-
> > pinkesh.vaghela%40einfochips.com%2F&data=3D05%7C02%7Cpinkesh.vaghela%
> > 40einfochips.com%7Cc926a153cebf42482a7608df4f9dfaab%7C0beb0c359cbb
> > 4feb99e5589e415c7944%7C1%7C0%7C639317212095797036%7CUnknown%7
> > CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJ
> > XaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3DQF
> > RR3H0Sk2M2iogvmW6Pz5Tr%2BdctbhJBcQMM3oYHlbw%3D&reserved=3D0
> >
> > Pinkesh Vaghela (1):
> >   riscv: dts: eswin: add hsp bus node
> >
> > Pritesh Patel (5):
> >   riscv: dts: eswin: add reset generator for EIC7700 SoC
> >   riscv: dts: eswin: add clock generator for EIC7700 SoC
> >   dt-bindings: i2c: dw: add ESWIN EIC7700 SoC I2C controller
> >   riscv: dts: eswin: add I2C controller support
> >   riscv: dts: eswin: add watchdog support
> >
> > Yulin Lu (1):
> >   riscv: dts: eswin: eic7700: add pinctrl support
> >
> >  .../bindings/i2c/snps,designware-i2c.yaml     |    1 +
> >  .../dts/eswin/eic7700-hifive-premier-p550.dts |   90 ++
> >  .../riscv/boot/dts/eswin/eic7700-pinctrl.dtsi | 1065 +++++++++++++++++
> >  arch/riscv/boot/dts/eswin/eic7700.dtsi        |  256 ++++
> >  4 files changed, 1412 insertions(+)
> >  create mode 100644 arch/riscv/boot/dts/eswin/eic7700-pinctrl.dtsi
> >
> > --
> > 2.34.1
>=20

--rEpb+5jd0xqQdyMU
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCazP9pwAKCRB4tDGHoIJi
0hIvAQDWcFAx+1umH+Fif2DOqqal7RMZ1YUzYDLaJgcyeYbowAEAs2YMH8gZvMFV
VxaOy9l5wUVgp4XIuLJ00YimlIE2WQg=
=fk1P
-----END PGP SIGNATURE-----

--rEpb+5jd0xqQdyMU--


--===============2185722942723840644==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============2185722942723840644==--

