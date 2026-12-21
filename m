Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA368606A689
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 13:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zLRfmW/l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=U7rLvxF4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References:Message-ID
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i46ssMrFcX9qmcTiaHl2Ki3373Bxw5ZPbaLft/Xkcg8=; b=zLRfmW/lo3v5FzaVNJOP1CN+XY
	ibiav4tJxlTwyoZcRxZxIs8BR0se82qHiI4+70Wcq5AhhNeBiPDt13xNMp/XDN8jjJt7amZ0oHkEI
	FdEMNf3mwz3w3uQeGg3cuQi8ojAdyKkG/uRxNMIiEyeNsy6keQRG8Jso0SHkzToXJ/LZ46n7Di/NI
	SY//eAVTYUcuT69oi+wEOdnN0SdJ3vPsEemulH/MpyBrnT6piM/ZeoJoHvqscdt5kyWW8sZtsDCYc
	WAdLZTXQRzWoSuTX0BEM6wuyE/y/NUFTc8XObbMFcs2ZfTrFO288mQQARU+fq6ak3zx8X9vntKbs+
	wA83dipQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfduG-00000008E1Y-2QaV;
	Mon, 21 Dec 2026 13:58:28 +0000
Received: from mx08-00376f01.pphosted.com ([91.207.212.86])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfduD-00000008DzL-0U2j
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 13:58:27 +0000
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BLDhkNZ4055723;
	Mon, 21 Dec 2026 13:58:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=D
	9V7LjALRjAxJQV0DeXuoB73MfHkFRybuuSCkbqq6WU=; b=U7rLvxF4X74zxuQHE
	Q/Y0rlEpyRa+oJImyhPKBPP8CtK6iW+z9cMoJV6b2FTod/ALOmFfZrVftQbjBBQ+
	YdSGA5B1roRNwRsE/tV1QogAwes5gQgAZbdaVxysFdos6svB1+esHEAR4ePFF9an
	KLuCcde8j9/UNOFRAMXv2DCN/iMmParSataz1+1w3X2VcTgXyMyxmL3pclJU+FJQ
	rASV3yE19QhKhOlYbFQaNWOvwBzK9aC8V3l8iihUFpNoMo6dGID2RpRHNCgV09Un
	ojT43VFM06boGFhnkH63Th0VTBE3O2JLXscufxVh8oxZ8RSRmWKIMYR3mcaNG9y7
	Pjfvg==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jnh2whbpr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Mon, 21 Dec 2026 13:58:05 +0000 (GMT)
Received: from [127.0.1.1] (172.25.5.26) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 13:58:03 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Mon, 21 Dec 2026 15:57:47 +0200
Subject: [PATCH v9 1/6] drm/imagination: Remove get_fw_obj_gpu_addr()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <20261221-b4-commonize-fw-segment-loading-v9-1-814d2f42b8a7@imgtec.com>
References: <20261221-b4-commonize-fw-segment-loading-v9-0-814d2f42b8a7@imgtec.com>
In-Reply-To: <20261221-b4-commonize-fw-segment-loading-v9-0-814d2f42b8a7@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797861481; l=1490;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=2n6xXeVhU67GKwWE5tFTn5ym/HP5v72x0+V5POAUCQ0=;
 b=phu0NtIwS/7fHUN8Lu9lP3+pH3ffObaEGggwKVPHpbRnwdwacN11k7/C+daA7BWF/JHqJXJ5g
 bkSvupZezRkB2h93tFBsv1+sheENZLGbz/GxluRdm1uoFYbPHaPnHgK
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-ORIG-GUID: rdPlo2T9_nLBEx3ASXNN3BQVXcMpgW9x
X-Authority-Analysis: v=2.4 cv=KdNHIgYD c=1 sm=1 tr=0 ts=6b29306d cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=h_3jC4m0AyQA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=IP9JAmHCEJnWvg-4tKgA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX5OGoaU2cT9bJ
 Sfh/7X2kA8cSBiGWe0cKxyYoSC5PCRXha7j2hn7H5vfze/3FEIBcb1Khsq5JPfVIUpyJ9kNtZnJ
 eEKNfT7qGJdmEL5auxmsi4gNQto7bFbDhZzsAXMH79WGwodKobkjadB8lm/9jzzvFsQy3pOO3N3
 mMTeLJNWGdUFlue5+Eyk7s2dcGBeSy2h7DyxXhCjS7C8FvP7OJJIQn7JcBgKacXDGTky5Gi1ZSC
 o7cktaumeM+0/FY+Pl19GW2EuIwVeKxBOs3OvL6TyU5vnP7Ksckxwzpw8sdcOMc1fJpRw5jpxX2
 nsc6P5XrN+w3TQ13RqZrSChsnCJEwQsIS1yZFHu82XGgpsGA77AeC4JqlnEMX/8j64gENj9Zg2y
 u6EZ4vzVoFg2SUbTjTfbZ6/udGD0hyvfths+Ix6OEjUEsp1MPdCLQzEiFEIqIvtPJi/sKto0Gxj
 l6SFKK2anxZdyYJgBzg==
X-Proofpoint-GUID: rdPlo2T9_nLBEx3ASXNN3BQVXcMpgW9x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXx5GDaXI6GiHe
 XhjkYg57p0gbMZdDY6AiTgamJCJXRRAcqJkEDVkDawsvpbqylDlHLyr1QhsjRyLTZy5QOQgQcEw
 JScBf89STk6XCwOYvVtGZ9XgkwXZqy0=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_055825_430855_43F777F9 
X-CRM114-Status: UNSURE (   9.88  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Coster <matt.coster@imgtec.com>

This is just a duplicate of pvr_fw_obj_get_gpu_addr(); use that instead.

Signed-off-by: Matt Coster <matt.coster@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_fw_meta.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw_meta.c b/drivers/gpu/drm/imagination/pvr_fw_meta.c
index 41f5e9ddc7f0..7b29c2f4257e 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c
@@ -356,14 +356,6 @@ configure_seg_id(u64 seg_out_addr, u32 seg_base, u32 seg_limit, u32 seg_id,
 	*boot_conf_ptr = boot_conf;
 }
 
-static u64 get_fw_obj_gpu_addr(struct pvr_fw_object *fw_obj)
-{
-	struct pvr_device *pvr_dev = to_pvr_device(gem_from_pvr_gem(fw_obj->gem)->dev);
-	struct pvr_fw_device *fw_dev = &pvr_dev->fw_dev;
-
-	return fw_obj->fw_addr_offset + fw_dev->fw_heap_info.gpu_addr;
-}
-
 static void
 configure_seg_mmu(struct pvr_device *pvr_dev, u32 **boot_conf_ptr)
 {
@@ -383,7 +375,7 @@ configure_seg_mmu(struct pvr_device *pvr_dev, u32 **boot_conf_ptr)
 		 */
 		if (layout_entries[i].type == FW_DATA) {
 			u32 seg_id = PVR_FW_SEGMMU_DATA_ID;
-			u64 seg_out_addr = get_fw_obj_gpu_addr(pvr_dev->fw_dev.mem.data_obj);
+			u64 seg_out_addr = pvr_fw_obj_get_gpu_addr(pvr_dev->fw_dev.mem.data_obj);
 
 			seg_out_addr += layout_entries[i].alloc_offset;
 			seg_out_addr |= seg_out_addr_top;

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
