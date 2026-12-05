Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0D8606A32D
	for <linux-riscv@archiver.kernel.org>; Sat,  5 Dec 2026 05:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Gsjo/1m;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gu4Jzb3U;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F1TcJMk/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:To:From:Message-ID:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ahZrrEJ70rruq9ScRgf6spp4tIEGximfG/Iiw0rU8aQ=; b=1Gsjo/1moxR9glQ9RF27ywIqT9
	qUzn+Q+vyZNEa2gt61+vC/wV/mCLtYWeenb8AYJbzTA0KgXZ9yusEK0+tueoGzNyOUprOOZ3Nz2hH
	k4BV8T0VtaYPPuxpHHaCw13NX6SxwvErdFEefTRNK3PI4jlamDdEkynVh05uh+AY7PzSL0T3jSE1p
	anOO1z+GdNjEKdoLhMDr6FzCYJZtf9FclajiMr5KUkhEdhKXhbbwoym10+Z6WCpYepgm7xkIa5Ydk
	4Rz+tBNBQEL00Ti0+2iQn2Yz4q9GZOxAk9ZPR9P2AzviKfzoj9awNLJTA7X+gO5XsqMv/lK8v7qgq
	L1mAZi1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZiSC-000000022Va-2BgZ;
	Sat, 05 Dec 2026 05:37:00 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZiS8-000000022Ul-42Ew
	for linux-riscv@lists.infradead.org;
	Sat, 05 Dec 2026 05:36:58 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55FipT4148731
	for <linux-riscv@lists.infradead.org>; Sat, 5 Dec 2026 05:36:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=; b=Gu4Jzb3UX/0jStvm
	2r4BnlhZlWjv/Sqp+lcKJbYXUu6+lsNPDxzGH/h05aaIn9F3q/PO+8W6nbPJjbkX
	/pzr8HxHK4LBm8CDAFRrVme+HVog/fERWpiZDxKVZsXwIxKpNGqbr4Ozl26+eUvv
	rsHZsnQych8W9NuQYTz6txnK10I0jn/7vaY/Iipr+EOtAWV1xI5EcLTgR0g174bE
	39hTKlSteOtISrJxDvBfVrku4i+9czkR5hmhQZrvSlRek9Tx99yZkGRnyEfutA3K
	ICDS6Z+FCrfaod3fcOYKoTOym5QPJw/PbLqDOMUscAOzMU2C227DCeEVPJ3hNZ0s
	CV6GDA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw882s5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sat, 05 Dec 2026 05:36:56 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce0f6cf2a01so946724a12.1
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 21:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796449016; x=1797053816; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=;
        b=F1TcJMk/tXmX+KVMWKACDVdMUIGrjvfSKnqSwVqrgcf8rSFuaeExO9RTdqc/2IfDyF
         K9u/70neAyuksFqLLFyAYHzdI1nfLUxGWDvOa0djUV+/VuMYrpUQ13cafkijp1P5AXft
         zxQyfPJNI09ahG+s5usOVtGO6Pc6rFvcSALepX0XLCHcNTP37XIi8AguWpc1QDMNU6mK
         TX0DiR20p9ApjxqoLpwb8o/Q9AqxL0/sacYeO7D2agW8Rw2qv5dABnfhVgQStzhOZeT9
         tlnWU92XFGyftd5hjj5/B0/JNQQ+QR63NjB2l5s4dTaUJMaefgSmw00F9Fs2NhkDLLhR
         NTvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449016; x=1797053816;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=;
        b=kY0huFVwHRLPXlqe08mU3E2uuCr73cvwozgdbpSt+gmvLgR4iC9Q4OYSSVE/m2zqOn
         4SsYfDI9XUxuh0HfRi6z70sfMdYIlQQG47WEOGFBRB0atx9SH2PtquS4QfvUumGEnJX3
         PyKvQiJ59Aq8cZ2uBmZz288moferM/OAPKJjTeky6uqm6isUHHlGosCWjrBJuT22qcHC
         rn0AAc5Xk3WfjofQmO+NF+gJESop+OzI/94rR0hUjnGIb6q3VLqj8XLy2RGiRg0TyLMQ
         JUnxAdTbO4Wjkhuu0mYbreqI3XHePL3m9mP6RuGC2tdBQzqSska+8q7Z6EG8BGBdYxWc
         DLiA==
X-Forwarded-Encrypted: i=1; AL+hErGSvqA5b8ltsEd/rMT4+07fV+/Zm+JCA3Drn1xu2ImbbeWFy9Bk3t0oaxa9xf5GvVaP5v0wq470SVDPBA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGt0jUTz1jQ0HldHt+vAxz5zy3/c0/D2K5dZ6rGBwSR1G+d1NvZ
	BtRR1cg4HzPKf7lqMzDbgcBLb6QmIu7xnV6U6dmyiyDm2S7PnxnzeZx14UHYr+9lxMdplpmXyaz
	Uzl53whwNgJimEnxYXD/5VM56KWV02TQr7DrDdNumrq+ipXxp7CcJY5V9tkBPu1iahNgiD9c=
X-Gm-Gg: AZFdTZc9hGy92jvGcAVnk74NMtVXYeaQPln2DG7chyfc9x3riJjpSmamAjD7tU74XH2
	TC+H03dYFKotOPV906BkqjxRPq8ixV6L5RCsJbJfOibpofpiyCOmKL5CBv4eENDd+SiumkI3WbV
	oI6v745G8gknRj5fdox683PfyBc7LUnUGZlx9gwtMX8nK0tmCcRf7cl8gvFulS3VvqQdSjU2jV4
	Uc7WaKv2OI7tVTU3MRSmYZ9oGONdVFYRs3snT3aF3DjJSTw9n/RU1os2fM3pbFKCrMTS6F1ajRL
	sFQc8FcOztBGkd0biYtFUQKmktpGU6KFo7Gc/D1qhcHOElZaVqXe/CTGR45mUjpazLYJGfZcotx
	+Nn9kihcVJ4EUqZiIsAeFK/B25zTWTuAeb4fjupnd9Ri6Dp7mUsTq2wVY6zv4Ahb1D0drMhw2Jz
	VxKVNB4y/JeQ==
X-Received: by 2002:a17:903:19cb:b0:2e9:a090:dd69 with SMTP id d9443c01a7336-2f1ba1b4b9dmr37010835ad.39.1796449015281;
        Fri, 04 Dec 2026 21:36:55 -0800 (PST)
X-Received: by 2002:a17:903:19cb:b0:2e9:a090:dd69 with SMTP id d9443c01a7336-2f1ba1b4b9dmr37010475ad.39.1796449014619;
        Fri, 04 Dec 2026 21:36:54 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7962452sm22713765ad.60.2026.12.04.21.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:36:54 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:49 -0500
Message-ID: <0631148803151ec032f09542477758ec.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Cody Kang <codykang.hk@gmail.com>
Subject: Re: [PATCH v4 05/16] phy: spacemit: add Innosilicon DP TX PHY driver
In-Reply-To: <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAyMiBTYWx0ZWRfXyJalbJqB6saK
 Ij+ArhkYIkdz3iyELtCEWpzLlHiu+weJNL7nbfTBpkRrUry9i6KKKnT+Ng02+mGs43CKZ+LjJjz
 9Gu5nIs1xHdWT4W7fxl5/TOP70UlhCk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAyMiBTYWx0ZWRfXy6sbfe/BFbzk
 z/9Al9UwBgLIr1E3vrY9yoFlxCMNmqSQRIE8Igwcw7nhsJyVhlkZGx/lp1grxWyTDd2jIw8LV4c
 5AmZ5EtTvTvh4ANu3MuFyq2lDqxT4iHizUnfXjxXT0YX0KNZUNuAJPy+vtOjxe1faEZwwdqQdiB
 ZrUYPuFvG/if9yJL85nCEo9lH4HoOu/Q+FppG7PE6vh7J8ObA1ddnAcEpWgOjm7uKLVjaQt0qot
 z8Ton/jNGxZIsvFHv91on+OWzQK35fT97RwduR6jxWDX6/dtKIZgZJMTOeczdjRYNTmfGr8xW62
 OQqKe0A5+3SikemKRuMojSF2KUIeRNwPUvb6CsdNkCeNKmzb81ww46yUxtDUvzsIQDPjrk9YWHB
 52VJuHVE6vtMNj2rHnKMrKHCjDBZE/36rt0oG5ButHPx29wvYFLXo26ZwJpMA+KDVgd+5WpOYCd
 9m10gineXhq01MUS/aA==
X-Proofpoint-GUID: Gll_BX6mzvq-VRJyaMFO4g0djZVIiCMb
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b13a2f8 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=5S3CA2cioSLLhwxDJU8A:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: Gll_BX6mzvq-VRJyaMFO4g0djZVIiCMb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050022
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_213657_079124_C3E4D85D 
X-CRM114-Status: GOOD (  13.51  )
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
Cc: Yao Zi <me@ziyao.cc>, Michael Turquette <mturquette@baylibre.com>, Sarah Emery <sarah.emery@canonical.com>, dri-devel@lists.freedesktop.org, Ze Huang <ze.huang@oss.qualcomm.com>, linux-phy@lists.infradead.org, linux-riscv@lists.infradead.org, David Airlie <airlied@gmail.com>, linux-clk@vger.kernel.org, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>, Alexandre Ghiti <alex@ghiti.fr>, James Morris <jmorris@namei.org>, Yixun Lan <dlan@kernel.org>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Thomas Zimmermann <tzimmermann@suse.de>, Manivannan Sadhasivam <mani@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, Cody Kang <codykang@vsit.ai>, Brian Masney <bmasney+clk@redhat.com>, spacemit@lists.linux.dev, Paul Walmsley <pjw@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, Haylen Chu <heylenay@4d2.org>, Dmitry Baryshkov <lumag@kernel.org>, Stephen Boyd <sboyd@kernel.org>, linux-kernel@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, Philipp Zabel <p.zabel@pengutronix.de>, Krzysztof Kozlowski <krzk+dt@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cody,

On Sun, 29 Nov 2026 20:32:17 +0800, Cody Kang wrote:
[...]
> +static int k3_inno_dp_phy_power_on(struct phy *phy)
[...]
> +	/* The pixel PLL may only be started once the MPLL has locked. */
> +	ret = k3_inno_dp_phy_wait_mpll_lock(p);
> +	if (ret) {
> +		dev_err(p->dev,
> +			"DP PHY core PLL not locked, pixel PLL not started\n");
> +		goto err_power_down;
> +	}
> +
> +	ret = regmap_write_bits(p->regmap, DPTX_ANA_PREPLL,
> +				DPTX_ANA_PREPLL_PD, 0);
> +	if (ret)
> +		return ret;

The error path above goes to err_power_down. I see no good reason why
this one returns directly.

[...]
> +static int k3_inno_dp_phy_exit(struct phy *phy)
> +{
> +	struct k3_inno_dp_phy *p = phy_get_drvdata(phy);
> +	struct regmap *rm = p->regmap;
> +
> +	regmap_write_bits(rm, DPTX_PHY_CTRL, DPTX_PHY_CTRL_XMIT_EN, 0);
> +
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D0,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D0, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D1,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D1, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D2,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D2, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D3,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D3, 0));
> +
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D0,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D0, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D1,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D1, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D2,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D2, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D3,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D3, 0));

Why not take the same approach as when you init these lanes? Instead
of turning them off one by one, turn them off in a batch, e.g.:

	regmap_clear_bits(rm, DPTX_ANA_TX_ENABLE,
			  DPTX_ANA_TX_EN_LDO_D3 | DPTX_ANA_TX_EN_LDO_D2 |
			  DPTX_ANA_TX_EN_LDO_D1 | DPTX_ANA_TX_EN_LDO_D0 |
			  DPTX_ANA_TX_EN_DRV_D3 | DPTX_ANA_TX_EN_DRV_D2 |
			  DPTX_ANA_TX_EN_DRV_D1 | DPTX_ANA_TX_EN_DRV_D0);

Guodong

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
