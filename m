Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1057606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 02:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gV4tpEVF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ry9ndZR6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=okxLO8fT2EdbK0yOIxluw1h5X/RanYfrf6uernuYU0Q=; b=gV4tpEVFkBujeZOLA5riiyrdFB
	IG6L9d2p1U0lXjgHNij0+u+76ouD8fIht8G27UD8ZYXzBCKKn3ZCPNMc2akpUewSjpmlTaypAhCaq
	QFstz0diD0hoIGAirihX2QEavX+rtHWaEysf4+6U69bLRba8K8dMarg+nk7tPxPU7Ze8ep0ny/AUt
	Ixr8wzH/oQVcyN/mphTfUaO37T0c3SZ2EI6C8OmqkE+brkPpUvRR6VqY/5C6j6CKmy/ahwyqx6ePV
	ry1SdjY9OdYlBGwn/d6QIFJj0vL6Cu/JgRAlqfyw9hP96nRSqF3lFogNGVimcGzQKqxU0Z1QEmHSD
	SxF7W8yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDfN-00000006L5I-1jY9;
	Tue, 01 Dec 2026 02:32:25 +0000
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDfK-00000006L4w-1XMq
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 02:32:24 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so3172047a91.3
        for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 18:32:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092341; x=1796697141; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vk524coWXHyLQ3KOghJUaWhZljIZq+jQHlZEegV5M3U=;
        b=ry9ndZR6OyzIZr5T8itDC+x0MPsfVr0H+Qcvt92I8YgZVvuSmMpRuI378FKUtehrEh
         jJkRaUl/E9CE7CSr0jZVBAPCArdLZiPnffn24aB9wr4SmyZbZBPpgRBYj7S8NosQnX0Q
         VvdyXJfdvfPJO4j7Cmv1j4tPDOwRiPO14kajqQYFWiaxHk7qL1oHAbyrSkeY5oAWvSt+
         1kASeuDcaNEazSE6d0s45rF0O3e74pvyvbc1mKQLZuEXDB++ew6rUqy6B2Xn4x1+J971
         jxsYUVVpp3ym7nEAVD/MZASOpI4dQhTvWjtExIQRZDHFlMtJLMNXgj3GG7qhHusK5ZoQ
         ttDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092341; x=1796697141;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vk524coWXHyLQ3KOghJUaWhZljIZq+jQHlZEegV5M3U=;
        b=FmwWXRmSlH+8jr0HNhZDswmrFO83wDsZ+soR7jxu1+KUTfzv2z24MZUvvh+9KirUtO
         CmLINExlQ27MXz5oRzlA75Y6aS1UoYLukVMsp3cIv8LG0H2vJOO2Co9P60iuLLVB0Iv/
         +B1x1prLq23a3yASA7M/ZSxbDwIUxBwGcubcVRFPFaJdBe1oQJZzxIcycuToOQMY0fCE
         tisIVGdDRfbD61gJM90Q8FHU0DRQ91nsll1lIQlout+qFrMZt5o9YT2QgRgFPEP0ESyz
         /qXmSWJR93S0yeTCqyUISqs2lT7wSFM9Jtec7dllKuel8vLZCkyG/ZBgup/Dd6XM5PBf
         mK0A==
X-Forwarded-Encrypted: i=1; AL+hErEyTpkfq1TMX0lybKRHOnvfhGIqFJ7B7Lh6rNeNeJjGcnREza/Nhpu1uj79/wpbvNLTixa4Ehx5LHw2Pg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8sjO3bk+7VGLFkD0sR63PhizE12njWuBXSIQa4bOFJjYU9r7L1
	LOJRvZ/TL2VEdRYecv3DTZrhKpx48BsrpYUau+9umiYwOBE8IAJdWsqz
X-Gm-Gg: AZFdTZfG8P3R992LY7B2WsICNsloXc5VRaORzM70rP+aKZwCs3CasMjfkO/liJWekSA
	TxcuugywLZDGJuAyBof0J+ycFS/Hwfjsw1sYquQEnPMdi+9BKmOra3XBPqBjM/JiuZsBTLVs28D
	YKMgFGEpmpGEiFGUg+02AhX2HC7CV+xvZeVHHGJBmF+olX6Xya8pCrVtHtmVfAVJxGqv64ZJdMT
	DL9hUrfqSkYH1TbLgLSx9zSL8cbr1deh2/q85UQI3E2qwtKR5FbAqzqh57QVruPtnKJuWxEUuEh
	J0hw4QBUZhrOjzhvNDUOEagzv33tOqJ6M9rQOobU7jz0GqWBQA5+MD5cXkwhPbNNl7DvnKHER1y
	QlpCq0qgZE4f9u/ZyplEylgfV82KDO8+F018pxgn/jIzbmnaa/wBlCv9kz+yFwCtIbu+XLZrIef
	JDVJetCSN35TaQNVKe+58m1Ol9UpHdgeGYWyfa3pf8hgjMTyTlyxk2LTflaJh2m8kbHABPQsWxv
	BaKq8JmmS5GxaGFqKkh2ndqfmb25RWbEqvF0v7QOD3ijxBfg8opOytu2GEuzreh3wE6lDmXpjMf
	VaNRB2ZsDf9Wk5pro+KF4//dRQ==
X-Received: by 2002:a17:90b:2d8a:b0:3aa:6b5d:a00a with SMTP id 98e67ed59e1d1-3b41c95b7femr36869168a91.53.1796092341142;
        Mon, 30 Nov 2026 18:32:21 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5624d0b07sm13198743a91.15.2026.11.30.18.32.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:32:20 -0800 (PST)
Date: Tue, 1 Dec 2026 10:32:06 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Hiago De Franco <hfranco@baylibre.com>, 
	Chen Wang <chen.wang@linux.dev>
Cc: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Chen Wang <unicorn_wang@outlook.com>, linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [PATCH 2/3] pwm: sophgo-sg2042: add support for CV1800B
Message-ID: <aw4xZCSLP25gwPvG@inochi.infowork>
References: <20261117-milkv-duo-pwm-v1-0-3f1786ea57b7@baylibre.com>
 <20261117-milkv-duo-pwm-v1-2-3f1786ea57b7@baylibre.com>
 <a89cc221-c555-4690-be71-a755cfb4d27b@linux.dev>
 <mojdxlx4qtvuus4aovisurzq47xlm23r6qbjgn5dlhgmyxtucj@3niteqgkaq54>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <mojdxlx4qtvuus4aovisurzq47xlm23r6qbjgn5dlhgmyxtucj@3niteqgkaq54>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_183222_451692_C80F4B86 
X-CRM114-Status: GOOD (  55.03  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 09:57:19AM -0300, Hiago De Franco wrote:
> Hi Chen,
> 
> On Mon, Nov 30, 2026 at 01:30:55PM +0800, Chen Wang wrote:
> > 
> > On 11/17/2026 8:57 PM, Hiago De Franco wrote:
> > > The CV1800B SoC embeds four instances of a PWM controller derived from
> > > the one found on the SG2042 and SG2044 SoCs. The register layout is
> > > mostly the same, but there are some differences handled by this patch:
> > > 
> > > - PERIOD and HLPERIOD are 30 bits wide and PERIOD must be strictly
> > >    greater than HLPERIOD. As a consequence, a 100% duty cycle cannot be
> > >    represented and the period must be at least two input clock cycles.
> > > - The meaning of the POLARITY bit is inverted compared to the SG2044:
> > >    0 selects a low default level and 1 a high default level.
> > > - A polarity change takes effect immediately, even while the channel is
> > >    running.
> > > - New values written to HLPERIOD/PERIOD while the channel is running are
> > >    only latched after a 0 -> 1 -> 0 sequence on the PWMUPDATE bit.
> > > - When the counter is stopped, the pin is parked at the level selected by
> > >    POLARITY. Emitting the inactive level would require changing POLARITY,
> > >    which would make the polarity read back from the hardware differ from the
> > >    requested one, so the driver disables the output instead.
> > > 
> > > Add a dedicated set of pwm_ops for the CV1800B to take these differences
> > > into account, and update the module description accordingly. Update the
> > > Kconfig entry to describe all the SoCs supported by the driver,
> > > including the already supported SG2044.
> > > 
> > > This was tested on Milk-V Duo with a logic analyzer (GP4/pwm1 ch1).
> > > 
> > > Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
> > > ---
> > >   drivers/pwm/Kconfig             |   7 +-
> > >   drivers/pwm/pwm-sophgo-sg2042.c | 201 ++++++++++++++++++++++++++++++++++++++--
> > >   2 files changed, 199 insertions(+), 9 deletions(-)
> > > 
> > > diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
> > > index 729776086879..877d5bfa0bb0 100644
> > > --- a/drivers/pwm/Kconfig
> > > +++ b/drivers/pwm/Kconfig
> > > @@ -671,11 +671,12 @@ config PWM_SL28CPLD
> > >   	  will be called pwm-sl28cpld.
> > >   config PWM_SOPHGO_SG2042
> > > -	tristate "Sophgo SG2042 PWM support"
> > > +	tristate "Sophgo SG2042/SG2044/CV1800B PWM support"
> > >   	depends on ARCH_SOPHGO || COMPILE_TEST
> > >   	help
> > > -	  PWM driver for the PWM controller on Sophgo SG2042 SoC. The PWM
> > > -	  controller supports outputing 4 channels of PWM waveforms.
> > > +	  PWM driver for the PWM controller on Sophgo SG2042, SG2044 and
> > > +	  CV1800B SoCs. Each controller supports 4 channels of PWM
> > > +	  waveforms.
> > >   	  To compile this driver as a module, choose M here: the module
> > >   	  will be called pwm_sophgo_sg2042.
> > > diff --git a/drivers/pwm/pwm-sophgo-sg2042.c b/drivers/pwm/pwm-sophgo-sg2042.c
> > > index 0b6461172e6a..45eb1871a127 100644
> > > --- a/drivers/pwm/pwm-sophgo-sg2042.c
> > > +++ b/drivers/pwm/pwm-sophgo-sg2042.c
> > > @@ -1,21 +1,30 @@
> > >   // SPDX-License-Identifier: GPL-2.0
> > >   /*
> > > - * Sophgo SG2042 PWM Controller Driver
> > > + * Sophgo SG2042/SG2044/CV1800B PWM Controller Driver
> > >    *
> > >    * Copyright (C) 2024 Sophgo Technology Inc.
> > >    * Copyright (C) 2024 Chen Wang <unicorn_wang@outlook.com>
> > >    *
> > >    * Limitations:
> > > - * - After reset, the output of the PWM channel is always high.
> > > + * - After reset, the output of the SG2042 PWM channel is always high.
> > >    *   The value of HLPERIOD/PERIOD is 0.
> > >    * - When HLPERIOD or PERIOD is reconfigured, PWM will start to
> > >    *   output waveforms with the new configuration after completing
> > >    *   the running period.
> > > - * - When PERIOD and HLPERIOD is set to 0, the PWM wave output will
> > > + * - When PERIOD and HLPERIOD is set to 0, the SG2042 PWM wave output will
> > >    *   be stopped and the output is pulled to high.
> > > - * - SG2044 supports both polarities, SG2042 only normal polarity.
> > > - * See the datasheet [1] for more details.
> > > + * - SG2044 and CV1800B support both polarities, SG2042 only normal polarity.
> > > + * - On CV1800B the pin is parked at the level selected by POLARITY while the
> > > + *   counter is stopped. Emitting the inactive level would require changing
> > > + *   POLARITY, so the driver disables the output (input mode) instead.
> > > + * - On CV1800B a polarity change takes effect immediately, even while the
> > > + *   channel is running.
> > > + * - On CV1800B a 100% duty cycle is not representable. It is rounded down to
> > > + *   one input clock cycle less than the period.
> > > + * - On CV1800B the period must be at least 2 input clock cycles.
> > > + * See the datasheets [1] and [2] for more details.
> > >    * [1]:https://github.com/sophgo/sophgo-doc/tree/main/SG2042/TRM
> > > + * [2]:https://github.com/sophgo/sophgo-doc/tree/main/SG200X/TRM
> > >    */
> > >   #include <linux/clk.h>
> > > @@ -44,10 +53,14 @@
> > >   #define SG2044_PWM_POLARITY		0x40
> > >   #define SG2044_PWM_PWMSTART		0x44
> > > +#define SG2044_PWM_PWMUPDATE		0x4c
> > `SG2044_PWM_PWMUPDATE` is only called within `pwm_cv1800b_set_pwmupdate`;
> > why is `CV1800B_PWM_PWMUPDATE` not used instead?
> 
> Will add this on v2, thanks.
> 

IIRC the PWM on SG2044 and CV1800 are almost the same, so it is fine to keep
2044 prefix. This applys to all the related question.

Regards,
Inochi

> > >   #define SG2044_PWM_OE			0xd0
> > >   #define SG2042_PWM_CHANNELNUM	4
> > > +#define CV1800B_PWM_MAX_PERIOD	GENMASK(29, 0)
> > > +#define CV1800B_PWM_MIN_PERIOD	2
> > > +
> > >   /**
> > >    * struct sg2042_pwm_ddata - private driver data
> > >    * @base:		base address of mapped PWM registers
> > > @@ -155,6 +168,14 @@ static void pwm_sg2044_set_outputen(struct sg2042_pwm_ddata *ddata, struct pwm_d
> > >   	writel(pwmstart, ddata->base + SG2044_PWM_PWMSTART);
> > >   }
> > > +static bool pwm_sg2044_get_outputen(struct sg2042_pwm_ddata *ddata,
> > > +				    struct pwm_device *pwm)
> > > +{
> > > +	u32 pwmstart = readl(ddata->base + SG2044_PWM_PWMSTART);
> > > +
> > > +	return !!(pwmstart & BIT(pwm->hwpwm));
> > > +}
> > > +
> > `pwm_sg2044_get_outputen` is only called in pwm_cv1800b_xxx, why not name it
> > as pwm_cv1800b_get_outputen and put it together wtih pwm_cv1800b_xxx
> > functions?
> 
> In this case I was not entirely sure and got confused with the names. I
> agree with you, but pwm_sg2044_set_outputen already exists and
> pwm_sg2044_get_outputen is just the a get function for
> SG2044_PWM_PWMSTART. So for this specific case I believe keeping it as
> pwm_sg2044_get_outputen would be more accurate, what do you think?
> 
> > >   static void pwm_sg2044_set_outputdir(struct sg2042_pwm_ddata *ddata, struct pwm_device *pwm,
> > >   				     bool enabled)
> > >   {
> > > @@ -208,6 +229,171 @@ static int pwm_sg2044_apply(struct pwm_chip *chip, struct pwm_device *pwm,
> > >   	return 0;
> > >   }
> > > +static int pwm_cv1800b_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
> > > +				 struct pwm_state *state)
> > > +{
> > > +	struct sg2042_pwm_ddata *ddata = pwmchip_get_drvdata(chip);
> > > +	unsigned int chan = pwm->hwpwm;
> > > +	u32 hlperiod_ticks;
> > > +	u32 period_ticks;
> > > +	u32 pwm_polarity;
> > > +
> > > +	/* PWMSTART is set to 1 while the channel is running. */
> > > +	state->enabled = pwm_sg2044_get_outputen(ddata, pwm);
> > > +
> > > +	period_ticks = readl(ddata->base + SG2042_PWM_PERIOD(chan));
> > > +	hlperiod_ticks = readl(ddata->base + SG2042_PWM_HLPERIOD(chan));
> > > +
> > > +	if (!period_ticks) {
> > > +		/*
> > > +		 * No waveform is configured, so don't report a duty_cycle
> > > +		 * larger than the period.
> > > +		 */
> > > +		state->enabled = false;
> > > +		state->period = 0;
> > > +		state->duty_cycle = 0;
> > > +	} else {
> > > +		if (hlperiod_ticks >= period_ticks)
> > > +			hlperiod_ticks = period_ticks - 1;
> > > +
> > > +		state->period = DIV_ROUND_UP_ULL((u64)period_ticks * NSEC_PER_SEC,
> > > +						 ddata->clk_rate_hz);
> > > +		state->duty_cycle = DIV_ROUND_UP_ULL((u64)hlperiod_ticks * NSEC_PER_SEC,
> > > +						     ddata->clk_rate_hz);
> > > +	}
> > > +
> > > +	pwm_polarity = readl(ddata->base + SG2044_PWM_POLARITY);
> > > +
> > > +	/*
> > > +	 * Without a configured waveform POLARITY has no meaning, so report the
> > > +	 * neutral default instead of the register's reset value.
> > > +	 */
> > > +	if (period_ticks && !(pwm_polarity & BIT(chan)))
> > > +		state->polarity = PWM_POLARITY_INVERSED;
> > > +	else
> > > +		state->polarity = PWM_POLARITY_NORMAL;
> > > +
> > > +	return 0;
> > > +}
> > > +
> > > +static void pwm_cv1800b_set_pwmupdate(struct sg2042_pwm_ddata *ddata, struct pwm_device *pwm,
> > > +				      bool enable)
> > > +{
> > > +	u32 pwm_update = readl(ddata->base + SG2044_PWM_PWMUPDATE);
> > > +
> > > +	if (enable)
> > > +		pwm_update |= BIT(pwm->hwpwm);
> > > +	else
> > > +		pwm_update &= ~BIT(pwm->hwpwm);
> > > +
> > > +	writel(pwm_update, ddata->base + SG2044_PWM_PWMUPDATE);
> > > +}
> > > +
> > > +static void pwm_cv1800b_set_polarity(struct sg2042_pwm_ddata *ddata, struct pwm_device *pwm,
> > > +				     bool high)
> > > +{
> > > +	u32 pwm_polarity = readl(ddata->base + SG2044_PWM_POLARITY);
> > > +
> > > +	/*
> > > +	 * POLARITY on CV1800B is the opposite of SG2044: 0 selects a low
> > > +	 * default level (HLPERIOD counts low cycles), 1 selects a high
> > > +	 * default level (HLPERIOD counts high cycles).
> > > +	 */
> > > +	if (high)
> > > +		pwm_polarity |= BIT(pwm->hwpwm);
> > > +	else
> > > +		pwm_polarity &= ~BIT(pwm->hwpwm);
> > > +
> > > +	writel(pwm_polarity, ddata->base + SG2044_PWM_POLARITY);
> > > +}
> > > +
> > > +static int pwm_cv1800b_set_dutycycle(struct pwm_chip *chip, struct pwm_device *pwm,
> > > +				     const struct pwm_state *state)
> > > +{
> > > +	struct sg2042_pwm_ddata *ddata = pwmchip_get_drvdata(chip);
> > > +	u32 hlperiod_ticks;
> > > +	u32 period_ticks;
> > > +	u64 ticks;
> > > +
> > > +	/*
> > > +	 * Duration of High level (duty_cycle) = HLPERIOD x Period_of_input_clk
> > > +	 * Duration of One Cycle (period) = PERIOD x Period_of_input_clk
> > > +	 *
> > > +	 * Different from sg2042, cv1800b has max of 30 bits and PERIOD must be
> > > +	 * strictly greater than HLPERIOD. The shortest representable period is
> > > +	 * two input clock cycles; reject anything shorter instead of rounding
> > > +	 * it up.
> > > +	 */
> > > +	ticks = mul_u64_u64_div_u64(ddata->clk_rate_hz, state->period, NSEC_PER_SEC);
> > > +	period_ticks = min_t(u64, ticks, CV1800B_PWM_MAX_PERIOD);
> > > +	if (period_ticks < CV1800B_PWM_MIN_PERIOD)
> > > +		return -EINVAL;
> > > +
> > > +	ticks = mul_u64_u64_div_u64(ddata->clk_rate_hz, state->duty_cycle, NSEC_PER_SEC);
> > > +	hlperiod_ticks = min_t(u64, ticks, period_ticks - 1);
> > > +
> > > +	dev_dbg(pwmchip_parent(chip), "chan[%u]: ENABLE=%u, PERIOD=%u, HLPERIOD=%u, POLARITY=%u\n",
> > > +		pwm->hwpwm, state->enabled, period_ticks, hlperiod_ticks, state->polarity);
> > > +
> > > +	pwm_sg2042_config(ddata, pwm->hwpwm, period_ticks, hlperiod_ticks);
> > > +
> > > +	return 0;
> > > +}
> > > +
> > > +static int pwm_cv1800b_apply(struct pwm_chip *chip, struct pwm_device *pwm,
> > > +			     const struct pwm_state *state)
> > > +{
> > > +	struct sg2042_pwm_ddata *ddata = pwmchip_get_drvdata(chip);
> > > +	bool high = state->polarity == PWM_POLARITY_NORMAL;
> > > +	bool running = pwm_sg2044_get_outputen(ddata, pwm);
> > > +	int ret;
> > > +
> > > +	if (!state->enabled) {
> > > +		/*
> > > +		 * While the counter is stopped the pin is parked at the level
> > > +		 * selected by POLARITY, i.e. at the level the waveform starts
> > > +		 * with. Emitting the inactive level would require changing
> > > +		 * POLARITY, which would make the polarity read back from the
> > > +		 * hardware differ from the requested one. Disable the output
> > > +		 * instead.
> > > +		 */
> > > +		pwm_sg2044_set_outputen(ddata, pwm, false);
> > > +		pwm_sg2044_set_outputdir(ddata, pwm, false);
> > > +
> > > +		return 0;
> > > +	}
> > > +
> > > +	ret = pwm_cv1800b_set_dutycycle(chip, pwm, state);
> > > +	if (ret)
> > > +		return ret;
> > > +
> > > +	pwm_cv1800b_set_polarity(ddata, pwm, high);
> > > +
> > > +	if (!running) {
> > > +		pwm_cv1800b_set_pwmupdate(ddata, pwm, false);
> > > +		pwm_sg2044_set_outputdir(ddata, pwm, true);
> > > +		pwm_sg2044_set_outputen(ddata, pwm, true);
> > > +
> > > +		return 0;
> > > +	}
> > > +
> > > +	/*
> > > +	 * Write 1 and then 0 to PWMUPDATE[n] to latch new HLPERIOD/PERIOD
> > > +	 * values while the channel is running.
> > > +	 */
> > > +	pwm_cv1800b_set_pwmupdate(ddata, pwm, true);
> > > +	pwm_cv1800b_set_pwmupdate(ddata, pwm, false);
> > > +
> > > +	return 0;
> > > +}
> > > +
> > > +static const struct sg2042_chip_data cv1800b_chip_data = {
> > > +	.ops = {
> > > +		.apply = pwm_cv1800b_apply,
> > > +		.get_state = pwm_cv1800b_get_state,
> > > +	},
> > > +};
> > > +
> > >   static const struct sg2042_chip_data sg2042_chip_data = {
> > >   	.ops = {
> > >   		.apply = pwm_sg2042_apply,
> > > @@ -224,6 +410,9 @@ static const struct sg2042_chip_data sg2044_chip_data = {
> > >   static const struct of_device_id sg2042_pwm_ids[] = {
> > >   	{
> > > +		.compatible = "sophgo,cv1800b-pwm",
> > > +		.data = &cv1800b_chip_data,
> > > +	}, {
> > >   		.compatible = "sophgo,sg2042-pwm",
> > >   		.data = &sg2042_chip_data,
> > >   	}, {
> > > @@ -296,5 +485,5 @@ module_platform_driver(pwm_sg2042_driver);
> > >   MODULE_AUTHOR("Chen Wang");
> > >   MODULE_AUTHOR("Longbin Li <looong.bin@gmail.com>");
> > You can add your name as author here.
> 
> Will do on V2, thanks!
> 
> > > -MODULE_DESCRIPTION("Sophgo SG2042 PWM driver");
> > > +MODULE_DESCRIPTION("Sophgo SG2042/SG2044/CV1800B PWM driver");
> > >   MODULE_LICENSE("GPL");
> > 
> > Others LGTM
> > 
> > Reviewed-by: Chen Wang <chen.wang@linux.dev>
> > 
> > 
> 
> Best regards,
> -- 
> Hiago

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
