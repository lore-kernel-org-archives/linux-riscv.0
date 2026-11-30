Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DAAA606A325
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=etXUoOMS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OMbhtmwB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1DSPr9T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TTQY7Rk1JFATJ46MHsiCEsjqa8a2GE6p9SGSpF2CSaA=; b=etXUoOMScju62J4U4BJQIYUsav
	yZefqkQjYLsrE5tct6txMPGFMCqhmNM3zd+kDYCk+c8/yJ9EsBoyzm6xuP8UskQUCCfpTJwOup9xu
	l42R9UXmD+KtiS0y/KtYxxLtRt7ve9fY0QwFLulX2kKQh+SgSgSq9zCaXfsxTAlsloeeDFj5uUSBp
	oQfNgp59idIB9WBG3d+TlnOYkHamXxt4T23QfDiFNrSP3jni8i4EATZF8lIbPlc4IFvNaiLH2I5+D
	9nUqor/NaQrQV+CSynnKWTlDbEbPdHEWfiQT6vd0D9tBe0cLC1dOCZnnn/9XwbkTwRCxHUHcBXerU
	BYDaK6rQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY35r-000000050TG-41mE;
	Mon, 30 Nov 2026 15:15:03 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY35m-000000050S2-0BBG
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 15:15:03 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8INU2858053
	for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 15:14:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w4Ni903ijPCWeiZ3dyS5W0FBEn9WfPc9jjtnf4qIvmo=; b=OMbhtmwBBZHCIE1B
	yAGTNmHsgE7xwd4IY/LadBSsbKeV0YZ088p/f/VmWG9kuIvgYZ58WOOSe9qSyZ4E
	IMc2qytg4z2/2/nlbOewwZ8KpOLqLYyZo3om0it8wd7oaelm3dmrzekC9GH9hPIz
	S3QpiEDgfw23h9zzFCnSGSKsLBhCEO/KwZVE4HG8x9phh1yIrSCecqDJxPzxhZdc
	BqN+v+drvO2v7acS6ITptS+z/Jvt+24PIruiGE2b2BLSP/oqzBD1llg/z0IRNuPv
	T7MoK0yLkiVVZ/DQ44thxzLSA98XzXvW9Jjin+ig3Xpuz60R1LNJce3pCY3Y+0Yb
	Ei+JWg==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0se8g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 15:14:56 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-869553205a7so136328187b3.1
        for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 07:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796051696; x=1796656496; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w4Ni903ijPCWeiZ3dyS5W0FBEn9WfPc9jjtnf4qIvmo=;
        b=c1DSPr9Tyo0YBeLtfLohfiWwZ235F5YGtz5cTFR6mYTzlCR5ldI7ATsLYdY75kGwfR
         O/w6U5J/oxx4dPXIVclLeom5t7g3L02v21W0cupm0JMRsJRQ5zF5AF8Y2JCtvN5A+7DA
         8qrocAxBSciqW1sKzjVPqnxQfFZzJQlhFEj005mYGtlmjWXo5rFPvZRTE79Ov82w43cc
         HNoPNTpPww0RhqfHlFbutZTHTM4+2LtpK+a7cAD2WQFUE0zghqJwK5hMEDvtSiqesdtt
         ySp9JCuZ+QxCCO/a7cb/n612+YJK3ydnAW4nE+Q2mRsRH9ALRHmB/aGTrSOTFX5JMyHV
         HVtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051696; x=1796656496;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w4Ni903ijPCWeiZ3dyS5W0FBEn9WfPc9jjtnf4qIvmo=;
        b=crnng2kn3F+x5Sh2Z1CRh3dgNh6olQJqR/sQgpRqxO/wZ6ymtQRaflE7ST40uzFWOz
         IHEVYjfSk4yt1OIs1azIbm0FiLOglI5B2y7OZE/SdHQNdPBuNZB8IPEw7DiW9q1O82FY
         0CV1bfkVp+m3AmikIRFT7VvADcOK7lkGuS9YcIEanTlHRV1oU0zDU5Jp4A5pu4pTx07Y
         hwxsbC5gHhVEzTIk3GlrD8t2SCFQWMmDGWzDurzy3NrGpIG9DSB3ngys8T/vSCihMmBF
         9CAKpAEO0cQp8ZuxUvaovCKGVE/rAlFdu2Upw6abcTvjWf/y2DuFHfbQX0WhoYfpufhh
         jQxw==
X-Forwarded-Encrypted: i=1; AL+hErE7QoWdLt74OYNbB8rr2zf4SxSd2yfXj+UpY2SjTLolLC4YYwyHi9CJLDJd6BbGcg+6BDgEejv6FeN/kw==@lists.infradead.org
X-Gm-Message-State: APuU4Z90xg7hzsJYAHup5Rs9s1Ha7Yu1NBpAb2Gzm9KJNi8HuunQavz2
	v7faichL+85mUsau7NXA8Gj6yMRzZrtuce92F7zFjPopgRhhyONQAmEXSY54bQ2C4F0hICLOz73
	Tt+7xG8Kp7nTDhxftHFgVL+8WLU8z1fulS6HGEXYjaMZyJVh0yi+MVMfszIAKd4xFiBRoGyI=
X-Gm-Gg: AZFdTZcvGAfKWwtsSm2IZVJENYJbv/R8bRpuSFP/vNarb8pc218VtAXfUFutMsri99O
	liDEzoWGZ5yaAZu5v5ULe8JdsHidKt7mdqnY99Dd6YgfLXFIt25CrupYI4zt/iuUJtY42XOohhw
	QwwEoAFa/kbRU0pal7RmxOXve25chzs/5q/xS+3rJE5UufgcOm6fl2dfyRfcbhbV3yJ48U5YSnV
	QUEOkjzR9uylp4mYrTuzOEu03wvvrMXiMH6UU/+oxD7XX52WDQXSIyyM4bQHzuT1/pmbMFVpQE+
	pMplUl3bFKwSRPYWOeJiwxkJr096OY+na5YFm8M/MOop7/OWuHZ+CzO4DUgyxbpx2rSA1KguT1v
	x/38w8yHzWWzPtjehTk71lq6loQrgJ+XwGw3T4DGESJOv3Hwm+yvBb22ZXJIIk6wCwEJSsy95cS
	5d
X-Received: by 2002:a05:690c:950c:b0:8b5:94b7:2c47 with SMTP id 00721157ae682-8b594b77e98mr36293677b3.41.1796051696550;
        Mon, 30 Nov 2026 07:14:56 -0800 (PST)
X-Received: by 2002:a05:690c:950c:b0:8b5:94b7:2c47 with SMTP id 00721157ae682-8b594b77e98mr36293367b3.41.1796051696149;
        Mon, 30 Nov 2026 07:14:56 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54499588f8f.45.2026.11.30.07.14.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:14:55 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: linusw@kernel.org, brgl@kernel.org, pjw@kernel.org,
        samuel.holland@sifive.com, maz@kernel.org, atish.patra@linux.dev,
        wesley@sifive.com, yash.shah@sifive.com, kamlakant.patel@broadcom.com,
        Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-riscv@lists.infradead.org,
        liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH 0/2] gpio: Unregister SiFive and XLP GPIO chips on unbind
Date: Mon, 30 Nov 2026 16:14:53 +0100
Message-ID: <179605169159.34803.2847151191127248059.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128110229.875394-1-202300460064@mail.sdu.edu.cn>
References: <20261128110229.875394-1-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-GUID: TttLFehxvb-W4IzHKWZSlAL7cI-RDLIc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX+XMXurVnxIJK
 DYKi/5vCvYtHc1hTxdYQNatp8FqHqeG6cDokSbRcS06bIw9AuftPBSv+0w3gCDeHTIkrLr8NHaT
 KkH4+KM1pv5P4f5RtTrKM3qb7z//qMI=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d92f0 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=FB1k9VDA3apSeS-fIacA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX204ixXY8+a3B
 bqKow2u0dAGQ4yVcIflbMqutbbIHmBk8fKhLsXszvHQ4zzkyYDNn5/cfiiRGqONu65GS4h9g72i
 IaLRtRBpQlrb82Oc1aET13TLSdFZDcTVWnNcLXQaI1tQgr6mzkTygzFn0NKTaW8K1Vl1HpD9Byx
 P0GRpjb7yFtb4Kc+e2C7Jx9X3BWh7PuVrs34oZlhi9l0hGXe+SqJkxyFZ9fWXm8rn4X6WTlOXoz
 lhKD/xqO5mtRlzenyxYfeptUsiOd4Og6Qe1ctREAERYZ43IuTY2ZBlM+Yeb2CYr716F6ld2YTJX
 QSoHy7bodcLzv+6KFtpYQXyzffD8UF09LWGjktKnKiPnxhaMtVlgROCCUHfNXxLTK17S+xsEkSP
 LuVuBfxmXmQdUHxCAPnQbWqcjzn88j93aTTUo8uKz7WpKoULgHrl9aB60Hrp76RCIJIrt2ck/11
 mDuM5cDY2EjQjQkDJuA==
X-Proofpoint-ORIG-GUID: TttLFehxvb-W4IzHKWZSlAL7cI-RDLIc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_071501_929681_C717EA6F 
X-CRM114-Status: UNSURE (   8.80  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 28 Nov 2026 19:02:27 +0800, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> Pair GPIO chip registration with teardown in the SiFive and XLP drivers.
> 
> Tian Xuechen (2):
>   gpio: sifive: Unregister the GPIO chip on unbind
>   gpio: xlp: Unregister the GPIO chip on unbind
> 
> [...]

Applied, thanks!

[1/2] gpio: sifive: Unregister the GPIO chip on unbind
      https://git.kernel.org/brgl/c/842e752b40bfd8c5becab4edef14e87194abc88b
[2/2] gpio: xlp: Unregister the GPIO chip on unbind
      https://git.kernel.org/brgl/c/00d1323b10c6d34d7b47fd9a9da8026c6f43214c

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
