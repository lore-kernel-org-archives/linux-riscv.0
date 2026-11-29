Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC7F606A325
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 04:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hnIy3qDQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sbvcu6WB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CtnI9KhX/uG3jFz0rkUENl5fDNt0yS/WxSpkAiHJPuE=; b=hnIy3qDQySkxYNYyK/r/lnGbu+
	/5+gSA4uPdxdj+eM8OM3Bz5rHQV+maS7LoYcFTpoCm3aBx2KAOy+bh4ijRQhjM2Jse0OEZ/86+973
	2fWsaznpJhQ3JiPODDetbbCHQTV8fIZ0QqUpX3hBBtbfcEZTWpXxyNZKtj2qbj42HQmKFCfXm280o
	GaFRA0NoiFR7n8mfmJh3xo4mwryh2duYqT66VagSBt2zp/gw5dNtVCajE9scwpokFLMWV5SlMMJLM
	diFIz9WYyrI5FgpKCkPfV+CuncNgv5+LDU/0EaiDXgsWcdXNtJlgGrM6jc2YsymSJstRzhC0yJ8hJ
	iOO3Inuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXW8H-00000001Ym2-2w4L;
	Sun, 29 Nov 2026 04:03:21 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXW8F-00000001YlD-284V
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 04:03:20 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f11330e550so10035185ad.0
        for <linux-riscv@lists.infradead.org>; Sat, 28 Nov 2026 20:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924998; x=1796529798; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QBBONuKmIi9mZL0WHBMA7Pn9M8mbCoPWFhCSTMJ/4xA=;
        b=Sbvcu6WBaGSitqRJGovubRsmcK3jM0BdGCUstGscnCa4VR6SFRE1YismIJvg8tu6PO
         1jS1HV9GpxH4MI7NBk/m/u80N6rCzG+yp/1elbp4jLuKK95VhYxfLm56s2HKzPCPlSmr
         WMJ50HyBzUtg2PHG9CKqushrbjyaP+7oqTkZaPjBXEXWLMJj0eRepgvFBKXOaDUHmtGB
         P1xmNaGcLxC5xV8Ria23wbOG44eCFCG+pO8al1KJq/R49wZkRdGKGEGu/xYf3lWSEOMy
         pby+LIosPEYs5CexZxXNAFaItmjNqN+p0nuovFEPWHd0owl+zs4qakfMScjwZTnQWriK
         tXfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924998; x=1796529798;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QBBONuKmIi9mZL0WHBMA7Pn9M8mbCoPWFhCSTMJ/4xA=;
        b=0C+18gTVtSAUO/ATXtGrbqFIiHRGhXLc0Rxsr+1P1qOzMKlwjKAts5DKkOAB8j7wAq
         /+lSU/30a9obV18RlqtDIzEgz+mdIuww/5rvWExyB6d+JplSrSycn/0zlpyoPUe98Waz
         9q0mlrnQVKYNW7lhJyebhakGeLQobc+MwD7lrGnmfzYpk2UhaFn1U15B8hoaklE2xBuf
         CB+k48flLolNfppEjyMo8F0jySffimjBlJL728periGbKA2W9ar614TpaYNtRC5Q33Cv
         ofwB2udXfSyh8U4jrNa8pf6GSMm/aKQNE1IxBF+IfpLvzPSqbq3OG4lwwEsOgjiu7Tix
         wD9A==
X-Gm-Message-State: APuU4Z9VUHY8MM0wtNgxLDzLRhzVM5/cx3ZxXMBDzr8MIHaOIaowEd7q
	UoOzFY4YuUc9w8xYc05BEQFWvPaTnFXXP3yWogZ3A59ZHY9ITDr7aFWE
X-Gm-Gg: AZFdTZcTFwrS1dlSoYSFV9rwk1a15uMNvqPUizAPELYVS78VEDnNQOyzHSnXesbYhHX
	/Hx5WRTVjvF538gjK6YeO/wVt74ixQESKaEedH/mOnfEo4XdRoYOFLXE9skuAMgrrn/I5fwPQnx
	PZIbNlVzXwd94VnL4QcG86plOPMwjXSWTdCso/D8Zif2blWgor2oQOV8Dz97MQwT5mCjaP6r2f/
	ytzaC2X2ItLuMzkRiS+OYKQ+ByffxTefm+eisr1gdCyTAw6n9blKy2p2Ub4xGNlaydnyc2N7x9h
	2mBY9HaMaoxNo3z7XFEI59cvPi/A0aMY8W8j7rUPHbE55vc8on3M4LdWVJNcL+flz1i2VZJWOeE
	oUnZZGO+DajRPvBe/Nw54Yo+Tj1osWDkGKBtTPJrcxu5cv3rfnxzgFTl1ag032N7nDHyyAM+nHh
	NGaJf5ituGxJXdcbdMmFqy1cEyy/dWgnPkaeZUTc9toQUDy3KvqscL7rOThl7r9G2NFFSTKj6s8
	XcDD9HZO29U2W00JD3vC+sQSFOWvORroKdzih+3PiH3fa5NHgjUXZh0UKTXmQ3FdJD/fLWPiQbC
	7zzH19bY44Ib8c7cXbFLVTqs2ug=
X-Received: by 2002:a17:90b:5543:b0:3a7:250:333e with SMTP id 98e67ed59e1d1-3b41c8dd197mr28700632a91.11.1795924998271;
        Sat, 28 Nov 2026 20:03:18 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm30085660a91.5.2026.11.28.20.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:03:17 -0800 (PST)
Date: Sun, 29 Nov 2026 12:03:06 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: "GUO Ren (XuanTie)" <guoren@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Inochi Amaoto <inochiama@outlook.com>, Inochi Amaoto <inochiama@gmail.com>, 
	Samuel Holland <samuel.holland@sifive.com>, Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Chen Wang <chen.wang@linux.dev>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-csky@vger.kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
Message-ID: <awujpqBwzap2_nF4@inochi.infowork>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
 <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_200319_556203_84525D77 
X-CRM114-Status: GOOD (  15.34  )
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

On Sun, Nov 29, 2026 at 03:25:21AM +0000, GUO Ren (XuanTie) wrote:
> Add the "csky,c900-aclint-sswi" compatible for the XuanTie C9XX SSWI
> device. The "thead,c900-aclint-sswi" compatible is deprecated.
> 
> Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
> ---
>  .../bindings/interrupt-controller/thead,c900-aclint-sswi.yaml         | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> index 0b34ed5b4639..edaf3af49912 100644
> --- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> +++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> @@ -18,13 +18,15 @@ description:
>  
>    Following variants of the SSWI ACLINT supported, using dedicated
>    compatible string
> -  - THEAD C900
> +  - THEAD C900 (deprecated)
>    - MIPS P8700
> +  - C-SKY C900
>  
>  properties:
>    compatible:
>      oneOf:
>        - enum:
> +          - csky,c900-aclint-sswi
>            - mips,p8700-aclint-sswi
>            - spacemit,k3-aclint-sswi
>        - items:
> 
> -- 
> 2.43.0
> 

Hi Guo, 

Since T-HEAD C900 is marked as deprecated, is it better to also mark the
compatible thead,c900-aclint-sswi as deprecated.

Regards,
Inochi


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
