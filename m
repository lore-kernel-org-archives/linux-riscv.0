Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA1B606A325
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 12:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Al9xRwxV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gjV5Zb3p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OHsqWJCS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ec/LOeh+fq6PowYgQp1vqnjkecOB+UlpmgkYsz00jSc=; b=Al9xRwxVlhq3aVGV6eiPORoyws
	9gZHm4aLLqObylTNR3gbTgvKckRJsHQzSAIS6q/Ddl4fvmLc4f/0nxCU2BGP5vf8dUgZQHXW8L/Z1
	crEf5jevzcgueMFp2wn6QWh5zAGUyMg4174Tbaydx7SDK4LblGGa7H/WqSmOFgr2qltEFHfcmQAPW
	TGBSKOZKLe9wSYvreudjtexYfD/l7i9/Mn0TAl10akLHRAJpXFoLxytsZC9hxmsG+1J8lYtKi2bJ7
	XkG9/1Bd7aqCPUYvU6nGjSW2NqOfGtoC2WeD00yr0V6bxhWF1pzUBpR0HbzmvqLz0/4zV9AzOFQYY
	zJD7jblQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeDH-00000001znA-3ihm;
	Sun, 29 Nov 2026 12:41:03 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeDF-00000001zlI-1lXs
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 12:41:03 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALMHq3176580
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 12:41:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UWPofx8fSEHW3Op8TOwUMDyBJ+gP1uStf5OzAPcoa3M=; b=gjV5Zb3p1VKrbX9Y
	5rrretJii1vFddVpSZfEHqq6l20NtjxhybNF2pbrDAAZItKDa0ekbGmRf9Dhez2Y
	T5WRvjjFxN4ibOQZPcGaSMYj1/RXdWedH0JoRtRnm9/rCWQdbv1DsJn0hYs5sbLp
	0Db/8NQOBKGmAVaxZX1urfGxmRrJWwJ+0w+ylGYOdN9Gk5Hkx/quVZ/wlsTaqieZ
	10aDxDWQIbuGAYGyuByB34lO5knAUmCpvYy3BXRYmaVlpyTlouRyabejU8QaGiij
	KZm6ImWX123+A//VaO6XvHDWikRlsVLmoyRc9FMck7W1s7Z+df7/C+Zbq7g34gq2
	z/M0jg==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7aw80-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 12:41:00 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4bb8bf464so138895577b3.2
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 04:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795956060; x=1796560860; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWPofx8fSEHW3Op8TOwUMDyBJ+gP1uStf5OzAPcoa3M=;
        b=OHsqWJCSW4NQXyVUldDCXlc53zkWw1FMsqNQyLXrIaU4iSjmXRdKor/Ucergiiw9bJ
         ydSp8/zYsRpLJhqjQL+1wcckwYScgRhhHBRPpJ2HObhtvzhtSXYJbSY/K6ljRC2kZ/13
         Ab38hO+pzHHmM5f7GE+Zu6ztKYcxN5P7FbWpst97zrypaxHmVxsnxSuc6l7P9XTKIWU2
         /JXrH50SWwSzGo7hVRer1ZB16B/4a6e7Y+axbMMVntSQGYDy0Dn40RcTKA9Qp0+K8eih
         SYLvbe1EMf4OYoo5DT/ivX0azEwnez6kTRazjVkaWllrxXrAR5triMpnWqHcg2OtabBK
         cWjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956060; x=1796560860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWPofx8fSEHW3Op8TOwUMDyBJ+gP1uStf5OzAPcoa3M=;
        b=pdGurX+5KxHxwkdmKHLd65te0CAL0CbjLaawxMqvwBEF1OFq/YCoVau3b9vhRFanxg
         viZ3FLlWtpJomuWh+PVrX7jNgS7A+sZK7D/9C/ug+kCBoDc4g7qglRLVe/Qy/ovz8+WN
         OOo/fecY7BsqSdybNlk7c4q2Xhj2l4ZNKnCwV46zF0ldTHz8M8gRONcO/H4JhPFqXdCM
         vLWfLT+VxM7aTJSScCkGYyim3AjV1ym/8pyLKElME27AJpyM25elBqWpQCJaHX4u8gNK
         DzQRUzHewhgyAALBJqSDHXYn6K+o4l5Ga5WbFfglg1574KSw1uLLZ7I2NYF7joI4iWZm
         R/qA==
X-Forwarded-Encrypted: i=1; AL+hErHYtHeDsHL5P/X0sndAyesqTPkXF9D7PllzrCgaBX+ZSfptRvZ6OyqWx0VtwgSONVzJGqJEXQrQhfL5YQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/4sTPEQE3RCLnIXK0sQjDMCZUTEgz6WIxFKnW6YVRCU6P1SAgY
	EoX3g2DFsfb/L1zh6DAzKNaVljphbF7q2bQ+mT6CHeLtmy+4dXBtC/cPDL57PFskkmvliapnr/I
	nLetrl3/Q8KboUKeghaOUTzhaKnJ93eku8iqWmyqr1R474/UbGgZXw30hOhQ2Zh0yoWKnYqQ=
X-Gm-Gg: AZFdTZdu43TGQkeZN123lduJwJ2qkp9Gl3N+860UK9vx+vccGCIGEoAirN9119e0eLs
	3RZJEo1jeqiTQCt3jNCmbsfYEDpVc6yJvdztJ5+eCi/PE4NeDeO58SZFo1E0NtyIntggqvPCS45
	Kl5TTg5v3qWSAg1S8RVfVvRkW9ajyv8R6iRupI3BY4YPzG8zMq/VdFTpE37of52n539oi9hfh69
	GeruTSvZ1VD1KMnUElVyYzzsF0Z5Hiq4fCiSjoccBoJpWS5rGyjIod80Ya1iQZ0TXm+udELrESa
	QJBoundhykCXHh8Z8EHGK5X7IB/VYpM2ooVbzpzg/X6pTqfMhPcAeJYUvy0R59r/nm0ioLu1Iif
	K3S6Ck+CKcF8p+8f9t7Ny6aJkKIa3snH610ptg2tfXPbnI6+mP0SfCiFadVxavYI+BVq59IyZsQ
	JOYAHLLsRNhA==
X-Received: by 2002:a05:690c:9690:b0:8b3:3fcb:2c15 with SMTP id 00721157ae682-8b5204d7b38mr98435197b3.49.1795956059682;
        Sun, 29 Nov 2026 04:40:59 -0800 (PST)
X-Received: by 2002:a05:690c:9690:b0:8b3:3fcb:2c15 with SMTP id 00721157ae682-8b5204d7b38mr98435087b3.49.1795956059141;
        Sun, 29 Nov 2026 04:40:59 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5201b8cdbsm114670737b3.1.2026.11.29.04.40.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:40:58 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 07:40:20 -0500
Subject: [PATCH 3/8] dmaengine: mmp_pdma: enable by default for
 ARCH_SPACEMIT
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261129-riscv-defconfig-cleanup-v1-3-a1499084d8bc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1060;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=i0juEA3y9b8EybPVYXWKQA+IfZw6XlLIYIXXDyzHiu4=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmweWTuhNVoTXVztD26qUdII8mBkS1hy98w65zTj1a0/n
 AIYlvV3lLIwiHExyIopshw+2pK99ZVPtO9zzh8wc1iZQIYwcHEKwERibzIy7PJxm3riwXaPxfN+
 cRUqO3e9vfd05Qrt3KTr+8580/OsPsXwP7thHdu/08VST5Z+t3s3Sc5+95zfJ12jDka7Kyhqa/8
 W4QEA
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-ORIG-GUID: fgvzTdjEB81t_ifXigdETaoH1X9vNbA5
X-Proofpoint-GUID: fgvzTdjEB81t_ifXigdETaoH1X9vNbA5
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0c1d5c cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=l5blOpl95DbuUkWQbCYA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX4j1XwFfM4ByV
 EGAdTHcgoSm008uBQTzoEogey/9l8SwWupKCN6nXsLHVECaG/ikaZxyoHvlf8xD43FTz7TJV1HZ
 gmP4TsUS8LPOZ2WTgAtdNbPHsbM0GLk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfXzzKMojTuV64X
 iiJ8US9R6HlhZCKZc23htqH9DvyVh4U1scjFVHc0VXuy1dPOabhIZpkY6yiUpSqN89VDIIyroqc
 aGsuKD+Ob7fkFXFSS9espW2MTFwPEOtuB5XZ/ifUOh42h5nMQj/Xq4+l8fzQyeJkWOaS8af5ZUI
 YUx+WSBilW/fwd2d5qpPM/5OVhppsaX41i7kva9z0SP8vQq/7UF5IaDOePu1KajCMTK2DO6RXXA
 gQYuAM5U/IIWqsI2cwM8+bwybM3gfnZszn2MhYopgQ3/mAYZcmINu8DKO20djqgS1tmuOY7eY/J
 uycwS/YH9Xj34/lHpYjG344rUdwIzaEUK7lZd1n+TPi5xB4zNYs78odkYa9Abz/13rOmfLzIwAf
 H9srHVwOulYI3ypa+NLWGLRFotBr4DfUB0L5J7JZG4BnJiwZPi55ML8KrDoE0AuIGjcxaGn1W9h
 D8Ombuc9W+bt2uJ6tow==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_044102_150004_369A20A7 
X-CRM114-Status: GOOD (  11.31  )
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

On SpacemiT K3 the PDMA controller serves the SPI and the I2S
controllers, on K1 the SPI controller. For these platforms MMP_PDMA is
only enabled through an "imply" in the Kconfig entry of the SPI driver,
SPI_SPACEMIT_K1. A configuration without that SPI driver loses the DMA
driver as well, although I2S needs it too.

Give MMP_PDMA a default of its own for ARCH_SPACEMIT, as
SPI_SPACEMIT_K1 and other SpacemiT drivers have.

Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
The imply in SPI_SPACEMIT_K1 is left as it is.
---
 drivers/dma/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/Kconfig b/drivers/dma/Kconfig
index 01f96a8257e50..eef2147c10e5f 100644
--- a/drivers/dma/Kconfig
+++ b/drivers/dma/Kconfig
@@ -438,6 +438,7 @@ config MILBEAUT_XDMAC
 config MMP_PDMA
 	tristate "MMP PDMA support"
 	depends on ARCH_MMP || ARCH_PXA || ARCH_SPACEMIT || COMPILE_TEST
+	default m if ARCH_SPACEMIT
 	select DMA_ENGINE
 	help
 	  Support the MMP PDMA engine for PXA and MMP platform.

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
