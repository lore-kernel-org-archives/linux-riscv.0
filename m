Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF963606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 22:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rSazumi7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdvfydUC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Bk2pwxPbs6mUerMU13+ACZGCw7HwEF4lyZfMIr4edfY=; b=rSazumi7bD9zQglvtuR5dUbSTX
	mXUeos2C4gpsMIfUTIGTBAt+7soUMb1Oh07MZaoPWx4gixOKHCQppZSTOYZzpUoCMyNLIhFikACTL
	Yh2m2XNmXlD+IkyXng72vI3/p4ppZbrteLKYkSa1c5Y34XfHvYcBoOads1AszouKtj31cfAE7m+f5
	3WR740o6L4FSgRR12hru2q9cvsbLieDKHWIJq3TbLAXNr5e2rzVhDzQ6FKOzYr2IqDu9Nd1Ie9YG0
	A4tjJ/yM8RywpqCGQbr1s+CoOrR4/H0q286tH7qv5jNJfoIDfZTIosqajLQMFiglBOPVSuNsTBkVf
	SiNxkyNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ7B-0000000314s-3skF;
	Mon, 28 Dec 2026 22:22:49 +0000
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ6n-000000030Oi-1VmP
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 22:22:28 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f715bcb8fcso33975745ad.0
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 14:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798496544; x=1799101344; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YWoBNmndFtyPJ7HRMAVFZAB44dJnpjFJ1heP8vL2iNw=;
        b=tdvfydUCsbDd+QMgG1aDcamvIFBIRHvWqeXdB1Yyu43v2326R8MgbbV7xq/T1ktNK4
         rTGb946jwCh6pEjikCGHiyCT/is+P0nfAxJl+saOVflQ8Q1CSEsjGOqH3YxeQ8zOUjGZ
         QF6WIhEwWWHtpSj2tWoZdeFvZNdymSDbA8/R2SorjawOPWALt7PRIbzTYVlNnwoFJpEZ
         TvjSMc2gNBOc3rhS2p8TiRWhRP+klHsCVjkk9biwaiIutIHqM6CLnewh/lp0wH2fxvA1
         z/fqZho4RcraNNmg48TSJv9U+Ol1KHzhQNBL193eWvT89SlTlIAwrY5MM4w0fPpTWFNG
         pi2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496544; x=1799101344;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YWoBNmndFtyPJ7HRMAVFZAB44dJnpjFJ1heP8vL2iNw=;
        b=JKxrijoTZAgtWK/8KGWaH+rRZnWx1OI6ofeTPcBd/LsWvmtnJRIf73iv09xsqVVj2J
         B0/zhH+3+1M7d0abK9Uvb/DOfz0HyWrGdGGTF9B5q8hyGiPSfsSJkJytCK+Xssvq69Uz
         iwDqHlINe9qYW/RbSVLzIKxqd61duGhuwV3hbc3GhTlslp2agMW4xxB8tVcj1VZGQWHE
         HFY1hX6Yt4ldQkhneAa/sjPN8mUkWtiLphSB/JokZNGUhVDP3MuS74oRUZKJgEzEv2Xb
         1IYajO35b17Y4kdY+6wDfuUIECPZFPBCfhjF+qZyh0Djd6QqYG1DNta3uAyktCJ8fzum
         BVMg==
X-Forwarded-Encrypted: i=1; AL+hErEmJ8nRRs1NOmbUO3M+2QXa7Sl4YyArURC816SFggctrAFcD+0A9tgYoWBp+9qV2cV7AlZuxPqA9CMU8Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uF8vM7GdIFW4TRhQ8+LKIr/iwHd/mNF73qJSqe/QVinGNafEXkI
	5i44VGrYcHmIipJrHWP5tkQQ/xYm4ClRnFjZ24beSthPcqYsEyCREqwQ
X-Gm-Gg: AZFdTZcPic+evgzM2ap1ANtCAjM6gFyUP2fozUF72+YRKFwaQUv2s/evCZdkA0Lrti4
	UEaLwNE2eSFmBAEeMj8ZK2SnSRpE061CmMQOexxmKlT6zYNq5F3wfGFK+nY3bE3IGSzN5c28EXF
	g3XhQ6ugmrDGeAER6ACJh3G8rEowYJpdptPKVfYvJmdXWtdPbhVcSQSX1PwWASKC4T84iKgf/fW
	btEoHSkbB8BQX3vZggCNtiRO5Esa7GYay+2zoGP7bYNInXq+MJx+8h4U+gbw4obASXbw2DgEj5p
	c+7InE25zXZXiJPyuljfaGqJVcL7EPDvpW6jxraJbeIp9QG7t1m3t26iv29a/F4se3lQQ/9JbKR
	dh2fSZThL/9hP6wdWknXHpAj8XcKKAFR9JFwnwFz/HMMi7qhRkergSlg1XJTQyBuUYR1MNnbOcD
	lByBdv5slAVbcZlH3noOuZhAXGTkjSgp1oUSUMHYW4s4GnCoomxD+hcR2GogzFEgid8dy6V2Ihh
	N/tguYd6vaF1EkD63HrbuK9tnY/KU3lkTAjHjY143fQHSrKijov4HqdNz5HdK5oINgoFQqoCGpm
	x2FWa+DrL08Gw7jlA7T/tQd+b/2VlWKQM387FFRJ6pZmbGQN
X-Received: by 2002:a17:903:98d:b0:2e2:e3aa:7a35 with SMTP id d9443c01a7336-2f7723259fdmr170200815ad.36.1798496544264;
        Mon, 28 Dec 2026 14:22:24 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7ced1ae2esm73673765ad.6.2026.12.28.14.22.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:22:23 -0800 (PST)
Date: Tue, 29 Dec 2026 06:21:44 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Inochi Amaoto <inochiama@gmail.com>, 
	Junzhong Pan <junzhong.pan@spacemit.com>, Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/5] riscv: dts: spacemit: k3-pico-itx: enable USB-C
Message-ID: <azLgK88XQBQBtgh1@inochi.infowork>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-5-afedf9d632da@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228-usb3-phy-driver-v1-5-afedf9d632da@redhat.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_142225_426609_985E8A59 
X-CRM114-Status: GOOD (  21.06  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 03:23:16PM +0100, Iker Pedrosa wrote:
> Enable USB Port A, the board's USB-C data connector. The FUSB301 CC
> controller drives the orientation mux autonomously through its DIR pin
> on GPIO86, so no orientation graph is needed. Until the CC controller
> gets a driver the port is limited to peripheral mode at high speed.
> 
> Mux GPIO86 to its usb30 drd dir function. The group sets no
> drive-strength on purpose: the pad is an input, and setting
> drive-strength makes the pinctrl driver rewrite the bank-wide IO power
> domain register (pins 76-98), which the pcie0 perst and clkreq pads in
> the same bank require at 1.8 V.
> 
> Tested on the board: the port enumerates on a host PC as a high-speed
> mass storage gadget (0525:a4a5).
> 
> Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
> ---
>  arch/riscv/boot/dts/spacemit/k3-pico-itx.dts | 19 +++++++++++++++++++
>  arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi | 13 +++++++++++++
>  2 files changed, 32 insertions(+)
> 
> diff --git a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> index 18d299b0f7fb..3a072090ae88 100644
> --- a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> +++ b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> @@ -375,6 +375,25 @@ &usb2_phy {
>  	status = "okay";
>  };
>  
> +&usb3a {
> +	phys = <&usb3a_u2phy>, <&usb3a_u3phy>;
> +	phy-names = "usb2-phy", "usb3-phy";
> +	maximum-speed = "high-speed";
> +	dr_mode = "peripheral";
> +	status = "okay";
> +};
> +
> +&usb3a_u2phy {
> +	status = "okay";
> +};
> +
> +&usb3a_u3phy {
> +	/* PHY copy selected by the FUSB301 DIR output on GPIO86 */
> +	pinctrl-names = "default";
> +	pinctrl-0 = <&usb30_drd_dir_0_cfg>;
> +	status = "okay";
> +};
> +
>  &usb3b {
>  	phys = <&usb3b_u2phy>;
>  	phy-names = "usb2-phy";
> diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> index 94b9d6698265..81dd3702bed1 100644
> --- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> @@ -821,4 +821,17 @@ mmc1-uhs-clk-pins {
>  			power-source = <1800>;
>  		};
>  	};
> +
> +	usb30_drd_dir_0_cfg: usb30-drd-dir-0-cfg {
> +		usb30-drd-dir-0-pins {
> +			/*
> +			 * Input pad: no drive-strength on purpose, setting
> +			 * it would rewrite the bank-wide IO power domain
> +			 * (pins 76-98) that pcie0 keeps at 1.8 V.
> +			 */
> +			pinmux = <K3_PADCONF(86, 6)>;	/* usb30 drd dir */
> +
> +			bias-pull-down;
> +		};
> +	};
>  };
> 
> -- 
> 2.56.1
> 

I have a doubt on this DT file. IIRC the PICO-ITX uses the fusb301
as mux controller, and the type C port will has stay idle if no
driver for this mux. so I think there is a node missed

Regards,
Inochi

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
