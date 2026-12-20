Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D68606A336
	for <linux-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 13:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0sKDaCZ5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Blu5C12T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KhAXJAMf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Kk48MABR+maSM/jB947WeZbztDMs4tI8sdslehe8blw=; b=0sKDaCZ54StZSxeu3lGfU+GB2l
	T5JM906759A4V9BVOXue+pd6qYfQm3u+ollmAcA1+CSkIB+QuscD0556gCni8vGP5Bter8nU2S0EY
	LEs/r6Ij6W65wovsIDuiX3kflXmJHebOYRg70y5tlBwSF24FFJK/4Lw52VZoKVtvOAEfjlnNdQHqK
	2gsnPb4h4o5mi4hhdcWFKstohPlpz8DEFapDfilrteP6h3uessJ1d18cuXsm0wQgpBofZgf1oOIiY
	e0AUbmMTGpgIsMTgedHdVY8sRpyKpSEv2lRdeYdFbHlWK4yAOmnm+FLstTEgm1cn1C86WO+qvUCjH
	0dcxSy4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHCd-00000006Gtn-0cu6;
	Sun, 20 Dec 2026 13:43:55 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHCZ-00000006Gt9-3jx0
	for linux-riscv@lists.infradead.org;
	Sun, 20 Dec 2026 13:43:53 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9pM6K2784701
	for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 13:43:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=j6by3Ezy66q/FmkyNlp2vI
	Q/pi5Vx9tpLN2faqeJZ70=; b=Blu5C12Ti9LrjmgR1mFlkBpOGf92N7H7nBj7/E
	iOk8Tz+9p+2/SnZBD3lxex6VmG+cTauubME91MS+TSYN15prX3mRJxUugEvT4WCY
	tdZKx/38+2PkDyNGXS1rkool17YkJKGv+gLnrirLpZrOInXAh7fs3OL+FMra4OxM
	qwQeyrXh1xtzszrnIbKmD1aiMhugywtMcCqpeGIrSyl9BDfxPB8gH519HjF/Py78
	mcb3hxO82s3ScN9BNWA4s+tiSiUP8cbWdNBTIe3QSh1AUK3kA26ap5rXfYic49Zw
	a3sdps5g3l5yMBRJuafMUmcDhTJw4kd4PdkRin8ay70L9owA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8k2sx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 13:43:50 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b8fd36f990so2605447b3.1
        for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 05:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797774230; x=1798379030; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j6by3Ezy66q/FmkyNlp2vIQ/pi5Vx9tpLN2faqeJZ70=;
        b=KhAXJAMf35B1rEfF/jCT7xkosFDrg7thY6vnxnvh2x1KaYYyV7PCV+gC5R463Kokft
         00S4Z39ako0e7vYr17ApG5zezpDHrSGT09/pNEu5IfI/+bRP76UHb4OBrAB2CkkC5aB9
         1LTlS2mevDta5ARcM/6d9FgN39gY+kSh6JkeF51ek1ieLh2+rk5Bf+cESv+x7nkMJ4kg
         a2jKCmtTo4mqc80ndZLGTK0Elgiup+inTXtoVqhlvXNGcusiPX8e9ztny1OJIM0U2cu7
         2qBSGHGhbC50a82YYol/XDqohZ0hPukOWj1bZngSaJYt/fiDDrrSht2Dx6L4IrtNOnTw
         uZJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774230; x=1798379030;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j6by3Ezy66q/FmkyNlp2vIQ/pi5Vx9tpLN2faqeJZ70=;
        b=2AgDp6XUKSdp8PIX+kmqgA4QNDtTyVw4AGDraBY780A8qbcfEDjMJA2kYIfwi3Ys9f
         86v4HZZwi0ecfJJW4/Sju/H3YXSQzodzx27GNfIQtNhCRymlqUtfTvVY/gEUEEKR37xK
         sRVmVfl/HZB/YsQ/2VvRoZfkbMmgdtwV7v1e4wgBYGcAS9T1Ch6ZwwI+LAkCAKxT5nOn
         y4IXqhgf3NG7J1lKNFDJEzNg9eOenu9JWeSi6qtekFTWlDASmsxuySa/3u95n7IQJCVp
         jGLfOv/5iuvqS/vmpjbC5bCthPJzY3W9gi1j6mHl+1oEByFz5Hl9v7+3L8MXqAoa/9vO
         MoGQ==
X-Forwarded-Encrypted: i=1; AL+hErHy1XGO78o3DVJ5v+oTu9QzMGLZnALOCY+EJhzUvdzNEGHMMjfD5NgfeOVJ2C4BM5xwNEPr/g5KSkHVmw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHc2gI0H+xYkxnOhSOwn2IQUGdNJqoNs9+zhNFIx10gr5nMr0YN
	HnfTRIO/O1S+myq7/FLxWXMm7GmSEkyUSFQa7EEglhLmQ+H4jbSyUjFs20SFRVAhiVZ0MBGy4mt
	XRRBdUVqA4ftpZqsKE92mkJgQH2k0NY9oTTDOAdV9KsPuZ2RFpN2iC37tXPwqLY2jZaVzLjM=
X-Gm-Gg: AZFdTZd4hgDKiFgM1oUXT+qaE/20zkktSY/mgUCWV+ciIWiHa8Wdv5CdnJlc/K3kpC2
	bLTVuKgdeYOOBg3Yxb/4a0fQVn98jmjqXG1XcYgPtL8+kjh3CfrAdbXb7pjCnOeNYK6AqdXbCa0
	n7NbuePHfb1VWxDbD+Z7pZL1fKwYFNIJSilQtVdgrV/DE/0+lwCMX8jA3MwP2nFjASnH397cieo
	n3u6oO7MD+gLXrHk7K6GtSMVPQnMuO9q0fRRC6ggkNKVgiTdiLBG8l9JCVixHWWI8Ap0jeXuN/t
	wehUZqUNSyufkppEJxsGbkmjX4yMVkiN0eANdSt3mwb7ygmaqWc5fvtulR/Onr0KcxeIwl/Z7vA
	y8eTsRpRpZ1d4XalJAhtKTbZWfXyBVuMTnvvvfn9sCHJsY7uXHdV39KFhfFmMZw3vY5PgT+jmbL
	Lq7/St1HQds3xLuIwkgR7y
X-Received: by 2002:a05:690c:88:b0:8b7:f43a:cc59 with SMTP id 00721157ae682-8b8e336bff9mr16396637b3.24.1797774230148;
        Sun, 20 Dec 2026 05:43:50 -0800 (PST)
X-Received: by 2002:a05:690c:88:b0:8b7:f43a:cc59 with SMTP id 00721157ae682-8b8e336bff9mr16396457b3.24.1797774229408;
        Sun, 20 Dec 2026 05:43:49 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8fb6befadsm5274937b3.27.2026.12.20.05.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:43:48 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Subject: [PATCH 0/2] riscv: defconfig: build the ACLINT SSWI driver again
Date: Sun, 20 Dec 2026 08:42:06 -0500
Message-Id: <20261220-riscv-aclint-sswi-v1-0-74488c884a39@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAC7bJ2sC/yXMQQqEMAxA0atI1hOwRQS9irioMdWIVGkcFcS7W
 2eWb/H/BcpRWKHOLoi8i8oSEswnAxpdGBilTwab29LYvMAoSjs6miVsqHoI+tIW3nTkKuchdWt
 kL+fv2bR/67ebmLZ3BPf9AAohSLB1AAAA
X-Change-ID: 20261204-riscv-aclint-sswi-f624f1bca9af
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2373;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=RH8IGhaS8UXqAACP65C80/pmJcnV7rqKu5c7j8946Ho=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmz1220svzY87f535dvdHfUOuvY/7S5xp8TP+Zi70fnnU
 7Hlc/XUOkpZGMS4GGTFFFkOH23J3vrKJ9r3OecPmDmsTCBDGLg4BWAi/5oZGSa8ihLf4e1pnrCw
 Q4Bf9o/Ob66Ay6XVsQJ+Ae97Z8z+F8zIcLZDstbrZOjyJ7+2yt6x4NxzrunblinH1+bl6h/bt6J
 CjgUA
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-ORIG-GUID: 5dfRNseC0OYO7StlQI37MFb-S6flZ4D_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXwWXCk5feKzlu
 Kppt45aaNiEXjtS2A5wcxrp6Nktq+3cCJu3n7Zytdrg8HK3YjA1nQUJrd5y0tbPCGu4tknkMtBR
 TkKSG8JCHMJ3NOixxvlim7E13Qt9BKk=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b27db96 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=01pJWvGyTc15SrFvZ0EUTw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=gHkkM5gKTUV8O8rn7LoA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-GUID: 5dfRNseC0OYO7StlQI37MFb-S6flZ4D_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX9W/BszO+MPE4
 PxOKPe3V5D3eG0jwwQAJ10bG4bZkQk4+wiThkg4HsvuDh93pMMXJkt/AWSiEoaJfxCPZchVduga
 2agz5gVdJPNaGge3/6Rv9/LCf1o220CUMgLvf9OC4xJqf0gQ2N2TQw9VpKBq43MYO9UD4MNhUTX
 /pAkhHIp7N8zpkEwFl0Q/MKANgNykz8gDdszVfnIHcqh8A5uBxw0ykjjsTgdCuvmxxTcf+bCJb9
 Suh2jsYFOE5/m9jNRNq0jexB2bkQsjF3CWGTyJKbNDLQZ/HRFVECvJJrTQMfKJQhK5TIrq+QcWt
 tEZzVfVEbHcMvNlTw2BZATpgx5xDd699B3RE++PEn0v3S3Y32/gl9TKS2hjWnJ4hVGOweoHtMpJ
 N907TgngTVdwsiUpw3B326XpEnmVx7XpUjiKUhLWzQjEdRaV1kfnDlnxjk+EbvloiOXuC7F4NMK
 WrOHThIn79jvY8v3Qfg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_054352_115131_CCE3719D 
X-CRM114-Status: GOOD (  15.85  )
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

The RISC-V defconfig has not built the ACLINT SSWI driver since v6.17.
Commit df0f030ee7e4 ("irqchip/thead-c900-aclint-sswi: Generalize
aclint-sswi driver and add MIPS P800 support") renamed the option from
THEAD_C900_ACLINT_SSWI to ACLINT_SSWI and kept the old name as a symbol
that selects the new one. The old symbol has no prompt, so Kconfig
discards its value from a config file, and the defconfig entry under
the old name has no effect.

This is the separate series I announced in the defconfig cleanup [1].

Patch 1 makes the old option name a transitional symbol, so that a
configuration with the old name carries over.
Patch 2 lists the option under its current name in the defconfig.

Three platforms have an ACLINT SSWI node in their device tree:

- Sophgo SG2044 and Anlogic DR1V90: today each IPI is an SBI call,
  which traps into the firmware. I don't think this is the expected
  behavior, as a trap into the firmware is less efficient than a write
  to the SSWI device. With this series the SSWI device provides the
  IPIs.

- SpacemiT K3: the IMSIC provides the IPIs, and [2] marks the SSWI node
  as reserved. With [2] the SSWI driver does not probe on K3, so this
  series has no effect on K3.

I have neither an SG2044 nor a DR1V90 board. Chen Wang, Inochi Amaoto,
Conor Dooley, Junhui Liu: could you boot a defconfig kernel with this
series on them? The boot log should have one of

  irq_aclint_sswi: providing IPIs using THEAD ACLINT SSWI  (SG2044)
  irq_aclint_sswi: providing IPIs using ACLINT SSWI        (DR1V90)

and no "riscv: providing IPIs using SBI IPI extension" line.

Based on riscv/for-next.

[1] https://lore.kernel.org/r/20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com
[2] https://lore.kernel.org/r/20261220-k3-dts-sswi-disable-v2-1-cbae055bbde6@oss.qualcomm.com

Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
Guodong Xu (2):
      irqchip/aclint-sswi: Make the old Kconfig name a transitional symbol
      riscv: defconfig: enable ACLINT_SSWI

 arch/riscv/configs/defconfig | 2 +-
 drivers/irqchip/Kconfig      | 7 +++++--
 2 files changed, 6 insertions(+), 3 deletions(-)
---
base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
change-id: 20261204-riscv-aclint-sswi-f624f1bca9af

Best regards,
--  
Guodong Xu <guodong.xu@oss.qualcomm.com>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
