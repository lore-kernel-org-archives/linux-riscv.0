Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6305B606A68F
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 11:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qznTnvAT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IRFKvRnu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=flsSjtG78JTN4/H/b1UO3TbeG4/DZnQcOT9CX1fdJWs=; b=qznTnvATavA8m5iCs/sTtW7s3b
	PjOsBT6A59lBOI7i8Pu81iM3xYvNOOXd3TG4hiaadF2KpuCWjszp3cAWB/6UlCP4tC5GB4uX1EK+z
	7v6Rxly0se1wN255c+4d1/dbi/mf7fJzQij8zfFtPFKdt5TUfPEBcvNyNEOtNx17MZyJqYk6/azsh
	m43muHtcFEF4/qtTzhTHH8AX2CH5otGqM9hAG5c7lX3qwkPdPTTQKKyten8d5B2pgdF3lLvXP6VZj
	ViX3njaDct5bKiJbVS1A+v7NMJ9PcPvSE5Rn8Kxzf51in3y2tgz4Lgv5ukXSHoJ7vIw4qb0k/x+di
	0BC0Za+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRGU-000000007EQ-1Moj;
	Fri, 04 Dec 2026 11:15:46 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRGN-000000007AO-2PGH
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 11:15:44 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45HtUA2771480;
	Fri, 4 Dec 2026 11:15:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ld0xUfOeplPnTAArccOGzp5nV4uwR85j8p6
	Gfdq/MWg=; b=IRFKvRnul6T0E0H8wWIGcLEkNzgFc77/ZyWlUY8bXtd7GFGgXRO
	qI81tC/TtPoGDJ9DDja1DKBLDp883Ux5xUh22D3Tqqkc6VM0kWBtPKD4zaj8+EP1
	pje1b19QqzafreBxAyi8/ZfivjztHvj2D5IZEYvONDnXQHniHgvQcG1Hri4gw7TP
	zXKQCzfixb1ZQ55po0IaDz4QRw7Vpile1a7U7qoKFB5kah/QwLDjLihymVu1aNr/
	AejgWWCZpL4IaQuTQ+4C2zpsk0hc6hHpDFQvmgtW/7FmwrWNQ4NQ6C4ktCvkDek9
	6/dt+9zqkIWeij9aVlBZpoQWrBg9iC2QnWA==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s12qp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 11:15:19 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BFGRd3383391;
	Fri, 4 Dec 2026 11:15:16 GMT
Received: from hu-devc-blr-u24-a.qualcomm.com (hu-anuppate-blr.qualcomm.com [10.131.36.165])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6B4BFGVK3383374
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 11:15:16 +0000 (GMT)
Received: by hu-devc-blr-u24-a.qualcomm.com (Postfix, from userid 486687)
	id 4189322C1A; Fri,  4 Dec 2026 16:45:16 +0530 (+0530)
From: Anup Patel <anup.patel@oss.qualcomm.com>
To: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Jassi Brar <jassisinghbrar@gmail.com>
Cc: Sunil V L <sunilvl@oss.qualcomm.com>,
        Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>,
        Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, Anup Patel <anup.patel@oss.qualcomm.com>
Subject: [PATCH v3 0/5] Parallel message send using SBI MPXY
Date: Fri,  4 Dec 2026 16:44:59 +0530
Message-ID: <20261204111504.3362889-1-anup.patel@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX6Ya/YDnom7sh
 P+m0ApKJxMhgNlMx3/tw6OSuel9dJbiapVJGGxNfh8A0SYifgU4L4P/FzLaio5I+JNoTHsSxCqN
 FSiTBjRCi1RU+YyYeD4AzJy6oEnKDVV8QwD6f1xxL2N7CYFkV3HY8RU+GyMmbUPuFlCeg4/uBk5
 l4fdJdxuX+2jskTjDnM8RltnFbEwSO+9cJk/SElGNimSyiXM8MGZquKbUBKMfXaZU98/DkVmSOf
 J452YV8BE2MDsZ4oc/cGsOCZR6Apvq/FqHA+yB7PiozfN+TClzXy/U//fhln+8U8nkIvnoVd8TH
 ROgACmBW2SgTZ4Fm7fxIOQ6EbrFXM6BGFtfuNithiRxcqEnvEXiFtuJfEFXwUeT5F2/N0xp4gIO
 dSjOJGIsB+Bf4mwKO6gcNgOpV3Cbh7QhQVyUSGjRdaWtImv8jCVRmzkSyx9fzoy2xqNgO7wNw9d
 6ggt2Xi5xDLBq/plUDg==
X-Proofpoint-ORIG-GUID: B2ZGEiKbXiqfO8oi0QaqHlK5SXcSEYYa
X-Proofpoint-GUID: B2ZGEiKbXiqfO8oi0QaqHlK5SXcSEYYa
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b12a0c8 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8
 a=Eq47slker8iAUq9QmCsA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXwO8SRv+FK55f
 aB6521VV4a3L7geMvcsKSVMW1Vq75FB1oRJCqcExmxiS8oWi6hsO9cyspF2GjCiaU1BPG2GY4GW
 4jhWoueOOBvxm2rvLSBy6nVRiutxMUc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_031539_727632_9040F7DB 
X-CRM114-Status: GOOD (  11.57  )
X-Spam-Score: -2.7 (--)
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series primarily extends mailbox framework and SBI MPXY mailbox
driver to allow sending messages in-parallel from multiple CPUs. It
also serves as perparatory series for the upcoming RISC-V ACPI EINJ
support and RISC-V TEE support.

These patches can also be found in the riscv_mpxy_imp_v3 branch at:
https://github.com/avpatel/linux.git

Changes since v2:
 - Rebase on Linux-7.4-rc5
 - Added tx_len checks in sbi_mpxy_send_message_with_resp() and
   sbi_mpxy_send_message_without_resp() for PATCH1
 - Dropped last paragraph in Documentation/driver-api/mailbox.rst
   added by PATCH4 since it was citing a non-existent source file.

Changes since v1:
 - Rebase on Linux-7.4-rc2
 - Replace PATCH2 to factor-out per-hart MPXY shared-memory acquisition
   with a new patch to Use irqsave to prevent interrupt when accessing
   MPXY shared memory
 - Adopt Jassi's implementation of mbox_send_message_sync() from:
   https://git.kernel.org/pub/scm/linux/kernel/git/jassibrar/mailbox.git/log/?h=jsb/rfc-synch-xfer

Anup Patel (2):
  RISC-V: Move common MPXY helper routines to arch/riscv
  RISC-V: Prevent interrupt when accessing MPXY shared memory

Jassi Brar (3):
  mailbox: add direct synchronous transmit API
  mailbox: document direct synchronous transmit
  mailbox: convert RISC-V SBI MPXY to direct transmit

 Documentation/driver-api/mailbox.rst          | 346 ++++++++++++++-
 arch/riscv/include/asm/sbi.h                  |  86 +++-
 arch/riscv/kernel/Makefile                    |   2 +-
 arch/riscv/kernel/sbi_mpxy.c                  | 344 +++++++++++++++
 drivers/clk/clk-rpmi.c                        |   3 -
 drivers/irqchip/irq-riscv-rpmi-sysmsi.c       |   3 -
 drivers/mailbox/mailbox.c                     | 144 +++++-
 drivers/mailbox/riscv-sbi-mpxy-mbox.c         | 415 +++---------------
 .../pmdomain/riscv/riscv-rpmi-device-power.c  |   3 -
 include/linux/mailbox/riscv-rpmi-message.h    |  17 +-
 include/linux/mailbox_client.h                |   9 +-
 include/linux/mailbox_controller.h            |  38 ++
 12 files changed, 1006 insertions(+), 404 deletions(-)
 create mode 100644 arch/riscv/kernel/sbi_mpxy.c

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
