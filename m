Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05119606A31F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 10:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UJv/huWk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8AkrorqQVbaZ7qI3f1Ey/7V58Bl6XXCXpcyGG7Asikk=; b=UJv/huWk+tfYWHUL8SVaxMizLA
	DGy4Hr+Adifi21hP8FTbE3AGJntMTG9bSVX4wSwvqzLY7/vbwfKcnCErN6vfjz8PzibtDp3sTYgKY
	Z7HOpSA3dfrzdyPD5AKjhOKKNcXRDiDJtYxTagkZdz38UYiZt1cjKZ74j7KfzFWkaRPHf5II2mybv
	OEpriUt87hvAN6dvrcqPkymSMlEKqxhKNaJrE+ynFiytyPqPcKtvHHXjzBRIBQKpEwDwWLZZF+sqQ
	GBLq8y1owL2pyHx1jEiUJJiF2MWVsi0hPZEEB6p+Dx1aTEUfYIrGz6DNyO5VYrRbtox9oqslUAnbm
	+8tZOoFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaWKA-00000005HUL-2Tl3;
	Mon, 07 Dec 2026 10:52:02 +0000
Received: from mail-vk1-f173.google.com ([209.85.221.173])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaWK8-00000005HTn-0DR0
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 10:52:01 +0000
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f031bfe1c6so758765e0c.1
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 02:51:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640718; x=1797245518;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ne+TjuIWNVkpJLVL9Tm9XsRN0aumOV3AonY0/+Zq4F4=;
        b=Ic72dv5fP33GqGdeUHmq52V37WWu9tjKb/d6Ys6Gop4Z974A3C6JJ5C4AuA39rYKfY
         nJfpAObmYilm+gXXWz4MKREj8nIbzeCRpEdqFAFw9XKdo54Gw1XZTU4Eex3eUgIIQbUr
         jVeF72Immj0HB4SYqAg3XXS3ecIIu8et2Z04n9Y16kBxzKiigNL3HFbZH2D9mZc9oPfl
         Fdxnsc4g3qEIvPy/KOz90spVc1BBe8yIyCPM2oDq54rHGHl87Xuawg5pc1BpRaSaJ5z5
         S+hBFYjuxX3VTOm8t7+O2Yb1mV2QCytBg0eH9lYPjaAUL+LMIGES41jYFicLs//nD7Ro
         iccQ==
X-Forwarded-Encrypted: i=1; AL+hErFNxwY7gHDSvPoegvlsRfy2mRwf5vySP8sBUoO/hiEJQd5u0yDGNPmsUSo1wi1HEiDKIG+DFLCuoVLVyQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEYe3HUTirMDAiKgimTS61LdiYsLZnVRBMHD/tnuntiXkmSYXQ+
	V4nJKr0mWcDrT2i8mISeU0xXXa1yA8NiMJXVZrM2rHNWERUnqsXb8H3adH/e7t5g
X-Gm-Gg: AZFdTZeXK05CuwRF+T1N+3g1ZB7Fpgr4hVjAQiYs6GfyQ/HhL4GQJ1Cp3odEUZ6jJgr
	SFOIHQT4zpF5yOt7prh5AmEJvCVHzWUCHQpBUrrNcR1kYcJ0p/w0nuUSkRJVHAEx4l8s3t8Uuyz
	zzOHO0vs2zdJ9v/8kegRZpfirdY3SZehR7pvHaacA1TArLLIT7E8IC+1ywtlEYm88BY7S1cFDD6
	khzc7GkSBkIea82uKOaicBV3oQWK+e6Ti0F6nM9b67/LQg3qSGqQab1G6TAbq81WdvAHEG9IeNo
	b848JL/sy9VIu58sI450vu37ozBzATffR14jEXHSoPu2wApvbSJwb1Er9ni88OEu5QE0Ttag68T
	GNl5ikqcrJg0DP36+bkIZm77NFhFJ+MgmizSB28yhD2RY53jxG61vIyoJwRT1x6kFG1Ov4scWca
	QQL9wkZs2JiCyae2hDRoiehEJoBS0hUwVYgoR4rFzYCsrWqEnAARggwwVnp1O/l4terE+R7aep7
	auWPEEaU1GI51NaiYwmXHQAVuOljL7wckFcX0FomTlN34l4kxUnBONKpwHRqECBpmP5RwP0rnUO
	BJESCHlu51vI1K17+DqgAHmy7ndCdHJKTpKLwrqU4pHVz8bEZ/D1YR1IlQ+7hpchEr992w==
X-Received: by 2002:a05:6122:489c:b0:5f0:1c7f:77ee with SMTP id 71dfb90a1353d-5f01d154e91mr9239404e0c.19.1796640718123;
        Mon, 07 Dec 2026 02:51:58 -0800 (PST)
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com. [209.85.221.174])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d39fd0fsm5551065e0c.4.2026.12.07.02.51.57
        for <linux-riscv@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:51:57 -0800 (PST)
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f02042fd22so1481858e0c.2
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 02:51:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH5tFNcbQwH5MZXnM/BCGEe2sK36iBjhi23gV84G23IF8Z3G4YKx5a9rHfU7yAu+BXnguR1aviG1h6v4A==@lists.infradead.org
X-Received: by 2002:a05:6122:4697:b0:5f0:d6f:75a with SMTP id
 71dfb90a1353d-5f01cdfb8d8mr8966818e0c.2.1796640717555; Mon, 07 Dec 2026
 02:51:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261116035907.4215-1-yangtiezhu@loongson.cn> <cd9c378d-fd48-facb-2190-9e7773f162c9@loongson.cn>
 <DNASQAL4SCCB.2FSZNY7167QWD@gmail.com> <143195c4-835b-3237-332a-21b0c1fb077f@loongson.cn>
 <DNCJ2HIRGUSU.19RJQE3WO4QTZ@gmail.com>
In-Reply-To: <DNCJ2HIRGUSU.19RJQE3WO4QTZ@gmail.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 7 Dec 2026 11:51:46 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVcjiX=Ne7d64tVxXpaiC0wmJFFydV44m6LqjfoWOZ2nA@mail.gmail.com>
X-Gm-Features: Aa3M54o32lDIPv5r0nNfAZbqkxL4zHiipSW7B88aKTAonGRJ-O-KkkG1PW6AFVg
Message-ID: <CAMuHMdVcjiX=Ne7d64tVxXpaiC0wmJFFydV44m6LqjfoWOZ2nA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v3 0/4] selftests/bpf: Handle unexpected failures
 on unsupported hardware
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Tiezhu Yang <yangtiezhu@loongson.cn>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, bpf@vger.kernel.org, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, linux-riscv <linux-riscv@lists.infradead.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_025200_098539_44797294 
X-CRM114-Status: GOOD (  17.54  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexei,

On Sat, 5 Dec 2026 at 05:51, Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
> On Wed, Dec 02, 2026 at 09:08 PM Tiezhu Yang <yangtiezhu@loongson.cn> wrote:
> > CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS is not always set on arm,
> > loongarch, m68k and riscv:
>
> selftests/bpf/config.riscv64 has
> CONFIG_RISCV_EFFICIENT_UNALIGNED_ACCESS=y
> x86_64, aarch64, s390x and ppc64el select it always.
> So every config.<arch> of the selftests has it.

arch/riscv/Kconfig:

    config RISCV_EFFICIENT_UNALIGNED_ACCESS
         bool "Assume the system supports fast unaligned memory accesses"
         depends on NONPORTABLE

selftests/bpf/config.riscv64 indeed has:

    CONFIG_NONPORTABLE=y
    CONFIG_RISCV_EFFICIENT_UNALIGNED_ACCESS=y

hence it is not guaranteed to run on all RISC-V system...

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
