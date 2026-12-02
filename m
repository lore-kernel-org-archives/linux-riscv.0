Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 186FF606A322
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 04:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zUz4Q0qw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eWU0JrMS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uxKqdNW38MHCT2CeczjuijwVFO2+fZ8ctYdMWuungJA=; b=zUz4Q0qwQLx16Q1yfIywJmrI/6
	BKe//D9Rw4QMDK64/l17KdWD+5d3060Bpd/gVlrNkkXfOyz+V6Qls5TChQ0/5Rdkq0oUKLCFg6nwo
	Fs5hBXK3KC065zSxihS/urnp6VV+nTpkjVwkXoiZIJuXrthVPlK5gWx+ZipdpZpGj9kTQVW52AeXE
	YE0qtyuM3Z7SfDNJEmLDe2hBS/Pbkv483hYGOYP7I9mE3gbbGJPeW/ShGNRakuYP7MmInl8Y7vcsX
	avfQEOAR/8e8BdzG5hHltT14R5UdCPMuncorMW7tqHPGtlYnL8NHPxMG61BbrSd7bb1fB8i17t2mo
	Kn+LbFUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcQU-0000000AE76-22Eu;
	Wed, 02 Dec 2026 04:58:42 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcQQ-0000000AE6j-3Pua
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 04:58:40 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so2663566b3a.1
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 20:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796187517; x=1796792317; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R6TiXRYGSokOf1d8SuL5f+FfDbNr1phzvVHJmxi53is=;
        b=eWU0JrMSq7+pJOCn2xIOE8aUmYVS3xqkDeKTeV8fCeuV2x8R2nFt+ka+3fMV5BHIil
         p86wZIfk88K9nyi0vUIGl8WMU5YM5ao4DG+VYwcolZYiaDrXI7AqMqrYJ2Ay3QgqRiYo
         X4q6ZBFdJz/Jif/O9ZfIhM/R3X3SjmMQDlsXv1h7YzCCyyu/0KEnXIowfT4OwOTmD2vN
         neNvgYeuMJ1Q2tvFcQPSNQQDn1nW7mSqs0bQRZhQx01bcbsMYIb5CQluR+5uwtRyZXTK
         O979YQ5dU7Uf1OsWMXcQ9YpB9Is7TYylTAfEbN907OQI8bZj+HHyyQjAPV9WPlR4Gjwc
         nRuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187517; x=1796792317;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R6TiXRYGSokOf1d8SuL5f+FfDbNr1phzvVHJmxi53is=;
        b=HhBV73QG86gV+Q911px/E4l4tHI3CI1A5NpOR1kiSOdEF53CuWrhMmpuugTjq9lTlk
         Efa7biKkZ4yrlleeisgVqV5+92Gv/jRjBG3fwTDYHm8kbEPDmuqOQnJf0G0N49BYw7MA
         VYa9qzwjgJ9L2SYr+Q+jWwjPuq8exc6fe+MQn0F3Nnh7Is/lgNbUNoIbdL3sojnBVKsk
         bxYv1ExXn9JEpsVy3aScE2+jK8Om5nC/KhWZRPZiZTs+xDlauJxPgq0HqhKdym4AoySC
         4s14+CBb2jnC/32rb/vZE7/9p4y5YdAxrzJhZ1q9tFeYnhAKSNLuIn7MmW2koTH1SLCn
         AVvw==
X-Forwarded-Encrypted: i=1; AL+hErG+M8CfRN3rmpIcWJShE41/DbDeDDo2T8xCCt1U3qrU8xtGrC8z1ll07eJwSK6oiqU/MNivZvqtVRp3SA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/Z6wbxycF1217P1CHiRtAhiWzHX/MLNYPnLdhEUR7T2h39I77X
	dBhQDKwPTP7hBOVOTohDXHJySI5E3F7zeA1SbaD3gc6mUyx75sBfIGCG
X-Gm-Gg: AZFdTZdL4w0z+HgRz549E12Kx+7Y4X1rQFKbe1TUbuigbK3zdWDTBYUWJDJC3Qi+pyu
	91cP/LLVawEsG3VF80dEiLnFCKVsCcUFgm6nRkq+2X0+ftU2/rip1QVim5sb/k/qSciU6WK2Qim
	UgtzjgrmPN7qDp6ZpzNbxVZ6PEC5QXpm75hEuC0a7wCXguYN3ilY6ag9ts/DVI7OjVEPtqTZl0v
	cFNug7tPe3e4+TOzRg63PKkHma2QIkL27wZPuWCpiqllKNloCo86WdN3C1eD9dU+QtWHQsoaKk2
	KsX3KxtIIlxx3QxlrMsOx5rY9OYajQA17oMg6qb5aySXqDvPGpBzAD/+QwWy3USzB0y1PrZswnR
	v0nPYHJW2T45ZUtV5FYz6kgXXAj0g3sXDRMNUKhvfi/0DfljfSLRXG777I14e76C1VwWD+CEjsx
	GnrbNpo/DMc+oX0SC21lG9iHCyiOcb93AYcARj5JJh0ol7UMWy3OyxV2uAgI3Rhrx/MP3Jyd1yl
	ZIxqIW4zM5yMACcfIRv+VKWA//gl1dEd/gwEDe4UkjpxoOwJFnweKpKpIiAD0wnyL35izcHUkSi
	R1tMYhCqwwG6sG3h/Hzf7iCziw==
X-Received: by 2002:a05:6a20:ce1e:b0:408:5b82:aef7 with SMTP id adf61e73a8af0-4085b82b04cmr18529417637.2.1796187517269;
        Tue, 01 Dec 2026 20:58:37 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfebdbasm21125128a12.13.2026.12.01.20.58.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:58:36 -0800 (PST)
Date: Wed, 2 Dec 2026 12:58:32 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Hiago De Franco <hfranco@baylibre.com>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Chen Wang <unicorn_wang@outlook.com>, linux-pwm@vger.kernel.org, 
	devicetree@vger.kernel.org, sophgo@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH v2 2/3] pwm: sophgo-sg2042: add support for CV1800B
Message-ID: <aw-j3Bm7XOnikV82@inochi.infowork>
References: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
 <20261201-milkv-duo-pwm-v2-2-8878b93f0db9@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201-milkv-duo-pwm-v2-2-8878b93f0db9@baylibre.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_205838_868509_F2DA1187 
X-CRM114-Status: GOOD (  51.22  )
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

On Tue, Dec 01, 2026 at 11:41:41AM -0300, Hiago De Franco wrote:
> The CV1800B SoC embeds four instances of a PWM controller derived from
> the one found on the SG2042 and SG2044 SoCs. The register layout is
> mostly the same, but there are some differences handled by this patch:
> 
> - PERIOD and HLPERIOD are 30 bits wide and PERIOD must be strictly
>   greater than HLPERIOD. As a consequence, a 100% duty cycle cannot be
>   represented and the period must be at least two input clock cycles.
> - The meaning of the POLARITY bit is inverted compared to the SG2044:
>   0 selects a low default level and 1 a high default level.
> - A polarity change takes effect immediately, even while the channel is
>   running.
> - New values written to HLPERIOD/PERIOD while the channel is running are
>   only latched after a 0 -> 1 -> 0 sequence on the PWMUPDATE bit.
> - When the counter is stopped, the pin is parked at the level selected by
>   POLARITY. Emitting the inactive level would require changing POLARITY,
>   which would make the polarity read back from the hardware differ from the
>   requested one, so the driver disables the output instead.
> 

IIRC, these things are also true on SG2044 except for the point 2. 
I am not sure whether the difference 2 is due the board design of
SG2044. I will try to ask for the vendor to confirm it. Besides
this, I think you should make your change minimum and find how to
reuse existing code.

Note: Not all the features are used in SG2044, only things that are
necessary are applied to this driver. In my knowledge, they are
the same one and should not have too many differences.

Regards,
Inochi

> Add a dedicated set of pwm_ops for the CV1800B to take these differences
> into account, and update the module description accordingly. Update the
> Kconfig entry to describe all the SoCs supported by the driver,
> including the already supported SG2044.
> 
> This was tested on Milk-V Duo with a logic analyzer (GP4/pwm1 ch1).
> 
> Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
> Reviewed-by: Chen Wang <chen.wang@linux.dev>
> ---
>  drivers/pwm/Kconfig             |   7 +-
>  drivers/pwm/pwm-sophgo-sg2042.c | 202 ++++++++++++++++++++++++++++++++++++++--
>  2 files changed, 200 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
> index 729776086879030d206c3f0e65aee51212ff9888..877d5bfa0bb071ff6ca4e57d7835cfd584e81949 100644
> --- a/drivers/pwm/Kconfig
> +++ b/drivers/pwm/Kconfig
> @@ -671,11 +671,12 @@ config PWM_SL28CPLD
>  	  will be called pwm-sl28cpld.
>  
>  config PWM_SOPHGO_SG2042
> -	tristate "Sophgo SG2042 PWM support"
> +	tristate "Sophgo SG2042/SG2044/CV1800B PWM support"
>  	depends on ARCH_SOPHGO || COMPILE_TEST
>  	help
> -	  PWM driver for the PWM controller on Sophgo SG2042 SoC. The PWM
> -	  controller supports outputing 4 channels of PWM waveforms.
> +	  PWM driver for the PWM controller on Sophgo SG2042, SG2044 and
> +	  CV1800B SoCs. Each controller supports 4 channels of PWM
> +	  waveforms.
>  
>  	  To compile this driver as a module, choose M here: the module
>  	  will be called pwm_sophgo_sg2042.
> diff --git a/drivers/pwm/pwm-sophgo-sg2042.c b/drivers/pwm/pwm-sophgo-sg2042.c
> index 0b6461172e6ab5819352adfaba40c7bbaf3e7e11..77a9ad695dcc5da5decfe935c0002ec3dfda63ce 100644
> --- a/drivers/pwm/pwm-sophgo-sg2042.c
> +++ b/drivers/pwm/pwm-sophgo-sg2042.c
> @@ -1,21 +1,30 @@
>  // SPDX-License-Identifier: GPL-2.0
>  /*
> - * Sophgo SG2042 PWM Controller Driver
> + * Sophgo SG2042/SG2044/CV1800B PWM Controller Driver
>   *
>   * Copyright (C) 2024 Sophgo Technology Inc.
>   * Copyright (C) 2024 Chen Wang <unicorn_wang@outlook.com>
>   *
>   * Limitations:
> - * - After reset, the output of the PWM channel is always high.
> + * - After reset, the output of the SG2042 PWM channel is always high.
>   *   The value of HLPERIOD/PERIOD is 0.
>   * - When HLPERIOD or PERIOD is reconfigured, PWM will start to
>   *   output waveforms with the new configuration after completing
>   *   the running period.
> - * - When PERIOD and HLPERIOD is set to 0, the PWM wave output will
> + * - When PERIOD and HLPERIOD is set to 0, the SG2042 PWM wave output will
>   *   be stopped and the output is pulled to high.
> - * - SG2044 supports both polarities, SG2042 only normal polarity.
> - * See the datasheet [1] for more details.
> + * - SG2044 and CV1800B support both polarities, SG2042 only normal polarity.
> + * - On CV1800B the pin is parked at the level selected by POLARITY while the
> + *   counter is stopped. Emitting the inactive level would require changing
> + *   POLARITY, so the driver disables the output (input mode) instead.
> + * - On CV1800B a polarity change takes effect immediately, even while the
> + *   channel is running.
> + * - On CV1800B a 100% duty cycle is not representable. It is rounded down to
> + *   one input clock cycle less than the period.
> + * - On CV1800B the period must be at least 2 input clock cycles.
> + * See the datasheets [1] and [2] for more details.
>   * [1]:https://github.com/sophgo/sophgo-doc/tree/main/SG2042/TRM
> + * [2]:https://github.com/sophgo/sophgo-doc/tree/main/SG200X/TRM
>   */
>  
>  #include <linux/clk.h>
> @@ -44,10 +53,14 @@
>  
>  #define SG2044_PWM_POLARITY		0x40
>  #define SG2044_PWM_PWMSTART		0x44
> +#define SG2044_PWM_PWMUPDATE		0x4c
>  #define SG2044_PWM_OE			0xd0
>  
>  #define SG2042_PWM_CHANNELNUM	4
>  
> +#define CV1800B_PWM_MAX_PERIOD	GENMASK(29, 0)
> +#define CV1800B_PWM_MIN_PERIOD	2
> +
>  /**
>   * struct sg2042_pwm_ddata - private driver data
>   * @base:		base address of mapped PWM registers
> @@ -155,6 +168,14 @@ static void pwm_sg2044_set_outputen(struct sg2042_pwm_ddata *ddata, struct pwm_d
>  	writel(pwmstart, ddata->base + SG2044_PWM_PWMSTART);
>  }
>  
> +static bool pwm_sg2044_get_outputen(struct sg2042_pwm_ddata *ddata,
> +				    struct pwm_device *pwm)
> +{
> +	u32 pwmstart = readl(ddata->base + SG2044_PWM_PWMSTART);
> +
> +	return !!(pwmstart & BIT(pwm->hwpwm));
> +}
> +
>  static void pwm_sg2044_set_outputdir(struct sg2042_pwm_ddata *ddata, struct pwm_device *pwm,
>  				     bool enabled)
>  {
> @@ -208,6 +229,171 @@ static int pwm_sg2044_apply(struct pwm_chip *chip, struct pwm_device *pwm,
>  	return 0;
>  }
>  
> +static int pwm_cv1800b_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
> +				 struct pwm_state *state)
> +{
> +	struct sg2042_pwm_ddata *ddata = pwmchip_get_drvdata(chip);
> +	unsigned int chan = pwm->hwpwm;
> +	u32 hlperiod_ticks;
> +	u32 period_ticks;
> +	u32 pwm_polarity;
> +
> +	/* PWMSTART is set to 1 while the channel is running. */
> +	state->enabled = pwm_sg2044_get_outputen(ddata, pwm);
> +
> +	period_ticks = readl(ddata->base + SG2042_PWM_PERIOD(chan));
> +	hlperiod_ticks = readl(ddata->base + SG2042_PWM_HLPERIOD(chan));
> +
> +	if (!period_ticks) {
> +		/*
> +		 * No waveform is configured, so don't report a duty_cycle
> +		 * larger than the period.
> +		 */
> +		state->enabled = false;
> +		state->period = 0;
> +		state->duty_cycle = 0;
> +	} else {
> +		if (hlperiod_ticks >= period_ticks)
> +			hlperiod_ticks = period_ticks - 1;
> +
> +		state->period = DIV_ROUND_UP_ULL((u64)period_ticks * NSEC_PER_SEC,
> +						 ddata->clk_rate_hz);
> +		state->duty_cycle = DIV_ROUND_UP_ULL((u64)hlperiod_ticks * NSEC_PER_SEC,
> +						     ddata->clk_rate_hz);
> +	}
> +
> +	pwm_polarity = readl(ddata->base + SG2044_PWM_POLARITY);
> +
> +	/*
> +	 * Without a configured waveform POLARITY has no meaning, so report the
> +	 * neutral default instead of the register's reset value.
> +	 */
> +	if (period_ticks && !(pwm_polarity & BIT(chan)))
> +		state->polarity = PWM_POLARITY_INVERSED;
> +	else
> +		state->polarity = PWM_POLARITY_NORMAL;
> +
> +	return 0;
> +}
> +
> +static void pwm_cv1800b_set_pwmupdate(struct sg2042_pwm_ddata *ddata, struct pwm_device *pwm,
> +				      bool enable)
> +{
> +	u32 pwm_update = readl(ddata->base + SG2044_PWM_PWMUPDATE);
> +
> +	if (enable)
> +		pwm_update |= BIT(pwm->hwpwm);
> +	else
> +		pwm_update &= ~BIT(pwm->hwpwm);
> +
> +	writel(pwm_update, ddata->base + SG2044_PWM_PWMUPDATE);
> +}
> +
> +static void pwm_cv1800b_set_polarity(struct sg2042_pwm_ddata *ddata, struct pwm_device *pwm,
> +				     bool high)
> +{
> +	u32 pwm_polarity = readl(ddata->base + SG2044_PWM_POLARITY);
> +
> +	/*
> +	 * POLARITY on CV1800B is the opposite of SG2044: 0 selects a low
> +	 * default level (HLPERIOD counts low cycles), 1 selects a high
> +	 * default level (HLPERIOD counts high cycles).
> +	 */
> +	if (high)
> +		pwm_polarity |= BIT(pwm->hwpwm);
> +	else
> +		pwm_polarity &= ~BIT(pwm->hwpwm);
> +
> +	writel(pwm_polarity, ddata->base + SG2044_PWM_POLARITY);
> +}
> +
> +static int pwm_cv1800b_set_dutycycle(struct pwm_chip *chip, struct pwm_device *pwm,
> +				     const struct pwm_state *state)
> +{
> +	struct sg2042_pwm_ddata *ddata = pwmchip_get_drvdata(chip);
> +	u32 hlperiod_ticks;
> +	u32 period_ticks;
> +	u64 ticks;
> +
> +	/*
> +	 * Duration of High level (duty_cycle) = HLPERIOD x Period_of_input_clk
> +	 * Duration of One Cycle (period) = PERIOD x Period_of_input_clk
> +	 *
> +	 * Different from sg2042, cv1800b has max of 30 bits and PERIOD must be
> +	 * strictly greater than HLPERIOD. The shortest representable period is
> +	 * two input clock cycles; reject anything shorter instead of rounding
> +	 * it up.
> +	 */
> +	ticks = mul_u64_u64_div_u64(ddata->clk_rate_hz, state->period, NSEC_PER_SEC);
> +	period_ticks = min_t(u64, ticks, CV1800B_PWM_MAX_PERIOD);
> +	if (period_ticks < CV1800B_PWM_MIN_PERIOD)
> +		return -EINVAL;
> +
> +	ticks = mul_u64_u64_div_u64(ddata->clk_rate_hz, state->duty_cycle, NSEC_PER_SEC);
> +	hlperiod_ticks = min_t(u64, ticks, period_ticks - 1);
> +
> +	dev_dbg(pwmchip_parent(chip), "chan[%u]: ENABLE=%u, PERIOD=%u, HLPERIOD=%u, POLARITY=%u\n",
> +		pwm->hwpwm, state->enabled, period_ticks, hlperiod_ticks, state->polarity);
> +
> +	pwm_sg2042_config(ddata, pwm->hwpwm, period_ticks, hlperiod_ticks);
> +
> +	return 0;
> +}
> +
> +static int pwm_cv1800b_apply(struct pwm_chip *chip, struct pwm_device *pwm,
> +			     const struct pwm_state *state)
> +{
> +	struct sg2042_pwm_ddata *ddata = pwmchip_get_drvdata(chip);
> +	bool high = state->polarity == PWM_POLARITY_NORMAL;
> +	bool running = pwm_sg2044_get_outputen(ddata, pwm);
> +	int ret;
> +
> +	if (!state->enabled) {
> +		/*
> +		 * While the counter is stopped the pin is parked at the level
> +		 * selected by POLARITY, i.e. at the level the waveform starts
> +		 * with. Emitting the inactive level would require changing
> +		 * POLARITY, which would make the polarity read back from the
> +		 * hardware differ from the requested one. Disable the output
> +		 * instead.
> +		 */
> +		pwm_sg2044_set_outputen(ddata, pwm, false);
> +		pwm_sg2044_set_outputdir(ddata, pwm, false);
> +
> +		return 0;
> +	}
> +
> +	ret = pwm_cv1800b_set_dutycycle(chip, pwm, state);
> +	if (ret)
> +		return ret;
> +
> +	pwm_cv1800b_set_polarity(ddata, pwm, high);
> +
> +	if (!running) {
> +		pwm_cv1800b_set_pwmupdate(ddata, pwm, false);
> +		pwm_sg2044_set_outputdir(ddata, pwm, true);
> +		pwm_sg2044_set_outputen(ddata, pwm, true);
> +
> +		return 0;
> +	}
> +
> +	/*
> +	 * Write 1 and then 0 to PWMUPDATE[n] to latch new HLPERIOD/PERIOD
> +	 * values while the channel is running.
> +	 */
> +	pwm_cv1800b_set_pwmupdate(ddata, pwm, true);
> +	pwm_cv1800b_set_pwmupdate(ddata, pwm, false);
> +
> +	return 0;
> +}
> +
> +static const struct sg2042_chip_data cv1800b_chip_data = {
> +	.ops = {
> +		.apply = pwm_cv1800b_apply,
> +		.get_state = pwm_cv1800b_get_state,
> +	},
> +};
> +
>  static const struct sg2042_chip_data sg2042_chip_data = {
>  	.ops = {
>  		.apply = pwm_sg2042_apply,
> @@ -224,6 +410,9 @@ static const struct sg2042_chip_data sg2044_chip_data = {
>  
>  static const struct of_device_id sg2042_pwm_ids[] = {
>  	{
> +		.compatible = "sophgo,cv1800b-pwm",
> +		.data = &cv1800b_chip_data,
> +	}, {
>  		.compatible = "sophgo,sg2042-pwm",
>  		.data = &sg2042_chip_data,
>  	}, {
> @@ -296,5 +485,6 @@ module_platform_driver(pwm_sg2042_driver);
>  
>  MODULE_AUTHOR("Chen Wang");
>  MODULE_AUTHOR("Longbin Li <looong.bin@gmail.com>");
> -MODULE_DESCRIPTION("Sophgo SG2042 PWM driver");
> +MODULE_AUTHOR("Hiago De Franco <hfranco@baylibre.com>");
> +MODULE_DESCRIPTION("Sophgo SG2042/SG2044/CV1800B PWM driver");
>  MODULE_LICENSE("GPL");
> 
> -- 
> 2.47.3
> 

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
