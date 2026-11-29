Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9DF1606A31C
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 12:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ATaoZN7p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=OH9YmCYw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZLvDJsh;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ms8DJ3Lf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hEKYrm5MSh9K9o5tcEB8+kAMrdz7Xu3jaAqt0XhzFQ4=; b=ATaoZN7pRTYsQnoc5H/mR/JK5q
	9TbZJSGzvfYBaS1CLZZMqZVcFh3fwGb8HofoXxE26kQTmkIRv1qbD+69dGnTS1d5MU+QdrbOeiLRH
	Xbj9zSbdNlhpD0ZgeBdZcg1ju+owwzR8RiGty6mXccAvxPhVtRvgJAB/aTcDXZO0AI3T4mvJJ65cM
	H1rcVnPYyaxUWUOYgrhC3dstqEOyvVfPJu6GdLnEfWwuohfK4TlcVwP0w7YLjq9f1xlaDLMY8P7Ok
	4eL74rhemVU7RCBmzCxHXec7wW8xiEp7OZpdiDtHGnnUHyUMTsEFkaQbAStliF+bVtQtWdshO9/z7
	lo0hMTcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeDm-0000000204w-1BGJ;
	Sun, 29 Nov 2026 12:41:34 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeDk-0000000202w-3ETR
	for linux-riscv@bombadil.infradead.org;
	Sun, 29 Nov 2026 12:41:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=xpWNtjLgncJMdP0BluuxVxkD2+SgKuez7kFXnDgt2ug=; b=OH9YmCYwjTGuSWcCEf6Z83mgxK
	yXs5fYU12EUwc6V4C9UC/I9iGPgZ3lHlmcU/qVbFLc2qv9WETmd0+cLAQuiX+j6R1z/FLTzddDtFw
	VX18BH6sNSAEeuDlDqOKv5qN8ec4RdJ4DZXRi+Q89DahrvggnRQSBfEQe/ReFMmMdt25Ebr0vA0Kz
	Btg4IawkZYTKuHkkqFxfgBOfyM4cn9OeSIdOc+6jfGVPmESYCzDpl7r5e/K/O8N+EqOVV4KLJz/CX
	wgnIfHWUqdfAjnmO0SkLRB6bT0/vNlOoDBHZlSM1un8XM9vGzvgdY91/SyPT3pcGAa03r1wlUz0La
	j7/e0J3Q==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeDc-000000091Ab-2b6R
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 12:41:30 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATAM2qH1048349
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 12:41:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xpWNtjLgncJMdP0BluuxVxkD2+SgKuez7kFXnDgt2ug=; b=pZLvDJsh6yFmhEka
	r/l9YLczirJfi3nn026sUO5qM3pIwuj1/4iRfQ2WpsiCkfQKdGBnet1t/cChLmjs
	lxNS0RgOd1WU746JfaUNH/sALd1PwDuB09U6irwYiX1PabWTN12LZMr5ISFUwfgQ
	a1WZzVqwDUtS86rHdu0wjuE7vQp2ZuFmXgnf7KFjBrJ+B61q4q4AvqpHvedFWEWI
	6uK3obMYrPuLI8uDQ7l4Y06yvpIc0NCurb/LOr3IxJR0TRRSYrRfo79S+PlNZOyc
	oNiS5LByNjzo21JmhWYGlVCYPPH6LWw/TCKA7KTRk62GLR6bZ9O+hwPdcp+QZSZN
	blJCyg==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7pj2u2ma-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 12:41:18 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4d1cfe3cdso45726217b3.1
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 04:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795956078; x=1796560878; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xpWNtjLgncJMdP0BluuxVxkD2+SgKuez7kFXnDgt2ug=;
        b=Ms8DJ3LfYAW3//wdErMXnwB3+DRh8Nz2JaA6wgBOPDRajaUa0Z47rjn8FGs87P8crI
         uPtV0UfijJf3P1rn5FPGGxWf3z+sxT63QMIBCtz3KtEEY1i2KhWo1ngGQMw9v5pInNwk
         jqoUwxqhKsMR3bh4sd6ZOA6gnHvY1O3ovYB3P2eWiYavVqlqFac48jlBH3bG+fl+rpdf
         sAn8yPd9gzfB/pGNFGJ1fm7PmG31eSeP9OoeMWSuhbjsGaIsdrRDEKUoWZldavuRPvIt
         UBImv+fv+mUXC0DDaad22ubt3KegFVWqDWxNVww9XdBJOdunQ0zdk4qGKlyvVHId3uC/
         6A+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956078; x=1796560878;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xpWNtjLgncJMdP0BluuxVxkD2+SgKuez7kFXnDgt2ug=;
        b=HXTri7k6P/ZlKChI/2GlAj2AxatmgVnkV4LiNYAeNt3PrrvshV3a20XJ9r67gKg6XV
         mBBd0hZpw3YvuPrOFDlD2pO7ic0WThfAEpGIck2t5VpRAaklW1NNrpzd95T4PdL3+5ba
         BmwWDl1GBGl2XkCOtIvvqPyMplEqvCjavoHXGWjsMr35w5RgI/RtiEHml3WS70wpExBL
         q67TaN4o32llo90rmuGS4Pir5rdr//mHQm1wbUBGKh76vZ65IA+ylTTg0OrbftjSHneR
         4LdEwUx+q5tpYpn++MS0+PN26Um/N5EcPH0lVXaSS5kp4xDdQxM+0hnbRJtoT3reV8PS
         Lp8w==
X-Forwarded-Encrypted: i=1; AL+hErHPFv8HEuNMnaka/5Xtq/0MmhkJAtfadDEvLTuEpX0o7iCGAkC3YsJlCmqewo0nFSM22SOdLsUZPVPqBQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8Mb1fV1o4vKayekG34Wc5wK16sodzXoAfNdtL8r/7m31dImWvt
	sTeStyhNng+b932iOtrJUt9I6rGZaImyQN8qbpQ2Vcx3VyaFehSX9eXByUlL9CS1NEdPiQd408F
	/emjxHuTkfE9wGEB7gtBFSnQm4uhAn102+sUo6PrGXzWpIhUfxKN5+rMoD0iDKb6wFpPnKB8=
X-Gm-Gg: AZFdTZcInDVtO4972whaZlOMEoxEw+oz7qdFnPO16bf+pYyZIfEUDDMDzR5TRty2iqG
	qT/84+zbNbj0Lf0zLn5qf+BUFogMa8aojsd0i3SlEdWY4/kplqtkJFMLjuYkxXPRuWKMdDotvgn
	FLkGxwA0pk0UuyuFHCLYXw4pgw5sZ+mIL2GYzbPJzGvbP66vmeVke187WqYyon7yxnBzF6krWJ9
	QX2gv01SXt95P2dzSXg8MpFPmuLZlAXT6nM4/O3NG8ktZiuJqw1MHlWmcguyzSAnus4PcGog0vJ
	t4E1QCR3KrlaeE5EaJqqMQduy7aZ2hID/LgDyP78h0AG+0TIyLbt/kVicdsqGbNs9hLwQ2zFaoW
	gDuKPUWlNbpuijsgyqao0Cdj/DHBSxjY8y4TVr0vkYS8Ai+BqddeqeYt9bbhug4uHxbwB1eKT3y
	ympZMxturXIw==
X-Received: by 2002:a05:690e:43c2:b0:679:a42b:f0dd with SMTP id 956f58d0204a3-67df42c46eamr9108132d50.14.1795956077796;
        Sun, 29 Nov 2026 04:41:17 -0800 (PST)
X-Received: by 2002:a05:690e:43c2:b0:679:a42b:f0dd with SMTP id 956f58d0204a3-67df42c46eamr9108125d50.14.1795956077254;
        Sun, 29 Nov 2026 04:41:17 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3354fe3sm13704236d50.10.2026.11.29.04.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:41:16 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 07:40:23 -0500
Subject: [PATCH 6/8] riscv: defconfig: drop default or selected options
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261129-riscv-defconfig-cleanup-v1-6-a1499084d8bc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=932;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=NMZg9iiO5dJoYzGQmqzfU94PtfrAdvj3agalKJbDiig=;
 b=kA0DAAoWgrIluVNoGREByyZiAGsMHT+h75kUdmjqlcuvhnXj3vy6XpX0qOKNstkiCFqyXg1mf
 4h1BAAWCgAdFiEEw8WEa7XqTFtN5wn4grIluVNoGREFAmsMHT8ACgkQgrIluVNoGRFtJQD/drN4
 2AAlBlwHf8JE4M9lxZEweCOi+YGlKdfrTI6G2EoBAL1n1FkgfAVqtfSJVS6DZCqTyNxzBZYFtSU
 ekRuiIC0A
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-ORIG-GUID: i3JzIBxEPWxwcW6PcAcesqLPRwBrzSmU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX0oGmjHh4Aa96
 uZIL//aGKHCZ1mRHrzFesq75SLT6HOhJD/6mG2HsTMtPOPM2RfbQEqeJzxN6RJnvxfHp89wLctg
 qVpk97O9diyN6a9c8renow1OwgJ/ufRYDATzBq1pE45OMjHdR7qbfCjz2QbxQMOSPEXtg1PCv+N
 7t57PDbkCn+k4sL8iV1n7eRPldrEt+eWVTCE9SpFHkSWvxZvDl7ly0di18IEz1EWGZVBYY061qF
 8SEgtNDPHj2QBlYtsTWZ0S6E9I6Zlvv0UaZqtBdEUtGM9CUY41hYwE13f96Wu//9wwKaeSoFIh2
 eeCOhToTtkGp2IO388nJHb5xdWWjP/+NyKuIneBPCf0F7X8jW5QQCIkwWGYZc8xTYo+oV/vpjjq
 4flJxxy7ta2J9fUP4P53So0TZpgjgKDjnDXXa2iIb46/4Y3LVWZW/8RfZkvLSLXJnK1D2A/VdWb
 G0727A0rWYxFNQTGoUA==
X-Proofpoint-GUID: i3JzIBxEPWxwcW6PcAcesqLPRwBrzSmU
X-Authority-Analysis: v=2.4 cv=VI5IDNPX c=1 sm=1 tr=0 ts=6b0c1d6e cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=V5ezuVnHuRvJfUWumm4A:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfXzU+TzG3jj84x
 OMxoP4a82xYjh0pUj03c4TS36rHoTyMF3w+mMfc/VdzBxHjSL2WRmuJoA4Td8mMp3YIXM7kE4b3
 wUTB8GlBE1MGFNllf2oBSVlzLyRYA7E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 phishscore=0 bulkscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_124125_776518_B774718F 
X-CRM114-Status: GOOD (  11.29  )
X-Spam-Score: -0.9 (/)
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

BLK_CGROUP is selected by MEMCG and USB_CDNS3_STARFIVE defaults to
USB_CDNS3. They stay enabled without an entry of their own.

The resulting .config does not change.

Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
 arch/riscv/configs/defconfig | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 6733f3fbcb446..38d81e8598b3b 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -7,7 +7,6 @@ CONFIG_IKCONFIG=y
 CONFIG_IKCONFIG_PROC=y
 CONFIG_CGROUPS=y
 CONFIG_MEMCG=y
-CONFIG_BLK_CGROUP=y
 CONFIG_CGROUP_SCHED=y
 CONFIG_CFS_BANDWIDTH=y
 CONFIG_CGROUP_PIDS=y
@@ -211,7 +210,6 @@ CONFIG_USB_CDNS_SUPPORT=m
 CONFIG_USB_CDNS3=m
 CONFIG_USB_CDNS3_GADGET=y
 CONFIG_USB_CDNS3_HOST=y
-CONFIG_USB_CDNS3_STARFIVE=m
 CONFIG_USB_MUSB_HDRC=m
 CONFIG_USB_MUSB_SUNXI=m
 CONFIG_USB_ONBOARD_DEV=m

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
