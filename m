Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A513B606A323
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 03:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4j25OuAU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m8jCIbkm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CzK6zqJd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:To:From:Message-ID:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/RzHPpXKR5VxCVUTNKMpa73kZxFqBG/XiNLYRmUBOTE=; b=4j25OuAUE1ZWy9CRYHeeUbyb0b
	cGw17+QsUY8xkn5U7tUCpJ8uHECvaalpLwrYa8ZOrWv0eEBQwDwq0K8Qvtig1VD5XYlFyufZdlPnI
	KlpsOS+WZwLlOJpywHSQk6HX1qwW10/9Rwm8pd7ExGtbDXeNeXPoRnIGKTjYn5ldCYq2qe+GmxdlR
	MRS9oxohrGKVXjOCPB33W+/u1BB3Uh3W/oIL3/DT38N78uBapo3yfO/xvN4EYVF5GPB9D9KfJFEzJ
	+HpFX1DiYTOe0nLwc/KZEUocXS4ngUEw0Jbt7Mtnj8GQHqf+mKy0MxyZR68wrD9oPb8rHlH6Ej7I1
	Fzbmqr/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVdj-00000001XjI-2KrL;
	Sun, 29 Nov 2026 03:31:47 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVde-00000001Xi4-3TIs
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 03:31:43 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT0FrhW2371736
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 03:31:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=; b=m8jCIbkm95kcq2BS
	KV8VmEwTJHLcIur54ZEObq/LLRSTiHdOyG6DmWiJG4E+IO3uBqQ6qJZCcL5Ss0NH
	h/hTwNV4XOR9WQp4/JZcuV6jFzBIpwKq1RWo3VvaaEfJxVOJ7y4tl1X9jdKFsk7D
	D2w4+yxePfx+8woRRFOGJ6jvFiIEpyuVYf4m4q7Tfgx/3RpdmybXM9q3RWbso/Fz
	iIljjlX0D5n954DXE0buiUbxmgFK54YIGXPiixizmo1mIy3+x068fPoXYOkOrFAG
	KiW0rhJaW5Isc7FaGQNUTIdc5R8ibgZ9Ir3AzknDYZfLp5K06dIjJgekeWpzBs+u
	vHnteA==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q632604-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 03:31:40 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-6798fd97f3aso14941460d50.1
        for <linux-riscv@lists.infradead.org>; Sat, 28 Nov 2026 19:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795923099; x=1796527899; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=;
        b=CzK6zqJdYzAceXjh64lig0C/tlK5GbTMkmWvq6JG6AiDplnDS/2uXhy8j4DrdJdG9D
         8IjgRZVd7XI7ZGDqa/5EhLsZZ0x2pJbHGT6U8yE/qzQvGlM0jiEHv7Ml+eG+KZua2ERQ
         ug6B4JffuRougOIHK7HF18cOZuMqXXdZ1g/H94/oKAxaSAGqNlDI5T2BSTo3ZZ/ixdfp
         y4NheYi2DPoE0gJO8X0tSNxVE/SC8lsrzvlSU5vi9Zr/nnZ4P134oBM1BinY6nWK5b53
         DoFaq7JZtPcQwFjwlO59S2FLYQQ4e4+8z+DK5o5PQkNTCiSUleEH9JdmXvrPuIRZFhlj
         aH7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795923099; x=1796527899;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=;
        b=b3r30JYqnNXnY3yUAecoeOu4r0+FCV38O5RI5BgKuiC3cF3jlFyXv1SfpVHMjpJVwM
         1iRkG3MKsQVYc9hJCpJqV0lQvTL/hHqiUbrNk4dpDQ1PX66hwNCaw3yLki72H6BcYHq6
         BHgVEQGklN4CwO9EBj/p5zI6HtelJi3wpA0OGqPR5D/ZICGAqY0LKyRNspgMRDRQMn++
         n4/yLC8hhxvR/cH+sGInWba10bMtl7ivu38YPvCBe982r222TZJN3Sx3PcMN0AMvo+zp
         YF1CnvIZrv1WoqI+IUIlyxM5QkZr1e7OH3CaOR4LNCQeRfDxYijI5Z9+dT/Rlyu57Ofe
         Zbfw==
X-Forwarded-Encrypted: i=1; AL+hErHubNYDXNfpVBEETjBLdC7YHfQJnMXkNXgxhaDEaRPfiymBzcxAlYMs7uTidfuLYSDFLTWMBaFbv5HcMQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8wmJycMybcVigXZfMWgddpHkdnm4D5xHu0qU3flURFs9DEocXY
	nh6FHVHdvtQ6vzdudlRn/4O40z6p/a1Q/l1CnGPdTm3lEEKn6ifU9ofYbACnIY8jXSkfr8dMUYw
	iga0dEoaIyV25bgCxsjGRF80ZjdxcSIuFgM9vPblmQVEOG13RGksr1E9Tn3OAVVS2AmnZmmc=
X-Gm-Gg: AZFdTZcqRS5I5NpoEFEeqwixPakHT3orXGvBgF1U0XKjPqvUxtvyBE6WGC1P6F4mQ6I
	nFG5MCs/BrDyc7QbvDaLIecMTAQIKR3LP3CUH51FqEYxO1A83i2zZSTct7mRnhpYBvTMoinOUI8
	oNWaiMbBR2Jp4ny1+kzj9HceVfkSKXpotGXT/yQjiyqCvPj5Fd5tvqpz/GpXekkE9FRgCR+RV3t
	KNLNaGNAp89kfnvo9Pf6oNF+XDJ/f/t285RVThruTqELbhVOg2uYpG4fAziLV67UZ3aJRoc4Hiw
	v5Zjv/efOdMXmrM5qpjDUg6Jr+9JXmsvOcL6AKRD+g5BCT82idVlqkZlNI6yulUQM1QVqdxHKBR
	Ov90X4hE7xRX9+Z71P4TYUPWnCytZLbD+kpoX/1av4KoBkMdgoADcNFDthSgRBdU3Xa1eyUXgg9
	dBXsIlJr5j9w==
X-Received: by 2002:a05:690e:1698:b0:67c:831:4a2a with SMTP id 956f58d0204a3-67df445362cmr10497400d50.59.1795923098814;
        Sat, 28 Nov 2026 19:31:38 -0800 (PST)
X-Received: by 2002:a05:690e:1698:b0:67c:831:4a2a with SMTP id 956f58d0204a3-67df445362cmr10497381d50.59.1795923098081;
        Sat, 28 Nov 2026 19:31:38 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33e01e1sm13324388d50.23.2026.11.28.19.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:31:37 -0800 (PST)
Date: Sat, 28 Nov 2026 22:31:33 -0500
Message-ID: <96f49428e3a3f9ea4e58ae8f85bc66ac.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Cody Kang <codykang.hk@gmail.com>
Subject: Re: [PATCH v3 09/17] drm/spacemit: add Saturn DPU hardware backend
In-Reply-To: <20261121-k3-display-v3-9-ec419e8e96b8@gmail.com>
References: <20261121-k3-display-v3-0-ec419e8e96b8@gmail.com>
 <20261121-k3-display-v3-9-ec419e8e96b8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfXzZQCAcNM++IE
 U4lh5p3UNR2NDju2OncsJ1BVCiecrZNnS/CLr7u5POJajQ+Xu3xYB5razeTZdBR7ZugV/dNerpZ
 xKXRya/McNPKM4/xfcLUaRXsf4eLiKQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfX07e7/sHFSVZn
 NCSnKGMlCSKPlnmlln2Phbx4A8ZjqC49yg6nWEHLxowSDBv3d3M9kQJcOU56izKvlEOysY8lRMA
 76EkArHIXwra/Rq57dzVRnOJL7o0d5/JIXENk5uOBbShMUEwshsBAf327FSIoOaS2Su8LuvIuIf
 SMXgHCR74q+L0P3d0ocF2HlcipGbxu/fWNEV/ZoG8Yl0K/69KcZFKvR8DxdAGIR1fGQQvnhzr0Z
 PxFUEn1FlVJjXDN7WNyN2fgoQtEwFq3ALONBiI0qb/wJCV9dHJSC+2A76N5SMikFmGbpeZFwrDt
 ESFoZELI/VD7X8XFkraTUe2tfB+3iLx54kELiWK140kaPnKaEBGmxFI+dgcaLq9Ifp8tb7v0lO7
 HhWS/WtR1x9uU07G4S8BqbGHUJqCavVnpN4HKI7Mx2KRmurD3jvr1jFHTlBgSPOhei65pZ8Sjod
 gBuN7H5VlEbEY6sAzDg==
X-Proofpoint-ORIG-GUID: _qsQdRIfkLuvGw9vVSlJ3gnkVF7bHQlJ
X-Authority-Analysis: v=2.4 cv=WtO+otfv c=1 sm=1 tr=0 ts=6b0b9c9c cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=Q4ON_txRMTLcrLp_3zoA:9 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-GUID: _qsQdRIfkLuvGw9vVSlJ3gnkVF7bHQlJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290013
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_193142_897498_247A32A5 
X-CRM114-Status: GOOD (  13.42  )
X-Spam-Score: -1.5 (-)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Yao Zi <me@ziyao.cc>, Michael Turquette <mturquette@baylibre.com>, Sarah Emery <sarah.emery@canonical.com>, dri-devel@lists.freedesktop.org, Ze Huang <ze.huang@oss.qualcomm.com>, linux-phy@lists.infradead.org, linux-riscv@lists.infradead.org, David Airlie <airlied@gmail.com>, linux-clk@vger.kernel.org, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>, Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Thomas Zimmermann <tzimmermann@suse.de>, Manivannan Sadhasivam <mani@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, Cody Kang <codykang@vsit.ai>, Brian Masney <bmasney+clk@redhat.com>, spacemit@lists.linux.dev, Paul Walmsley <pjw@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, Haylen Chu <heylenay@4d2.org>, Dmitry Baryshkov <lumag@kernel.org>, Stephen Boyd <sboyd@kernel.org>, linux-kernel@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, Philipp Zabel <p.zabel@pengutronix.de>, Krzysztof Kozlowski <krzk+dt@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cody,

On Sat, 21 Nov 2026 15:40:48 +0800, Cody Kang via B4 Relay wrote:
[...]
> +int spacemit_dpu_enable_clocks(struct spacemit_drm_private *priv)
> +{
> +	struct dpu_clk_context *clk_ctx = &priv->clk_ctx;
> +	int ret;
> +
> +	/*
> +	 * Rate left alone: the mode's pixel clock is the DP PHY's PLL. This
> +	 * input only has to run for the "lcd" reset to reach the DPU.
> +	 */
> +	ret = clk_prepare_enable(clk_ctx->pxclk);
> +	if (ret)
> +		goto err;
> +
> +	ret = clk_prepare_enable(clk_ctx->mclk);
> +	if (ret)
> +		goto err_pxclk;
> +	spacemit_dpu_clk_set_rate(priv->dev, clk_ctx->mclk, DPU_MCLK_DEFAULT,
> +				  "mclk");
> +
> +	/* The escape clock only has to run for the "esc" reset to propagate. */
> +	ret = clk_prepare_enable(clk_ctx->escclk);
> +	if (ret)
> +		goto err_mclk;
> +
> +	ret = clk_prepare_enable(clk_ctx->aclk);
> +	if (ret)
> +		goto err_escclk;
> +	spacemit_dpu_clk_set_rate(priv->dev, clk_ctx->aclk, DPU_AXICLK_DEFAULT,
> +				  "aclk");
> +
> +	ret = clk_prepare_enable(clk_ctx->dscclk);
> +	if (ret)
> +		goto err_aclk;

Could these five calls be one call with the clk bulk API?

> +
> +	return 0;
> +
> +err_aclk:
> +	clk_disable_unprepare(clk_ctx->aclk);
> +err_escclk:
> +	clk_disable_unprepare(clk_ctx->escclk);
> +err_mclk:
> +	clk_disable_unprepare(clk_ctx->mclk);
> +err_pxclk:
> +	clk_disable_unprepare(clk_ctx->pxclk);

Then these labels could go as well.

Guodong

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
