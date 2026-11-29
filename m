Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F429606A323
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 04:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SDsU/M7n;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MqfHKzm0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z95Hc4vLGo+cvUnbAQGo2lCynb8fdztp3ZB7SoKTGOM=; b=SDsU/M7nQuvWtPMRUcg/2F51ZK
	/cV5CHam6IlVMFe4bJqu3BWbkX8RgszqjKPFXpZ0oZBAyX+/FbwWv2kPOITHfYMe5sHEQlyOvoe4F
	MdkF8qkqqVzFAJoPtMQRiLx47pFTtY7Z+hT8OXis7aYkIXGoWOS24VRQD2SjIoeLSVxyyDu8dBJ+T
	HeTwtjKkndT8sefLfteTR+o0iabJKbWM01zwzoi3JUou1nmpForr1dVLj7wicSHzEnXukqdLB1Z3N
	xm/FidvsO2tGPbeHi6HxIEd15rLVf4IX6YWt5Gw02p8DfvM9QqRBvrFxSJi3FSJxXevN20sbbh1mg
	1108M3lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXW9N-00000001YwI-3a8v;
	Sun, 29 Nov 2026 04:04:29 +0000
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXW9K-00000001Yvk-3ALK
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 04:04:28 +0000
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so5795484a12.0
        for <linux-riscv@lists.infradead.org>; Sat, 28 Nov 2026 20:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795925066; x=1796529866; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U43w0+76b530NQIDiftbjh43Ep/0ZAgrDZY+TH3bl/Q=;
        b=MqfHKzm0bVRomYqqrmowkEh96xN+FUksVzccUtB+9nlR12at1C68l65Vtu7U1Fw2vK
         2AOMYyd7DZFNvZ9nFTOOwcxXW/3X+rSje9fCMJ4A9mxAcd8+PHTZ7ZLnPHTOXC+Wd6Xx
         TznfxI3Q1dQHo4ivd9wRjRl16QX57mFzWHM3W0tV/PtfGArxSNPlGdTm+2wGTYDrW1S1
         cFpyjNqAct2r+QbaTmtx2d4I7q6h5AwslEjk8VbOVuhbCndoeItfdWZB9Ze+dU1oIgft
         z/Wq7DSGgD87JBwaXixy+oijh9Mh+Z623MLNepipWk4iUGC3bBZG8O3VQbfZTnVVq2wN
         5uKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795925066; x=1796529866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U43w0+76b530NQIDiftbjh43Ep/0ZAgrDZY+TH3bl/Q=;
        b=MwNWSse/kbMM9WuQKpwpwUzONw/4xRyv2bj+XamrIlbBNRCfL9cAPQ23VkfLpNtUXn
         Xytx++ud0Dkg+OCXXvagZydUQW4xK04K8yfKhuiIdi2TQRcftNNpWFCqR5HsnZNhm+ZE
         RuL2Txb0sJZurtGQEaNJxi1khRgSbgv0frD2Mf0wuxEvAWfrxK/E2q3sXJ/ek0sjZOxh
         swvN7AenTrZivZFQzpmL9AK9icKiaDm8cB/6JgFDawszZpRwI9Y0Ge7kklWyCe8mVuRb
         K5WPnzEWwdtgjOsDwwdv1/owmNcdvlr4xLO9rIgPJ0Gbrzk2QnTNbQmpRdQlpJeSNt2U
         pMvQ==
X-Gm-Message-State: APuU4Z+jWzTSe3JP2lIHrGbIQnH8OUgjniuN7L55850rmiW3JmvlNWPG
	WCJC3L9C+Oys18aV6Mht6931R5T1urU5kkUmzwqBEktcqxii1i5qOOmF
X-Gm-Gg: AZFdTZe2yOWIvIEJkBryK4SDkErGm6+o0X4zL6AGRnfrxl4wfPurGQfFKpKb9TGa0xB
	AhPHly1xV9QYtb+P+q2qmstyiiWzAWdjiuQ75meUMs6n25dTl0/7ed40+J4g/46veCarpsrhPLl
	b+dpU/Mk21daoxdBZvG6JRVG7b/i6VuQyJKs/nXc38Eh2brOgffVhCxzlWz/QSMeRkaSq7hdnup
	NNDrkOkWDftCslS9EJ6DzP5JuoCV5COfWQvaziQ9EaYBZBuritXUln/OO4nt2Quk8aEgE9w/Ksb
	513CaytikUbm4RVs4BiO+1L7OHqPbLHcbArG4b0+lXYsl8gI3JFW8/UQ+J5ioS9fzY5rMit48WP
	jfVdh+BpwaoYCRf4vY2FwojAf2fLrxNz53NpvzyXfx6LqPf1hsZ9B9qOp+posGZZtgl4XlUN99d
	cyVfLhsiNT4eEjNhr14cDNG/KpLKwEdLGsulEO6ol4aDFtMJkaEQG/ISpb2zAqYm4y0/g9yvsQ/
	eu9VADDQxDVRYRtm4XJFj08JwgS52+qsUhMf3h+lZKbK3AlD7L9ONpqd51BrWUIn/9AS5Uy37aF
	V2/qtUEg/XZUuyDdU6JmZRYmFLRO
X-Received: by 2002:a17:90b:3f0e:b0:3b3:fc1f:a5c1 with SMTP id 98e67ed59e1d1-3b41c8fed40mr29491398a91.28.1795925065832;
        Sat, 28 Nov 2026 20:04:25 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm47738846a91.13.2026.11.28.20.04.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:04:25 -0800 (PST)
Date: Sun, 29 Nov 2026 12:04:13 +0800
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
Subject: Re: [PATCH 1/3] irqchip/aclint-sswi: Use generic probe for the
 XuanTie C9XX variant
Message-ID: <awukB0R9MwUFXZOy@inochi.infowork>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
 <20261129-sswi-v1-1-003d9b8b9588@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261129-sswi-v1-1-003d9b8b9588@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_200426_795511_A57B3152 
X-CRM114-Status: GOOD (  21.61  )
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

On Sun, Nov 29, 2026 at 03:25:20AM +0000, GUO Ren (XuanTie) wrote:
> The XuanTie C9XX specific probe refuses to register the SSWI device
> unless the sxstatus.CLINTEE bit is set. The check was added because
> the XuanTie C9XX CLINT S-mode extension requires the M-mode firmware
> to set mxstatus.CLINTEE, otherwise writes to the SSWI registers do
> not generate supervisor software interrupts [1].
> 
> In practice, the firmware (OpenSBI/zsbl) always sets CLINTEE before
> exposing the SSWI device in the device tree, so the presence of a
> "thead,c900-aclint-sswi" node already implies that SSWI is usable and
> the kernel-side check is redundant. The MIPS P8700, Nuclei UX900 and
> SpacemiT K3 variants have no such vendor checks and use the generic
> probe directly.
> 
> Drop the XuanTie C9XX specific probe and point "thead,c900-aclint-sswi"
> at generic_aclint_sswi_early_probe() to align with the other vendors.
> 
> Link: https://lore.kernel.org/all/35d288d3-56dd-4018-8b98-78311c29a25d@sifive.com/ [1]
> Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
> ---
>  drivers/irqchip/irq-aclint-sswi.c | 31 +------------------------------
>  1 file changed, 1 insertion(+), 30 deletions(-)
> 
> diff --git a/drivers/irqchip/irq-aclint-sswi.c b/drivers/irqchip/irq-aclint-sswi.c
> index 34572db94f3d..f48f042dccdf 100644
> --- a/drivers/irqchip/irq-aclint-sswi.c
> +++ b/drivers/irqchip/irq-aclint-sswi.c
> @@ -180,33 +180,4 @@ static int __init generic_aclint_sswi_early_probe(struct device_node *node,
>  IRQCHIP_DECLARE(mips_p8700_sswi, "mips,p8700-aclint-sswi", generic_aclint_sswi_early_probe);
>  IRQCHIP_DECLARE(nuclei_ux900_sswi, "nuclei,ux900-aclint-sswi", generic_aclint_sswi_early_probe);
>  IRQCHIP_DECLARE(spacemit_k3_sswi, "spacemit,k3-aclint-sswi", generic_aclint_sswi_early_probe);
> -
> -/* THEAD variant */
> -#define THEAD_C9XX_CSR_SXSTATUS			0x5c0
> -#define THEAD_C9XX_SXSTATUS_CLINTEE		BIT(17)
> -
> -static int __init thead_aclint_sswi_probe(struct fwnode_handle *fwnode)
> -{
> -	int rc;
> -
> -	/* If it is T-HEAD CPU, check whether SSWI is enabled */
> -	if (riscv_cached_mvendorid(0) == THEAD_VENDOR_ID &&
> -	    !(csr_read(THEAD_C9XX_CSR_SXSTATUS) & THEAD_C9XX_SXSTATUS_CLINTEE))
> -		return -ENOTSUPP;
> -
> -	rc = aclint_sswi_probe(fwnode);
> -	if (rc)
> -		return rc;
> -
> -	/* Announce that SSWI is providing IPIs */
> -	pr_info("providing IPIs using THEAD ACLINT SSWI\n");
> -
> -	return 0;
> -}
> -
> -static int __init thead_aclint_sswi_early_probe(struct device_node *node,
> -						struct device_node *parent)
> -{
> -	return thead_aclint_sswi_probe(&node->fwnode);
> -}
> -IRQCHIP_DECLARE(thead_aclint_sswi, "thead,c900-aclint-sswi", thead_aclint_sswi_early_probe);
> +IRQCHIP_DECLARE(thead_aclint_sswi, "thead,c900-aclint-sswi", generic_aclint_sswi_early_probe);
> 
> -- 
> 2.43.0
> 

Thanks, LGTM.

Reviewed-by: Inochi Amaoto <inochiama@gmail.com>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
