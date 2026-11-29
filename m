Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E91606A323
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 04:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EGyYjHRu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhjiZxJ8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v73ljacuhu+m5UQeFIuYpjLWIxTNUqK3SLZ0YyHae0s=; b=EGyYjHRuZH5eKXog5qHCHlilzr
	eqQGeGCc8BkyAsw0FKLGutEqvw4sZ3ZJ2tfD9u6jVannHB1xr/2T8EIj1wntXc2qalGuDu0x7FZkd
	tcqqA5n3T3XO7DXXomLXpIhBmPBeTT0CY+d73rAXvl9q/2k2djfgswu8ko4Av21pKPHMD7Jj0aGW8
	2T8sbOupAbVVKwztVg5u42nFFY+TIzHcwEqxBWg/xsTZGN2mpalibLMvu7WZ+NUnu+2vgLdAEWQyS
	TC/gCIcPXsp7yEEnLT2/3rLcY2dCzyARaQEHzZd8jbYSpp1PYG8zxRj/MJefI+0Jy9TNi8ydooqdf
	hVImfG1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXWAR-00000001Z55-09fN;
	Sun, 29 Nov 2026 04:05:35 +0000
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXWAO-00000001Z4d-3URQ
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 04:05:33 +0000
Received: by mail-pl1-x62b.google.com with SMTP id d9443c01a7336-2f04244c3d0so72973085ad.3
        for <linux-riscv@lists.infradead.org>; Sat, 28 Nov 2026 20:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795925132; x=1796529932; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZLaeAY/Jg+l85MUcHco0sUqWjnaU2xfdYBMY7rEEAbM=;
        b=IhjiZxJ8PkUBBxpaLuy9TJMNlAg2tswgkjN9QQjOtDYNfCS05szyB0q6SikhXdXD6D
         m6iNvcjWp0JaQOYoGL2BlpqK1bloR5vf6OTzgp00WHn6zksh3Bf8grzlghdftzLYHRz+
         22eLMXDr1e94VqAza+f6Bw6GwzzcYOTFbo3x2zWs/7KBOnXUfJyMrhYJ3vZKmeDVO+ld
         5kLrJ00qokGKHtP3pce68A9daSnkHajtS+LnZ2/IrJe//k4kMrMmM6OwXMSlwy5p/Hmq
         PZktqg+851nH/2Ey7jDmCnNGXarTHtB4csIwnRVCUKVJaYnVt4mVsdRCblbWSUGYOOrS
         oWhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795925132; x=1796529932;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZLaeAY/Jg+l85MUcHco0sUqWjnaU2xfdYBMY7rEEAbM=;
        b=VDpsLCZRXB/N/NVGRoZ2WKX8FLVmFX5PyZmWxTcPk7TH2YFr3iwPHWtqJpfiAOW+Ab
         iZVqHMoHlzK5FXvnspXRQWquKsd0N1gEcgEd70c0kbYF2HXLMYh9nkkRsCu1L1T+Loh1
         9e/t+DiRxYZk/0VKKkAIv2SpM0kdp19v/hpUdiGO4WQti9kTnGoCgqE3zp54t1qoSHVf
         1IB/sTcEDV8/6BlzweHe5+AJ9zGN2ipvUe5Pw7vnFr6d1bz7Kw0k1521Tk11t7kvodBp
         k3LtbAtuqYKlD83tBZU/EtIIloDTwTNDjvV50RAcIWLnqE2u8/uGdB810l8DGO7dJ2G0
         40xA==
X-Gm-Message-State: APuU4Z9sZR6/b+4I8c5ZLeRt2KnbVbYwZgUI+VyOD8jZnSMkuHr4M5rt
	Q6K4fb2hg4zfeD9J1fDrpQ/B2vSqUl1T3cnwNk/Pr22ctV/iE/BKsLK0
X-Gm-Gg: AZFdTZde3JDeguCTnh3gfsrHVHGw3WRaB/RbCarw5SUu7cOppRZvKsKTsBofkEShXrb
	vKtrXgEvZTmeWWE6bN3dq0nOjydrzJfYvKtWwjDCWoRRDi8l/dXdxZ5qCTvc1JNa+i/jFYn+xWC
	Y4qmQno1GRDqmcv7dRw/KXNmpS80YsXL01mt24vpvcDkDpUBSR6dnDL7A6cX0aL1bzYtzjbGLhr
	98AyTA4oDQGHFxM8MRXD+5SgLfYvprd7AdrJBoH+/g6QTn3iTZiXXWuGbbLc9gn+ZCQA3Cxss33
	L77AWxpD4pzgOL44evwvF84WTjVgS0vN8LgOldtz+QGMk64OZUBgM1YxJpUOss6TRU3l3PwoGna
	9hVsHLHHmyGTwgMG2HaDAL4+s0FSKOAmnU8+2/uC77VcK20iwmhGdI+3q8Uahp6F1teNRO9n3IZ
	JqXlNKFLCgpqiWtOylMPUGUvLSyz+SaKwZFqXf/NM3rHKyenme73JoYOO9/Boht3/rLnxcvVnVf
	GA7TkRAOYy2IXAuFBQQ0dA+dq15NDei94HHhnsPJ9Oa/8Hg1ZjNwjC1rofwtdXNZG/aa94SGqZC
	URyFQ0XAUGV8//Y4KnHCWpdAK54=
X-Received: by 2002:a17:903:37cc:b0:2f0:4ebf:84e3 with SMTP id d9443c01a7336-2f04ebf86e9mr267547765ad.60.1795925131753;
        Sat, 28 Nov 2026 20:05:31 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c2ad2sm144401435ad.16.2026.11.28.20.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:05:31 -0800 (PST)
Date: Sun, 29 Nov 2026 12:05:19 +0800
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
Subject: Re: [PATCH 3/3] irqchip/aclint-sswi: Add csky,c900-aclint-sswi
 support
Message-ID: <awuke71vXaYqRWnp@inochi.infowork>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
 <20261129-sswi-v1-3-003d9b8b9588@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261129-sswi-v1-3-003d9b8b9588@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_200532_869662_35CEF37B 
X-CRM114-Status: GOOD (  13.18  )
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

On Sun, Nov 29, 2026 at 03:25:22AM +0000, GUO Ren (XuanTie) wrote:
> Add a match entry for the "csky,c900-aclint-sswi" compatible of the
> XuanTie C9XX SSWI device. It is identical to the device matched by
> the deprecated "thead,c900-aclint-sswi" compatible, so use the
> generic probe.
> 
> Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
> ---
>  drivers/irqchip/irq-aclint-sswi.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/irqchip/irq-aclint-sswi.c b/drivers/irqchip/irq-aclint-sswi.c
> index f48f042dccdf..9dc2b31f880c 100644
> --- a/drivers/irqchip/irq-aclint-sswi.c
> +++ b/drivers/irqchip/irq-aclint-sswi.c
> @@ -181,3 +181,4 @@ IRQCHIP_DECLARE(mips_p8700_sswi, "mips,p8700-aclint-sswi", generic_aclint_sswi_e
>  IRQCHIP_DECLARE(nuclei_ux900_sswi, "nuclei,ux900-aclint-sswi", generic_aclint_sswi_early_probe);
>  IRQCHIP_DECLARE(spacemit_k3_sswi, "spacemit,k3-aclint-sswi", generic_aclint_sswi_early_probe);
>  IRQCHIP_DECLARE(thead_aclint_sswi, "thead,c900-aclint-sswi", generic_aclint_sswi_early_probe);
> +IRQCHIP_DECLARE(csky_aclint_sswi, "csky,c900-aclint-sswi", generic_aclint_sswi_early_probe);
> 
> -- 
> 2.43.0
> 

LGTM.

Reviewed-by: Inochi Amaoto <inochiama@gmail.com>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
