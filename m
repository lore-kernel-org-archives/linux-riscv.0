Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E47606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 09:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NxDzt04v;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=enAzRPGe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LG/XKwnA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sQJVsiO7P0cs8af+mobomFTTvwjRx5Y2ySaPPwRJGqM=; b=NxDzt04vbai2zQity2YjkzjbJM
	FjTLL+0S6oSLx3SD5iP9Qe9Y0FSEyFLoBJQnDR1oP1SbgFeEbgFI4wq48dV7UgCpnyqZmdaYigpeQ
	r2W3VM1zp1vQvWGvnW5tZovw+cGJuw/EPBBW6/Qs0JD5d9rd9fFXLf5n6uji3hLFxvVCM8xarI7Fo
	rpILh8REuQxzfoMymLhisxZT7NcEuWxt0Ot8TBSxEkQcjRq8EUdp/pckrxd3NIXLS7MMpSyPKgqSS
	NrOwWDi7ZkweOw70qIZR8ZSfpfSnDRdI7xYN/9WwLCjxSd51EpVSx12bpyCgOU/8f0npeLp9m3X5P
	ukhYwuaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPYn-0000000HMAi-0HgC;
	Fri, 04 Dec 2026 09:26:33 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPYk-0000000HM9g-1UDs
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 09:26:31 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GIaV1059687
	for <linux-riscv@lists.infradead.org>; Fri, 4 Dec 2026 09:26:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=6JUIWWmeF2U5RHAhOU/Du1
	tZjzA78ucXwib4OCXFnOI=; b=enAzRPGezS+ZrnRLtWbbRTGblLtq7jBwNunwzz
	Sr5psqkuctMJVNT0mnEgVkkGJ8VGPkbl5fwh/oC3cCpWT47+Oez05LwS8Ipja0sk
	SAZyrEF2hf7YTbgHkNs3aVgG1npfhLZDY9SIW7n9H8JyqCJcMYSUJFEI3R5VaTJd
	gtOJ3NfkkSv8AIyUDTa8TC+OGfvspjJ9aIn8dQhueOPNEDfB96p6lY2pMIuhD/Pi
	mmiz6dOKygRag+0LPaUotjFI3h7ytumRnuSUSBa4eB8GJZF1f8bW922R08mXuavF
	X/WHleFOjgUkY1SwCuSLKWuz4DiJag6dvBfXanjpOmUfkStA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7q0qdy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 09:26:29 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4cc42ac12so11085847b3.0
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 01:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796376388; x=1796981188; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6JUIWWmeF2U5RHAhOU/Du1tZjzA78ucXwib4OCXFnOI=;
        b=LG/XKwnAPy2cL4/VU7GkyF3X1LcXEVID7ldDHRZvuwC6XOH/JzIKYW+ykJWVNsgFaN
         ytqmAWlPuvLLLQyg6JCOryigRs19uAzTs5mjRkD50/7nHffID5xJUsIM9XRIDb87llgR
         tpG9pHV7PskZZILAJl6/SKYNFP6DtfBKWEr2ljTf1bKQ4J8XbYtrhUOOP6MpOFuRaTcS
         az7cyXSqD17weH+nLnlRxA86YDoR+/945GoMBoflW843JfeeFm9vbmUEM5ye14uf05af
         D+/PkX7xfQBltzqlwSfR+ME0LStJ5gRJE9/XXQcu9dg1Y/Hjbm/b+Kc5O0VPjmD2TR24
         yczw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376388; x=1796981188;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6JUIWWmeF2U5RHAhOU/Du1tZjzA78ucXwib4OCXFnOI=;
        b=x5z8avITaGxrfl8iRytxY+EZbB6WvkCz2TarKmZmGe//g31tOq4CJM2iiVw9ga92Ho
         DzS1LRQcEn7zvZLxAj3Vy9JU5R7h7oJYSvlZNfeaz5J3BSA4XBK45uAruOQpQq1nNQCl
         Lp6vY/7XiRsvXD0BHMCZ+LUBlGKg9u5ZGy9Ks3ReN3mqUDwgku+mnWssRbUze0tvk2pF
         slJI9hxhOJsWp3Mqg+5PGEpBB1DzZsz3wKoOIlf2R7JJ+ktgT3NhkEc5cYvAeMdunq8M
         QSWOuiOlZ9pbUZ9L+6zUKkkIuM/ieCyiwvlKU5DfroNr36LN13DAxlTdL7XxK1M14vwm
         g1Ug==
X-Forwarded-Encrypted: i=1; AL+hErH087fR7yHzm0W4IbJAbnIAblSHHU/401rjiztYNHjYlJChYsAX/VntGSBKcQ/PxuwpRMLfZUXHvzdawg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHHOu49s78ANCYghztoF17pSSRggPgA97E0nvz8cLvirXFQzWFt
	tgGIolvkKUiqfLmzOKKWCNgZlRaxBgfXFHBEqCsSKDPJJ3X0Q0FvGupRyCnWu+l7t9zeS1ZD/YD
	fSnXmpc0cKHaA0uoZF9czqqsGE4U+D3tKat8ViFO4zkXX94H2/JjSFtjWDVwUOsvTjmGtqjU=
X-Gm-Gg: AZFdTZdUW7a7aDN3c23B6Nm+rUAy9XfIYqJAWR110OeG99Mcbxx1ZQwG4trlUxyxSa5
	5SPoZ82Ho5RmaMTOHqat/FAXhlolT90VMOlUjqDWKNnt9v9dSkZDNzkGbXb55yW5+MkvrGgu8Cg
	9BuACgnibr37/8LrW9R3szsMoqyh2HIpOBpg+QgP6uznFD14arGzu/8ykg+Ab57jAbtCYyPt7wh
	jrUnKRa1th0BQNUzrkHQjgMdIX/uV0jLiXuyqNf2LGmCHQx2w06L9hKHKDt+RB/WgwT4o+8Iv3Z
	b1fY/fBH5bcHdNWuJWStwnOhD8uPErSF8xSRN+n2ccnNmWulQuVC7zuHWUqTQl7pAGdbYcCWK8P
	JtlnhiB0BYjeUhgTHBbx+hjLChGbD6tmE49PgqVrkjwEDF4MWlRsFIr1DOUz3rLxbC0avdZDoa/
	7FcR3rqdHhxg==
X-Received: by 2002:a05:690e:138b:b0:67d:bd3b:2887 with SMTP id 956f58d0204a3-67f6ec69dcfmr874798d50.24.1796376388098;
        Fri, 04 Dec 2026 01:26:28 -0800 (PST)
X-Received: by 2002:a05:690e:138b:b0:67d:bd3b:2887 with SMTP id 956f58d0204a3-67f6ec69dcfmr874781d50.24.1796376387502;
        Fri, 04 Dec 2026 01:26:27 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2da22sm872201d50.23.2026.12.04.01.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:26:27 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 04:26:20 -0500
Subject: [PATCH RFC] riscv: dts: spacemit: k3: Disable the ACLINT SSWI node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIADuHEmsC/yWMzQqCQBRGX0W+dRfGMbTaBj1A22ihzmfdCo259
 gPiuzfV8hw4Z4IxKg2bbELkU02HPkG+yNCe6/5E0ZAY3vky924p10LCaGL2UglqdXOjkOvQraq
 KhSuRyntkp+/f9YD9bovjX9qjubAdvz/M8wdZ4ZJVfAAAAA==
X-Change-ID: 20261204-k3-dts-sswi-disable-ee9df877e306
To: Yixun Lan <dlan@kernel.org>, Junhui Liu <junhui.liu@pigmoral.tech>
Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, Anup Patel <anup@brainfault.org>,
        devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
        spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
        Guodong Xu <guodong.xu@linux.dev>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=openpgp-sha256; l=4393;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=6E8dDl2m0AMJ4VEXHimE3VFxhQbiSggAaAC+QH+YKg0=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmyhdrvlD878dyyRbJxTIPzVk7XmIFeKY2pLwv8NDGcEY
 t61PlvSUcrCIMbFICumyHL4aEv21lc+0b7POX/AzGFlAhnCwMUpABOZvpzhn7GjXRULs+BzlbZ3
 +g0hcyylN/ly3Jbw116VeLMgsLZkFcMf3ujPW++zflk6IWR7u9njiNztDG2hsoeKjWfMu2w58WQ
 9DwA=
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNyBTYWx0ZWRfX1i9cURbsx3dQ
 7GzGPF1tDWqK2xcOSERuG/gSTEZRc4IppcplDPw3kft0XrFe3+/YLGOhMi8s76wYqawtxQb+Fkv
 3+ebiK98oyacvLSLmmWvlcpsaNji0REBKdIvsty5aSMC3StCAePa8zU+ng5SSrk/8Q1HkfSO08k
 cc7ss/p66G2ZqREaOKWjykO0XCOF5Ci/mSFwI4OwB3Pc/yKGQgJdvA4xqupHsUAzbVz74k1S7zE
 kgay88s8WvlMB0xvtcPF2iaXph+HnGN6SosHBoRsq5oTkB7uLVsYN4YuWA4Wtlbat4AQM1gWdBT
 /EBDep4/7RIyc9RHaQJkaxzLg/6iP3C3yqiA+mxU7txDwFql61MKznAf7XKKWMBksuWdNGxWczF
 IiwLPxPPOHHg5bVISWhIh9FQ5FAcM9OOYmd24GUJySjPUd8DjHUzOOFx5/EktDqmZiLws2ScdJ3
 zxXjvGBVS4hoUTwPc5g==
X-Proofpoint-ORIG-GUID: BdnIRkNW4BCopJWk1bSErW3ZIOJYgXPZ
X-Authority-Analysis: v=2.4 cv=HOtWhYtv c=1 sm=1 tr=0 ts=6b128745 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=bDdBU3oEAAAA:8 a=EUspDBNiAAAA:8 a=Ndc57xQYtFYL8CYtHEoA:9
 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22 a=DN7SgORnOiO7RqxRx1GC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNyBTYWx0ZWRfX+UqyN2qIcwdm
 cjjpWn5/4ao9fuhBfwh/A4KBOZw8eBOKN8+5sOOitSTSi4A68AfHPDs7prpJWXDkN5uF4tWz68t
 ft9Tf9Q/ee/LvU3ycakEOv2UfqZ3kdE=
X-Proofpoint-GUID: BdnIRkNW4BCopJWk1bSErW3ZIOJYgXPZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 phishscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_012630_404168_A399E7F0 
X-CRM114-Status: GOOD (  22.94  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The K3 has two devices that can deliver IPIs for an S-mode kernel, the
IMSIC and the ACLINT SSWI [1], and the kernel uses one of them. The
IMSIC node comes first in the device tree, so the IMSIC registers first
and provides the IPIs.

With the SSWI driver built in (CONFIG_ACLINT_SSWI=y), the SSWI probe
then fails on each boot. On a K3 Pico-ITX board:

[    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
[    0.000000] irq_aclint_sswi: interrupt-controller@f181c000: register 8 CPUs
[    0.000000] irq_aclint_sswi: unable to create muxed IPIs
[    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)

With irqchip.riscv_imsic_noipi [2] the IMSIC does not register for IPIs
and the SSWI takes over. On a K3 CoM260 board with the vendor firmware
that boot stops with a store access fault at the first IPI: the
firmware does not let S-mode write the SSWI registers.

[    0.000000] Kernel command line: console=ttyS0,115200 earlycon clk_ignore_unused irqchip.riscv_imsic_noipi boot_mode=nor
[    0.000000] irq_aclint_sswi: interrupt-controller@f181c000: register 8 CPUs
[    0.000000] irq_aclint_sswi: providing IPIs using ACLINT SSWI
[    0.089686] smp: Bringing up secondary CPUs ...
[    0.094223] Oops - store (or AMO) access fault [#1]
[    0.094233] Hardware name: SpacemiT K3 CoM260 IFX (DT)
[    0.094235] epc : aclint_sswi_ipi_send+0x2c/0x52
[    0.094243]  ra : ipi_mux_send_mask+0xa0/0xc0
[    0.094267] status: 0000000200000100 badaddr: ffffffc600040000 cause: 0000000000000007
[    0.094270] [<ffffffff8061aa86>] aclint_sswi_ipi_send+0x2c/0x52
[    0.094274] [<ffffffff8009fbca>] ipi_mux_send_mask+0xa0/0xc0
[    0.094278] [<ffffffff8009f9d2>] __ipi_send_mask+0x1e/0xe0
[    0.094281] [<ffffffff8001bcec>] arch_irq_work_raise+0x32/0x3a
[    0.094346] Kernel panic - not syncing: Fatal exception in interrupt

Disable the node, so that the kernel does not probe the SSWI on K3.

Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech [1]
Link: https://lore.kernel.org/r/20250716123745.557585-1-apatel@ventanamicro.com [2]
Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
This is an RFC because it takes back part of commit cc6371a7f519
("riscv: dts: spacemit: k3: Replace incorrect CLINT node with ACLINT
nodes"), which made the SSWI node available to the kernel.

Junhui, Yixun: is the SSWI meant to be used by Linux on K3? If not,
this patch is enough.

About the firmware: the cover of the series that added the node says
that OpenSBI leaves the SSWI range available to S-mode [3]. On my
CoM260, with the vendor firmware, the write faults; the panic and the
kernel command line are in the commit message above. The kernel prints
this about the firmware:

  [    0.000000] SBI specification v2.0 detected
  [    0.000000] SBI implementation ID=0x1 Version=0x10006

Which firmware was [3] tested with?

Background: the RISC-V defconfig does not build the SSWI driver at the
moment. Its entry is still CONFIG_THEAD_C900_ACLINT_SSWI=y, the option
name from before v6.17; the option is now called ACLINT_SSWI [4]. I am
preparing the patch that changes the entry to CONFIG_ACLINT_SSWI=y, and
these messages showed up when I tested it on K3.

I used status = "disabled". mimsic and maplic in the same file use
"reserved"; tell me if that fits better here.

[3] https://lore.kernel.org/r/20260918-k3-aclint-v3-0-cf4fd4050e14@pigmoral.tech
[4] https://lore.kernel.org/r/20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8cc..79003d977b995 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -1495,6 +1495,7 @@ aclint_sswi: interrupt-controller@f181c000 {
 					      <&cpu2_intc 1>, <&cpu3_intc 1>,
 					      <&cpu4_intc 1>, <&cpu5_intc 1>,
 					      <&cpu6_intc 1>, <&cpu7_intc 1>;
+			status = "disabled";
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
