Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7425606A31C
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 12:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=21KEYJ++;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NYDR9qh6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DYJZL52n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9Fn1XZ9YRNYsURMMZ9kpnlJbvGkF9rQgE+B9oKLB8D0=; b=21KEYJ++s4i0r4HNr+p6AgrzQq
	QDdA2WOHANLXMkKjnuEpeQ1GnT0jQQORnB1CiZ1DBRRRiahak8+QvgqfWCgb++HctMekRbMGVeGnh
	SPvp6tnwVJrkPcrpM9VCm523ECMnxXALdVNPyxHY5DdtaBvJBoZhTcN01fDZ1BII+QZ/KhBLGkQ8z
	CPm8YNQFCZPCT15OnTWkUUFCFFc0jXSa/taPTyb/0nt+QQVYXglCrRmlVANMV2xHnxLIsLHKaV2GJ
	TRO/59aOLgn4+pUit1v7tJgzKSKlNnafYKRqAkqyyHq3duk265KutCPt+4vns6sqNI/hxuEGc0O+l
	bL6GU84g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeD0-00000001zgJ-0k9Q;
	Sun, 29 Nov 2026 12:40:46 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXeCx-00000001zfq-0Hav
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 12:40:45 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATAMR2i3909290
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 12:40:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=VS1qLdDlF87GCZCcrKTDg/
	Pt/iz+SnzF5pTCmmY/fPA=; b=NYDR9qh6Dui1yf0r9qV7/fHhIQtC8SWVvGmATq
	UwEZbAUuysqZ60yKAYV5lOGi2ofIE98K8SkK/xC91d92JCps1agI7apeL3LHhHhA
	TUKC8pWtEV7G1K/5MPbrYtJ/3oVRFiiWilevHcq9zqlNwQ2tIKRxqp3k2qw1WpfO
	z6r/zTHb+DkPn45d1bLzzhsQX4h+kIewe8Gv8t3cnoqMP8thNKx+eCy+QAxHiXEH
	DC2YAShVUdhktqE6vuFvE0uoE89wiITEbGHUviU/TU3ClwyTB7tD1Q7tTmyh/scQ
	Cmj8y6Coyois7YIZfuJYb21RhCROHV23SJiPR1//uo3RG77g==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7nwsu58y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 12:40:42 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-869553205a7so121849807b3.1
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 04:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795956041; x=1796560841; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VS1qLdDlF87GCZCcrKTDg/Pt/iz+SnzF5pTCmmY/fPA=;
        b=DYJZL52nejPUsLrGonXgXLIFZ1VmB6qKxk8BbVUlFRbrjFD8eFxh9v7bR9lGv70log
         JemWNpo8quucxlQDU23vH4lkUVUYTK5fjGcuXw2e94UU7wCYmsvBmZgFBT9Zt+X4rZHb
         dJAB6TyLgv7Z/w1dURNs87EnQrGQZ+X8hRWuaqImaU7mfu7DWTvfneUJZDPWWGvRaznt
         dkMtDaY/eSn44eIbYWGlcxOm7rSKsLae5qVlsn7eEeweC+fpTW01zh4ld5n5c9A5+K7d
         XzQlfFyJsqxUelQqYi8EU9U9IPEpWhmpOhiE2MgLsVMGx6PaifbXwxlHkkf7x88/0dUd
         oC3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956041; x=1796560841;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VS1qLdDlF87GCZCcrKTDg/Pt/iz+SnzF5pTCmmY/fPA=;
        b=S6zx/oz9ALFIP9SIs13yFcoT801ZTz+HrA6pnwnPNUGvkl+5kJigT+Mc5NbUCY/3XB
         PDxj8jGWgprVS5OJgORsWkBFZUYHKnFRCxuPKTRpnaGAnDXG1mJ6S4mh1Tal/OU1wIDN
         OgZB54ZV7UetKERNRdRU0TBSKnb0b+wda8jGtbuwy/tiEnrfUCwsdo5CPRQTk5o0Ge/n
         iInaE/K8NmpFbygO3KzLQw1eVUghmujZAstIznteblLDoXmIDsut+e1SFNKAeX4pv4eL
         l6H7fbe6XDTPmu7GJ6bdJCgZ13Ith26Vg4iJmvQdMZ/CoBmyPJxQprcuznRp2JnI78eG
         yQpA==
X-Forwarded-Encrypted: i=1; AL+hErFFUttMiPZAq8tA7xrLgarVdCr5Ho8+cKOIzvZ4zJgt0rYQOCSfQ5WEEfwTf1NN6PZO5cdwmVpucHqR4A==@lists.infradead.org
X-Gm-Message-State: APuU4Z+q707WJ6jakSWkTRfpEQOogtjUpWCDmGw3joBgHTXBcnC9+13C
	+SBLvlNoweTH5M8Qw8NqTrcgLBzbk4WYg9rSM2z3ZRL/l9x+W9yjwogIP83Hc7rPRbT8f6orHNN
	+QEumdjXaWspNqYoQaD2C6M1gM/HnqjrRsETA0Ipi7GdD2L3qVNtIotzUJ9Sc/sL+UwRPedo=
X-Gm-Gg: AZFdTZdRFgre2RGOJJeRkYfYN1b/lf/7kDeP/Jhen74yoc9FhKxbP1JRhVGPboV6zsf
	A8Lhr/et4JXraAvRapda2CEf3mVfnAoTQqhaExOxsZHxapHcufKbm/63rnDjTslcrjBYitbruvA
	tz05P2ICi2gxd8+/CDbtOdjYM2Nf500UVOxufTw7PeGc3Q3H4RPW6YU4hNglcOim3chvcN80hdS
	kHWRW1WGeURBfneDgP8IuvAkH8KU6sKM5cZglzF6hlNlRdCj+FUWt0XJoKr1YI+umitXWPRccp8
	MBuzBHOwxcNvDOyaFM3nuzbbFICsww5l4rb2xX065C4jIRWJl9toa16S0czXKsNMuxa9U7zEv64
	ykKHTG1RZyjoE6n/Y+4RxPlooD6AhvXRCZp95DgxPHRAwRs7I/q6TJeRrZZxxtASu992gWBNY7d
	gWsSmvc/LHZA==
X-Received: by 2002:a05:690c:370a:b0:8b3:5969:f27a with SMTP id 00721157ae682-8b52031c650mr109146697b3.6.1795956041216;
        Sun, 29 Nov 2026 04:40:41 -0800 (PST)
X-Received: by 2002:a05:690c:370a:b0:8b3:5969:f27a with SMTP id 00721157ae682-8b52031c650mr109146607b3.6.1795956040489;
        Sun, 29 Nov 2026 04:40:40 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b520309d3esm116867747b3.30.2026.11.29.04.40.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:40:39 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Subject: [PATCH 0/8] riscv: defconfig: refresh with savedefconfig
Date: Sun, 29 Nov 2026 07:40:17 -0500
Message-Id: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIADEdDGsC/yXMQQrCMBBG4auUWTtgQqvoVcRFOvlTRyQtGVuE0
 rs36vJbvLeSoSiMrs1KBYuajrnCHRqSR8gDWGM1+aM/OecvXNRk4YgkY046sLwQ8jxx6yT1wDl
 0saNaTwVJP7/z7f63zf0T8v7uaNt2UpiV83sAAAA=
X-Change-ID: 20261129-riscv-defconfig-cleanup-41cfbee7a5d5
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Yixun Lan <dlan@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>
Cc: "Vincent Mailhol (Arm)" <mailhol@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, Guo Ren <guoren@kernel.org>,
        linux-riscv@lists.infradead.org, dmaengine@vger.kernel.org,
        Guodong Xu <guodong.xu@linux.dev>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=openpgp-sha256; l=3389;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=IxNdxORagCd9Y/c/XIcSWFJPuuEtGtCHE53/A9mdjR4=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmweWctSy3fyTsq8vk/D5xtevlaWvKBX7cLK0PTCprAbe
 /WT+290lLIwiHExyIopshw+2pK99ZVPtO9zzh8wc1iZQIYwcHEKwETufmFkaNr88qaD5ebDy35v
 W7R4n7p7uf/8q7yO28KsP/rul5d8OIPhf9Cu1oOVsyz2qAS+vv6XtWBy4aXtB69l+ChVTXUXi1o
 3lxUA
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX90VaKZNOH3WK
 jm9+GxIvWbJZjPb5cJEGWhvn8nmh9zJA4waJaw1eRCHtaLRaQjhqn0bBGbUSXq002FdHZFHHwTB
 znN91sDstUzJzSEEB0de0g925Vt4rqNki4ri2HOnc6m29/GGEBOv+l9HF04w4Xqq08SOL25iHE3
 BbcL1ROWq+XWbf1aU0tCHVj7WR0eQ+coQIY3bAmo10emFSLLp/WsdGlGLqRS2qUwDgLgGYXLAHC
 kdhy3EwRXvCMJw3mEc2KKLnpD2lBeQeSf0Fn0jk2nt/Abx4SyH/+aeQ2x+3sgHOPvD5UlRZ3x5s
 6MaM7DFZCiscchR42WdG/8tNH23m/7HcVp5ee/nsjDeTLrsvo1sOCngz0stinsOML5I3S3zYsmJ
 1V1kcPyfDbkifvutQD58pZqDqUFvVyTZTnPTeNAnyuOQz8L2KLFzxBtSDYTtFKTiWyGibZTSpAA
 eXJIpeqon54ZXd/nlDw==
X-Proofpoint-GUID: cUMLXWaYMH9imD3Rck2MLNT_y17J6f71
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX6kWWzueh4Dnr
 9mGHOHx0E/S0Jjj0jIv3N7r1pRY6Z3ckOcRLUGPBITzjyQLnbo4XM3TNriZXo1xNGWbFuxVegry
 FdZfV8c/6/oNN1XWcQ3XBRtM8odDECQ=
X-Proofpoint-ORIG-GUID: cUMLXWaYMH9imD3Rck2MLNT_y17J6f71
X-Authority-Analysis: v=2.4 cv=To1zFzXh c=1 sm=1 tr=0 ts=6b0c1d4a cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=N4DSjfo2bsS7PdwG104A:9
 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_044043_118924_21817F1A 
X-CRM114-Status: GOOD (  19.27  )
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

While bringing the RISC-V defconfig back in line with what
'make savedefconfig' writes, I found several entries that need more
than a move. This series is for that work. It is grouped by them:

1) Patches 1 and 2: entries without effect, the legacy netfilter
   options and NFS_V4_1. Vincent Mailhol posted both removals in March
   as part of a treewide cleanup [1], and Paul Walmsley acked them for
   arch/riscv. Krzysztof Kozlowski asked for the series to be split per
   architecture [2]; it was not posted again, and Vincent has since
   said that anyone may pick up or rework its patches [3]. arm64 has
   dropped both since: the netfilter entries through Krzysztof's
   series [4], NFS_V4_1 through a patch in the soc tree, branch
   soc/defconfig [5]. These two patches are the RISC-V part, each the
   arch/riscv hunk Paul acked, with his Acked-by carried over. They
   also carry Vincent's Co-developed-by and Signed-off-by from the
   originals, under a new commit message. Vincent, please say so if
   you would rather not have your tags on them.

2) Patches 3 and 4: MMP_PDMA. It is enabled only through an imply in
   the Kconfig entry of the SpacemiT SPI driver, although I2S uses the
   DMA controller too. Patch 3 (drivers/dma) gives it a default of its
   own, and patch 4 drops the defconfig entry.

3) Patches 5 to 8: the rest of what a savedefconfig run changes, one
   kind of change per patch.

Patch 3 is for the dmaengine tree. The defconfig patches do not depend
on it for the result.

No patch changes the resulting .config. After patch 8 the file is what
savedefconfig writes, except for the THEAD_C900_ACLINT_SSWI entry, which
is not touched here.

Replacing that entry with the current name, ACLINT_SSWI, switches the
irqchip driver on, and on a SpacemiT K3 board I saw errors from that
driver at boot. Guo Ren posted a series for the same driver on
2026-11-29 [6]. I will touch the entry in a separate series after more
analysis.

Based on riscv/for-next.

[1] https://lore.kernel.org/r/20260317-arm_defconf_cleanup-v1-0-8eecb7fdd24d@kernel.org
[2] https://lore.kernel.org/r/febd0f7e-59f3-4ba4-8706-53c7353e3fe5@kernel.org
[3] https://lore.kernel.org/r/9d0bb966-91ab-49c2-ac45-204b1bf0e666@kernel.org
[4] https://lore.kernel.org/r/20260429-defconfig-v2-0-e4ed4186028b@oss.qualcomm.com
[5] https://lore.kernel.org/r/20261111220718.2586239-1-takano32@gmail.com
[6] https://lore.kernel.org/r/20261129-sswi-v1-0-003d9b8b9588@kernel.org

Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
Guodong Xu (8):
      riscv: defconfig: drop unused legacy netfilter options
      riscv: defconfig: drop the removed NFS_V4_1 option
      dmaengine: mmp_pdma: enable by default for ARCH_SPACEMIT
      riscv: defconfig: drop the MMP_PDMA entry
      riscv: defconfig: drop IP_NF_TARGET_REDIRECT
      riscv: defconfig: drop default or selected options
      riscv: defconfig: list two crypto options as modules
      riscv: defconfig: move entries to match savedefconfig

 arch/riscv/configs/defconfig | 21 ++++-----------------
 drivers/dma/Kconfig          |  1 +
 2 files changed, 5 insertions(+), 17 deletions(-)
---
base-commit: 2359fc3f3501b9de725c1f5699344c3ad11ac607
change-id: 20261129-riscv-defconfig-cleanup-41cfbee7a5d5

Best regards,
--  
Guodong Xu <guodong.xu@oss.qualcomm.com>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
