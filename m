Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF3FE606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 04:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2UmvkHPn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MadSHW3v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HayeuqC5P8TmGsEmn5S6kNpNOAIaLZQmmJihI7yAmKQ=; b=2UmvkHPnMOInvEv1nO8NBXaN5v
	JrO4GD//1FTxF36rNbawi77/7Y7o8TdaWWn+2HhjqjeOvPaDGuul4e1VHQu7Up8/5r4aqr4Oz3oYy
	lhNEZn4Q0w5i/O9vOV/ZhRrk7/4dabZAwGjenRa2N79FWhrIaF0rbu/mq2TKJQTe4xm/F4AEfXYY3
	jOQjYGsKD+m2KJwX9CJtkWNhDarpl6KpiAFIptTd3+/X23FphFG5ol+U+QVqUkZmPNo3VFcK0umU+
	ehvTy7Lr6pl7kEm5G3/8nMf7G1YExh7TlLNXyzmO7UzZ+UkYZsT1IwDVgrUt9OisDNkVi9//CfQb7
	gV0Drxgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcy29-00000006DP0-2wvo;
	Mon, 14 Dec 2026 04:51:33 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcy28-00000006DOj-38GS
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 04:51:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2430A430A9;
	Mon, 14 Dec 2026 04:51:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B57011F00936;
	Mon, 14 Dec 2026 04:51:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797223892;
	bh=2XXdYkgmCMv0BLswX3KGqyNWXiRWGCGpASkohfRuICk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MadSHW3vWXGbnt+L7hRQRJOTqWix2quTL+Y/uM+5SAI5YQH+N5qtt7H7GLDt9TnAd
	 nztJCHLPcbAZSgscXq2G7oMG6M8Y+3gExu6ZMDJWZcyWtNFp8I2kwoxkkorS+oCMCm
	 OJZZdOOxz5Dhw2NO0oZh7sEzqXV+CfU+FV8/+8vzZdMpZROGuB3RHegOm7fl0zdh9t
	 Ve44tKLT8ufPWkaSntKSAfF8uYtGbSYfdYb3gWUGWU2w4OPCcaIszXaRanGInyQsCy
	 erf+rME1oj4/RQAnKsaiXvGmwpUvtTRxX4fualWs8W+6h1+P/se8qnu4ca7q928iBw
	 FIf9f1YkMuOAw==
Date: Sun, 13 Dec 2026 20:51:30 -0800
From: Drew Fustini <fustini@kernel.org>
To: Han Gao <gaohan@iscas.ac.cn>
Cc: Yao Zi <me@ziyao.cc>, Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Han Gao <rabenda.cn@gmail.com>, linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH fixes] riscv: dts: thead: meles: run the eMMC at HS400
Message-ID: <ax910tvIl6Axkgit@thelio>
References: <20261207-meles-emmc-fix-v1-1-1d532de0fc82@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207-meles-emmc-fix-v1-1-1d532de0fc82@iscas.ac.cn>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 12:34:47AM +0800, Han Gao wrote:
> The eMMC node limits the clock to 52 MHz. The module runs HS200 at
> 49.5 MHz. Reads reach 43.3 MB/s.
> 
> Run the module at HS400 with a 198 MHz clock. On a 16 GiB Meles with an
> A3A562 module, reads reach 163.7 MB/s. Two 256 MiB reads return the same
> data as before.
> 
> Fixes: 8360e1bcc246 ("riscv: dts: thead: add Milk-V Meles")
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> ---
>  arch/riscv/boot/dts/thead/th1520-milkv-meles.dts | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/riscv/boot/dts/thead/th1520-milkv-meles.dts b/arch/riscv/boot/dts/thead/th1520-milkv-meles.dts
> index 1c9de6b37a3e..f23a22c5d08c 100644
> --- a/arch/riscv/boot/dts/thead/th1520-milkv-meles.dts
> +++ b/arch/riscv/boot/dts/thead/th1520-milkv-meles.dts
> @@ -100,9 +100,8 @@ &dpu {
>  
>  &emmc {
>  	bus-width = <8>;
> -	max-frequency = <52000000>;
> -	cap-mmc-highspeed;
> -	mmc-ddr-1_8v;
> +	max-frequency = <198000000>;
> +	mmc-hs400-1_8v;
>  	non-removable;
>  	no-sdio;
>  	no-sd;

Reviewed-by: Drew Fustini <fustini@kernel.org>

Thanks for fixing this. It is late in the cycle, so I will queue this
once 7.5-rc1 is out.

Drew

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
