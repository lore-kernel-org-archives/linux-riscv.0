Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0942606A31F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 09:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M3dCn3Sq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=RGhVPt/6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=urb8acF1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References:Message-ID
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GRAlTN8kjTvD8Y5F5wPPuNMelnD0eMaqyK8bMaRP7Y0=; b=M3dCn3SqEKa9cXe6zonGLrrzvs
	7IApQNTESK+v6MQDNsh3ulpw+aaYfcQ1jQigto47i4LB1kKGdVK8fZTKJzDJB5DsZAt0dRFBxTipV
	j6IfGNOZZtIDINVD27IeJhd+8J/4UpCXuhCPc0LB2pFkMT8h8446ywYDIMSY8WLogsPURA5C7qDvY
	JCdopiKIErfR77pqoRQTjUrIqHf7tETF/7YLsC8Vyt7daQ7g44HrpPcDJftjkeTEIsJn/cD1xr29Y
	Y7J0e2YPXTrhuXn5a92cwFjDcnaQCVoC1rjVLlMZD+QNuNQCZpffB81+yAc0rqeeeQ31zH0ljR7fU
	RRI0hxzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUjJ-000000052je-3V5l;
	Mon, 07 Dec 2026 09:09:53 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUjH-000000052iX-2LFn
	for linux-riscv@bombadil.infradead.org;
	Mon, 07 Dec 2026 09:09:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=CC:To:In-Reply-To:References:
	Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=ce5JvCWjxkbLgLwIua+N1v3pyOdandUPeaQMGVLon3o=; b=RGhVPt/644c6ES6is7L0LKd3Z5
	evzZY65kM8ppOqIW1Qlr/dr7b6s0SZU1/DPlykqdhckA748MPjUO97hQd3vbHJqQGcQMY31WHXoNb
	2bampE9lJ1TzkS1qKbldHT2DWP3WzbsEklG8hgRUa6Yp3vBL3nXRVfTXwc48EW1Oh21OQIYSVvXj+
	LT+3T2ECBlh3SDfYWqlXkbHWNpNW6DdRLfefD8LLrAGHzcP3evvIybmb4NiqYU/SKQFb1etL0f8Ps
	GpnIt5By4Mt+KVzx2mDSVbYO8sEipeBYvJgqWjwk/16mGjG8fdPE52TkC65jjeEUjXvSG0kwuRrLX
	OHK4mD7Q==;
Received: from mx08-00376f01.pphosted.com ([91.207.212.86])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUjE-0000000GBwn-0rsD
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 09:09:50 +0000
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B76MFtq3953204;
	Mon, 7 Dec 2026 09:09:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=c
	e5JvCWjxkbLgLwIua+N1v3pyOdandUPeaQMGVLon3o=; b=urb8acF1Ynv/U+o1Y
	aj6jQYtaYtpsi87vz/ekhdFRw4teLwkRLnDojCgWehXg6/H+uzgn1dhUNUHJT7d6
	lxhFuN3WltmhKY/e8HmBtMsJ2xtRFHJHxjjkNa10iagjF4JEsyL/p1E0qznFFU5C
	vqLk/pNwk+mnsWlgYZSJqoTOs+3OQRKbfrPmNNTB6jlUWZZ+dQth/eYtiH9U1Hlm
	rgn3bemAwlUHa+t0+LqMQpT9Hr9LvV+0yENQjlfciCk2Py9pnozCNB8V6kdggxjf
	kca0vdJhasya8ph/7UsAfYX1ymYcv2ziuUniGNKkiQkGd1IY6U3QPheo7PaHGT4l
	hjveA==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jc9rsh79v-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Mon, 07 Dec 2026 09:09:22 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 09:09:19 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Mon, 7 Dec 2026 11:09:01 +0200
Subject: [PATCH v4 1/6] drm/imagination: Remove get_fw_obj_gpu_addr()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <20261207-b4-commonize-fw-segment-loading-v4-1-54f2b4e114f2@imgtec.com>
References: <20261207-b4-commonize-fw-segment-loading-v4-0-54f2b4e114f2@imgtec.com>
In-Reply-To: <20261207-b4-commonize-fw-segment-loading-v4-0-54f2b4e114f2@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796634557; l=1492;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=8iH000nnA3gLzcQQjDaJ6UCxN6ehPOwjRAQyE4EjKEM=;
 b=p2d95AK44Kqk3AiZOgeJ3XthP7HcQXoabx5NYkO2HjNK9DjzOI62QId9rXGlv3eJL9iwJZRiR
 UyEFEXix71bAWYFtb6qXLv4o4ijuybdUBot2tHSqhJFc4f1qnYBt0Xw
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-GUID: rYthXvj1SbTLsNK7oOTfpjyd3TVvhs-i
X-Proofpoint-ORIG-GUID: rYthXvj1SbTLsNK7oOTfpjyd3TVvhs-i
X-Authority-Analysis: v=2.4 cv=HN5WhYtv c=1 sm=1 tr=0 ts=6b1677c2 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=IP9JAmHCEJnWvg-4tKgA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXygMblvm4Nuxs
 0n4mZD6eMMLkRIhg/oYdWfpE56Pj4i5sYO6plguhLDI+b+niAdwEm1lQ4YkgsjCes/iCV5O2mXV
 DiSyLELb76QswZsJrXeQOzH0uLxqli4s6FUyPHNiqD7ByeLoYf9WlPezlMK/0bie4TZqUnZlsXP
 UHa+nZC58BTQZVG50SWzimozaLqP0HjpPxGsWZ1D9jljyrZA19RKh4ey++77km11LX5rbZMt7cG
 VcDH2T1PNuLRZgJAwl7Au1V7sbtvW8kxUzVLX70yqNhwqAr0kQuFG11/m6n4/xWBTsiGuu0hfVP
 RNF5m+he/btu5cLL46ZJ//iL4PNVuwzN3mCYzs4bwZl6866XOQQ3/hYkjl02AQ7xGwgJ6cwRffu
 exoCLtfvpx5SSX1DrrgMvo4JnTYB/PtUXvmwYxnbDg6oDp7nGCo9pD2CxRjd7kR+3VrypVjInJh
 1jW6JQwmAM/Q4/rGlZA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX/n3V4QTZXJvm
 s4cgEOsh/oWzLd487CPJ02anmsOCpnr5wO43VkW5cclywf4hFch1sOdK8x1n4Ct+CDpkOcGSNEC
 wyD6n4GWPBsQ7+tW1Fd8Capt3hu2YmA=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_090948_588301_4E58CD4E 
X-CRM114-Status: GOOD (  11.17  )
X-Spam-Score: -0.9 (/)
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

From: Matt Coster <matt.coster@imgtec.com>

This is just a duplicate of pvr_fw_obj_get_gpu_addr(); use that instead.

Signed-off-by: Matt Coster <matt.coster@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_fw_meta.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw_meta.c b/drivers/gpu/drm/imagination/pvr_fw_meta.c
index 38a91dcb66cb..74a0e4d255c3 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c
@@ -357,14 +357,6 @@ configure_seg_id(u64 seg_out_addr, u32 seg_base, u32 seg_limit, u32 seg_id,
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
@@ -384,7 +376,7 @@ configure_seg_mmu(struct pvr_device *pvr_dev, u32 **boot_conf_ptr)
 		 */
 		if (layout_entries[i].type == FW_DATA) {
 			u32 seg_id = ROGUE_FW_SEGMMU_DATA_ID;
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
