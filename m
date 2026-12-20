Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619CF606A31A
	for <linux-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 12:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z4+jRKK5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hHPFFlRk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SU+AhB08
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xHG7kyx57xGVK2ZDFMtdW9N8OSyYTvvCQq46olhsFoo=; b=Z4+jRKK5S2iTuxi8Cqk0JG0f9C
	RXJaUpnyagB7JUQd4XZbM8EidS/mQrGRLKZg1LP3JNTrkdh+3uGk25n5a0hEoPC9SLVGCom3mvDXi
	gNmMfEqBq1PiYnKGrKyKcOO5iqTlWAdEmd4nWY0n6KqphJbpRa91qhhEL3kwL02qkKFbljeQXGyzb
	J2d0j2ORNkUk2kaN2uYtz2fjHiEe7x5APVDDwPRo4XIjJv6UNp1mldxD3ELLhlA0RZSbt+Y2uQpxZ
	6cyGP5NsTZnA5R/bjYwdFlZCHpFR+ilJhTx8gOd6SLDMrKZRByFQeZN7WThFdIsShioNPMvV/vXk2
	RnbqLOvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFwF-000000069S0-0LDs;
	Sun, 20 Dec 2026 12:22:55 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFwB-000000069P1-42KZ
	for linux-riscv@lists.infradead.org;
	Sun, 20 Dec 2026 12:22:53 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9p3GT4179943
	for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 12:22:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=+zskbS3jpN2WxYOxekWGcj
	bdLToZkyyHyp95JEvzRNc=; b=hHPFFlRkgf0VXdGmpAD3xkhL1P8kFMWl4Bcd1/
	J7xMk/HaptfKc/j0822oxnxBkbLutpyqfNDlqHn+PcF4Vsk/sbp6vu8t/DkjJ/hO
	1eJXTEAmaa9wz/UccdCiJd8ImS6iPed5JXubBUbxeCcj7zFU16A+9Y6ufsuieuAy
	Tn+oA3qawX0AW8BH2vMbpIi8V/Sv3q2ePhqIHu/sJbKZQU+g2sVv4/3jrzuvijN3
	v05GHPRiZAF+N5dzR4gOmtDM0VL0KPckhAM1r73WZaxmJ5UtsuxLJssZDXtD+M0J
	y8LH10qIUUU0SxQjDpIIaaoa61WCwpn9xP/ttxRRpme3adbA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6k621-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 12:22:50 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f71b09ea9eso6968505ad.1
        for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 04:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797769369; x=1798374169; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+zskbS3jpN2WxYOxekWGcjbdLToZkyyHyp95JEvzRNc=;
        b=SU+AhB08B3n31J+Vxsjhb/KBuimUXnfqsm+KxHtZ7o5e2lrZW7a9MwZtMTC7phZoz9
         0ZgT7AirUu/pPQR0XzZNjXmKgSEHK/hFDNj4UGUZVYIN4QmSFnzyJdS4mfW5FP4ZIEPV
         f7ZdSFZvWr4rGVqKJ7P+5HS/qcXNF4QDBmJKdSKC+62lFtfWgTeYeCYdbrGb6U1LxrL1
         WYf4Fi96xttzS59gmhhZCnxThpGpN8Qz14npEfJSDb44Uj6YuEUi8ieVN+YMcrROruL/
         k/dUqQSyHFklLrgv6/Mvr73s+jBhEnNru9M4Vtr6p8i1Gq7dg065FujfwvBqjSm7slaz
         BzTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769369; x=1798374169;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+zskbS3jpN2WxYOxekWGcjbdLToZkyyHyp95JEvzRNc=;
        b=Bz/28w8PQlbGGATjd6A1Cg+onC6b5GupSuMRFLbX9BzRJN3Xrh4BsG4H/1BZfSd5tA
         feqnJYe0zBQICZTQJL6qoiAlN2CFIfLWPVZOpgISkJqJ9VSwY9PGidrto3s/cG5M6E8A
         3FxQULqpbO9VunEN3h2LWcvg/cNiBVxwbD9AoMtBOfWux3uzXgGmx5AFvkA6VHe1pao9
         +ZlyV02cl7p+oLR6ZILIcG6qDuVUMjHLSJHmAxHTY/wFXXJAwhPOCekZ04iKM2Vt4H5y
         bS5RHNsAn9QzvY7+su6LeKxJRxNiyGWMPV5KjkEpKYhtWyDU42eNnkHRkPT6W0e9X6qG
         Je7g==
X-Forwarded-Encrypted: i=1; AL+hErE3OX40gNfzke/klfrnQ1Gy2rzHp22uDRVA8PBlfC/LFHeP1FqMl74XUHgNKxl1oTSjiPozu76+ZkMo4Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uFCBSqXlye7Fhm9lMjpRCt8TBYGt+g0OPv35uO22ADO7k11OEdK
	uNkprfOxLjBtvvcKIshzrLSh29MufUBJxFYPM8SY0D7kaJSLFPT0ENRQMitQGr7WBzrnbR5fCBb
	HCa8Xfamze6Ez5iEwP7mRfNDjw9UtH0Dd5iEuhHREal/H0rZPUsO3qA3e00p2dQ4MREuU+8k=
X-Gm-Gg: AZFdTZcWu/dYUBTmKQdutFumlWR32L07ARi7a0Pl9vXOLUzDaqw8uvTDR2+rvr+2N2J
	dnL88GJW5xFnCRr+Oa4bDzZhibes2Q0xBLVggdawyE9QE+SElB39Ie07JOJc0IsGeiL900nNNx3
	K9IJo+4soKLDjf2llp+/UlpPqd0q6/KkEEFBf/quQTKyILoonfMscRaSjaK31XHzNmrW2DBCkDq
	0yLV0LsVpWAu1t3szoJih0SySDdLbDwcMmblJKamqACK/NdvnOy3k4kkVqNq8ktXsl59eBDlX0J
	PW7/8t0DnZev9ImhnRKXeVD1E/IYqVFioQ++3L2vakErygN++3Izqtq4rFWpxi1T4Yp6i0kTGU0
	q5Yz7S917BzCxgW4dMT1R2RekMEdyiQ3DOvfDnuWTgv9ybr4CHLwgV9fIvRUG1ewOsDFFjiBKO2
	CnSwtmW7X6zRmYaZLjsRcF
X-Received: by 2002:a17:903:40d2:b0:2f0:3b8b:9145 with SMTP id d9443c01a7336-2f590f09f9bmr30420725ad.55.1797769369231;
        Sun, 20 Dec 2026 04:22:49 -0800 (PST)
X-Received: by 2002:a17:903:40d2:b0:2f0:3b8b:9145 with SMTP id d9443c01a7336-2f590f09f9bmr30420555ad.55.1797769368611;
        Sun, 20 Dec 2026 04:22:48 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm17384065ad.70.2026.12.20.04.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:22:48 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 07:22:16 -0500
Subject: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and MSWI
 nodes as reserved
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261220-k3-dts-sswi-disable-v2-1-cbae055bbde6@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHfIJ2sC/32NzQ6CMBCEX4X07BJa5M+T72E4FLrIKlDtAmoI7
 27Bu5dJvmRmvkUwOkIWp2ARDmdisoMHdQhE3erhikDGs1CRSqWKjnCPwYwMzC8CQ6yrDgGxME2
 eZRhHqfDLh8OG3vvrpfwxT9UN63G72hot8WjdZ9fOcuv9N8wSJOg8UaaQiVR5c7bM4XPSXW37P
 vQhynVdv03CMC/PAAAA
X-Change-ID: 20261204-k3-dts-sswi-disable-ee9df877e306
To: Yixun Lan <dlan@kernel.org>, Junhui Liu <junhui.liu@pigmoral.tech>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Alexandre Ghiti <alex@ghiti.fr>, Anup Patel <anup@brainfault.org>,
        Inochi Amaoto <inochiama@gmail.com>, devicetree@vger.kernel.org,
        linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
        linux-kernel@vger.kernel.org, Guodong Xu <guodong.xu@linux.dev>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=openpgp-sha256; l=3605;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=HuzHY6jARUf5A3r+tgIfRXhyYhzTPxXJ/M4e/XXl2f0=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmz1E837XawYlidnyCyra9rMdHrNhTXclm9aIlbZWzzii
 k76nvK1o5SFQYyLQVZMkeXw0Zbsra98on2fc/6AmcPKBDKEgYtTACaycC/DXxnHv3sPTnYtZfsk
 sOtnZadQD+fbTzPzW2Pjv5x/EqW17ijDL2Zmp2DdH9k7jbqfOqv/dDd1URc4n72YITvrhPebJOZ
 EXgA=
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAzNiBTYWx0ZWRfXw9nPZxarMQp3
 lc54y9gzBkyw4bcOeAswTydo1Wwy2eg+ygvXgBug95LgwD1RJsaSelFOe9wOYgrvOdPxz2oVp9X
 VSIhaxgFceyKje61doIV8+Um811GGclczstfBn7s0sDKyDUZsqmH9UIjXUGUDuy1ZSIoH8gu+9n
 UiZMhBUDBbHbQBhxgKFuIPw5nuLFNUP2eabzTHDbfLkbNMphfv9krNuWOcmB3+E/M/58+BVmQd5
 iCwzlH93fwyUo7YnVygegsv3+GG3DNp+QHAUXhrPbLvzVT65FKsxlVN7cTP32kEcnU2tKeLa2s3
 1Cm+SRAEkBTUiV+2VJ9TRRIT8sjy7AHNWcv4L6QNOt8bHZNvRb0MPJQVxqKcNBTymMqMT9cAyK2
 NYOCm5fUvCfxwqAAbdKhqgdzdbwtjEGciateqhYxgUlFmgNEvrdb4r062zmkLaNPapFsNYV+8Y8
 trLWmqGriHNFYl5AFXQ==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b27c89a cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=01pJWvGyTc15SrFvZ0EUTw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8
 a=TjYpR6QoLnGEfGSRbukA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: 3ZsYBiuTHfMuVNSu69ev559OKFFhT3xc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAzNiBTYWx0ZWRfXwpbNGe0+SX6E
 YY2kbl86FuhmEHuLuu4qf3gmaN4csRrM99VCkWxyzS06PGoHSsyKiQDZenjSSyEcNkwWRHtGXnz
 k2CLpq51KVnIIcaZqLCtQLPrTUXdTD4=
X-Proofpoint-ORIG-GUID: 3ZsYBiuTHfMuVNSu69ev559OKFFhT3xc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200036
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_042252_129259_F949D636 
X-CRM114-Status: GOOD (  14.94  )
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

The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
the ACLINT SSWI or MSWI [1].

In S-mode the kernel uses the one whose node comes first in k3.dtsi.
Today that is the IMSIC, and with the SSWI driver built in
(CONFIG_ACLINT_SSWI=y) the SSWI probe fails on each boot:

[    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
[    0.000000] irq_aclint_sswi: unable to create muxed IPIs
[    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)

With the two nodes swapped the IMSIC fails to initialize instead, and
the devices behind it get no interrupt.

The IMSIC is the IPI device of the ratified AIA specification; the
ACLINT SSWI specification was never ratified [2].

In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
MSWI enabled OpenSBI reports [4]:

  Platform IPI Device         : aia-imsic

Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
device in both modes. The MTIMER node is not changed.

Suggested-by: Yixun Lan <dlan@kernel.org>
Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech [1]
Link: https://lore.kernel.org/r/CAAhSdy3Rmhhv5uzOzCT_B3EzQiXgV1FejZQbc5sLpwwFOXd5cg@mail.gmail.com [2]
Link: https://patch.msgid.link/20261116102653.36927-2-e@freeshell.de [3]
Link: https://lore.kernel.org/r/DNIWWR161JUA.3ERM361S3S0A8@pigmoral.tech [4]
Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
Anup gave the same advice on Inochi's RFC for a priority among the IPI
devices [5]: for IMSIC based IPIs, disable the ACLINT SSWI node.

The MSWI part is not tested on my boards: they run the vendor firmware,
which has its own device tree. It relies on Junhui's test [4].

[5] https://lore.kernel.org/r/CAAhSdy3LxD2-yuvRfbuRxyZdYLQe74PjDi5yDqLpLMdFFq2-KA@mail.gmail.com
---
Changes in v2:
- Drop the RFC tag.
- Use status = "reserved" and add a comment (Yixun).
- Mark aclint_mswi as reserved too (Yixun, Junhui).
- Commit message: updated to state that the node order decides which
  device provides the IPIs. In v1 I mentioned an access fault with
  irqchip.riscv_imsic_noipi, but it came from the vendor firmware and
  is gone since v4.0.7 (Junhui).
- Link to v1: https://patch.msgid.link/20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8cc..93e10c15a6cba 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -1474,6 +1474,8 @@ aclint_mswi: interrupt-controller@f1810000 {
 					      <&cpu2_intc 3>, <&cpu3_intc 3>,
 					      <&cpu4_intc 3>, <&cpu5_intc 3>,
 					      <&cpu6_intc 3>, <&cpu7_intc 3>;
+			/* Not used: the M-mode IMSIC provides the IPIs */
+			status = "reserved";
 		};
 
 		aclint_mtimer: timer@f1814000 {
@@ -1495,6 +1497,8 @@ aclint_sswi: interrupt-controller@f181c000 {
 					      <&cpu2_intc 1>, <&cpu3_intc 1>,
 					      <&cpu4_intc 1>, <&cpu5_intc 1>,
 					      <&cpu6_intc 1>, <&cpu7_intc 1>;
+			/* Not used: the IMSIC provides the IPIs */
+			status = "reserved";
 		};
 	};
 };

---
base-commit: 9606889b9da76bfb92eb711088e0b26902b72bdf
change-id: 20261204-k3-dts-sswi-disable-ee9df877e306

Best regards,
--  
Guodong Xu <guodong.xu@oss.qualcomm.com>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
