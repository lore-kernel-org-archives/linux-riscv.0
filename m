Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B14B9606A31A
	for <linux-riscv@archiver.kernel.org>; Sat, 26 Dec 2026 15:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kzsV21kA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=XaBtRnwq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Subject:
	Cc:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=THDJaqFBtnGISSJkD/yKoi0bT3zkU9f606xzo8q10ao=; b=kzsV21kA/buiguYLiItFrZKcco
	HTME1tRohjmGYiOttQ7vhtlXexzVZeaC1foCGIPiCIGqZYoFQPkU1TSAnIPUQ+v1wR2dFDcD6upLS
	TURY7ZXXKpQHJWwWjpgWAd/pwaO/O0w278maMc9vyeknA5Dvrm5tCyRhpQZwrh+SpLv8Pdk1JFPQB
	L2D4ZEwz5NbLPyM4hk3HFW/u+0ROpgNNleYmO3zpLycZy22WActb5G9j0s1xQxfgKg09zRNw/Uy+N
	Z/rmCmNqo/5DeGqYd+YYN88w/u00zGcjWpP7cAle15zB0w1ij/erDOZm3E5RL7tJXY6W7Wbm7DQTV
	d9gm86Xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhTnb-0000000HYAw-0UCg;
	Sat, 26 Dec 2026 15:35:11 +0000
Received: from mout-p-103.mailbox.org ([80.241.56.161])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhTnX-0000000HYAG-0kfc
	for linux-riscv@lists.infradead.org;
	Sat, 26 Dec 2026 15:35:09 +0000
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jxRVt4mWmzKngh;
	Sat, 26 Dec 2026 16:35:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798299302;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LACkY449gsCiqOg4BdDT03h+CY+jYvxDLZhOsvFpqPo=;
	b=XaBtRnwq9BTAP59QrNRqhl3c9DHNdgHC+2O9jAYaXgPs6/YNMAN1zRoBkFDKJpYA9Q6O8j
	L+gD634wAT6t600VFBGEtfoBdInXklK3tKIbZHWiJGXURubs2Thy8dvHZYIB1mupYEQgzg
	cSB9oEycoqDkpEdYUIm8jBVZmslhAe4zhyzmIQby/kO4ncGncBpvNjC7sY8gpYDlI0aIQO
	Nc8pVoTK5FHkqxO111AWRKbH1jKfKTsJqtI+6W7s/XRF1So1M2ggSx0wXwFlyJfJveKIwO
	qAr8zd6Bd3frQYp/jPbXxMBboTbaiBXzJhRHCcAX3redDd/49hHMh2j2hqWsAg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Sat, 26 Dec 2026 23:34:53 +0800
Message-Id: <DNURWAIOOOJA.3CNBZKAG41VH6@mailbox.org>
Cc: <devicetree@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <sophgo@lists.linux.dev>
Subject: Re: [PATCH 1/2] riscv: dts: sophgo: sg2000-milkv-duo-s: Fix pin
 power-source voltages
From: "Shuwei Wu" <shuwei.wu@mailbox.org>
To: "Inochi Amaoto" <inochiama@gmail.com>, "Shuwei Wu"
 <shuwei.wu@mailbox.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>,
 "Chen Wang" <chen.wang@linux.dev>, "Joshua Milas" <josh.milas@gmail.com>
X-Mailer: aerc 0.21.0
References: <20261226-b4-sg2000-duos-uart4-v1-0-a3468112b067@mailbox.org>
 <20261226-b4-sg2000-duos-uart4-v1-1-a3468112b067@mailbox.org>
 <ay9xeauoTp0BEVG1@inochi.infowork>
In-Reply-To: <ay9xeauoTp0BEVG1@inochi.infowork>
X-MBO-RS-META: q9ywjijq987bh9rt89pbxbri8seeoehd
X-MBO-RS-ID: e39dc965f3898ea5464
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_073507_373615_6B1A73B6 
X-CRM114-Status: GOOD (  13.94  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Inochi,

Thanks for the reminder.

On Sat Dec 26, 2026 at 3:52 PM CST, Inochi Amaoto wrote:
> On Sat, Dec 26, 2026 at 01:49:40AM +0800, Shuwei Wu wrote:
>> Fix the power-source values to match the Milk-V Duo S v1.1 schematic,
>> where VDDIO_EMMC and VDDIO_VIVO are 3.3 V and VDDIO_RTC is 1.8 V.
>> This avoids a voltage mismatch when probing mmc1.
>> 
>> Fixes: 66153532fb18 ("riscv64: dts: sophgo: add initial Milk-V Duo S board support")
>> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
>> ---
>>  arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts | 14 +++++++-------
>>  1 file changed, 7 insertions(+), 7 deletions(-)
>> 
>> diff --git a/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts b/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
>> index 78a257839f6f..99169198b859 100644
>> --- a/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
>> +++ b/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
>> @@ -40,21 +40,21 @@ emmc-rstn-pins {
>>  			pinmux = <PINMUX(PIN_EMMC_RSTN, 0)>;
>>  			bias-pull-up;
>>  			drive-strength-microamp = <10800>;
>> -			power-source = <1800>;
>> +			power-source = <3300>;
>>  		};
>>  
>>  		emmc-clk-pins {
>>  			pinmux = <PINMUX(PIN_EMMC_CLK, 0)>;
>>  			bias-pull-up;
>>  			drive-strength-microamp = <10800>;
>> -			power-source = <1800>;
>> +			power-source = <3300>;
>>  		};
>>  
>>  		emmc-cmd-pins {
>>  			pinmux = <PINMUX(PIN_EMMC_CMD, 0)>;
>>  			bias-pull-up;
>>  			drive-strength-microamp = <10800>;
>> -			power-source = <1800>;
>> +			power-source = <3300>;
>>  		};
>>  
>>  		emmc-data-pins {
>> @@ -64,7 +64,7 @@ emmc-data-pins {
>>  				 <PINMUX(PIN_EMMC_DAT3, 0)>;
>>  			bias-pull-up;
>>  			drive-strength-microamp = <10800>;
>> -			power-source = <1800>;
>> +			power-source = <3300>;
>>  		};
>>  	};
>>  
>> @@ -74,7 +74,7 @@ i2c4-pins {
>>  				 <PINMUX(PIN_VIVO_D0, 7)>;
>>  			bias-pull-up;
>>  			drive-strength-microamp = <4000>;
>> -			power-source = <1800>;
>> +			power-source = <3300>;
>>  		};
>>  	};
>>  
>> @@ -152,7 +152,7 @@ uart4-data-pins {
>>  			pinmux = <PINMUX(PIN_UART2_TX, 5)>,
>>  				 <PINMUX(PIN_UART2_RX, 5)>;
>>  			drive-strength-microamp = <10800>;
>> -			power-source = <3300>;
>> +			power-source = <1800>;
>>  		};
>>  
>>  		uart4-control-pins {
>> @@ -160,7 +160,7 @@ uart4-control-pins {
>>  				 <PINMUX(PIN_UART2_RTS, 5)>;
>>  			bias-pull-up;
>>  			drive-strength-microamp = <10800>;
>> -			power-source = <3300>;
>> +			power-source = <1800>;
>>  		};
>>  	};
>>  };
>> 
>> -- 
>> 2.55.0
>> 
>
> I think you need an extra check, IIRC 3.3V and 1.8V pin have different
> drive strength. This means changing the power-souce may not be enough,
> as the same strength value may lead to different hardware strength.
> Please do a double check. Thanks.

I checked the pin groups against pinctrl-sg2000.c and the pinconf-pins
output on the board:

- emmc_cfg on VDDIO_EMMC, IO_TYPE_1V8_OR_3V3, 1800 -> 3300mV:
  Before the fix, emmc_cfg failed to bind due to the VDDIO_EMMC voltage
  conflict, so the pins stayed at their hardware reset default of
  reg = 2, which is 10800uA at 3.3V. After changing to 3300mV,
  drive-strength-microamp = 10800 matches sg2000_18od33_3v3_oc_map[2]
  exactly, so the hardware setting stays at reg = 2 and 10800uA.
- i2c4_cfg on VDDIO_VIVO, IO_TYPE_1V8_OR_3V3, 1800 -> 3300mV:
  drive-strength-microamp is 4000, which is below the minimum of both
  sg2000_18od33_1v8_oc_map at 7800 and sg2000_18od33_3v3_oc_map at 5500.
  Both select reg = 0, so the actual drive strength on the 3.3V rail is
  5500uA.
- uart4_cfg on VDDIO_RTC, IO_TYPE_1V8_ONLY, 3300 -> 1800mV:
  PIN_UART2_* are IO_TYPE_1V8_ONLY, so sg2000_get_oc_map() always uses
  sg2000_1v8_oc_map regardless of power-source. 10800 is below the
  minimum 12800 and selects reg = 0 at 12800uA.

Although the hardware register values stay unchanged, I will update i2c4_cfg
to 5500 and uart4_cfg to 12800 in v2 so the DT matches the actual table entries.

>
> Regards,
> Inochi

-- 
Best regards,
Shuwei Wu

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
