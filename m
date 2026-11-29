Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310B3606A32D
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 12:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KfQ7/Uvp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NovjMfiA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=av/evha4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DHoV8TEoMMA4E6ILKDo7NXHmdocSW0pF7QysIZIVBHc=; b=KfQ7/UvpAqaDakxpleePmSyOFL
	SoQ06l/HvR2b9XGJwoHUFWNPzuVRJ7YRIIo0q5HeCZqmZc2jPwjFHRs1kpwOWDpzautm1jkZjn5GP
	otmWTLCZ+1mkmN7ZphNrhbTte6ze+HGHawGPbK6ZDZ6ZRlFRZgvHmU/dC2Ypf+d+isxcTKhgAFj3z
	LKz4x62N5hfCDPqDs62dv99unHUpARMJ5Y4aEWxbkbXeMXqmn9Qr7asY6UJj+vC+x6FaSHYfTHkaD
	6vq6HwTEbxfDZY4XH49+oDRyZYrZcFB8OzK5OUs9wS9p7Pj0Ur1y17IxEEvYFdTQGTIRrNPTIgXMM
	Tgt3f6jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeDT-00000001ztF-0IwL;
	Sun, 29 Nov 2026 12:41:15 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeDQ-00000001zrF-45ni
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 12:41:14 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALlFB3687684
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 12:41:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1Id+FhtSD+g8i5WGLI2I72s3HNECAzFwUlDjC75PQUc=; b=NovjMfiAept4Qjcb
	YDbqjKM1EFoF2k58aAxU07Sr0hl+8G3yQcyMqQu6u/AIfdwTtOxPFyid9HuCINWS
	QHn4ODVfv5OKf1HWnkD2UVf2KNMe3KSKlnDiJP8LY9ffeK53FRxRA1NzqK94SjDO
	G1qIUZG0G8VMV1F5G18K6nrDbuQ3XELHxugUnGD7hbOzYSqTxYN9hxSs+Y2QNjAH
	182j+UYXyIwIBEnag+dHAdFr4i/9gWWkHkZPXMN9r1fugXFyrTqK+U/IvyQVpWlO
	jc3DMkHalTIFvJacVhe7ly8RY5kQBUXHEVDLvy/jXZmkH25KK22Xk5GLf1P92vm5
	vL96BQ==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u2x1x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 12:41:11 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-6799288480dso13541560d50.0
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 04:41:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795956071; x=1796560871; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Id+FhtSD+g8i5WGLI2I72s3HNECAzFwUlDjC75PQUc=;
        b=av/evha4PMjRyhz7WCGQmkHVwpHawRRb0gvmiDr1ZsGcC5AajSbiyAUapWcksPcPOM
         1AiElVCfkpBQVuO7N2MbHyOAUTzIukHjiJ5wNieHe2IEd5HHOPSfCrMbsefISycniasN
         G9SfxD7rFcniQoZ/fQkW4+LjmgvBoLjqAbojEbt7DVZS70JB6HyI1BqSYowxoU0Vl5UW
         aaFjUkx18QYahJk1NsOvryvQ+Own2o5XJTLHCua80LRO2aoBD0vW7h3QbbLZyWD58RwC
         hLgEwlxq0M/E5og7JTmLWWBYnpNQUzN+P0PSr4EyOwtBJohHt0OEPh5jIrqTQYxipe2l
         aQJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956071; x=1796560871;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Id+FhtSD+g8i5WGLI2I72s3HNECAzFwUlDjC75PQUc=;
        b=JzFkVZLZZ1sI8/eUTsbeKjyZRGyGtN47rYY1oTaxE2rUcpeG+FEXw350TNhxjpuXnC
         CCWBlvpMwZDnTkB31J9X8TEWP9VS9wbMEcJ5ryO8qtlImTUJ+ZcFhL2u+XfnHaJ5imCS
         zfV7eiJYbJAtk6m6GUf/7aZYMasTJ1MCYTf4H0FmBpJbCbdGk6K7MO1UW2dL0JpMjPpr
         oZX+0Hbn+doctnd7KRdHBLrUqxlWJiioxFx+BuEZh0WY+hmQEH3OAt66YgtgWXeC36Bk
         gbfeL04Zq7Kq53YtI6wbM9Yx+gGQTzB91wIc4vSDrvpms9KMWMZ/fTiWEf12VM/VuS/J
         qrCQ==
X-Forwarded-Encrypted: i=1; AL+hErG5mPt5KXb8j3ASXOqTixXDoGYHPQ6zEbsu5HxsulQq6JG8Y5s0zv5wNj8B/s/gaSqglZWGmB7Zcs5lxA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+bHQsouwJ+Xlg98DiSCIrzNjNN17QJKbRhsU98BWX9z7mYggrQ
	hq6YJI7gY6f7EXe6rViCja7cfBiaq0aUY2nmfazv2T3tfdTXymcUmWgn9Kv3q655CkjytEZne8I
	MNLk0Sm73PzU8qfYAPX3KLn+1TvUK+9y6KxuIA6zoGkpY6n72Ke1qYzBeXFZ2oW55p3p1NrA=
X-Gm-Gg: AZFdTZcaN4vLbYWxF95z8SPlx/HWLFUeSY8FfaA40DsUbok7njZ/AwnPj8oxLaihxdQ
	yaM5b1NpXWkdD8sN94nhxI36o9rkrPf8iDQHSJdK69bbRlgZqXX5MLrqngy+9rZUfYqsoWjV2I/
	hbJyakS0aiAOkFIXxO6M0pnx0PslPZv7z962v46Ks1q48BBIltATUEObIWvWlP9O2W0asdUo/gT
	X05ix6idu3neX7jcXoCyV4aORgYiMBURdcFobyjEeiDVXBcUdHQYrI1WBZxiSiF6wyEkwP2vHdC
	EHGa9VHRNQYpUkmhKJfYSbUXI0PeHjK98vGB7Ex/efqMCybtXiVKraFqGtZiK32V0eov/Uv0Fcv
	YyKexOdJcrKADSJMm4a7jLaEkTs4ZeB0I/EUTcwUm5eOFrmrwp2XAy2yaHda1Ns4vGji5dQjFBe
	PXYIc/IfEB5A==
X-Received: by 2002:a05:690e:1512:b0:67d:eb6d:7451 with SMTP id 956f58d0204a3-67df4422c68mr9211619d50.33.1795956071332;
        Sun, 29 Nov 2026 04:41:11 -0800 (PST)
X-Received: by 2002:a05:690e:1512:b0:67d:eb6d:7451 with SMTP id 956f58d0204a3-67df4422c68mr9211608d50.33.1795956070709;
        Sun, 29 Nov 2026 04:41:10 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33e01e1sm13727808d50.23.2026.11.29.04.41.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:41:10 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 07:40:22 -0500
Subject: [PATCH 5/8] riscv: defconfig: drop IP_NF_TARGET_REDIRECT
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261129-riscv-defconfig-cleanup-v1-5-a1499084d8bc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=836;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=KYPpQJXfcnccmu0wBZ/phsi+sFYotHA+xreSur0F+Y4=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmweWbuVJU1RLz7L2K67GC/5Y+1GQ/cNPAnPpCq8Jnku3
 xSZqdLYUcrCIMbFICumyHL4aEv21lc+0b7POX/AzGFlAhnCwMUpABPxX8/IsOfoDOdH0Yf9rvOL
 n7O30Xw94VuU2RfjI8bGHoLyRi8DvzMyXPir+1dFWMxoJrvH98PbJqg9LOlnun7DdNGMvqAJK5p
 TWAE=
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfXyAngm5QXYk70
 iHKmfRf6kKdSSnGPp1agbWAC6sQRtTyQaJHJDMJ7CdkbNI9ONthO7gRO+Vux5NsbXpsC409zV5s
 WEK9NqRSwX/HIKquAKvCa45hwQb2G4No0fONxNFc6zmF2HhOTkR+yI676vCVIXOfpmejgn72oss
 qFD+agCDzN+zOfem3/VYjLhAKCx7w9iTCt8XpZVf3wZiM5LKXMETI+hkb5VxDLa9zqSIX3OwUu4
 2D3hjYn9G6h9TD7h5n7oyJz18pOBVUa5LXmhk7DQUAWzhQlO9dmPgJjbX0hFe00YOZF2nKOv0oo
 Z/7PckZXt6UA6yDYE6zA45qdmaXJkGTa0Yx17ir7jz5SCBqiuoGXSpE/rbohX53Zi6m04544+sT
 OSvzD1yUCNOhv0AvvH4chL9vgWIA/JSsSzyLFy9sojGHhMt9kZq2A+4mFGXyYZf6V7DBhjUcCB9
 /U7GWeFMCPnAYB70LBA==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0c1d67 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=fLukmTYBo9EZDBhiJKsA:9 a=QEXdDO2ut3YA:10
 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX2snaO+pV7YDd
 2sbkhfYjNnCsHBaMKkmeCtYSc4ehlxOSAFaOuyjTnPbxTwsXq0sU/cvTsvmFRVWhOVqz8wEu65o
 4QAcu4WfQuk86JoCo/PKIi7HyjwuWQ4=
X-Proofpoint-GUID: 6e--QR0jdxA2mGZuhpJmgZFxxVWal2ma
X-Proofpoint-ORIG-GUID: 6e--QR0jdxA2mGZuhpJmgZFxxVWal2ma
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_044113_220874_0D86987D 
X-CRM114-Status: GOOD (  11.69  )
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

The defconfig lists IP_NF_TARGET_REDIRECT as =m, but the option is only
visible with IP_NF_NAT, which needs IP_NF_IPTABLES_LEGACY. The defconfig
does not enable that, so Kconfig drops the entry and nothing is built
for it.

The resulting .config does not change.

Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
 arch/riscv/configs/defconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index d6ca6956ce918..6733f3fbcb446 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -81,7 +81,6 @@ CONFIG_IP_VS_NFCT=y
 CONFIG_NF_LOG_ARP=m
 CONFIG_NF_LOG_IPV4=m
 CONFIG_IP_NF_IPTABLES=m
-CONFIG_IP_NF_TARGET_REDIRECT=m
 CONFIG_NF_LOG_IPV6=m
 CONFIG_IP6_NF_IPTABLES=m
 CONFIG_IP6_NF_MATCH_IPV6HEADER=m

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
