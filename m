Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F87606A31A
	for <linux-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 13:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hZ8UJKMB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LFHi3lG5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZDZxVYn1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a6NMDa2y2GY82B/uJy19JPR/Tnj58VhbhyFFwSX6QSM=; b=hZ8UJKMBSduODfyOc9AiKDQYCG
	wQkrdOA8Hj+1EEBXeUrJEQMUuPtWIoC/32vYKFGyRS8vDNsxlCwXlTEO2TnWScRVoxp5VBXHwX0mz
	PQHJvTgsCE2ghIdvkHQxJFiqj+UQpPTK/OeBzcDBokFUNxxPdbZEeRLl3K446NZxVVXyq3RLKrCe2
	sBFjnqHQOiwSaZounD5Xg8wur3+vj2NOMjHCHSe1ZgM4Wv2Hk26Q/nLpjeMSbRHW2/K/eaY9sGsfE
	s+Lrn55DRKxDT6ZwokXeh0g+WeJEaQKzcH50eVSW361clEukHeKZiPEwtcNpn3MyzwVx/Z6bZPHka
	+lKofkug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHCi-00000006Gv2-17ow;
	Sun, 20 Dec 2026 13:44:00 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHCf-00000006GuO-3pZa
	for linux-riscv@lists.infradead.org;
	Sun, 20 Dec 2026 13:43:59 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9p0xm983110
	for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 13:43:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1jJUHabqsSHrsIGtkYQexfZgHOomNslkGffbRQtTDFA=; b=LFHi3lG5BBdi1jK1
	DUGXCmMZgg9lQpqwSLpaD2+rbIqB5tTILWInFitKMfiRGmxTJqf1adYdQ0ze/Zlx
	Mm1enmg8qyzwvkXcfoE2o5Ssoig5UoMB5PI+q3Y4rwRfBkLqHtZ4W1waKsOJ1+6p
	QTAD/K4M3BFGjZnK7kD9XtbWy1/UbnOyg1v6gKbzuA8S/umMsPhQhyAznVSSeWUc
	iD/TBQqqwz9Uu03ovZmgVhrEw2pnVNUZXx045Xjhcyv9xsGWwmqxJQB8rDy2M+sf
	K3lwAAwbQF0vNVE5Dwz2a5OM3VDvuZOpMSs3aomTKLlUO2wnnwZkpX5VnR14JW4w
	CuRZ8A==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0uk5jv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 13:43:56 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-869553205a7so48397547b3.1
        for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 05:43:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797774236; x=1798379036; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jJUHabqsSHrsIGtkYQexfZgHOomNslkGffbRQtTDFA=;
        b=ZDZxVYn1I+BO4PybH7axPt29IQkJpsOy6xOZz6G7kWu8D62BE9QbvmYfVWlNwHJEim
         HuiPVeRiKeq0uUIbRmjL4XwE+0AyXmOxTY3F9wyNaa7lA4CGyWi3eNciEutvdKL3Lltt
         mmyd0CoDcgROM4FR/l6eEGVM1ZMnF37wpLZ2Kmmn+FWJFwgV9VFGt0egDXQBYBIyZKS7
         oo7626yg/J3SKDwqkIP5yN3O7+zyWZ3UcXyMRthaHAIbsl5FyqKSb/M2d+LhuomxkryR
         uRGFNRkPgDJhYXlT4Q67sKpIwu7BY46qiPbm/GGXracKmabPabMCijujiLn8qJYMsmS6
         uaZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774236; x=1798379036;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1jJUHabqsSHrsIGtkYQexfZgHOomNslkGffbRQtTDFA=;
        b=lU5l/tSusNV+HPbSGf2ldP+0kEgkKB7jqVWPhSgwCpB+skTKdVwf0WrEB/sRosZ5q0
         0MKMsX8d4aLD9856sqQ1dii3ekqledxSXfiZrHVc+aKF+HwozVnSzZweviqX5yKwY9rv
         9lEfx6hQ3DBjVepdWawBSwKkWsDNHpQvr4gw68Im/kjevhtktLgOBk82PXpn0PXY7fP2
         e57KdykgocRJPg5JZraA0Ft+pRMdPQFlRHEWzoJI6BUEpdYW+sdgI00SD23ws0Cq8Lb/
         kW6zhb4cRHRVSgdvI/Aq4wmnN5klAnMAOFo/s/UoJ0Lr0sTapqf88VY/8KSGffZCdj7p
         eX4A==
X-Forwarded-Encrypted: i=1; AL+hErFFFxt3JwhRBp21pLd+nRCdtoY+W7keJcca7qUUGhx7sQSmflInMS3nh5sLrBJT2JrxcvSAXO1WngfE7w==@lists.infradead.org
X-Gm-Message-State: AB4q+uF+sNEQbHvMp6PBs3ZAstfvbq0ukvNpo8CeKnw3pnRpAtWA2z+Q
	0oILW6EydqNFUSnqfeCS7WLgjB/bYfZlO2HvL1ZBBNAF+EOVHUL+QNrQWaDHvZO5JGYqF6lbgjc
	Mx9Y/vdpS6rGiTmE9UFB0XmLW+e1pIbJG0MB1Q2MOdtzGxNO3tUIkV7jaSMKuYrRa4cu0RF4=
X-Gm-Gg: AZFdTZdIbhYvB4xBvnMrYA2Dc376zDHWSaryO0A6wHf0LECsrJR8W2TZiDlZjcOnhAn
	tcxmh7ySmAJTXL/5zGW/M32pizHSjzun5YWKoO+C8ltuNkIL2xRsr368hxFCI/6nEU1G2twpFe8
	ZVOFref2ZI7EoGe5RmP5iBDVsBC8ettROAL3JqKt9tA/ytU4f8OItQvL94Bl1ehmvUsIVQZGlba
	ibUN4ImKSQQ2AVX5ff+7TeMrTVnLJGOtkuxmDunF9IUv0cgVEbE/o0eOh2ketwDq7q4fDk9eHfB
	P8DnPyJnx7TQnb2nx3QrFZ9515KBPzTjb/ablTOpkiJAgOOmsuwEUZzsaIbE5/idrzCQaqrBu0I
	YQkUEYmIG7o8hr67h81jlHqe9QEy5u/qA08kwPS3KqbMD027mOHJ89M4PrA0WTVLlhBEtJhNLnM
	EiCWXi4Es9bZiu8yVzS1uL
X-Received: by 2002:a05:690c:e1d2:20b0:873:5c0f:27c with SMTP id 00721157ae682-8b8e4e05547mr10227567b3.38.1797774236296;
        Sun, 20 Dec 2026 05:43:56 -0800 (PST)
X-Received: by 2002:a05:690c:e1d2:20b0:873:5c0f:27c with SMTP id 00721157ae682-8b8e4e05547mr10227487b3.38.1797774235645;
        Sun, 20 Dec 2026 05:43:55 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eea7dddbsm13940847b3.22.2026.12.20.05.43.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:43:55 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 08:42:07 -0500
Subject: [PATCH 1/2] irqchip/aclint-sswi: Make the old Kconfig name a
 transitional symbol
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261220-riscv-aclint-sswi-v1-1-74488c884a39@oss.qualcomm.com>
References: <20261220-riscv-aclint-sswi-v1-0-74488c884a39@oss.qualcomm.com>
In-Reply-To: <20261220-riscv-aclint-sswi-v1-0-74488c884a39@oss.qualcomm.com>
To: Thomas Gleixner <tglx@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>,
        Inochi Amaoto <inochiama@gmail.com>, Conor Dooley <conor@kernel.org>,
        Junhui Liu <junhui.liu@pigmoral.tech>,
        Anup Patel <anup@brainfault.org>
Cc: Radu Rendec <radu@rendec.net>, Yixun Lan <dlan@kernel.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Guo Ren <guoren@kernel.org>,
        Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
        Kees Cook <kees@kernel.org>, linux-kernel@vger.kernel.org,
        linux-riscv@lists.infradead.org, sophgo@lists.linux.dev,
        spacemit@lists.linux.dev, Guodong Xu <guodong.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=openpgp-sha256; l=1801;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=JN94Y46H0yOOF4YVcEwryLLBXsXAWsF0+Q9Vpm18MHs=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmz12z3C7Y/n13XNmfOp28/0vNT3i9GsxwWFw4NfCXcuz
 N0kkmfUUcrCIMbFICumyHL4aEv21lc+0b7POX/AzGFlAhnCwMUpABOZsJThnwHzGvaADz5OHpcu
 brT6/726SD+bmT3/ULBc+Zem3zU/lBkZJheLb6phvxHR9nv+dn7ZiycPrO6ZdE6qrfdELSPTHAl
 zFgA=
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX1RxNcsGn4AEd
 d62S6KYPpNLmjgD8T1AbM1brjCpUe7FqE4QdHeQC9nFyVgjIAyDE4ZuxSsMmiTCblenh4MHmcAh
 34VHDV/VuXh7h+88qfEVxEJA2Z07waXnpvmCmHBZgcNghfUNWOH59VCfwhNabhwTQOXanEOYcTd
 esotTGGlu6yDcvEf25VmjVK+Zc8+5FoX2QBbrnWNo3GSMlgLujU7+yetpyjl2QA2/1TQFzYFaEn
 +DwHzA93EN+ApvQiIgqg6AzXPX6u5CdxJM7gSBT4xEYpvZSF6Em9r69rdZQSPeh++FY2mrzsLhA
 vArkgNFXkA9f02PagdJP/zoFwjP85D2TOqpEsCIouWOoGN7GYAPsPsaf0DRwJXT/utW1egLB5sP
 zxMMBY12xQUYLcZ0zROxWNo2w/3OaP9xRpxt3yC1UEO6N7TiKZiJrxFUHE41S0JsymYU279VxPJ
 A5sJPRI1BiOloshGeFg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXzenwaHLcoEmo
 77Wp43sYoWL/1KKm/J6YVWlq902mNeEw5rSBb6+dbBs0OiS+A+gK7gTHcmgr+DvefLDF5b7KEmC
 cK4KwIOq/pfGJ59lXH832vbWaT/rzKE=
X-Proofpoint-ORIG-GUID: Gp7qjpkStkeHaMCHOJa5BHtunfNFz7BO
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b27db9c cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=01pJWvGyTc15SrFvZ0EUTw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=gNcLsWtmOGy9LzOdkx4A:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-GUID: Gp7qjpkStkeHaMCHOJa5BHtunfNFz7BO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_054358_079765_40652124 
X-CRM114-Status: GOOD (  12.51  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit df0f030ee7e4 ("irqchip/thead-c900-aclint-sswi: Generalize
aclint-sswi driver and add MIPS P800 support") renamed
THEAD_C900_ACLINT_SSWI to ACLINT_SSWI and kept the old name as a symbol
that selects the new one. The old symbol has no prompt, so Kconfig
discards its value from a config file, and a configuration with
CONFIG_THEAD_C900_ACLINT_SSWI=y ends up with ACLINT_SSWI disabled.

Mark the old symbol as transitional, so that its value becomes the
default of ACLINT_SSWI.

Fixes: df0f030ee7e4 ("irqchip/thead-c900-aclint-sswi: Generalize aclint-sswi driver and add MIPS P800 support")
Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
PS: the 'transitional' attribute did not exist when the option was
renamed in v6.17. It was added in v6.18, by
commit f9afce4f32e9 ("kconfig: Add transitional symbol attribute for
migration support").
---
 drivers/irqchip/Kconfig | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 136bab41f8011..6620cb7586362 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -681,6 +681,7 @@ config STARFIVE_JHB100_INTC
 
 config ACLINT_SSWI
 	bool "RISC-V ACLINT S-mode IPI Interrupt Controller"
+	default THEAD_C900_ACLINT_SSWI
 	depends on RISCV
 	depends on SMP
 	select IRQ_DOMAIN_HIERARCHY
@@ -693,10 +694,12 @@ config ACLINT_SSWI
 
 	  If you don't know what to do here, say Y.
 
-# Backwards compatibility so oldconfig does not drop it.
 config THEAD_C900_ACLINT_SSWI
 	bool
-	select ACLINT_SSWI
+	transitional
+	help
+	  Transitional config for THEAD_C900_ACLINT_SSWI to ACLINT_SSWI
+	  migration.
 
 config EXYNOS_IRQ_COMBINER
 	bool "Samsung Exynos IRQ combiner support" if COMPILE_TEST

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
