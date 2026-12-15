Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83CE8606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 17:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PEtPiQhv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWcEmo5D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GQzV5i59NJGVeCXiyCOk5g24c0PyqR/jK7Tti4lyA9U=; b=PEtPiQhvJzWFkZTGN5k5dJkv8H
	70/XmLjURSc1+eP8WRPGlJHT9kVwCfXqSSZFYV9+q3S9qkTHdUThRrob+JMpYnvE0+x5SoCnXkw1O
	icCvWC46G2y71LF5jXI3ntL7Xp0Eyo8OL/Rf1Hee83u5Sv5+O5XMSOKP9xymjoRprSvd7lydWU4uT
	Gz6Rqe1uILDBItkhlrFMvpsgZV1io7gnS5kjYYMqXRBeRkevpMSZM+rp81ugD6S61zavx+y9KGxLv
	GNYh92BEimRCaVq2yarZ7QDj7hTTJ1POpQY4Dcc4zuHdJ1jsohPzJVuPts2VcO4YVepJNlZQ4Kgce
	xZKF4UTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWaK-0000000BKQ5-3Bq4;
	Tue, 15 Dec 2026 17:45:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWaJ-0000000BKPs-2HVy
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 17:45:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7F09B625E5;
	Tue, 15 Dec 2026 17:45:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 838ED1F00936;
	Tue, 15 Dec 2026 17:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356706;
	bh=7CsXq29WranA6HTKqPggckjaVP/JDNqFw+E56oaNNoQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iWcEmo5DL09qlOLZYMX8aefK3ofQou9LVWsvKCpyEiM0LbFydbD67r1FZG19duIZ3
	 RSN2a7/CxqF9z42UYa/U2Zmep44PidAudoszp6M2xHzqvaYsfsRaomNHRnFjXK1OR3
	 hF0VbZov9vLa5st0TaS35QcC5jYqKGYz1YaozzVvYP146hDPgsvnVpbmvwtFVnYute
	 1xktMbClizznkTV0u1YKXv7sIeUfNb5i6S8x4KnExbc9C4GyXj7znRb615wCOCV6Q6
	 09wF1yRDxYk3GpYSc/92XwZzvg/3tKyuvmuh02QtOQUbe7hpQdX/sXls6ibSeMK9fM
	 9RVWXbXEe98xQ==
Date: Tue, 15 Dec 2026 17:44:56 +0000
From: Conor Dooley <conor@kernel.org>
To: "Drew Fustini (Tenstorrent)" <fustini@kernel.org>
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
Message-ID: <20261215-retention-facedown-b0aad6edddcb@spud>
References: <20261211-dfustini-atl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org>
 <20261211-dfustini-atl-sc-cbqri-dt-v14-4-bd3fd85c9eff@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261211-dfustini-atl-sc-cbqri-dt-v14-4-bd3fd85c9eff@kernel.org>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============6233505564473906542=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6233505564473906542==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="inCup7wzTF8BmfDy"
Content-Disposition: inline

--inCup7wzTF8BmfDy
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 07:13:19PM -0800, Drew Fustini (Tenstorrent) wrote:
> Document the Tenstorrent Ascalon Shared Cache, the L2 cache shared by
> harts in an Ascalon cluster. Its register space contains a RISC-V CBQRI
> capacity controller, so the cache node carries the registers and lists
> riscv,cbqri-capacity-controller after its own compatible.
>=20
> Describe the properties that CBQRI controllers have in common in
> riscv,cbqri.yaml for device bindings to reference. These are the reg
> entry named cbqri, riscv,cbqri-rcid and riscv,cbqri-mcid.
>=20
> Co-developed-by: Adrien Ricciardi <aricciardi@baylibre.com>
> Signed-off-by: Adrien Ricciardi <aricciardi@baylibre.com>
> Signed-off-by: Drew Fustini (Tenstorrent) <fustini@kernel.org>
> ---
> Dropped the Reviewed-by tags from Conor and Zeng Heng in v14,
> since the binding was reworked.
> ---

>  .../cache/tenstorrent,ascalon-shared-cache.yaml    | 76 ++++++++++++++++=
++++++

Acked-by: Conor Dooley <conor.dooley@microchip.com>

> +additionalProperties: true
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 1ba75a57c77b..f1f65bf15f57 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -24137,6 +24137,8 @@ M:	Drew Fustini <fustini@kernel.org>
>  R:	yunhui cui <cuiyunhui@bytedance.com>
>  L:	linux-riscv@lists.infradead.org
>  S:	Supported
> +F:	Documentation/devicetree/bindings/cache/tenstorrent,ascalon-shared-ca=
che.yaml

Putting this in here seems a bit odd, probably should go with ascalon
support rather than what I assume is the cqbri entry, but I can see a
world where this makes sense too.

> +F:	Documentation/devicetree/bindings/riscv/riscv,cbqri.yaml
>  F:	arch/riscv/include/asm/qos.h
>  F:	arch/riscv/include/asm/resctrl.h
>  F:	arch/riscv/kernel/qos.c
>=20
> --=20
> 2.43.0
>=20

--inCup7wzTF8BmfDy
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayF8mAAKCRB4tDGHoIJi
0tBAAP45deZm9kddqTNl8aLZrBYR6axJRr+A/aB5f/wpbsQhagD8DyVnIvq9BARE
+pz/42JMAnnehRb0sJhDgz88s9fEcwg=
=JvOx
-----END PGP SIGNATURE-----

--inCup7wzTF8BmfDy--


--===============6233505564473906542==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============6233505564473906542==--

