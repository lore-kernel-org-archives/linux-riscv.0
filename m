Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66307606A31C
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 12:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DFnAKBlu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCwIok23;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K+y5DrGw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uRk/JagHldr6D+IRMZqz4G0mMuMmJd9Ormw8QkvDubs=; b=DFnAKBluTtXKfJNNFm/Ib5LYLZ
	I1RF1aQE59qbrDdb6dk3fTTL9ec3C9YTWbsO9S5mKkwxgPpPYdCixFu8OJv3OwMYRZNitnBktMOp5
	6qGExZr9TswMF8dsYMRJANL6wCqUyl+VUgWwIWdsyr3Sc1r6Kk283XhNcKnm1sKEddDxZqS1TSF1H
	64frsSgg4ToyVoCNkQEoNs8Z4Yu6b7gqaMIFYCYoYLMMcVVdMs669uJiXXHMaNHSTD0z96+gcdG4d
	Hhwu9iqYKuoJHGyrdt6s66vQpXs8I/zHZV241kPMncC/7TXmGAM/VYe8r6+qX+UayADVaalDOmepY
	SJlconvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeD9-00000001zjk-3Lgj;
	Sun, 29 Nov 2026 12:40:55 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeD7-00000001zih-3m09
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 12:40:55 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATAMnT83590067
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 12:40:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aoqclRx8Jcvt+I9vrt9xaAdC2UiSZzWDcMscqPxOCGo=; b=lCwIok23qx8XjUe3
	0k1VZXMxnsVE/zvrFn6Pl+tVpt/2vy5elZYlnmT6lja7bm1TH9b5kvouXJu9ec7S
	HS00d6pwhJtUhMdVVmWN2dXOLRpTCc9wlvC6XSeo4R3Txs30Sw50FMIwyVjppzoi
	DHwanQSZKqTL03UOyucuVI9lMYm9VZUB80BzjABQP1dNf1kPnLpF6E08YjrRwgBr
	mbtEbZisI0hBfq2+ZMLkbvU429EmmxSV5RqzNmOcDuq3lqpmWv5+CkvQ7oxgFJyq
	Z6+VReYWnorccuI9PzJpWDerFVDho9NWdPek5zVMbbolVBJh6mOCPrxnSK/cl/kV
	SKdn9Q==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q632w5m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 12:40:53 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4d1e90b9eso75865067b3.3
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 04:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795956052; x=1796560852; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aoqclRx8Jcvt+I9vrt9xaAdC2UiSZzWDcMscqPxOCGo=;
        b=K+y5DrGw3ZwLQtB76ZwwGQ2kgF6SqLgFgKXCIk5QhsEahg8vxJ15qE5Foc362RmGeM
         eudiimz3LwNp5Pkfn7HwFkvkcNf45H/brc4cFiZtPaXTwpmkXMz4bOyjx/sFeBco0OT9
         Kb9sjDVsC94EHiNnNRZHVb9Jyx/CDxk2gEnKc2TesafJQF9H3iHwrJY2uvcFQjnAWnoh
         zr78y72d8NI9GNXCYWUGPA04aX87D0GXuO8lluYPAdfpR2xvSmKbBOLV74zFTG0WLfQ8
         zzpX53pfIBVAtFSMi5/icagsj6dsdz02wZGAjuTqibPXN5NiAX4hecUskMMemm9lHV/c
         zttw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956052; x=1796560852;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aoqclRx8Jcvt+I9vrt9xaAdC2UiSZzWDcMscqPxOCGo=;
        b=1syCnPxJUrtW2OJxNafoJy/oj9XjCJO3U7JZpvbKBH+P/Fs9T0Fr9b9L6L695v738H
         7gp73RC1qdynA0o79FfeeHWYbdaCBGlpfLlKI/rRZTiWHqQrIQ2R2dd6ajpHvp8Vmghs
         VbYZf1S0ZcpWmzSh8w1UTabaXqFkUOZAw87FINWOG7LMW2NI6DW6CrclN1HVt5LeUkSr
         6KllMyPQg95AB48V+Dos0lCuyZICDxVpBtn+nsOkqg5PzXmhI796Sov8G4D7KDUWm6SC
         ksXkG1xcergjg7TQM/0kAoySfT7jGPzVqjYTVZpvlh5A3M/MA44+T4qO9mRUmILPkyE6
         HXaw==
X-Forwarded-Encrypted: i=1; AL+hErGuODG5K7npBScGZlbAk1P+yNdN97YDiDsK34q+wm5TQELIA1SBq80fzolhdJXfTHbb8ivPVACc0t8YYg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9B04wZd1bBT2OjUOg+dtuubV6RuExqP4/RX5I/FBN1My9uQQTM
	bPPVkjDNWBQxRkB2Q4Oua5SGC40/RwmqbWSCZ85l4TboY53PHTPPT9a4INV4vKo+DNpvfxNWuXi
	LJ6cjR9JBW1g1xgu4v8G79qH+mLgsMAQl6mGqlxXOOAMohHDLse4VtMWXpwiiyzxUJhvnVwc=
X-Gm-Gg: AZFdTZfiABdCfNSxPPvWC1cU4CPlwxVm+VanYzyZl4r5wLOdCu1m2T4tILgO+4PUTQ5
	+mPjHjvjRda0MTg3R16ErwH0gKflLjWxooUza2Ttg1ZOuO62arRB4sfZdZ+LuFkLED6Gw+kz1Gs
	Gz83azMMNlRfsplrh7p7uGvlPe+a8v6lYTdWtK4CvpvhowtLvBhM5aiU5zEX02EVnJOXrbZO/U+
	zCUI405v1pycHZQg207aGvfaqPZUZ6oG/1MHop2JBVqm+Jb+nfMvYrAfnG0N6IE4/N+kXo/X7z1
	RKJByjZn4Mjc+QosHTgRGCwEdFQ+WTNMcgJd0r+ExQpTdJcKNsRCG+QFFvezjo+iTt9EtQgLuiH
	5vzEyQw3SK4gfqY6KoU5VU4Guy4sAQCIsICggDZQqGHsEaqWJdv/aYFMzP7DyepZa4gW3LbgdP9
	cC5z4hZSZn6A==
X-Received: by 2002:a05:690c:799:b0:8b4:d584:6165 with SMTP id 00721157ae682-8b52043ff55mr123480967b3.21.1795956052275;
        Sun, 29 Nov 2026 04:40:52 -0800 (PST)
X-Received: by 2002:a05:690c:799:b0:8b4:d584:6165 with SMTP id 00721157ae682-8b52043ff55mr123480907b3.21.1795956051703;
        Sun, 29 Nov 2026 04:40:51 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202c089dsm115696557b3.22.2026.11.29.04.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:40:51 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 07:40:19 -0500
Subject: [PATCH 2/8] riscv: defconfig: drop the removed NFS_V4_1 option
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261129-riscv-defconfig-cleanup-v1-2-a1499084d8bc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1884;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=xSNcCM+f+BB/I2b/1RdI3TPBVIn5Au2obM3IIQ7RZ5I=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmweWdvb5c3zP/8WnqO2ty5sn1e29sY3W3Nu7pXcVVr+q
 O1oOW9tRykLgxgXg6yYIsvhoy3ZW1/5RPs+5/wBM4eVCWQIAxenAEzE6A8jw7eYP0FXW38fX5fV
 rzklMGOx0CQj6cOGktvnJ9WHH177bTXDf6c+483Fy7Iyr3Pddc17aM94/NKBn6klfVW36+483iL
 gzwMA
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX4npQ64UOfmKK
 E8vlO4ctcDbpb38XBgglNy+c0LpCKxXsDQ+T7Ix4DWYbyAl2bE2podVdMn69HzowMq1Rvb6DGwD
 7l5WN9dRomZZMvLNFGU38ypy8pEKueY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfXyMFWTPSuyz7S
 eDc/beukM8EK6gw4+ddc20G6s8V9XOk8qz3Mpiria8da011/U915D7wVClmO99+OFL/b2Br8XBt
 OYmZNrN4JF29rxgXhYCGbEuOX69Hoxj4CVki6uFrzeLGDW3o9NaFjZUL0zffyUDbUW1XkXae8Jf
 8309+xnDhVdrf3QfIMOnXHZ3q1q3Qmxk/MkvxqNjch1A1OKFUOHxE4MDtyxzTKGazjUKRecuw7f
 7hjOFm4VOPfg9ROOeFhh6RSKsBCTfS6/8GlbW8EEBZCID3CR4ENAu762ILcvMEdTfgkW/P1p/Yt
 mT70eEHOkQVq9kfDVsH1pzzCpx4pFLP4+37lpUFAWwtrduxp0MAaXn3E5MaN0bDIabCBax/6ACm
 TN7WfZ3HOLruMz42tatNluXH7GB0b0SgRxWbcIM6IvPZLijgzbPANN3YXloPGmE3K7e3z/397YJ
 1lOlUflZS5fNbDPpY7A==
X-Proofpoint-ORIG-GUID: 23l_wLZzPEx8DI8NkmExIx-OZjwV_LtD
X-Authority-Analysis: v=2.4 cv=WtO+otfv c=1 sm=1 tr=0 ts=6b0c1d55 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=z8hfbx0pDd6LITkES_AA:9
 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-GUID: 23l_wLZzPEx8DI8NkmExIx-OZjwV_LtD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_044053_947145_CD75431B 
X-CRM114-Status: GOOD (  11.61  )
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

Commit 7537db24806f ("NFS: Merge CONFIG_NFS_V4_1 with CONFIG_NFS_V4")
removed NFS_V4_1 and made NFS v4.1 an always enabled part of NFS_V4,
which the defconfig enables. The entry has no effect.

Vincent Mailhol posted this removal for all architectures in March
2026 [1].

The resulting .config does not change.

Link: https://lore.kernel.org/r/20260317-arm_defconf_cleanup-v1-3-8eecb7fdd24d@kernel.org [1]
Co-developed-by: Vincent Mailhol (Arm) <mailhol@kernel.org>
Signed-off-by: Vincent Mailhol (Arm) <mailhol@kernel.org>
Acked-by: Paul Walmsley <pjw@kernel.org> # arch/riscv
Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
Paul Walmsley acked the arch/riscv part of [1] in [2]. Krzysztof
Kozlowski asked for the series to be split per architecture [3]; it was
not posted again, and Vincent has since said that anyone may pick up or
rework its patches [4]. arm64 dropped its entry through a patch that
is applied in the soc tree, branch soc/defconfig [5].

This is the RISC-V part: the arch/riscv hunk of [1], with Vincent's
Signed-off-by and Paul's Acked-by carried over.

[2] https://lore.kernel.org/r/2a5bb9cf-3f0c-6069-6412-cd4c5c4e8b78@kernel.org
[3] https://lore.kernel.org/r/febd0f7e-59f3-4ba4-8706-53c7353e3fe5@kernel.org
[4] https://lore.kernel.org/r/9d0bb966-91ab-49c2-ac45-204b1bf0e666@kernel.org
[5] https://lore.kernel.org/r/20261111220718.2586239-1-takano32@gmail.com
---
 arch/riscv/configs/defconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index c233c1e865b87..f2cf025653978 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -288,7 +288,6 @@ CONFIG_TMPFS_POSIX_ACL=y
 CONFIG_HUGETLBFS=y
 CONFIG_NFS_FS=y
 CONFIG_NFS_V4=y
-CONFIG_NFS_V4_1=y
 CONFIG_NFS_V4_2=y
 CONFIG_ROOT_NFS=y
 CONFIG_9P_FS=y

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
