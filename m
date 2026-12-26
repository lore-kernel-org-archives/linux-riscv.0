Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9A3606A31A
	for <linux-riscv@archiver.kernel.org>; Sat, 26 Dec 2026 07:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M6c0cWU7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BR+tRbIL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nC51rnG/agJ8D5cCUoee49KoCJBJXh0I2eSPX2u517s=; b=M6c0cWU7C16nOk467937Ycc9jW
	GLj/o0xw60IJGfqohy3n3DfTIbRiPissG+pQe+E7lW3yA4h3bIhvO6jVnn+KItU8CksjL9e6FrlZZ
	f8HbIgDhDKG09NbFkmLGa+PvtX/uTzUXujqPqpkHy/D/YXb7/GPpnyIjUcDQ2eYCzvf4pVn7xLnZE
	SOkUcxJOFuf5VKAEhSgMkV7txrgaqrHj7kM2goQt0YydWLWFRdor7bx0/G97XID/YvbwXfNLQXB4o
	80xtpBCzk9xAoZvIBEhcSExpc7Ffpwipe918EnRX6JtV6ICC2jgnG3U+e+eFt5crSPVJOhTOS9u2b
	y9z7UDmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMa6-0000000H6iy-2MzN;
	Sat, 26 Dec 2026 07:52:46 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMa2-0000000H6id-3nJH
	for linux-riscv@lists.infradead.org;
	Sat, 26 Dec 2026 07:52:44 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f7470ce351so38931585ad.1
        for <linux-riscv@lists.infradead.org>; Fri, 25 Dec 2026 23:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798271561; x=1798876361; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TI0mXcGtSKoXVlxyFqoH0YNvQjpdY9gO5S07RmihjMk=;
        b=BR+tRbIL/vbQy2ikuf5T9zkA3BndvZwjP515LRjniOBbSVoS8XZmu9+7hhjnjGodc+
         dIYo38J9+CbcqKs3XCfCIL1LRX6d9JGk89StkiDJZbeSiMN1b813SLv4IMv1CymXu4Em
         R7nLETyS28MJP2BH0eLLiQkoT5YyTdbplV0wrwmwOZQkSBEtM/qHXpVpIKiE+qO3B2FQ
         ZeqrWNjLW5i1XWhhDLfoGJkmnBGeOLuSjH7dom+Ddb3wWBijzCnz/MF78yy/5GxNxNM4
         AS3PHmtAynNY2rUpGKxEfeMCmiE5NrYXIElGypiMy1cnE4r+9z2nUlz482DPA7S/fRoI
         Nz2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798271561; x=1798876361;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TI0mXcGtSKoXVlxyFqoH0YNvQjpdY9gO5S07RmihjMk=;
        b=QlJFoStnGcZHyEjpokk/LqloZpWLU+gqzN6aULK21KYoLhpdnqxgt7OvPrr7LBY9uC
         O/j1119beY0OLetFLvLWkB5cMVjabarLMyTOitGNBTRweo6mc9D+pW729myMG0WnuTdm
         9OLhIw42+580L/X1fuxLwSF71cmWWVXJDFQH18NLT2YjQU8/Ob0bZUWYZnIesDZVZSC5
         pqsNnyG4RgBy0aplIVzD0Bf+cddRci1lCuKidUVOAzs1I4eM/wXTz0G2E2FVI1nLEd7e
         LNmYGWNTjDkfyiubusyxaX2aS2+gxLy55ckakBFKAOHtSq+WkZX5064mALX17Ek4J8Rv
         dBZA==
X-Forwarded-Encrypted: i=1; AL+hErFn+7iCJjXKmEq3e+WIaFa84jB6wVa2cka8PDaKzEldgS6unBS1S8EykGt0jiXrARZyaDNlWIyKOV7/Dw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEBeMYfuW3II1AFPZRhZBXI5WBdxCawUJSde6Vw3tEKEds7gx53
	U2rOMrkhktn0pt/nP6uGrvAUjCi1mjgQ3WP5XzgKhHvmlN0fD3nsMYfx
X-Gm-Gg: AZFdTZcukhC/Y6bMUhHml+SeyEWWZd10E7Iyf6nLduAZ+NT+xdFwdPw4w7pPueIewzc
	todsqO4sR00pxRoFQZnqEMOAE6CyYDxAax0u1ZvZKM5z2WMN7zZOwgtLfNU+ffDO4f4hPBa4ezb
	DRv+muwvbvnN8gPg2SB3h1QMatfZXGmJZk88PHwLSuDzZPwK7f4oIPnuuzukwF0tIpS5Dn4dvZQ
	BX05caroA7wJDmX/4rI4rw6g+NJ/d3al8i2mxbAN2GazdYhYZQBxZ7wRCKouqKeVrvTY3jWRHJC
	qVaHoirjTn0MNKMC6nIeOpyGTfMjGvl/axxVEwaVqvO+KaE3jJP7ozhGmFwlU2cDYEh2XTRPnZr
	8hENy+eDMgjqbui256s7m6xJ5NAsCcCD58+EDkoAByAHAMxM0ZRmNio6mNSWJ2jojqdicJAF7sk
	Zb3tRYtMMG9UIf8llGfJugNyPi/GJMQxr8ogI2FhTR88wFEXqDK5Wdh/KWzJJ/bWyfiOUG6lwlM
	r7eCyW596PkO5Rsho8hFtoOGk/oGyAUelSkgtqI9PTJ8NvweazKJieCtVo4MAqZpu/9WTArQGNe
	lGLySv9b1N7PZtMS3hYMAAp/QpS5sl3TwWIdTg4adi8M7wkkYg==
X-Received: by 2002:a17:90b:3c49:b0:3bb:f5c6:24e1 with SMTP id 98e67ed59e1d1-3bbf5c6251fmr7504317a91.8.1798271561542;
        Fri, 25 Dec 2026 23:52:41 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7cd43009bsm25498495ad.9.2026.12.25.23.52.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:52:41 -0800 (PST)
Date: Sat, 26 Dec 2026 15:52:09 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Shuwei Wu <shuwei.wu@mailbox.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>, 
	Inochi Amaoto <inochiama@gmail.com>, Joshua Milas <josh.milas@gmail.com>
Cc: devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	sophgo@lists.linux.dev
Subject: Re: [PATCH 1/2] riscv: dts: sophgo: sg2000-milkv-duo-s: Fix pin
 power-source voltages
Message-ID: <ay9xeauoTp0BEVG1@inochi.infowork>
References: <20261226-b4-sg2000-duos-uart4-v1-0-a3468112b067@mailbox.org>
 <20261226-b4-sg2000-duos-uart4-v1-1-a3468112b067@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261226-b4-sg2000-duos-uart4-v1-1-a3468112b067@mailbox.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_235243_060821_C5003978 
X-CRM114-Status: GOOD (  16.31  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 01:49:40AM +0800, Shuwei Wu wrote:
> Fix the power-source values to match the Milk-V Duo S v1.1 schematic,
> where VDDIO_EMMC and VDDIO_VIVO are 3.3 V and VDDIO_RTC is 1.8 V.
> This avoids a voltage mismatch when probing mmc1.
> 
> Fixes: 66153532fb18 ("riscv64: dts: sophgo: add initial Milk-V Duo S board support")
> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> ---
>  arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts b/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
> index 78a257839f6f..99169198b859 100644
> --- a/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
> +++ b/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
> @@ -40,21 +40,21 @@ emmc-rstn-pins {
>  			pinmux = <PINMUX(PIN_EMMC_RSTN, 0)>;
>  			bias-pull-up;
>  			drive-strength-microamp = <10800>;
> -			power-source = <1800>;
> +			power-source = <3300>;
>  		};
>  
>  		emmc-clk-pins {
>  			pinmux = <PINMUX(PIN_EMMC_CLK, 0)>;
>  			bias-pull-up;
>  			drive-strength-microamp = <10800>;
> -			power-source = <1800>;
> +			power-source = <3300>;
>  		};
>  
>  		emmc-cmd-pins {
>  			pinmux = <PINMUX(PIN_EMMC_CMD, 0)>;
>  			bias-pull-up;
>  			drive-strength-microamp = <10800>;
> -			power-source = <1800>;
> +			power-source = <3300>;
>  		};
>  
>  		emmc-data-pins {
> @@ -64,7 +64,7 @@ emmc-data-pins {
>  				 <PINMUX(PIN_EMMC_DAT3, 0)>;
>  			bias-pull-up;
>  			drive-strength-microamp = <10800>;
> -			power-source = <1800>;
> +			power-source = <3300>;
>  		};
>  	};
>  
> @@ -74,7 +74,7 @@ i2c4-pins {
>  				 <PINMUX(PIN_VIVO_D0, 7)>;
>  			bias-pull-up;
>  			drive-strength-microamp = <4000>;
> -			power-source = <1800>;
> +			power-source = <3300>;
>  		};
>  	};
>  
> @@ -152,7 +152,7 @@ uart4-data-pins {
>  			pinmux = <PINMUX(PIN_UART2_TX, 5)>,
>  				 <PINMUX(PIN_UART2_RX, 5)>;
>  			drive-strength-microamp = <10800>;
> -			power-source = <3300>;
> +			power-source = <1800>;
>  		};
>  
>  		uart4-control-pins {
> @@ -160,7 +160,7 @@ uart4-control-pins {
>  				 <PINMUX(PIN_UART2_RTS, 5)>;
>  			bias-pull-up;
>  			drive-strength-microamp = <10800>;
> -			power-source = <3300>;
> +			power-source = <1800>;
>  		};
>  	};
>  };
> 
> -- 
> 2.55.0
> 

I think you need an extra check, IIRC 3.3V and 1.8V pin have different
drive strength. This means changing the power-souce may not be enough,
as the same strength value may lead to different hardware strength.
Please do a double check. Thanks.

Regards,
Inochi

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
