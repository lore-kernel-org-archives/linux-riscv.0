Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F336606A32F
	for <linux-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 21:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NxL8IhO1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bohe/zG0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ebu8weO3MjBPJ+ANPddxc4f8gAM6vU0tHG1S555M218=; b=NxL8IhO1yrwSJ+c2B8SAG9+SWb
	gg7vGEGfEhBErhx/MIg+jgEAquQQqV9rKaXN1IRFkLeslMpfFikmtxDePzsXSaZEHAgeLFe1jr6Rc
	YPj/VtznOn0Eq8FIgrDgvOR4hg3VfqDZYYR8D7QNj3F/fDdCJzr4w5cOQ50lNeMf7p+8B+UqqywEW
	2jdyLtxB6L1leFjljCrm+0x+JPitGTBEGxNgWQ5CbwJ7Uo4v+KPWTfuPg5eGoJNYkU9xIRI4ZVIFY
	lOSeti9fa2WiQfMsyXjeMvs5kcEB2S2TJJjcFNgxIBOIJcjjkCOOSgf7Il8djQqMzEQsxo4XEKNq2
	6C6B3FMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf1vd-00000005LHD-3TMe;
	Sat, 19 Dec 2026 21:25:21 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf1va-00000005LGQ-1ahV
	for linux-riscv@lists.infradead.org;
	Sat, 19 Dec 2026 21:25:20 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so26298475e9.3
        for <linux-riscv@lists.infradead.org>; Sat, 19 Dec 2026 13:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797715516; x=1798320316; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1pdrj2d+Vag4aV7KPCn3y79gZ4HCbfNvg2vP9FcnMeI=;
        b=bohe/zG02H1QWM+Ac96VGn8/FrFzhRhpFtNKzcmnwYnv4413UzWg19J06BxknmEcN3
         gle2ySqIPxt/IvZGXHYG6wDwZJ5rvFpugwnzL8PxqpKxPe7h76lFgaU3BYPRdS8sCSK8
         1tv1fdQaKuCb0bECqDDBjOyHkumvOXKurcZ+ru9byFfkQxXY2FGTxjVGwMrVRH8ev7VB
         50XKQIiQyW1IUkRlpha9ARXEBUugP9T/lGxFXpwXQmDV8ZS6nFJIhHdvd5WtNnDZV5EK
         Ns2MJ1qBqeALR9TwW8PGzipweoW2foWeVlNMjDBOCmeOOoOsaQ2I95P5VKxDLgIJ67zc
         WXVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715516; x=1798320316;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1pdrj2d+Vag4aV7KPCn3y79gZ4HCbfNvg2vP9FcnMeI=;
        b=Fy1zb2j/W3VOfomaT5F8IqpFUGkIPAnP52RzbxViLRSBUTRvWTbyTJmSQ6/lkoqME+
         +U0D9FA/DQ6mGg8+qa6ZL6gAnWAxDfGRpMIvII/FPnm6ZOzDn4ycylGOxx97k5EuEJwK
         4Wa7lb/UQr07HdMbt5D/FqT+2COJ7AKrOi6lfMu1wNxyZj6mTf3BLmEXQONulBt4XLdB
         Ne09cHqT6U0yMc6WofUGZoyFfWb3tDmbeiItetd/X6nafEXvpwPUcpJQx/SkFutrP73J
         HBmik1qdEWmqigZ8P+Dh2JWCazsXgcxfBYTAbTZLHRU+tl+QgiJcwNjgKcY8EcJzqWjC
         qHEA==
X-Forwarded-Encrypted: i=1; AL+hErEYQAnWJzPrS3lBZ2ggedGL3L/Gakp0sBwUhITKVyFf9WqwhcRC616ddlTRW+17+OcY6DfP79b5BsfdKQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFbD3iF/VZ+sAyMOXp080TjYcKd6oxW1fPYadfDLoc1hGGX3Ov+
	8ZCBXQT0YIrbKvWFibCQxYSYIIeGSPpHyC8bzjmrkqzlEGJX1A/FrO0werdCp0X4z54=
X-Gm-Gg: AZFdTZdK7Sxc1UC+iBvOPwDGoPF0TBTwC+D0+Psh2IAB//ceVt942N8h20L6kJ4l/Nz
	XGsjOmE06ejfgi+52g5SHBQfFPxZcn9s91WTE3XX2A39rcQZcO0NLWXSrAwW8PpfSwEenquRczr
	F7igoDwSU76ED9m1TvsqcdFnfSMwx6pzdW/cPyGwsbwueON7Q/FhyDafRkJKKnAfUpH6QnectS6
	EKY1f0YCz+/V0avP+z3LCGiXlu7LYmyA2uEE5n5IxYVlBSqbm3QuvBMGPk4G2YGZ1WkAEZbYNf0
	0HxdJkvs9gFz+365lrRT0jf584rnv18uaJcUr4cFo58BZLXGiErobhB6aiX4QnlrduRSpcfFKXJ
	aYd+xQX8iUrNAMXGewfka4yKh7zqQpvifI2W1lLKdRDB5XBlHC053t/NE3Vi55Ul7gyXHpe2fAZ
	lqqYtwi9QIcYn8mHSSnuJfI61/LSmy4G4w09iVgo5WEGTdrVVY+3llLf7yt5yZ59PH4IWWTbn+I
	+YenSqh5A/nNgL4X90F3jppk3kZSXVi+2Eo7fwa4OE3CyWH4jPWyCtlsXD5cQbaI/+De817MeUo
	veUi3gqyQ5b2mgnHmKV6AD1M1DMTVG3J24J3P0nENie2hgbAr6Q2Wn0=
X-Received: by 2002:a05:600c:3e0f:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bdb256ee77mr45135735e9.27.1797715516216;
        Sat, 19 Dec 2026 13:25:16 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09e25sm5892317f8f.7.2026.12.19.13.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:25:14 -0800 (PST)
Date: Sat, 19 Dec 2026 22:25:12 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>, 
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Anup Patel <anup@brainfault.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Atish Patra <atish.patra@linux.dev>, Alexandre Ghiti <alex@ghiti.fr>, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, regressions@lists.linux.dev, 
	linux-next@vger.kernel.org, Nathan Chancellor <nathan@kernel.org>
Subject: Re: [REGRESSION, next] build failure in commit 664c6a508d93
Message-ID: <aybyQT_cgnMCVjXZ@monoceros>
References: <ayaW_d8BYlI9X970@monoceros>
 <cdad483b-fbde-48ea-8550-bae5194543a1@leemhuis.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <cdad483b-fbde-48ea-8550-bae5194543a1@leemhuis.info>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_132518_860236_2F9055FC 
X-CRM114-Status: GOOD (  19.14  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============2454981173632696035=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============2454981173632696035==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="6ymlnkw57dkllogx"
Content-Disposition: inline


--6ymlnkw57dkllogx
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [REGRESSION, next] build failure in commit 664c6a508d93
MIME-Version: 1.0

Hi Thorsten,

On Sat, Dec 19, 2026 at 07:26:20PM +0100, Thorsten Leemhuis wrote:
> On 19.12.26 15:49, Uwe Kleine-K=C3=B6nig wrote:
> > starting with commit next-20261218~57^2~1 =3D 664c6a508d93 ("RISC-V: KV=
M:
> > Introduce gstage TLB flush and yield callbacks") (which is also in
> > next-20261217) a build failure is introduced for an ARCH=3Driscv allmod=
config build:
> >=20
> >   CC [M]  arch/riscv/kvm/mmu.o
> > arch/riscv/kvm/mmu.c: In function =E2=80=98kvm_arch_flush_shadow_memslo=
t=E2=80=99:
> > arch/riscv/kvm/mmu.c:210:14: error: unused variable =E2=80=98flush=E2=
=80=99 [-Werror=3Dunused-variable]
> >   210 |         bool flush;
> >       |              ^~~~~
> >=20
> > #regzbot introduced: 664c6a508d930cafd9d3c7d7d63d693eed30a180
>=20
> FWIW, there was an earlier report:
> https://lore.kernel.org/all/20261217183907.GA599975@ax162/

Ah, Nathan was more successfull in identifying the thread. (But that's a
bit strange though, the offending commit has "Author: Anup Patel" while
the patch in that thread is "From: Kyle Zeng" and has a Fixes line and
more people involved in the S-o-b chain. =F0=9F=A4=B7)

Thanks for identifying the duplicate.

It would be great if the commit log referenced the mail thread where it
originated.

> And Anup Patel afaics provided a rough patch for it here:
> https://lore.kernel.org/all/20261217183907.GA599975@ax162/
>=20
> Ciao, Thorsten
>=20
> #regzbot dup: https://lore.kernel.org/all/20261217183907.GA599975@ax162/
> #regzbot monitor: https://lore.kernel.org/all/20261217183907.GA599975@ax1=
62/
>=20
> > The commit originates from
> >=20
> > 	https://github.com/kvm-riscv/linux.git riscv_kvm_next
> >=20
> > and as of now is still in that branch.

And additionally that commit is part of
https://lore.kernel.org/all/CAAhSdy2LKvkjQ1ZjpsYQvNLbFZriboQfG5VwbOLGJZLBQ0=
eMyQ@mail.gmail.com/,
i.e. the KVM/riscv pull request by Anup to Paolo.

I'm surprised that a patch that makes a riscv allmodconfig build fail
makes it that far.

Best regards
Uwe

--6ymlnkw57dkllogx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsm9jYACgkQj4D7WH0S
/k6AzAf9FPxTHiVOwM3ErhEfp0M+G3sjuRkUehn+OgdVLfE+1HCkZwphpENeulq3
ZZqg5pDpfytI8/6M0kloAxcWEqD5tLTcmJ24gAJoqgnrhjvN7BDofHOW4OuMSifl
v6MfwswqwUIop8ozsGjZ7bQ1n497nN97BI1dlJ/Bn/dqRrjDgalVN9ojlrO38C1e
cn18GTY/Gr0tjdbUeKRCkGScVljLqsNTbw6xME8krmF0sY/knQMUbZ5BBQXPdz9u
5joaapm7DSxDNep7RvQ84/Zn7+7rTE7XAFJ3slkSyQcCL8QrArT4KMX4iCKAdNR1
FNJ0LKo9zyx5gWaDKPRB6VlyQrs+LQ==
=17zh
-----END PGP SIGNATURE-----

--6ymlnkw57dkllogx--


--===============2454981173632696035==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============2454981173632696035==--

