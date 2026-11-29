Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D16FE606A31C
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 12:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=piuBCtIK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gH0Yp74W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DYsgaMTh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GLj4OXeozR80wXi8d/Sn6YzPYXpdMbR17KLkGwTbjh8=; b=piuBCtIKW9HJI9AhwxHWZLKlrt
	P+AcEEWyjP0iVXpxB92yBk7anXi/2GAOM7mjU8Q/65nCd5umKcRp6Ky2tCc3MY1XK7EJZMGSSfxK7
	imR2v73LysF/4QtDAiaH8cSEfCur1NFPgARx7+cpUVHlCqQ9MmRsdhdeeX4EFEfanxSJjPDVVMeCM
	RgAppyJcr4VuEen6j5Nk7bsp8GI83Pg0Ou6a1qZ0cfxBgkRn5doF8Z6e6M+rnc7yHp91hW1S+c+pV
	krk8F5m7BvpBdiFpLK+RE/F53RXuRbZi0fQEXrLzFI2pHwEw0Smh1OpG5QdF+pxbh2S8WVKgRLD3U
	XHJE5jmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeDh-0000000201g-0kMo;
	Sun, 29 Nov 2026 12:41:29 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeDf-00000001zzO-171T
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 12:41:28 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALPHs3687269
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 12:41:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	58W0RaYVEczBB7OOZjsVBwyGo0HhVnbM2f6W64GTZCc=; b=gH0Yp74WL3CUJ2W8
	ziLUbDlNPWKRJrlst+JbdkxcarF+jCHDX1OQUpiESBthgKNnoowUaDd38cs7XLGX
	rq8hAyj/r71iG478ijHjXmqM6dhOhlhZ6DuS+upS3AArSpCo169KCcUuuGiG2Tjz
	hhp8HxH5KGuonySNy/g8FGPlKs0PMvLZeC+pzHQjEhOEmhC55kpSDj2j9IazKPez
	QbXzP8u9WnZghS839weHzfWKkfzhWhWOSRQIwRDPwKYeZ44ra1/uak6BApi1jd5z
	q+BRfa1jalx+i1NJSloGjsnOj7rWTn+dI4r9TZXqDL1xKLu5glDlNrn1m7FjE0CG
	enrbGQ==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u2x2h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 12:41:26 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b502255651so131281057b3.1
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 04:41:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795956086; x=1796560886; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=58W0RaYVEczBB7OOZjsVBwyGo0HhVnbM2f6W64GTZCc=;
        b=DYsgaMThGrowSx7RZHBh+r8q957mi9f1ir2vEdUbrFZcyRhf3bJdGj4umJm3oNeV35
         CoZS5nCgJNJTwF5dceB+KIqUXRn+Ltl6iPW2gtKAgn7BaKA2hvfzFQIYvfEpbOlsI2C/
         oO59QhUaq2Fac8+JuGQR6OiHu/LlGIeiiJC9kigKGCh4PrTRYaghP3gxJKHcPO7ryir3
         Joqr+Duoqd3c1fEM+HwGdNrlwuU0MVXGQjpSChY8t2nbZik/emMG7QC3BzuTB1BUN89e
         3qs0ykV/4/ui8B2pewQK8s9hscDtwMhjcLCPyrQ1RS/veH+MUeHttDUr/pC1b3uq8cz6
         h9Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956086; x=1796560886;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58W0RaYVEczBB7OOZjsVBwyGo0HhVnbM2f6W64GTZCc=;
        b=P7uVXz6r1MEICar1bgw/ZWApmYtBSIXHaQzXq3Xc5dwyKdsuN+NsAai+RufUHxJHEW
         tE7RqZZAaR+SZI6uJchvF0WoSFuDLqMZI0J6hqrddw3gdONG/I+vS52EOJbDwFhZDpkP
         GdAfgrq64GD1EElXf/N8m33+GtdMJnvvgz+253LqmihLTcPUJ5R8noCoYBFRUzq7+b6C
         /iiVrrrh6daM2gjR063P+2JGdwgnbBBfUVgdRH4+3fNHM0WkHS4rzQshqFjsneYMkQ/+
         66ZsBWKCA2b0m0As8Z2X8rceMS4sDO+AqgUnx0ThnZ24fW8k8xt18QwiHgY/fBr4tQ1y
         o1/Q==
X-Forwarded-Encrypted: i=1; AL+hErEwkAPlqdqxVPYWwZOGAcz6LyGODupoL8eglKYxhsxNqWM1s1Nw4C0aiaqCECyMwOOtetZmRw27i2BTxA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/P6aawpsTtkhxpElhFr1qMwi/VBMD2kR8wFxLnuG3/lA/G+eMO
	Qf1Bs48TZA8mBGQhR3LrQ7IOqCJ3YLq+2RtM19NvsRSylPiZXZhflAmE2WvsTjERXHff+iRYKb6
	L60CJMlRul1N9j/sDACxiCBQqGLaxQVznJ8s0hvfK/LEM3FUpX9evHj6dXNkZJSoJ7m8QoaO62D
	7cXjbd/qJM
X-Gm-Gg: AZFdTZcdFIFyNHwu6+Z0BRfCMZvDqRMn0GXy7wzKDvQyuNSeoRHV7WrFUy09jQcypD8
	N0ENNmkys/hqBNKagLwpS7gp3ABvwJUQ9fV5/3pgXsn3OHWRyHTCz1gPm/puUQ8u7sVfezD8wx6
	v6k3xCpYZHOSyXj5zyh71XkU+0k9PqpHwJ22fhTz26kQQNk5SuM7dyJbKpyLVkq7s0fx67WKyiW
	Zk9GmcKyn7ILOyoeShgqVNndvMDrFNHT8kqkYFVKvNWePMBak/bsDgTBSgFonh76t3333rbRbK9
	jBCQ1Tuuc926GYuG+zC9BsiDKM8lIj55K6eAhP+VwLyrC/QVYxpDQ2cbYjytisJxwKxWpcFH1rO
	Kr7TdZVA0HzgLlLmiO5yebrfWAFEzNx0SY6b3re7wNRUOCZDV2qHt1w8v9oJJJIud1LGQJJxXur
	YzxMSzGp+V3g==
X-Received: by 2002:a05:690c:b99:b0:8b3:504a:42e9 with SMTP id 00721157ae682-8b520436e29mr106439977b3.10.1795956085178;
        Sun, 29 Nov 2026 04:41:25 -0800 (PST)
X-Received: by 2002:a05:690c:b99:b0:8b3:504a:42e9 with SMTP id 00721157ae682-8b520436e29mr106439957b3.10.1795956084685;
        Sun, 29 Nov 2026 04:41:24 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028d89csm118277517b3.15.2026.11.29.04.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:41:24 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 07:40:24 -0500
Subject: [PATCH 7/8] riscv: defconfig: list two crypto options as modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261129-riscv-defconfig-cleanup-v1-7-a1499084d8bc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=907;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=m50UQwBXQWEGeMu/3ao1nQeWKXMuu0HlTkCdt9vF9OI=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmweWfvHjqvuK87U1v3pyjb7cOYEP89NfMKsq173X7izT
 vfd5Q+7OkpZGMS4GGTFFFkOH23J3vrKJ9r3OecPmDmsTCBDGLg4BWAi2r4M/7QVekzNF4VsVZ1Q
 c+GJfeAz2d9HE94HVT4VVdP8LM+aeICR4Y3mBd48T7u6gBjVOzKr1E/nBbm+kNRLuOVRdiJSuLy
 QDwA=
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX+FHo/e24/hf2
 ELmdIsBeIk0MDP/xcwAAs5H1J7CkARwMNL5iwmMCOt+LxadkW6bcfEsWGblslMIkGfhvU1Nmyix
 iHFe+Baf9R5moK6Og1GuF2+4sM4S/AMpLhYeJ2M8FOfcL3FxWqNigTESxSrEAR7eoL3thJi8gsc
 DXI2TwyME6rDxr5dd4wlHoTvCFaxPoDXeRqSECyisr+T0NZ8PVTgf/TuEYuaRVvfouvDNWR/eYb
 Z7SQ2yH2h4kHdbbKld7LcujdBKI3v4ObtTC8JwyWt5tH2fozJJMu2e3Oc5ZReylOqUJ9aDUohNT
 H5ry4nUd9bqkvu98Ik9gLvs7smcSU8WhVIUbmLUQy38KkWWRHJyOQEyoADRvGAwc2zPM0k+nj3H
 /V9kroGh8PWv+x8aCJGd4Xn1tGP+nnbFeu61QjzQPUHvmQITHiLKK30VaKhM1HfBEgTQLmDu5jI
 TGWYbvuCx+Mla+6yDqw==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0c1d76 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=SQjESJM2I2CG9FHR1gQA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX8B/xnfnJyjPf
 mbxt6b4EKdPiBlels2J5MfQ+QdzGCzlFeOa3m1VjKSyAAeXTNm1WNojoQwXaqGUNlBV53oX+flG
 vpnGiRMTsyIY9TYVJ5ehfEvR2JpAI5c=
X-Proofpoint-GUID: 8TSbAESuqjNyWk_nSbvNa7-Sty-JScI8
X-Proofpoint-ORIG-GUID: 8TSbAESuqjNyWk_nSbvNa7-Sty-JScI8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_044127_426286_3BC1D4A9 
X-CRM114-Status: GOOD (  12.92  )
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

CRYPTO_USER_API_HASH and CRYPTO_DEV_VIRTIO are listed as =y but are
built as modules, because CRYPTO is a module. List them as =m, which
is what they are and what savedefconfig writes.

The resulting .config does not change.

Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
 arch/riscv/configs/defconfig | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 38d81e8598b3b..7c5c53a039705 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -293,8 +293,8 @@ CONFIG_SECURITY=y
 CONFIG_SECURITY_SELINUX=y
 CONFIG_SECURITY_APPARMOR=y
 CONFIG_DEFAULT_SECURITY_DAC=y
-CONFIG_CRYPTO_USER_API_HASH=y
-CONFIG_CRYPTO_DEV_VIRTIO=y
+CONFIG_CRYPTO_USER_API_HASH=m
+CONFIG_CRYPTO_DEV_VIRTIO=m
 CONFIG_PRINTK_TIME=y
 CONFIG_DEBUG_KERNEL=y
 CONFIG_DEBUG_FS=y

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
