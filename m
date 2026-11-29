Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C240606A325
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 12:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bZPeeCbh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y6TigiL8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M1LHgti+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gF5f3sDfOIqGn1fGKiQFlfcr4o3xq334fhSGhlPtZKU=; b=bZPeeCbhggXLPea33badMxQG/T
	yzn/+Q67EiXJTbNQTrYUJYakVzQnVFVR+1KvkF0D4doZQgBVvW4V5as/2/0KIMkxuu5EVhuR9rwYu
	SDOfL5uUbBz62wO/kQ5P89Il/Jzu/yPYbcj1fOEdxyUgv1EkXiGAvUnFObRwYBASyqEX5yVU7X9Gx
	eC1CG0zTjP/yu51y4fpLo77zevgnVT+/sa4JEzUVtYNT3Th/dCtv0qNEdb/xqbEExEd74illezTIL
	pouBSwrCicUm5vX+5pajseBt2DIc091JlSCGgxm0OUZz9XcDlBVh6QEb7hUf09qwpbfauHXA4lDXF
	4qraVdSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeDO-00000001zqd-46qd;
	Sun, 29 Nov 2026 12:41:10 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeDK-00000001zoy-3Nf3
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 12:41:10 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATAkFlA1933842
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 12:41:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zve6A4OpqHf1dya/G8tTgiem2bKiPwJzhkBQ9E5mC0M=; b=Y6TigiL8p+mvoJWV
	SynOfV0qMsrzsetGt6y20LasarNzNvMBuu5MMKgEQKSzmYxVZ16sd+kPgKQHlLFk
	z27Qp8lsQzEuoLM45NJrM0bAz1xuXfUQSjUdVOH4tdH+aXvnkRKyg4UL1hc//jYg
	IgfcZfRGTa3TlIh7LOJpS3NZcHxLDFKXP0S050x7e+oUkFWLiz2knyKs7gHpWO0i
	dcrZIiUbf2WFwvdDVp+me6Nk1oiTiIT/f2v2VPMfMzY5JLv27qNnbeYc3xxTjKbs
	m7laTZk0u9/g63jdu7IGxIJ3IfHoDhcgCEHBI5hX1cY3jDvHzTmhlr/XPzEpJzkC
	+wyieA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r4jarrk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 12:41:06 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b2fb1f981fso116956017b3.0
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 04:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795956065; x=1796560865; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zve6A4OpqHf1dya/G8tTgiem2bKiPwJzhkBQ9E5mC0M=;
        b=M1LHgti+COPTsQtC85XIpq4K9dQtfVs9TroBWAD68MeJWRoS2j+XMP8qGTBP7tbIgJ
         Dd/itIqnZHwQ2xaU+ZIINaqYonf87ECqyfw1A9OWQ/lmHoF+6Aoq5beLZ4UZC0yOsOdb
         9z9C+vvJzgEND+RuEmZ0l+9JWFdU7Rx4/WcPx92PI0DfzDuHAoevKmlJFXCdXYGPBC5w
         wDclTtFGKUuGdbIk30VozOaO2qPBHiyu5U1u7bvtd9pr8Fc4NxpTwHyuBDzawjZOVVtX
         rZP+8v0qx5PPmQ5DtO530/keWoeFtYDexMyGTXWmZ97wpFo920Xc3Q07VmCw8BWo3CTI
         3wvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956065; x=1796560865;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zve6A4OpqHf1dya/G8tTgiem2bKiPwJzhkBQ9E5mC0M=;
        b=Xweok7uTgCieqW7doEG1cvYQf9NQ0iuuKHmYQajx+74RHfuU0zDV2dMsZlWPiN1fX0
         j+wfw2h80IwQMZAEd4u0rY5D0Jg+H97n74Qdojqh2gbovBgr13ul0q3HEebHqJ5K1yLd
         4861ZxbyuatpeVCmogtednfdjpIoqr+qQhbCNSrJEjLLG56VfC4AQ/v7Rena1yXufgE/
         gVP8rxPOKL4BF/I37Lq6tCMTTvCjWIowc98QWXv4yLlIpbdNab7DzhN8YZ254611L73O
         araQL0Zza92qAZpSV9CFxFxiUxMi5aynLbTMPW66q8s/cIIU3uyDIFECiExcdJu/g1Fm
         Do2g==
X-Forwarded-Encrypted: i=1; AL+hErHeu1REBMWHu6Wwi6NYQ65WeRXFzCWWQbIqTOuX4Fyog+R8A36Z+Yb8LUE40eXQjTDP/nYn0ZsCxaKpQQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+7bN4d3U9TFhMEj5oK0pvn2252R5XolC9W0GU+zGixr0U8EymX
	tyUEd1Q+Ck33Rd38849VYTGcRAENkkflOrN1cnl89Trwg3kMn83iDqgu6Q0BtPaQb1AQNTz6G7K
	172klOyNzNrIq75OrUgd/0Oqv9PAX7oqJ9wXBf3GOe8H8t9RuLzmS4yIv17xVjcLvkBID2HU=
X-Gm-Gg: AZFdTZcyvW8B1/b8WO3jmM9szdRpLvP58oHDcDP8MQ77ehctcEaM9FKcRHpQtQaoXhJ
	dgkaaj06g2lVdf0cpoRlnwki2t4q1qrOXLQLncRhH0+lSyHhc5wOrbya5vxlnhb3FW5moZ+Gc59
	Jm7EbKUnGaGC+KVqNXcCWsWG5bNlhj1aiMfTeKV6Usnl5Nef75hFfKVAIe/3//AD5XCcC9ZQ5IU
	yoG7tANQZS3kZedY2/jRrk+AqNzGEY7DKCBiLI/lSCPRLG80Vr5CupZBV+AhcsAoE8w0+l6IwSG
	0ojXNiW1Gzy6E1nS1bgW8FDnSO+9nFfuXLxW6q1RKziIE9lob5CzueifAQmMw1DYBdEi4mbCMy0
	bvWgDbQGNmiV6eqO1b1OPi7qCzvOgW/HZLPC8YFBgHDK0b8SLMz6EUb16s7e1j958lWA0JfLPtI
	QIyaMzwQGcYg==
X-Received: by 2002:a05:690e:140e:b0:67d:ba3f:a9a8 with SMTP id 956f58d0204a3-67df43cb8f1mr13810645d50.17.1795956065170;
        Sun, 29 Nov 2026 04:41:05 -0800 (PST)
X-Received: by 2002:a05:690e:140e:b0:67d:ba3f:a9a8 with SMTP id 956f58d0204a3-67df43cb8f1mr13810632d50.17.1795956064488;
        Sun, 29 Nov 2026 04:41:04 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33a1cddsm13942225d50.18.2026.11.29.04.41.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:41:04 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 07:40:21 -0500
Subject: [PATCH 4/8] riscv: defconfig: drop the MMP_PDMA entry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261129-riscv-defconfig-cleanup-v1-4-a1499084d8bc@oss.qualcomm.com>
References: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
In-Reply-To: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Yixun Lan <dlan@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>
Cc: "Vincent Mailhol (Arm)" <mailhol@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, Guo Ren <guoren@kernel.org>,
        linux-riscv@lists.infradead.org, dmaengine@vger.kernel.org,
        Guodong Xu <guodong.xu@linux.dev>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=openpgp-sha256; l=853;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=aZbxDvtCD7TLrS9ouEc68uzsG8KDEqOCWLMDRV7SygI=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmweWTs/6VsWksfluSN/zjRYsrF00+xVt6f5XPHQeh5z2
 /31522KHaUsDGJcDLJiiiyHj7Zkb33lE+37nPMHzBxWJpAhDFycAjCRhWsZ/tll2R7QSNZpeyhq
 ZzGdX/opj8Vi/69G5wOXrWU6x5H2nJ+R4SeX7wqpX7c0nEN3+pbZMEXNiysyvPHLve3KRdkzf63
 9GAE=
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-ORIG-GUID: GjHyokkyIYiJxQvBm5OLJBYaP_fwEAKt
X-Proofpoint-GUID: GjHyokkyIYiJxQvBm5OLJBYaP_fwEAKt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfXyL7K2LOlNX/P
 rsh7pzbeWmQ0pvfF/Q0dl+6udG5wFJ/al2zWSL8XHTb3TXrfC1YfSiyVj7nY5fu2joYmvhgZgNU
 QDQDJup7j3aTuv/P+z0QCCDMz8tpdhPEOMWS8q5A+LicMl9ZIPom0bCE6md6Jfc6+Rby0ttRQbP
 6/TFcwqKmaYrQuqupwM00fXYEMUlHJn0vJqNXggwqmZkwegNaUJXoJL9VyWZblL7LVTA0ps1jWy
 EP0FGVicIaU41nvnm3D5qQGbBS5mWaEt3b5JqIU+QuSDYoTmVkxvKLf3+cHRJ8Y1m9gAlpIZ4cX
 XbvzqNCvWkdCr58lR9RNhttW4WRddJTueL2auvVzqUFZs6C3xzfa8v1KuoRJieUjYGMinKWhd6W
 XYPkufVV6gvadt9AFRI6WAR8vR7c9Ad7xP4+KSa4x6ggDEUuDwUYS/5h7nURlbrE0KulVEGc1/j
 IGGUAzkzBH3BWxIOYGQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX1YiRvCKfkPFD
 dB1aW85iezABpLvGID0BaJfAcX0SVYtr4/HMI0CZXsKMiDsdwAC5HcJAHSzo0WhOapeOGHdq2f/
 MBQN2fRLJSy6M4Wg1YL9yCwY9Q5k9Pw=
X-Authority-Analysis: v=2.4 cv=Mdr5KJ/f c=1 sm=1 tr=0 ts=6b0c1d62 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=qawqzbUFI4B1tMmlDb0A:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_044109_399581_8ACF0CFF 
X-CRM114-Status: GOOD (  10.87  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MMP_PDMA is currently enabled through an imply in SPI_SPACEMIT_K1,
which defaults to m with ARCH_SPACEMIT. It stays enabled without an
entry of its own.

The resulting .config does not change.

Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
For information: the dmaengine patch of this series gives MMP_PDMA a
default of its own for ARCH_SPACEMIT.
---
 arch/riscv/configs/defconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index f2cf025653978..d6ca6956ce918 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -244,7 +244,6 @@ CONFIG_RTC_DRV_SUN6I=y
 CONFIG_DMADEVICES=y
 CONFIG_DMA_SUN6I=m
 CONFIG_DW_AXI_DMAC=y
-CONFIG_MMP_PDMA=m
 CONFIG_VIRTIO_PCI=y
 CONFIG_VIRTIO_BALLOON=y
 CONFIG_VIRTIO_INPUT=y

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
