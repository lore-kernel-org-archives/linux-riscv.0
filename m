Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E42606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 06:32:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mRDSkjB7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=W5WsmH+z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:CC:To:MIME-Version:Message-ID:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CZRE0HM8afy0mnAY4U1VBrda5b0MaPfefh/hcgGmz0I=; b=mRDSkjB7mIluNSs+IAnSsQjX6H
	//L8hQ/P9DeTm5l9Nyzx0d+3UNuVspkxgZt6TNn7dXf3nv1OrvBU1qUDuzqkEzjIBlleFIK7M7h6a
	pDEEidzD03vx1L1qdcoQ+5/dnZbSD4O3XoTwjoLgrKrer/kXqo/c56hSKoFmiDloxmjUvopVg7gdJ
	kcP9YHm/4wWOmA4dCYR8bIJYkLUKTGhqKvxVfasw8mH0TgPpyhcLU2kVUDUtWxFAsKPDy+kZ40Lqd
	UvQgpS3PwAmsMhztRGmNLRP2BEvhbHXxBAX9c/Xt3Em2jjAfFSQu9+CL+SdBD9Xn4bawxkRb97b37
	JgKr68yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBEF-0000000AyYG-3v3m;
	Wed, 09 Dec 2026 06:32:40 +0000
Received: from mx07-00376f01.pphosted.com ([185.132.180.163])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBE2-0000000AyOp-2n9M
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 06:32:35 +0000
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B95nw9I931121;
	Wed, 9 Dec 2026 06:31:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=dk201812; bh=zHjsAPgma+qnH4o90UfkWPt
	KOlBt1II3/aepQeqr+Zg=; b=W5WsmH+zSWgExlfhStiXArpQJTLeUW3nPoOFRpa
	wj5qv+96f5fc4Q2x4WndXi9uA2vGpXo5FFqTH7nadf9XlD8qj58ZtU+pgQ3lzlGL
	3ZV3o+9DECiG7MkZDz7affja7SVILarXnsoNrl6qjtYR/FL6ZOeStz4rgWLcedf8
	guGGzWA4l3rj5rI1yRgVNcAhivK0wXOBl45DbXBNiSTMQ1lJBskuD5EHwVVWTI2i
	mxITJFK/LPlPIxgiZMnAyegXRkSLGjZqQ946iqnOsfLQWn9LF0BrO7Pu+XJSgCei
	QJIBUlYi2IeDR/Plt31u7H0whJDE8Z391lM5B6M+EeTp5Kw==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ffhb1j-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Wed, 09 Dec 2026 06:31:54 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 06:31:50 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Subject: [PATCH v5 0/6] drm/imagination: Commonize firmware segment loading
Date: Wed, 9 Dec 2026 08:31:16 +0200
Message-ID: <20261209-b4-commonize-fw-segment-loading-v5-0-baa12b04ed20@imgtec.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIALT1GGsC/43OTU7EMAwF4KuMssaoSey2sOIeiEWTOh0jmqCml
 J9R7046LBg0i7Kx9STnezmpzJNwVveHk5p4kSwplkA3B+WPXRwYpC9ZmcrUWhsCh+DTOKYoXwz
 hHTIPI8cZXlLXSxxAt23fNiEQ+0YV5XXiIB/nhsenn5zf3DP7eWO3i6PkOU2f5y8serv7f9uio
 YL6rqYmdGQ6bx9kHGb2t+WV2uoW8wuWsQ+aAiKFnjRZX2F1BdpLEPdBW8AWHaKl4GqLVyBegs0
 +iAUkDMYha132H3Bd1293mxK01AEAAA==
X-Change-ID: 20261125-b4-commonize-fw-segment-loading-188d87ff5ec7
To: Alessio Belle <alessio.belle@imgtec.com>,
        Luigi Santivetti
	<luigi.santivetti@imgtec.com>,
        Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Paul Walmsley <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>,
        Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva"
	<gustavoars@kernel.org>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
        <linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
        <linux-hardening@vger.kernel.org>,
        Alexandru Dadu
	<alexandru.dadu@imgtec.com>,
        Matt Coster <opensource@mtcoster.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796797910; l=2804;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=JGnDkYaLtIcpKFmrs6v7LZn0CIg6+hs39/tp/IMrZBI=;
 b=f5c6gRf1cXRXw++2BEVSXQola/5zUn0LTiHI0zSxSV5fU6llJpNpVU/8QBETihJHnceoyqJz8
 WPdB2TF2xKYCtJg14nKmtlidZaJmFUrC9ffgKIviZ2r8nc/br49FWNp
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-GUID: H_Gh8SAuonLqKdncd07O06N49dgoX-Os
X-Proofpoint-ORIG-GUID: H_Gh8SAuonLqKdncd07O06N49dgoX-Os
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfX9u5tdhEa5ZsJ
 g1KbacMbuUDmZV+dfH2jJG7suUFzbDNtda7DpW8LiHpKi5WB9KFXmgD7tZPSLNErRZ+qnYUkE1L
 PfotMJtd1oAPZqTX+wS2f/yU65nWogLmg2S83CUQjGo6AuYY/vi/TfVi35VuAcLY34yNNi8koXD
 DirYmPV1bdWpX0ET5uSimpWt3iOKKn7ToOlEHL4MVeDw/ZUFSgj9PuxEm64Ll9LQORhaaG0MGe/
 BvBt0vI39jHPo1GO8TO9O6tDNQyJaKo+Ae+UCGS+aj9wUl+0Z1hmZflQI2la/MW9cA3HCn38V9E
 v0/Vjlw2sbp/XbMdFE5FOH9evpXgjOfarFv2h2Alsuq4XgSNd6CwioAf4ZcLtTxCVT93z7hCE+g
 f85F7R6q2xL0+U+u3N9zy0sHa/wA83Kmuun6ZZnqaTyPuPZHuMi3lpeTWVyCRFNOJh+0yfQR1qs
 1jgIYAs1usX6znGbCiw==
X-Authority-Analysis: v=2.4 cv=G6uJgNk5 c=1 sm=1 tr=0 ts=6b18f5da cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=bC-a23v3AAAA:8 a=r_1tXGB3AAAA:8 a=bY6A6RxI0ycB90LytJAA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfX9aMESdsEQauq
 mSFyz+pawEUe3e/JiTueTkQTob1HXUgjl5LS4I+wTpuAKr565iRrhL3PUdzyO6KOlqb7z8BMHs4
 BmwmY3hDFqqv3+pRg+DjnjMycVrnLCo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_223229_908298_38560247 
X-CRM114-Status: UNSURE (   9.98  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- Clean up and refactor the PowerVR firmware-loading path.
- Remove duplications in segment-loading logic and removes the firmware 
  blob after processing.
- Save firmware metadata at runtime in a kernel-internal format.
- Fix the sizes of firmware header fields.
- Remove duplicate GPU-address helper function.
- Implement a direct lookup when configureing the segment MMU.

Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
Changes in v5:
- Use an already existing function to decode firmware bvnc instead of PVR_GPU_ID_ macros.
- Fix stray closing parenthesis in some pvr_fw_info.c drm_err() messages.
- Make pvr_fw_segment_descs static and move the struct pvr_fw_segment_desc definition in the .c file.

- Link to v4: https://patch.msgid.link/20261207-b4-commonize-fw-segment-loading-v4-0-54f2b4e114f2@imgtec.com

Changes in v4:
- Remove ID field from pvr_fw_segment until it's actually needed.
- Restore the original order of the function calls in pvr_remove().
- Link to v3: https://patch.msgid.link/20261204-b4-commonize-fw-segment-loading-v3-0-84b4435fb634@imgtec.com

Changes in v3:
- Unplug the DRM device before freeing firmware metadata (issue pointed by Sashiko).
- Link to v2: https://patch.msgid.link/20261202-b4-commonize-fw-segment-loading-v2-0-45fd5153c040@imgtec.com

Changes in v2:
- Added small updates to target some Sashiko remarks.
- Link to v1: https://patch.msgid.link/20261125-b4-commonize-fw-segment-loading-v1-0-69657fa52ac3@imgtec.com

---
Alessio Belle (1):
      drm/imagination: Avoid loop in configure_seg_mmu()

Alexandru Dadu (2):
      drm/imagination: Fix size of FW header members
      drm/imagination: Save metadata from firmware

Matt Coster (3):
      drm/imagination: Remove get_fw_obj_gpu_addr()
      drm/imagination: Release firmware after init
      drm/imagination: Generalize FW segment loading

 drivers/gpu/drm/imagination/Makefile       |   1 +
 drivers/gpu/drm/imagination/pvr_device.c   |  64 ++--
 drivers/gpu/drm/imagination/pvr_device.h   |  15 -
 drivers/gpu/drm/imagination/pvr_fw.c       | 542 +++++++++--------------------
 drivers/gpu/drm/imagination/pvr_fw.h       | 184 ++++++----
 drivers/gpu/drm/imagination/pvr_fw_info.c  | 349 +++++++++++++++++++
 drivers/gpu/drm/imagination/pvr_fw_info.h  |  16 +-
 drivers/gpu/drm/imagination/pvr_fw_meta.c  | 124 +++----
 drivers/gpu/drm/imagination/pvr_fw_mips.c  |  50 +--
 drivers/gpu/drm/imagination/pvr_fw_riscv.c |  44 ++-
 drivers/gpu/drm/imagination/pvr_fw_util.c  |  17 +-
 11 files changed, 770 insertions(+), 636 deletions(-)
---
base-commit: c88084027d0e922dd925b96e5a0d184ba04a8f43
change-id: 20261125-b4-commonize-fw-segment-loading-188d87ff5ec7

Best regards,
--  
Alexandru Dadu <alexandru.dadu@imgtec.com>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
