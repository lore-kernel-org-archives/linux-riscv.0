Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AD7606A681
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 17:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ChIi22w5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=H8klcSDc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IChcR3/KI9TErpNAxbXWwycKBPOPEmiC6GF33JbmClo=; b=ChIi22w53NxNafNTbrA+X61FxO
	W0az1yQ6pWPZm3uNuMUy5Q5NzVAf3845pZXz1gKEXLYy8igzkiitYTKUmOfMdxnX8Mz9YxYYmTpqB
	DMlLHaIdqxa7iCpyh+0PAGHuipD9QgqQmIc9KlXKcd20s6V7QkPTt8xP8NNE3FYKTMTRJ2EmX3sX8
	BCk2Wk8mvxyvMavkVL1ITQx0lSHgCLDItxCIGPN336t8C3u1K39MMRSCKP1KWotKoXMBL0d6YEXcE
	g/Bkq+AUDuF0U6I7U3EzB4Q6CBufFFTrEYy2j88W98MQWv28yZahu76tnL9lSr4buAPWvz5BqofUz
	XG4WFp9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebQj-00000003F6F-46Fv;
	Fri, 18 Dec 2026 17:07:42 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebQg-00000003F5p-39bl
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 17:07:40 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c56b64846dbso207712866b.1
        for <linux-riscv@lists.infradead.org>; Fri, 18 Dec 2026 09:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797613657; x=1798218457; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e0eFSlztLokx9i6RoUlXZ4fxpxyL1Du8kiVtIJueF+c=;
        b=H8klcSDcGqS0zuefEIJiidVm2gzMYb1QPNLn0w2AT/wcoiG1X84JM5cjTlZfIWgjG8
         XFeaVM3vsBsUeTWBn3CR8sbQn10rwaRXdiIHs7LIssCOHuYZFGYjhIv7SPorELFRE+FK
         xlTKueUTjxNHDuTtlyszbw24KNwA/V1nGAwpPlYiHvXGqndfqL/Eyve0X5IxdBVF81sa
         Yu4co6recAhp7Mpdhjsa52//y1Vy4SXCAf2uVZfzxp2CV4WD1c+6+GsTQDZMT8upC4x/
         TyrHFvgzk+/1VAZb8Pdnq2THAfdx563at0CwtsC0ba9EW8iiTijFiiH2bvz5gFbBNMfl
         lvxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613657; x=1798218457;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e0eFSlztLokx9i6RoUlXZ4fxpxyL1Du8kiVtIJueF+c=;
        b=FeTMxrrrOZI6E0+AcE97E5SzXD1xiKMxtKrxOCTTiHLFoC2pr+bd199lr7ru+S+Ffq
         H0kUFoDAJzhZ9hdYv3eRk1j3Pnz8rds/hmM0MjQ2wxxVP5/Nsye97HA/2t3RXgG7vYSA
         z7fLwQQRH9GNBM7Q8+qXdP4O8ZjTmd5pl/l0c7/NHPfOu+QsSEjywavHuAvG77U1B670
         1NXeYNRibqRfzbzcqx/yLsfEgcrN0hslIIwynmh/iu2/8YIcLkGCnWmeqtpxbj10Qv5z
         VEMcyjBU13UmKWJ1GeClxJyi+UAUUG4dmpwDW1wjrsyWueWgIsvVV4ondYamWLnZ0Ti9
         d9wQ==
X-Forwarded-Encrypted: i=1; AL+hErHEnaubhxqB+0z8pTY1edHXnyrQnb9hZ7oJjePikHUGMqvXRUwY/foQYg+2axX2suO/b3e9GQnwr7Lngw==@lists.infradead.org
X-Gm-Message-State: AB4q+uG9XhPbG9r7vMynIl50vtefFbX21YMlhh32RFHp7s2zzMV+9urm
	NcxgM1PdAjvc770+1S4eBodkZ4uuhB20Su0129Efq3YcuegJQsziaHrzEFN0MmDJUnk=
X-Gm-Gg: AZFdTZdK/07Rgb6qAo2QD/djUxAJmR2LHx8nyVdhmhAl0/gM067mo323CCMDHkFOxDF
	SjlsjhTMMTtcbL6KBvvEHxguZ0NBLMtLQiIRQfQsVdSL3OiYdPw6nLdyrbPJFymUJZxCQtTYkcA
	hEANwfXeEoHyII4fIe30vBe5RpgrbUpKOxFSB6TJAPPi3nW4pbQsW4173wFn/xgGMtTgqEU6zXk
	tLINRvsrOs8JN2BxC8xfvoRCU9P+wE2/eRJVZOx0RsjlB5Btk1vrcjoe+06kLzlqmOPwBCxyTLZ
	4zI5DdCepJLDrepgSwaWuLRGv0bki6L8Q9rXIlYIf0xDjoskqqPRH/yoixveL+EFJp/FybaeumI
	yzSLJ0JQgvMNeZrQqUeHBKP0/ODCaN4BSYJSPHSXtcswYNFxAAPvu0hSicZdfV9nyuc8qenL4Gq
	8M0oJ44XzIygt6qlpcEf4lAdz/vXOJn8uc2hyrSnc9+igR+MgklbNPwBy3daYQuPegSJaZxDewZ
	awKadgB1oKbBNldVnAGB2i5dzlB1MQ8+fEGgR84nOPLZleHtgggVGVp2kUO1HrGvVA1Nat2Hkeh
	0beAK+bvh7naR3Tx0CbY7I/IDvHBFLSP5wu+6ffA0JQkb3eqbUZDuaO6e/bA643qOgKAkQVplKz
	KbxQLpYfT19rQIMhNvH5NroO0x6mMmdJUiJUnIw==
X-Received: by 2002:a17:907:b411:b0:c57:4fd0:69d4 with SMTP id a640c23a62f3a-c5991481757mr37633366b.18.1797613656661;
        Fri, 18 Dec 2026 09:07:36 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm22683388f8f.4.2026.12.18.09.07.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:07:35 -0800 (PST)
Date: Fri, 18 Dec 2026 18:07:33 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Han Gao <gaohan@iscas.ac.cn>
Subject: Re: [PATCH 03/12] clocksource/drivers/sg2042: Add the SG2042 shared
 timer driver
Message-ID: <ayVnvmKMc9WG-sTw@monoceros>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-3-f0466c2bda53@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261216-sg2042-pisces-v1-3-f0466c2bda53@iscas.ac.cn>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_090738_807694_A91D40FA 
X-CRM114-Status: GOOD (  11.29  )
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
Cc: linux-pci@vger.kernel.org, Lorenzo Pieralisi <lpieralisi@kernel.org>, netdev@vger.kernel.org, linux-riscv@lists.infradead.org, linux-clk@vger.kernel.org, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Rob Herring <robh@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>, Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <unicorn_wang@outlook.com>, Yao Zi <me@ziyao.cc>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Manivannan Sadhasivam <mani@kernel.org>, Richard Cochran <richardcochran@gmail.com>, sophgo@lists.linux.dev, Daniel Lezcano <daniel.lezcano@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Brian Masney <bmasney+clk@redhat.com>, Paul Walmsley <pjw@kernel.org>, Stephen Boyd <sboyd@kernel.org>, Inochi Amaoto <inochiama@gmail.com>, Chao Wei <chao.wei@sophgo.com>, linux-kernel@vger.kernel.org, Palmer Dabbelt <palmer@dabbelt.com>, Chen Wang <chen.wang@linux.dev>, Han Gao <rabenda.cn@gmail.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>
Content-Type: multipart/mixed; boundary="===============7697061874251753281=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============7697061874251753281==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="cfu7qlys4bwye75e"
Content-Disposition: inline


--cfu7qlys4bwye75e
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 03/12] clocksource/drivers/sg2042: Add the SG2042 shared
 timer driver
MIME-Version: 1.0

Hello,

On Wed, Dec 16, 2026 at 08:45:36PM +0800, Han Gao wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/platform_device.h>

<linux/platform_device.h> provides of_device_id.
<linux/mod_devicetable.h> provides many more *_device_id that you don't
need in this driver and thus introduces unneeded and unwanted build
dependencies. Please drop <linux/mod_devicetable.h>.

> [...]
> +static struct platform_driver sg2042_timer_driver = {
> +	.probe = sg2042_timer_probe,
> +	.driver = {
> +		.name = "sg2042-timer",
> +		.of_match_table = sg2042_timer_of_match,
> +		.suppress_bind_attrs = true,

Is it usual for timer drivers to have .suppress_bind_attrs = true? If
not, a comment why this is needed would be awesome.

> +	},
> +};
> +builtin_platform_driver(sg2042_timer_driver);

Best regards
Uwe

--cfu7qlys4bwye75e
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmslaFEACgkQj4D7WH0S
/k7XGgf/dNfLN8YnRSmzFlm3nooyNkIa8qrieG4SmX+jpjl0Ho/Wkmc/eo9sF9BL
rM2bsdmUgU33fT0B976RLXq5nolDf3TNuUKQ5mnuzrN/KrUWe2rR6bG7K8yATFzq
nYfwmUCqpgnbrIrTFwbby8EaeNH2EcgWF4z1OZ4aYLCGkfds5UayVCLSdqvVV+Vs
81l8+Ub6iqVpcAiNQYzrWp/2HBdVaxIEcyxPEv1Q7Jl9oWFAE+OCL05rTWn7j+fF
dFY7QIvXGMJAjJCh9qO+fPftE3rs99xlTJkdLyfvlmdtuBtjX6r8aFPjLk/xsi4n
aZgXueXN0oN6r5X7qx7ijiPk5/iEtg==
=bQit
-----END PGP SIGNATURE-----

--cfu7qlys4bwye75e--


--===============7697061874251753281==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============7697061874251753281==--

