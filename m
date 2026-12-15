Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3173606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 21:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VfkBJ/l6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWSHgo39
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r4iMXaTEgUKmmwYgIwEzTtQisYZPWWYcCQCQNPX9yX4=; b=VfkBJ/l60kIWb/4wh8+iHerFVV
	wi2J+F/7zN3igGZ79HpckZ2AQSXZUF0f8vK7mZsPdj3EeZnD+4JarC9YeMxdNmLV5QLFtudFnOXTa
	uZzvUWDVMWVbTjJtdozBxvScvn+oCKUgRKlHvj7grsRVGy+sGwaOJHMwr45R9Pcyo91fEDMuvt/ML
	LNhrODGWBX8oBKo5vV1Lf/5rVxC6YwUZCHzBez+YH+w03WNZGtXA3LjjdGOCzOUjeGvXOU0MN4GbG
	E79tC+3ppNS9mc3WHH7d7dVrdoz5E6AODvUT/3y30PYI2xlKLTx6qTgXNBichTiROeJ+6/UR1k2E1
	808Lt3Mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdaCQ-0000000BfMP-0A4a;
	Tue, 15 Dec 2026 21:36:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdaCO-0000000BfMJ-1iTE
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 21:36:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0F5064421E;
	Tue, 15 Dec 2026 21:36:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620661F00936;
	Tue, 15 Dec 2026 21:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797370599;
	bh=fcrhQjg5C+TCeSuanQdyjrYJGf8GomylpPGkuuiw1xU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VWSHgo39AZTe65SOa7BQa2QGM5FpKvfbjAtbF7y73XbrMVPzHw8HBitxUF5LNTUEK
	 06aJLLYNQZvwzMQK+FS8Uz610tbnMaFkpcNPfxb6uqxA/Vyc3AP8COibJz51KV9nVv
	 uhq1WF5z7/BWteABc5hZMwHdS4QueiUahz90x9T9+N/Ejuuwr/kLmLodFlNs3Rrrmz
	 S9yZRrnIoqPiT5ewGm5ekJ7RtVD2EzPBTUYYYHuaywbgXywFVQR5/npjyMnBTActgw
	 z/Ax+kwLNl44+d4YruXAf8V8RxTxJujQGwJpXVYj6WMHZ883ZhlbTdfJewtpxI6qzh
	 it+OAVCG9iosQ==
Date: Tue, 15 Dec 2026 13:36:38 -0800
From: Drew Fustini <fustini@kernel.org>
To: Conor Dooley <conor@kernel.org>
Cc: Adrien Ricciardi <aricciardi@baylibre.com>,
	Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>,
	Atish Patra <atish.patra@linux.dev>,
	Babu Moger <babu.moger@amd.com>, Ben Horgan <ben.horgan@arm.com>,
	Borislav Petkov <bp@alien8.de>, Chen Pei <cp0613@linux.alibaba.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Dave Martin <Dave.Martin@arm.com>, Fenghua Yu <fenghuay@nvidia.com>,
	Gong Shuai <gong.shuai@sanechips.com.cn>,
	Gong Shuai <gsh517@gmail.com>, guo.wenjia23@zte.com.cn,
	James Morse <james.morse@arm.com>,
	Kornel =?utf-8?Q?Dul=C4=99ba?= <mindal@semihalf.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, liu.qingtao2@zte.com.cn,
	Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
	Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
	Peter Newman <peternewman@google.com>,
	Radim =?utf-8?B?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>,
	Reinette Chatre <reinette.chatre@intel.com>,
	Rob Herring <robh@kernel.org>,
	Samuel Holland <samuel.holland@sifive.com>,
	Sunil V L <sunilvl@oss.qualcomm.com>,
	Tony Luck <tony.luck@intel.com>, Weiwei Li <liwei1518@gmail.com>,
	yunhui cui <cuiyunhui@bytedance.com>,
	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
	Zeng Heng <zengheng@picoheart.com>, linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org, x86@kernel.org,
	devicetree@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v14 4/5] dt-bindings: cache: Add Tenstorrent Ascalon
 Shared Cache
Message-ID: <ayGy5sTHQ79Zw/6l@x1>
References: <20261211-dfustini-atl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org>
 <20261211-dfustini-atl-sc-cbqri-dt-v14-4-bd3fd85c9eff@kernel.org>
 <20261215-retention-facedown-b0aad6edddcb@spud>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261215-retention-facedown-b0aad6edddcb@spud>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============8747450577620382775=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============8747450577620382775==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="jAKVZMZLk9+myYTL"
Content-Disposition: inline


--jAKVZMZLk9+myYTL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 05:44:56PM +0000, Conor Dooley wrote:
> On Fri, Dec 11, 2026 at 07:13:19PM -0800, Drew Fustini (Tenstorrent) wrot=
e:
> > Document the Tenstorrent Ascalon Shared Cache, the L2 cache shared by
> > harts in an Ascalon cluster. Its register space contains a RISC-V CBQRI
> > capacity controller, so the cache node carries the registers and lists
> > riscv,cbqri-capacity-controller after its own compatible.
> >=20
> > Describe the properties that CBQRI controllers have in common in
> > riscv,cbqri.yaml for device bindings to reference. These are the reg
> > entry named cbqri, riscv,cbqri-rcid and riscv,cbqri-mcid.
> >=20
> > Co-developed-by: Adrien Ricciardi <aricciardi@baylibre.com>
> > Signed-off-by: Adrien Ricciardi <aricciardi@baylibre.com>
> > Signed-off-by: Drew Fustini (Tenstorrent) <fustini@kernel.org>
> > ---
> > Dropped the Reviewed-by tags from Conor and Zeng Heng in v14,
> > since the binding was reworked.
> > ---
>=20
> >  .../cache/tenstorrent,ascalon-shared-cache.yaml    | 76 ++++++++++++++=
++++++++
>=20
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
>=20
> > +additionalProperties: true
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 1ba75a57c77b..f1f65bf15f57 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -24137,6 +24137,8 @@ M:	Drew Fustini <fustini@kernel.org>
> >  R:	yunhui cui <cuiyunhui@bytedance.com>
> >  L:	linux-riscv@lists.infradead.org
> >  S:	Supported
> > +F:	Documentation/devicetree/bindings/cache/tenstorrent,ascalon-shared-=
cache.yaml
>=20
> Putting this in here seems a bit odd, probably should go with ascalon
> support rather than what I assume is the cqbri entry, but I can see a
> world where this makes sense too.

I see your point. I'll change it if I send another rev.

Thanks,
Drew

--jAKVZMZLk9+myYTL
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQSy8G7QpEpV9aCf6Lbb7CzD2SixDAUCayGy4gAKCRDb7CzD2Six
DIi5AQC9tSwg5SyzOSAf2QQvkTo+X74Al/PX8dDNt0bTAWgbQAEA4e2/hXWkc40L
n7FhJnSmqIB7JbPVGGX1PNBhb7FJ8w4=
=+Rg2
-----END PGP SIGNATURE-----

--jAKVZMZLk9+myYTL--


--===============8747450577620382775==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============8747450577620382775==--

