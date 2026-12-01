Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2870E606A339
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 09:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kqmUeQLt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N803RsyS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7VDgV4xKfk1jMM2TVRgx2dESEX4Lq7tv2Du3A3UKhJA=; b=kqmUeQLtVeLyeTz+I8VbP77Kji
	3M2xg7/x9Ps/fYM43G543sIpB6iTOVKI7y4jlFyFXK4fK/DeUrEuWkm+3XGHa0dUkB9Ej3ld+TLqV
	bLBbAQo9IRdnnI9qL5UZAbJQWWXjTbE7HuR15tOlBEsIM8ruZ8evDe/+R5EEfG0V0hFOjMbmo0LYJ
	81GlQffPUPiXQWyjnwIrrOXxhGrZF+KiGr0GzQBVMI79jfwn5JV322fT014FqFCC8oAPOAaUzp8tk
	mY+GnAcJywWxpCkPaljEsc9ogOfQ97r2qjFLMU2mx0ECoJV4RT57JQCkP3QyR2y7jNZOtDa4ELPUm
	sazjyvgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKan-00000007HPU-0U2u;
	Tue, 01 Dec 2026 09:56:09 +0000
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKaj-00000007HOj-0tyH
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 09:56:06 +0000
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so6849270b3a.1
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 01:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118964; x=1796723764; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DnvFWrG9d2887cTwBEs9k5oC9nhNKfQiVyrcArmbHag=;
        b=N803RsySmc2NUWAWMiDP1Sv2FRHxPsPb/PNzQqw9/NyDtCVeYEr5aVWB+X+rVu1LvV
         dPJxARAsjEKp09pud3PvolnJJ23RM+MPsXoaNc1ecyYZG2doliO5fulXKauM+2y4ec7X
         3yWoaNEoVYOphCXkIl+F7F3pnHedg3s3GKXfVLXFymBZYgt3N+o5IXkZe0ImWkHtdLHu
         XB4AnUj6bmnJX47SeAUdB0T/XCZ8UuZ88l4vziguj5/mrG3WYRj+YTCLtVNyQJZl6MTO
         nBqlvod89ZYAYs46q3W+mvdLFyOHAReNkRvuQx5/4sfxEldJTApyFfm+O0Pj9+iGRisX
         99iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118964; x=1796723764;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DnvFWrG9d2887cTwBEs9k5oC9nhNKfQiVyrcArmbHag=;
        b=RgeTAzSEtp4Q3i+OLagj/YO12arhgDZpSLGTTIzD7OgEg3bM4EaEZq4HLSPFmZU14S
         aBWPGIRyFO+BWfzyYPVRu2M998eAmKIvxAY1etA1NvvB4HZpV1rHJVCr2AxKadoauNkk
         g+Z4R8gNC82lGDsvyG6G4hN4pOw3q4JD8ofM2DuDeKV9zkloIl3FKNk0ipsWIct8psp9
         CEVGtuP/8wFhd2hOvU7rdYXhTKWYC2fsD47BOVI0GkYXzUCOsV8PhEW2SzDEf5OQ/b9v
         ZgidIDLYByyIbZu5ozHt5Cd5+cm/cURabALpZmmh15KsJsA8yW3qlyHFpe5oi2JELK+P
         t+ug==
X-Forwarded-Encrypted: i=1; AL+hErH09Stndk+s2X6SFPQAfhRcDn0TfX6WRc9KjoFlPbhejsVmsbbFMXaloifclDL0VIcnWuk3Qj3opZnz9Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z8Td5I6irzHz+frke9Arw+oUGjy/IBRtxjRXD+NNaXTbPL4vNQz
	09IP9zegMMAZfH2kpJT524fvla5KKSWVr0nE1nGQwI7ZE2lTO4Gr/eJM
X-Gm-Gg: AZFdTZcxSZvkBjZEXjpN+Q4XwWQB7ZA+n2Az8bLrF8rPi1v67jhHUhOBAEIGLA/8IGs
	fFpbuoJ5O7O4yb9Mk2mFKdLsq24DMkfchYLeaAcvB/FsBZVFtm0D9HBYyp2Iti9DHsnnpDYGmvD
	wh8QUFJup2MTSm/nCCtBwCSlaJR55U+jGwX32cN9tsUnIDY0/OMWn6jTcliJcodJCO4b9Px/SCK
	TF7ZCpU8H2JmgOJB5PGeJP9Q/A3WKVIL/OrJUrzbIqG0lD/7RCBSP5BYn3MHasQtDqP4XZwQIbf
	V1m8oMKxzQM9BwfFW/zqiLCAiQ0RpK26muZ0xpg1F0WkiPrixrTnUYa9vhiHjPaJRNy9ln7yJcY
	e8P3n+iLWMQ4j5Q71H+MoI82TDixdS9RjoDxps9LkqQOzy/0Ncf3SY48e7PHJvjZMXUJcDhtJa/
	c6QhJYKw+LxdmfmREQk7V4OpIkWyC8duXFmVjdIVkOTmLKLamA4BdBLjr7Gh6AlN5Gc4Myke4UU
	XG/sOFoubsLQ42MkazQcuJr77qd70xKBEof5r6mCOew7bfOz9smYQ8/DQ+0i/BOWWWzY+VKo+J5
	+p8QpGTNa6mE82RTY3Xen4qU
X-Received: by 2002:a05:6a00:1d99:b0:88d:4241:9fa4 with SMTP id d2e1a72fcca58-8c87c486ba1mr21386225b3a.11.1796118963933;
        Tue, 01 Dec 2026 01:56:03 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4c43bsm19023321b3a.26.2026.12.01.01.55.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:56:03 -0800 (PST)
Date: Tue, 1 Dec 2026 17:55:56 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: srini@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, dlan@kernel.org, me@ziyao.cc, aurelien@aurel32.net, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	p.zabel@pengutronix.de, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/3] nvmem: Add read-only SpacemiT K3 eFuse support
Message-ID: <22wk65eoc3uetcif3s4tmur5mtmvntrfgbcjo4wbt4d34tgu3l@bheabe7v64w3>
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <20261129144250.3212056-3-duge1256@gmail.com>
 <DN8BH95I9G6U.17LCLAR9QRLPS@linux.spacemit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <DN8BH95I9G6U.17LCLAR9QRLPS@linux.spacemit.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_015605_253569_E1C2BCD5 
X-CRM114-Status: GOOD (  12.77  )
X-Spam-Score: 1.5 (+)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 06:04:18AM +0000, Troy Mitchell wrote:
> On Sun Nov 29, 2026 at 2:42 PM GMT, Jiayu Du wrote:
> > Add read-only NVMEM access to bank 0 and bank 7 of the SpacemiT K3 eFuse
> > controller. These banks contain temperature calibration parameters and
> > other configuration data.
> >
> > Banks 1 and 2 contain the root key and SSK. Keep them outside the
> > readable NVMEM ranges.
> >
> > Reload the shadows during probe and cache the data for subsequent reads.
> > Use a 512-byte NVMEM space with bank-based offsets and keepouts for the
> > other banks.
> >
> > Signed-off-by: Jiayu Du <duge1256@gmail.com>
> > Tested-by: Aurelien Jarno <aurelien@aurel32.net>
> Tested on CoM260 with both the vendor firmware and a build that skips the
> eFuse reload; nvmem contents match the shadow registers

Thanks for reviewing and testing this on CoM260!

Best regards,
Jiayu Du

> 
> Tested-by: Troy Mitchell <troy.mitchell@linux.spacemit.com> # CoM260
> Reviewed-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
> 
> -- 
> Troy Mitchell
> 



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
