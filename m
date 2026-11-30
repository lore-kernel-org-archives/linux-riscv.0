Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF331606A320
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 22:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O61IVwZJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eadlqw6M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uMPGiLzbEhDAQZGZcfEumGQGwv732+/XYtoUHpdlkZA=; b=O61IVwZJtXXVw9NhLRQTUjpm5Z
	NXt5zrlaDENgI73kiCbZa889WwPEMcQR8+5HWp567plXrhrKXf/toyfMt4NzfEuJUvQBQ70TG02iG
	mf50Q4RQESdy9TVCzUrFL8w4DftGqdfgTMxlA8oXhbPXgq03wp88n1JG4H+phjhgk9Vu9tuKrwwSW
	dGUqK9+wdWXuJW8wZImWnla9rHVOdVgczN0uqGSHx826/eYOXqkF0TqfLvzBrqL8ubz0gAVY1DP7v
	5anBjWwWPvOF7nhgAMTaH1yPL9erAzN3DgEU3ZIqjWCdXe4DA73bgfkKwSJudfWOrmDP3KJJRQNZS
	VVTbrxSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYABe-000000060Ay-1O76;
	Mon, 30 Nov 2026 22:49:30 +0000
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYABa-000000060AW-3sqM
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 22:49:29 +0000
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-cd6acc50b8dso5535522a12.3
        for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 14:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796078966; x=1796683766; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1/MR5IFBb6YN7AmDTmxbnBQJzz5IVoj2psD3TEwXvG4=;
        b=Eadlqw6MFRXwFlZf8i0h6wuS5L2YD11/Y25MFY+/BHai0gXZIWAhwUNrN2TbFEC3f7
         HP6HrNFIfiV33EDSeR0wnedrx7+92+6vUNzyr24tSKjy5bNAhwmoiGdln/7hN1FJA/uz
         eB2TuNZDo+x6fpgQKtc2ky1VcQYplWyr1k6qE8c0QHJ23zEFBY//oTOPdCb4noRvVGeT
         sECuoLf3SaQHlbKk+ni++7dPkwRmGVZNIr6TUe5IQ+JBbyaF5jNu1iCyDnbkOvFKcz4K
         tjYnJ2CBJfiCuM7uJOHzuYE9+oF9ajqTzes/25cjBW0BvTgRwMTn7OTpXOYj9YAJsVKb
         FuCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078966; x=1796683766;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1/MR5IFBb6YN7AmDTmxbnBQJzz5IVoj2psD3TEwXvG4=;
        b=MxfwGtJK0eY6ff+mroWhgR+pu5pryD/mEgt5v3BbVO/nazfwkpSaN+rJDbTC27SFCb
         awSN9WCuOcHWIbCcg36cmTqzPiARMQ2SixsAgemUqn84hz2yA0OyfMizXSjZigmSP1Gi
         znVoKo16EFuG9W5ndPZP1Is1Yi+B3XB2pMBQ1MT+bo/i3xOWWSp5hzeUEs3sbvMTZgal
         Yynwzjk+bAjYnEhsbiSC19Bfzii9jLvSnjhKj0n96etH7kDI6AGE0rE9DLt5IEybY6yH
         NQBj3fLy4QLhSRQew3Z/O2sTP0HWXOSXnCEURH52rC9ViQNN+ZkWF1pcLaLvUfD/SvGz
         +ZQA==
X-Forwarded-Encrypted: i=1; AL+hErHOKdilt6GZK9CXDzGBvNkPSvrtJy8VVi2zl4Gcht3zjpph1hq7lMIud8GK9ZjXNeV+g+g0gMnenCaCAw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/X4m2qyRnS2Ks6x3vxDfCpEP+CKpXKqSlj/dYz0y1QSNG/OYNW
	FIlrSj2jJbbskBxLjj4a8ZnRWe63N65D3v0zi60HIgE2ePS8aRFOv/4q
X-Gm-Gg: AZFdTZc6ZYFRH2PaYcSY+BCE4K8L4ceTXVTeXYJkbyfclYFNbld3mimSmGh6p8U7HAU
	OuGwNOlVLH2lXk23rRALThPSrBKeY7Bd3oQ6qltgSE12cK57EGnl+j2f/zNOhioCrMqCKM3hYkH
	Ntjfq6PayK5N/oS5Hzc3WsmczGEoNEExyRDLsOXWQKMwN73m1RL9IzxQjb+LvurrK6SsKcT6jPq
	/rsdY3ccBYCnzjLdRhaAx6clVV8lDCRDF15aO+nd+yme9SgUubIRZYgESzjHArJ05h5fOb7Z5KJ
	gHTucqWWhEPb6MWJsckfZpn92u43mBAVmx+JQI5r/vOZhOQ1DH4MQoSZCAIenfr5s/SyPOrklkf
	GremxTpwiRvRtnFpDoF7kGOMtGTs79OLbv0rKqcBsMWCk+9pnVA7EVVpgemUR6BpBIFiSD+h/dx
	/HVB4ZEue6VRp1DYdqAAvKoZEWbQaYm8uOnKXatrOi8/xqoBsua0g9oBnaXD8BYVxtsXcZOrkBE
	4OmTDUMliFyxfaIwhGEIriREwaT4npbJaxQd8ModF4XVZLb7Ucg1UgGOeCRuoPKMbD0CUWDx7p6
	2oYmGQlideoj/YHu7cfRMtEHxA==
X-Received: by 2002:a17:90b:2651:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b55c8aa5f7mr5993576a91.63.1796078965940;
        Mon, 30 Nov 2026 14:49:25 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm57200007a91.16.2026.11.30.14.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:49:25 -0800 (PST)
Date: Tue, 1 Dec 2026 06:49:12 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Han Gao <gaohan@iscas.ac.cn>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>, 
	Inochi Amaoto <inochiama@gmail.com>
Cc: Han Gao <rabenda.cn@gmail.com>, Chen Wang <unicorn_wang@outlook.com>, 
	devicetree@vger.kernel.org, sophgo@lists.linux.dev, linux-riscv@lists.infradead.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] riscv: dts: sophgo: sophgo-srd3-10: Increase PHY reset
 deassert delay
Message-ID: <aw39YRJIS0Z9AZQQ@inochi.infowork>
References: <20261201-srd3-10-phy-reset-v1-1-8ed7d97ee80c@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201-srd3-10-phy-reset-v1-1-8ed7d97ee80c@iscas.ac.cn>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_144926_969961_67C8C884 
X-CRM114-Status: GOOD (  19.66  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 05:21:35AM +0800, Han Gao wrote:
> The YT8531 PHY on SRD3-10 is not always ready 10 ms after its reset is
> released. When phylib configures the RGMII delays at that point, MDIO
> reads can still return 0xffff and the RX delay stays at its reset
> value. After the interface is reopened, the link comes up at 1 Gbit/s
> but received traffic is broken.
> 
> Increase reset-deassert-us to 50 ms so that the PHY is ready before its
> registers are accessed.
> 
> Fixes: 2c7ef3dc129f ("riscv: dts: sophgo: sg2044: Add ethernet control device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> ---
> Give the YT8531 PHY on SRD3-10 50 ms after reset deassertion so that
> phylib can reliably program its RGMII delays.
> ---
>  arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts b/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts
> index 88ddc8e793f62b4119b2df92ba6357c8e6e75c46..f80e703356e4df13aa1e755f6fc4dcf3984bd832 100644
> --- a/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts
> +++ b/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts
> @@ -47,7 +47,7 @@ phy0: phy@0 {
>  			reg = <0>;
>  			reset-gpios = <&porta 28 GPIO_ACTIVE_LOW>;
>  			reset-assert-us = <10000>;
> -			reset-deassert-us = <10000>;
> +			reset-deassert-us = <50000>;
>  			rx-internal-delay-ps = <2050>;
>  		};
>  	};
> 
> ---
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> change-id: 20261201-srd3-10-phy-reset-5abcc7829d95
> 
> Best regards,
> -- 
> Han Gao <gaohan@iscas.ac.cn>
> 

LGTM.

Reviewed-by: Inochi Amaoto <inochiama@gmail.com>

Regards,
Inochi

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
