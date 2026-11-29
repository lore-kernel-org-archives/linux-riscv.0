Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93E0606A31C
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 03:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TGCxhAJt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvWwo0E8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bNHN7tOV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:To:From:Message-ID:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+Ve/nswwd6br4VMlZGQiR/rTDL/369p4ymu30WuUH3E=; b=TGCxhAJtG63q3Klw1ZawL45d9q
	zsrKKYOciXb1hTyCgcikEySymgeicGVLnr7menBse852UH0s0RXzjacsYS/Z6mrp0nzKsPelsNnNZ
	3oAziVfe044hqyGtLB0D04MCN4jpfNL8z7Q4zjwxSOFLmJKaL1NQYOK2WvTmoRLMbMKaaFjg3nCpR
	su3jAyeAnmvQYf8G6f+w8VhjMVZ0QRL9EYpVFBqU2DnfZekU4sCZuMAJSuUE6KI6kMvdLDdLQtG4V
	/I4gZ9uRQVZ/JV4fakiaqwj2kXTGqNyU+PJKq3e4MOJXoRLJORYo2rw+U5F45dYxNAWfy7D92gH+v
	g0tD/ILg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVfm-00000001XxI-3P5i;
	Sun, 29 Nov 2026 03:33:54 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVfj-00000001XwY-2SnC
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 03:33:52 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT0FmFv1453640
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 03:33:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=; b=BvWwo0E88hc4fWrd
	FffQ8OjK7PCoZiFcBEo2t/WfN5dt5J7NuWGTTpe1BF413W+EWbcMSlGCH3GN6ZA4
	OGca6N1s9/KvqAnjSmqdo0W8QYWemYjITsc6Xu2vmwpF+ZSPIeil/ug0R31AyooR
	wcSD4imQdLZ/1hDm7VkR+WEhXj8ZPrCnwpP2mn/uJNxfkPnBhOyBdK4szxolnTeT
	e5vLepoB4nmUUmsEpReJepZezjvIJwgItPoZDHc0icAa7nuvhqFsDrhY4+YuR8nd
	9TqI5IlQ8wIZz6O2euUF+XGti/GBKlBaa+ApeDTSt7EpryKY9pz0ZCgZ5yPc+Iap
	e0ZjuA==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89a1yt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 03:33:50 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4f7d6b98eso135546267b3.0
        for <linux-riscv@lists.infradead.org>; Sat, 28 Nov 2026 19:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795923230; x=1796528030; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=;
        b=bNHN7tOVm36nGBAyBDyK2IY0mH7Wlq5Z/w/buRToCgubPlREhjotXbHjxet3N/fOmo
         CW6cYjF1OoVNefS3Z8uikbqaG0nVk4Qog2jynXB8iFKpx/EPunJSzEplhFdStIt1EPKA
         UKHzeHBqs+E39OfF6Av3ZDT58nVal2tTXp48+f2u/eCJDCEcL5lyM1+aUvwomofwkKWG
         k6E6DEI2OmVN9fuSvVbyxF0KOuNTlUOof7ndrBoCj5DdAwI6Du+DDTBeSb3pARd1eoka
         +o1rS5vEw6HnfXlc1flrhhbSqKPMnK/NOxxzOaq1faZuBTuZfr5p0fgHiRjf6ggF9dct
         72cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795923230; x=1796528030;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=;
        b=FlRd1Vp4dXzKqcmL64MG8uVT1fyTLiV+N5oM9p6FBBYn7d40g+6lnSuuiGK8FebulS
         VZscUUDhl7jpvbrO3VAv6+PHKRW3pn5KB63nrV3dsXyAzUSWRipZ49BnbgQU6D00TrV5
         eEy8yqZRhq8v52RtfS4tgeS0onqeE8jcI3KHPLKcYouNRY+aIP+PFu39wollQNl7g3/7
         yN0C8EAxdBWprvuVWokmGd/B55/jj5DfnuEDVGuOZEOaOU3BXKqPl8yxBDfO4iUn/on9
         ALH6XMnY5FHT1/lAR9Tpoyt7xHYjUbvhAx2+Ng+nOIVYkcJNuDwe+/VEp7S+uhN84l1M
         1E8w==
X-Forwarded-Encrypted: i=1; AL+hErH6reFHnQeD0335A5mlGyVFNw4k9yPuTcH39oviMyJj+i0vTJkwIr9V2oi+PjqFcc5AvunnfWonLDQdRQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9DSZXtifasqzFl5YYFs/iC+QEIAh2cIXwRxrSx41vzQAGAwEYp
	qLzacnr8AJzaQIcj9ZAbA5SISDHbv0auBfHof/0J+QAY/r20m7JghMcTogh4tzdxYckJ/+qPMQg
	DmjCuJTwumDwLLPIOsavbFyiVddl+MdgTwy9AQnnhmSqwS8skRGM0aZIP1CGMtzJYmyVzkCs=
X-Gm-Gg: AZFdTZc0LLY394JBDxwagCpmJmzv01v7Y39QcAx+N7Xv+JJ+AziYA3pfCd/pb39SYlh
	BKtzlDvw61Q2tj559HkrJr3rpiQuhoSR+eHJK15XoHHIWw2eFLb5ZCHrHZGM51VGX34YiDf6ktj
	JvwhPO0gXx2mGNHi3UmNSLaJbwrTWyU+D2fNMV1uvx8EnY4x1tl6oVJoxGTe7L7iSz8WC4f2pod
	ttbq2f1B4xkqG9bE8truNgw1OQm4YbNK/tyEaTEZQ9gfcp+ooT9hMM5pu0QA/BKBSZVp2WAnnmB
	6C52T/aquS2z9uNrpeiELL7xtmCLd9HKvJQq1phGbBy5qn7/pZVneNNR71j1X3gSurC9yS+39H7
	pz9nY+0EcbG26iWkWDhtB35i2rtPQ3XfiWoNKmL5be609dMDJNizgdHajyhhezY0CnzvLtXBpQW
	FhsRiT0Ndiyg==
X-Received: by 2002:a05:690c:a40f:20b0:8b5:635b:51e8 with SMTP id 00721157ae682-8b5635b5228mr48472557b3.9.1795923229711;
        Sat, 28 Nov 2026 19:33:49 -0800 (PST)
X-Received: by 2002:a05:690c:a40f:20b0:8b5:635b:51e8 with SMTP id 00721157ae682-8b5635b5228mr48472337b3.9.1795923229226;
        Sat, 28 Nov 2026 19:33:49 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52033f617sm110791247b3.39.2026.11.28.19.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:33:48 -0800 (PST)
Date: Sat, 28 Nov 2026 22:33:44 -0500
Message-ID: <31bf13bfae6d7778f472303bfe101b32.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Cody Kang <codykang.hk@gmail.com>
Subject: Re: [PATCH v3 10/17] drm/spacemit: add Saturn DPU KMS pipeline
In-Reply-To: <20261121-k3-display-v3-10-ec419e8e96b8@gmail.com>
References: <20261121-k3-display-v3-0-ec419e8e96b8@gmail.com>
 <20261121-k3-display-v3-10-ec419e8e96b8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-ORIG-GUID: w9IGgwJz_q9PiFfAgAnaGMRF8GmWl1o-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfXxeapJPI104/F
 b2CMwyJ2PbEcRCN0QVLX46gUz9U+y63QV/2JPi8DdfbpbdQQqYIUhNK9UFw5p51f5U8nwOYuNrG
 x2Pn3nBGK4Ys+xRWZt1ERX7GxpSY0YY=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0b9d1e cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EeVw9TY5Ke_yehSuVZUA:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfXzwK94cVX28KZ
 CD0fAOyS+xttPcBj2qQuAgaCP7kssQQ0HtqEQIRGP9qwvDjfveQsl3PTaibastqPdT93opd/UkL
 /bO2xz1F0tDhK9xqoulwK7xrfIToSUYSm7b1D06nGfRoXToHIaBybcDsVtygyhI4DVQhwvCm+W6
 uMafxzzqxF8iVLsIQIVXnPnkF+XwiNjK65Oozc2DlUUUdS9w0bhP9FnoQcawrq5UYL6VotTBQZ3
 BzSGJZCkakp4xqnadsnWvqEpuC3H1PxOlzViywGA7y2bS6AY5hM+L8jqzZ1q1xpSEDlLqSdRNQS
 UrBwO36ExBQZQvyAHDgOT0suW0aq1qvdUePtrItlVvrPxq08qXAxBAiIiiRHYS7fReN8UIvb+1I
 d6tCYSvgaYJ8gLWGosxBAr2H9KmGOu1wv4+bx/VDTar3GEMNY+qXbWTIoXT10JzjfH2RMyMaPdY
 dPmfhe0xLS3ZFOU+lgg==
X-Proofpoint-GUID: w9IGgwJz_q9PiFfAgAnaGMRF8GmWl1o-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290013
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_193351_713558_E6FC64A4 
X-CRM114-Status: GOOD (  12.52  )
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

On Sat, 21 Nov 2026 15:40:49 +0800, Cody Kang via B4 Relay wrote:
[...]
> +static int spacemit_drm_master_bind(struct device *dev)
> +{
> +	struct spacemit_drm_private *priv = dev_get_drvdata(dev);
> +	struct spacemit_crtc *a_crtc;
> +	struct drm_device *drm;
> +	int ret;
> +
> +	ret = aperture_remove_all_conflicting_devices(spacemit_drm_drv.name);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "failed to remove existing framebuffers\n");
> +
> +	/*
> +	 * Bind-scoped, not devm: the aggregate can rebind without this
> +	 * device being re-probed, and each bind must release its own
> +	 * drm_device.
> +	 */
> +	drm = drm_dev_alloc(&spacemit_drm_drv, dev);

drm_dev_alloc() is deprecated. Its kernel-doc in drivers/gpu/drm/drm_drv.c:
"This is the deprecated version of devm_drm_dev_alloc()".

> +	if (IS_ERR(drm))
> +		return PTR_ERR(drm);
> +	priv->ddev = drm;
> +	drm->dev_private = priv;

So is dev_private.

Guodong

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
