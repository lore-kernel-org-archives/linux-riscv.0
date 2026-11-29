Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29981606A323
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 13:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4l/c4+SA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SgIuIJ48;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zx69dhJy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tV0rfVKkd44tYOQW/lqg4Q4907R+fvaPrQKMVjAhBU4=; b=4l/c4+SAmHa6Aizbj4TdPkGuUs
	aPt+RXf2GkeH9cMwB+9C9TPdN2SzdjAaWuGO+j+MwqGD+hz/UZjjOmXM7DonNqGXtH8AmSORKb3aq
	duWL/3bTq5T/FetxJ7QvUUFTNXQ64SZ7JdsfV8QsJ+WhuTKcES/n1FrTDBQCrchCOxMzPQ328cShs
	uvAj2HLmKsF9BLBzc6dxKmSzL9MKQytThDYpDx/WGIMbJgvdm2NVfoCjvHSWx3AodNLKz8G1KL2nD
	kjxMqZreHWsVi/y0h0A5Fa3dUi9uEVNpIjj3P5L/rpm+qIFqwwl5hRJEao4TYYMTKExDVmEfnKUHv
	DYD9GR5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeuw-000000022iG-0MUt;
	Sun, 29 Nov 2026 13:26:10 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeut-000000022hw-16pN
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 13:26:08 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALRqB3176744
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 12:41:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	be0i9rVaU3CzFrQyjoQibIQgV5x/LRFvP3D3ijVc9LQ=; b=SgIuIJ48XBDayHPs
	RHJ27DUV7ULu5IT6Kv+wqVYitLqJRxC2TWDBqtNDDkG3xL6jgROKKMVW5NPR/uY9
	iXUDYGBcKf7viRPzJ4xubK/3XJqNG0k6NPoCM5aFMJ4JLO01VcAilh+NUjZ9RrEk
	kaT+XMY1wxfnkqgMtyc4Oioy5mtrDvOkrp2Q55mynG/LerUdsT94x69g+HjpROWn
	gB1kfgNT9XmCJMX1J83Al+Y0EZN9bprNJGYngGp6JHjHEgNgS0pAFOoyAAlVUi42
	5fGV1K9Y/e7BcwDJOOREAS6CH1oTdU3Ki8HCRGpNZzzIALf4F8Nzi+lmUme74yP8
	EQTRnw==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7aw9f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 12:41:31 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67e05bd44faso10098979d50.2
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 04:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795956091; x=1796560891; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=be0i9rVaU3CzFrQyjoQibIQgV5x/LRFvP3D3ijVc9LQ=;
        b=Zx69dhJyfDK+icH3ACl9pFqJr32TweopJecxwWrz7XQ4yTWipJU8Rzbbwj6Vs1yDqA
         vnmq23XV5j+LsAYCuEAR9Ce3Jm22nN+/P8Z+QLufJaeyytay/mx+yeLx784b9rBwj2nb
         4I4LoXIxu6GUmhhBhgcW9/t8DXH/D+ay9zyjjO3fnC+qCm9OMA6HXsZJ6WhV81WZwBR1
         4N/mRhqjturuWd06eSE0R0nUCQ33ohqxYeDsYkRT4uDd/+Tuq+9A2XOhRlqPg4K+ciCJ
         iyDt+7bNphnPkTDt7gnYwtcvFV9rwAplKS7Wt1xS/QKp3nQDidD9xk+IxPNgsIA/nLYs
         fatg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956091; x=1796560891;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=be0i9rVaU3CzFrQyjoQibIQgV5x/LRFvP3D3ijVc9LQ=;
        b=IE9AQNdIV9TS5BnBgpkYmuFsxarv7iRh+Ce8l9N4MofV3to0+arVikBxozDKl+24oE
         mw3Vabk/n7j4UrxoCj16IJSoRV7ezI2ntHStnY6BOyNGg6gHmGuzp6F3GHqYmqGLYf0i
         7C5Zjflo/XjCRq4NiUpU2mo8aPXo0+mlgUSlmTXHYgxzza3aLLUEtR+Kk3cJPJBmaMRZ
         kdiS6V+eXPU39nzyTL4AdKwnyf0PSYQALGvcGM2ybE/dfN+DIMQ3MTdfkGf8nkqpuQos
         NMjNM4IAomkbUtobNFQKQi9Qh2VH78ghw/AmlN1oEK7DTLIv81CDCz/DVSgtFf1djScs
         7OuA==
X-Forwarded-Encrypted: i=1; AL+hErEl4RAjx7W1XDLxVP61LiUovEVoMcWGG4AoSAdz6cH3KlF2au1lCAGskGmEl7MMh92rzo0kGJ7cXoC9Pw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8JOmosFHTavkyeH3LEFBtpuJQeLeELqRcaGfpwUJf0CQWOA98G
	2NpQqHIRDlQvp38NXw4nn6ZOq3VVFaqr7jAfDD3KRqh1Gc5DE/VThjd3Pr9PQWnTjJCW38lZOKe
	nvC8DJHi47wNqHPrqUZcn+OX/GyE4dv+DMW7oNyiw4V/80LgvEZ4DWNkQ5c7JalysL0aJNXY=
X-Gm-Gg: AZFdTZd2DWUso7HW0fRiE6NYR5avjWwFTLDXFCKKPchzDQ89nrisYU8WcxmrzrI+k5B
	7IQf5hWMmU5rZzaMpva2R4wnIGfDUydLY89yhE+wwzdaKMARf5cRwG5OVMhVl4PhWHH+nhwiXaz
	x7xj3mGtWFkqrkm9lb/nrHXXCNs2C+mOcIZhNp0OtEqIUChv1rcRwIUoWDU88eO9UouFmW6I/6y
	DkcvfGfBO4gnP/dPITZygsInM2h/AHpw5NcEP/STdO3rfFQUqJeYB/jcBekyuRWSR8e32V61gna
	YtA1rKQwm5a1GxSIWLKXonjdL5PGzsMp1E7pYtwZOMyKHRp2+i+ZD7BVHs1G7IbvMmJBmf45W/J
	dgZbEFqf61bCyvUbhv0LUtCmxWAbZwF99XL3F2/WQ61pgt6OIOhIh30MlbMc39YdtQuMDycqmq+
	cZ0XrW4IIuIw==
X-Received: by 2002:a05:690e:1206:b0:67c:37f:a848 with SMTP id 956f58d0204a3-67df43cd8abmr13784614d50.20.1795956090868;
        Sun, 29 Nov 2026 04:41:30 -0800 (PST)
X-Received: by 2002:a05:690e:1206:b0:67c:37f:a848 with SMTP id 956f58d0204a3-67df43cd8abmr13784593d50.20.1795956090109;
        Sun, 29 Nov 2026 04:41:30 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df330fe0esm13869509d50.8.2026.11.29.04.41.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:41:29 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 07:40:25 -0500
Subject: [PATCH 8/8] riscv: defconfig: move entries to match savedefconfig
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261129-riscv-defconfig-cleanup-v1-8-a1499084d8bc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1197;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=8kzWW5RhArquG34ZDin/ncGjvekRQmFbUR2/DapYlT4=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmweWXvHIx1Mn+q8yn6o3txh+/GdjKeP3w9RD6F3OaulZ
 rkv673TUcrCIMbFICumyHL4aEv21lc+0b7POX/AzGFlAhnCwMUpABOZs5GRYfvPlNfKDBt5j/VN
 VvL8Nc31OpOdyf4dBu7ixw+ci8niXcDIcL/9oueVmTMsq65a3v5g3r66QX7Nu0zPDPX1NdV8Fze
 qsgIA
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-ORIG-GUID: IEnIVG0LKgIlEzH9n-_z3TeYFFt0DDzn
X-Proofpoint-GUID: IEnIVG0LKgIlEzH9n-_z3TeYFFt0DDzn
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0c1d7b cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=nKchJXF44LsRwTFMFgQA:9 a=QEXdDO2ut3YA:10
 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX+aWfvUBvgtu7
 WE3YSK4RlxVGp3yjL7zJSkb3UP6mAMv21xzkGG1qKTUUusiqWz5kGsJVi5TwH2FBlGzyai5OBuK
 drAnEw0rv+SDJafkawoVaWq4M1YuTds=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX14ytNKUoqZ3e
 dkXtZsMsNWg65JOx2iS92FJoFNXUAf6HBRkTOLCLsrY25sXxpBZAbaZyJgSXMuiYNtPCYnwT5oc
 sUiFDSymakIJ7K7C3W0BuVtPRkBSBuiBh5QWlt9OaUS86P25mq255DTspQVJ7pXCkz+JU2894fG
 JqAqW7ZFeHX/myJ+wugHvmjpLRAXq9fdTc6b+zgA6lQaLSgy9cB/IhzRqJts4iMOr1Z08gsaRJG
 nEHpzQq2qBOlADkf4J5WdP4Vobgd4Nfg5HR/e7FAZNra/SVXBrEuKwgL4S7e1EAb1iDrJ8VhqW3
 WKsDPUNG8pqrf27IdIDYXK5rwVH9d1jo2sjNFlLjtrAdNwkuup3gdg7Q6OkNZvY0u6SVPk+9VP7
 4LA7hbyzBwZEl2BCv4F+rJLb+4tEMwo5Kr5QASRwleJ4/0wx3vEFhnwO7QWv6EvJJc9rM7oPDbS
 6QSZAVambpxX9L9/VBg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_052607_431974_9A7633FB 
X-CRM114-Status: GOOD (  13.15  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DRM_RADEON and USB_CDNS3_GADGET are not where 'make savedefconfig'
puts them. A patch that adds an option at the place savedefconfig
gives it then sits next to entries that are out of order, and whoever
regenerates the file gets unrelated hunks.

Move the two entries. The resulting .config does not change.

Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
 arch/riscv/configs/defconfig | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 7c5c53a039705..25b1b8f885ebf 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -183,8 +183,8 @@ CONFIG_MEDIA_SUPPORT=m
 CONFIG_MEDIA_PLATFORM_SUPPORT=y
 CONFIG_VIDEO_CADENCE_CSI2RX=m
 CONFIG_DRM=m
-CONFIG_DRM_RADEON=m
 CONFIG_DRM_NOUVEAU=m
+CONFIG_DRM_RADEON=m
 CONFIG_DRM_SUN4I=m
 CONFIG_DRM_VIRTIO_GPU=m
 CONFIG_FB=y
@@ -208,8 +208,8 @@ CONFIG_USB_STORAGE=y
 CONFIG_USB_UAS=y
 CONFIG_USB_CDNS_SUPPORT=m
 CONFIG_USB_CDNS3=m
-CONFIG_USB_CDNS3_GADGET=y
 CONFIG_USB_CDNS3_HOST=y
+CONFIG_USB_CDNS3_GADGET=y
 CONFIG_USB_MUSB_HDRC=m
 CONFIG_USB_MUSB_SUNXI=m
 CONFIG_USB_ONBOARD_DEV=m

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
