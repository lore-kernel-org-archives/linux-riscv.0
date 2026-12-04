Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD46606A32D
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 07:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NnRPtb1c;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=aFcrG3r6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:CC:To:MIME-Version:Message-ID:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wLLC1fvvHQtZMEYIKFlr0wTDyc+E5Z8eygUl+eQG86Y=; b=NnRPtb1cJad9YaK4Hs8LWR6x4D
	N70wzzHOryn4i9l7sn3jzUO+EkTqugs2B/DRX7+NHdJUR0f0eFF67ucfhA6sDsO6wPZdK966I38r/
	4+3Uns/nqi0QIuIWmt2PbweLJPbGxcs76y8XNVX/V0gmD0uYMoRwvWjucU+vWS/XhsPoDwyLeqKz2
	W+Q4SakabiSX1PZRBkvoIetbiPmyn3p3Rwro0s4mYDVg4T9I1IDcboQid5l3GU/Xxffbj77RIS/JN
	Mt6QldEpMrs0Ryywm/1hhn07/lQFkUSO91UJlwXaKn/bLXY0TRVbrSbUGWJ5jOwee5dCLySGmswXV
	5PEk8f2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNx6-0000000GzuC-0zsd;
	Fri, 04 Dec 2026 07:43:32 +0000
Received: from mx07-00376f01.pphosted.com ([185.132.180.163])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNvy-0000000Gzfi-3YcE
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 07:42:43 +0000
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B45tFlk332958;
	Fri, 4 Dec 2026 07:41:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=dk201812; bh=1Za0+5CTHW3D2wUuz6lS3Va
	DWZXQm4ebv//cI51D6w0=; b=aFcrG3r67uYvRNYWnopt3tj9BUv6nAq+RpTHFDb
	jY9y1Fb31fMgBwotFyGu/6ENMfmbH4NXPDQNpDvE4JzdwD4HPA2AjbKXOZ/0bN8S
	LQV1mQ40a9EVa+UOL7vzII4k6+fL2lUQ9Zosm/fFXVVmB2PYpU+xeFKh4hioD8Em
	KYL+/SNES7wE8iJ1y4ExSJhMiDuaTTzTDBpor4XOtbRVzgC0FyuxGWNRxZ/Ddi6g
	YyNmCY+KIv0FtS+dGuGlA/bGIkFfTsra55Ct3kyPrMh3pNtkOZJx6SweT7BpEkt/
	WBSC4xxhybxcIeEDH7ixm/1FRnUgWBuxYnbzMFcg1kljzDQ==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jaud3h5ru-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Fri, 04 Dec 2026 07:41:49 +0000 (GMT)
Received: from [127.0.1.1] (172.25.5.26) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 07:41:47 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Subject: [PATCH v3 0/6] drm/imagination: Commonize firmware segment loading
Date: Fri, 4 Dec 2026 09:41:26 +0200
Message-ID: <20261204-b4-commonize-fw-segment-loading-v3-0-84b4435fb634@imgtec.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAKduEmsC/42Oyw6CMBBFf8V07RhaKKAr/8O4KGUKY6Q1FOuD8
 O8WXBhXupnkJPeeOyPz2BN6tluNrMdAnpyNkK5XTLfKNghUR2YiETnnQkKVgXZd5yw9EcwNPDY
 d2gHOTtVkG+BlWZeFMRJ1waLl0qOh+7JwOL7ZX6sT6mHWzomW/OD6x/JC4HPu/7XAIYF8m8vCK
 CmUTvfUNQPqTWyxeS6IjzCe30IRhZk0teQy1UmWfAmnaXoBn5/dkDIBAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796370107; l=2172;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=4XY3ylX1ywRraKurtBexw3k8OCY9PqRUf8HMNgRJg9E=;
 b=UhSdmxRuWsUp2k+Ctrn+zIF7gAl14x01rjBcq/v1aBveTZWZam79V3w/LwfEiFuzJV99HyKdT
 3OYapkLe9C2A6KQjnVg0FC6xOrvsFf09yprLAiY848pjwpj0nRSoD8F
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMCBTYWx0ZWRfXzArOlUzdinD4
 eZPjUX1jQ5PG0ljguVsSfUssosLWjPXrpv8bukTaht7B0wZRpFs8/YAlJTcpPEdF9GBumawA28h
 ADvhikBsRrDkSuen+zqqh0WVesl5TB8=
X-Proofpoint-GUID: X9_4DWPZBNpBhaheGAtCN2-AG32puctJ
X-Proofpoint-ORIG-GUID: X9_4DWPZBNpBhaheGAtCN2-AG32puctJ
X-Authority-Analysis: v=2.4 cv=B8csQ+tM c=1 sm=1 tr=0 ts=6b126ebd cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=h_3jC4m0AyQA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=bC-a23v3AAAA:8 a=r_1tXGB3AAAA:8 a=oUw1hdC4Rzkw2LweIdcA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMCBTYWx0ZWRfX1qI/+yvjhR+9
 g/o0dGp03GkypPTFqfiGEH2TTK3dFuwVnrV5RTs/WjO78EGqmsfkYEqOeFsX+OXdEKR1jmaFzj3
 2CIscrF+I+Z+LWJXBjf6X4Pq3fgxxw0ipKAnp970yRoewJ2dIlQakrJ5WvsWclwhBRjKxACJ081
 WIhhev1H8EwNyShZ6OuXcslS82eyyn3YoUYETQ5kljooaDQONtKvFRmJOwmcYt309xmL8UtHR09
 4AHY3Rn9prJ39MG5PLSKUjXF7z0Lz1NN8bEzcYp78DAxORcE5IGqAyK+NDOAlsn0ciESvxhJYST
 V8Z88hqacwamPmaaFGkTnDe2klvgwa7zlrRiIeW0Bf6htbIpegJbZEY41GgN+01EcPvk6g3puFq
 fL4Th7sYOKjOs27goYMXL9K050xt69xjOuBySai2z+lpBe3mTdR+7erjDX+O/no5//NGZpnaDJS
 T4ws5C5cMDlfmSz6LWQ==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_234224_035517_E1C3933B 
X-CRM114-Status: UNSURE (   9.10  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Changes in v3:
- Unplug the DRM device before freeing firmware metadata (issue pointed by Sashiko).
- Link to v2: https://patch.msgid.link/20261202-b4-commonize-fw-segment-loading-v2-0-45fd5153c040@imgtec.com

Changes in v2:
- Added small updates to target some Sashiko remarks.
- Link to v1: https://patch.msgid.link/20261125-b4-commonize-fw-segment-loading-v1-0-69657fa52ac3@imgtec.com

---
Alessio Belle (1):
      drm/imagination: Avoid loop in configure_seg_mmu()

Matt Coster (5):
      drm/imagination: Remove get_fw_obj_gpu_addr()
      drm/imagination: Fix size of FW header members
      drm/imagination: Save metadata from firmware
      drm/imagination: Release firmware after init
      drm/imagination: Generalize FW segment loading

 drivers/gpu/drm/imagination/Makefile       |   1 +
 drivers/gpu/drm/imagination/pvr_device.c   |  64 ++--
 drivers/gpu/drm/imagination/pvr_device.h   |  15 -
 drivers/gpu/drm/imagination/pvr_drv.c      |   2 +-
 drivers/gpu/drm/imagination/pvr_fw.c       | 539 +++++++++--------------------
 drivers/gpu/drm/imagination/pvr_fw.h       | 196 +++++++----
 drivers/gpu/drm/imagination/pvr_fw_info.c  | 346 ++++++++++++++++++
 drivers/gpu/drm/imagination/pvr_fw_info.h  |  22 +-
 drivers/gpu/drm/imagination/pvr_fw_meta.c  | 124 +++----
 drivers/gpu/drm/imagination/pvr_fw_mips.c  |  50 +--
 drivers/gpu/drm/imagination/pvr_fw_riscv.c |  44 ++-
 drivers/gpu/drm/imagination/pvr_fw_util.c  |  17 +-
 12 files changed, 782 insertions(+), 638 deletions(-)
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
