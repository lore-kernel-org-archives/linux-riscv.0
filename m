Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B2B606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 07:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G0O1hhu8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=EGPmcSM0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References:Message-ID
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I3xbR2BP+RH0KpCgQzT2mSefMRpBBbyyh2OBqhSbbWc=; b=G0O1hhu8LfDNVhynNXtpETT2b2
	mTA+MbHFNyoB2dpJ0q8MtmdoyEU5IA080qklCl37zSvIKiIdlykSTaGetn88mx3jsSXiwgFWSa+dt
	fI1SRCc60/cqs+14LAz3pxaE5ZZ6/0hL2jf3UGoHlsrfd0EqY2SkrZXsLLbnwiXX4qHxsyYAuJrGU
	5+F7OkTnayZBkPzmLcIM0woVKgij3+O5gXo6MjJIP9ADOzy9Ul+Q/dwv0HjY1mnV96ZBWe5dGeOIe
	/2yrvUT5+4v0MbFmBdmgm11vSbPpMdFtOe+1i7yEIRNtbj8CUwPnoLgnvFOraAIs4y9/BemjvpNI3
	3+0bhVZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNxB-0000000GzyB-06hG;
	Fri, 04 Dec 2026 07:43:59 +0000
Received: from mx07-00376f01.pphosted.com ([185.132.180.163])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNw0-0000000Gzfq-08zf
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 07:42:58 +0000
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B47eFBT526728;
	Fri, 4 Dec 2026 07:41:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=4
	CfRCISKaUfvlxADLmdA9mSe+FQm0MkTvyy26GOlOBg=; b=EGPmcSM0axTnsPL2C
	4kktSzEsYx8Wy/SN3WzLxE4KMCKibHErsdzRe4yw1xrq+fxmWfepxSMm4KSqEkXJ
	QaDkwxJG8DjH4F9Vv5q/YnVDw4VG4k+Uskil49c3uXZKhZS0WGKcK2PWks4ceT7Q
	c8mvfo430mFC+Jv+cTFI4t6AIdxiJQZOLmcxLLFd5pNNRhX71bGh+e9LgrJRrXTh
	gbzsP09E+sQ1EHBDyWbhrTQaRh0xPiAnsEtFISGpO3EkCEFik2lW9GaCZQuLvV1y
	C1KhDsmhITKDdoqM3h/ums2qTH9wpEVZ9XdHYH7N3WqR7wAp2VedU2iBabLNlxlx
	sVRPg==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jaud3h5ry-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Fri, 04 Dec 2026 07:41:59 +0000 (GMT)
Received: from [127.0.1.1] (172.25.5.26) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 07:41:57 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Fri, 4 Dec 2026 09:41:32 +0200
Subject: [PATCH v3 6/6] drm/imagination: Avoid loop in configure_seg_mmu()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <20261204-b4-commonize-fw-segment-loading-v3-6-84b4435fb634@imgtec.com>
References: <20261204-b4-commonize-fw-segment-loading-v3-0-84b4435fb634@imgtec.com>
In-Reply-To: <20261204-b4-commonize-fw-segment-loading-v3-0-84b4435fb634@imgtec.com>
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
        Alexandru Dadu <alexandru.dadu@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796370107; l=2620;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=mH864ocXZNC25WYs2lKkZEbtfIlEtPaodCWW6jSS8bw=;
 b=Xv4gM4tvucr+XdCyf6C63MhGEztZ4mIXdbms/lEhkQOZiRP3F5s6HVqJHsWmfjRpLpLGi7Icz
 u9k7SKDvGumCfDZdgpBbZeE3+6YohNtqxA0RkFzsQTTukopb5CXilRn
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMCBTYWx0ZWRfX66tlvfU+SF9/
 SzGLvc/MnxhBlxzESOftmNYI+WKy3L5Tk2Mu3HveRW91m1PyUd6jZss0Hs0fl4H4oXpqXgp/Ymf
 Mn2g/cpTIurgd9nLjJ+k6pDvF5THIls=
X-Proofpoint-GUID: GPHzUhP_036HT61n3B_7PDF7_Ie3crQR
X-Proofpoint-ORIG-GUID: GPHzUhP_036HT61n3B_7PDF7_Ie3crQR
X-Authority-Analysis: v=2.4 cv=B8csQ+tM c=1 sm=1 tr=0 ts=6b126ec7 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=h_3jC4m0AyQA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=RsU-mexvXcnqIS9unQEA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMCBTYWx0ZWRfX9z1Ayki0JaxE
 Se4ouJ7sZP80B2VOSVnwALJGmiK53YioNOwIgwWxCBTOyUYEYl2TzKRoWaoBfRxl5Jeb4oQoHRa
 SdkIZk10jsnB1KGROAy6N5WrchFTXHVirxNJKGPm+NpZycjJz9iChKvEmDMDBcUaVoWO5sM5lgn
 x652LQejtnvvBv2ZpzjxYhAT4aXHz4Alh50KV2OOTUx8CDlcIKTQs+gD0kKRvZ38W0K5wkz3F4O
 agnNIUrhSrKUNh1EehKKEqnNvB2EwKzJLnPlHL7Mj9sWDrUM/ssHh9AoA5MsXX92PHpsp6JAFqb
 Rrmf4WNpGezPoUXvlbw1NoOuwgmNhW7cdKw1E+RmLBY+lCbsCz8O9Z4jgFUHXstQ7LHl/ViIl3z
 UXbD9G/Z+Nau+07knFZNxnnUKF9yLs23t17XW9CoMbNQc+iXsMCDq32vVQB+lPWKtObf0/Kt7rM
 j+ONbuQZTNb2RcmI8iw==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_234229_199897_55020D6F 
X-CRM114-Status: GOOD (  14.90  )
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

From: Alessio Belle <alessio.belle@imgtec.com>

Use recently added API to directly find the one section the code is
looking for.

Signed-off-by: Alessio Belle <alessio.belle@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_fw_meta.c | 50 +++++++++++++++----------------
 1 file changed, 24 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw_meta.c b/drivers/gpu/drm/imagination/pvr_fw_meta.c
index 53143a6ad2ca..92f54c846169 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c
@@ -353,32 +353,30 @@ configure_seg_id(u64 seg_out_addr, u32 seg_base, u32 seg_limit, u32 seg_id,
 static void
 configure_seg_mmu(struct pvr_device *pvr_dev, u32 **boot_conf_ptr)
 {
-	u64 data_seg_gpu_addr =
-		pvr_fw_obj_get_gpu_addr(pvr_dev->fw_dev.mem.segments[PVR_FW_SEGMENT_DATA].obj);
-	u64 seg_out_addr_top =
-		ROGUE_FW_SEGMMU_OUTADDR_TOP_SLC(MMU_CONTEXT_MAPPING_FWPRIV,
-						ROGUE_FW_SEGMMU_META_BIFDM_ID);
-
-	pvr_for_each_fw_section_desc(pvr_dev->fw_dev.metadata, desc) {
-		/*
-		 * FW code is using the bootloader segment which is already
-		 * configured on boot. FW coremem code and data don't use the
-		 * segment MMU. Only the FW data segment needs to be configured.
-		 */
-		if (desc->segment == PVR_FW_SEGMENT_DATA) {
-			u32 seg_id = ROGUE_FW_SEGMMU_DATA_ID;
-			u64 seg_out_addr = data_seg_gpu_addr;
-
-			seg_out_addr += desc->alloc_offset;
-			seg_out_addr |= seg_out_addr_top;
-
-			/* Write the sequence to the bootldr. */
-			configure_seg_id(seg_out_addr, desc->base_addr,
-					 desc->size, seg_id, boot_conf_ptr);
-
-			break;
-		}
-	}
+	const struct pvr_fw_section_desc *data =
+		pvr_fw_get_section_desc(pvr_dev, PVR_FW_SECTION_PRIVATE_DATA);
+	struct pvr_fw_object *data_obj =
+		pvr_dev->fw_dev.mem.segments[PVR_FW_SEGMENT_DATA].obj;
+	u64 data_gpu_addr = pvr_fw_obj_get_gpu_addr(data_obj);
+	u64 seg_out_addr = data_gpu_addr + data->alloc_offset;
+	u32 data_base_addr = data->base_addr;
+	u32 data_size = data->size;
+
+	/*
+	 * FW code is using the bootloader segment which is already configured on boot.
+	 * FW coremem code and data don't use the segment MMU. Only the FW data segment
+	 * needs to be configured.
+	 */
+
+	seg_out_addr |= ROGUE_FW_SEGMMU_OUTADDR_TOP_SLC(MMU_CONTEXT_MAPPING_FWPRIV,
+							ROGUE_FW_SEGMMU_META_BIFDM_ID);
+
+	/* Write the sequence to the bootloader. */
+	configure_seg_id(seg_out_addr,
+			 data_base_addr,
+			 data_size,
+			 ROGUE_FW_SEGMMU_DATA_ID,
+			 boot_conf_ptr);
 }
 
 static void

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
