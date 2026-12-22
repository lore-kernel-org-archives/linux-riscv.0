Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A37606A68B
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 12:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3mmuwstT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=BBnxZTTD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References:Message-ID
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i46ssMrFcX9qmcTiaHl2Ki3373Bxw5ZPbaLft/Xkcg8=; b=3mmuwstTODaWJDj98suGnDLWgN
	wqQYs0dKCruLxF0vD74BqHTWz3GpH5XvAYaI+Wt2p3bvszMcNQsKQd5xztQNHyjaYzg+NUdJvhhTZ
	ZaK51DeB8Sc8uQnHiC7DFB4X1TvfN5h6x+MH44UGOqfjxSME2W2mkTp4N22ol+w2mYnY5KAjRu5rS
	ydAX+GDmJcRddDfCV/VQLSBret7cF97Rce1sX2D2ZqY/FWIkD8w4eJfoI0PBmReUBmybJGPm+ZjJ4
	/VzryIwaPeTA868GlNi+2awubfz9PIDpbJo9V8065WgrvyUUcR1/DpJnMa/MvsKPI6/06QtmhY2j0
	blE/uwNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfzPE-0000000AhAt-2ccE;
	Tue, 22 Dec 2026 12:55:52 +0000
Received: from mx08-00376f01.pphosted.com ([91.207.212.86])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfzPB-0000000Ah9o-2ANs
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 12:55:51 +0000
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BMCXicR2371617;
	Tue, 22 Dec 2026 12:55:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=D
	9V7LjALRjAxJQV0DeXuoB73MfHkFRybuuSCkbqq6WU=; b=BBnxZTTDeRtmsYZoD
	hmrDJbVVu0UHnL0G/n89WMUKTY3dNERVt1DAORdgRy6lwJm2gxfaFefpKHM2xbTM
	wgVqk9YByLl4pGmSZph5Dp8VvSWPbOPzEdEEtZv3Yi05VaWSfuu59uQTjwT6cwEZ
	PUAtV9krCcz8hIlRwOuTf8GP9yTietteYIBQ4EjjHp0yj3e4S8hMFnzdFjZla0XQ
	X267rcV9XFUn2cfpzPLwseo9IiwfrBxn5QoIRqZQMR1wNTIjNAJIXRUuPGnw7cF+
	gmdcZAsM0E7mFkPLvQU4kBjPjreMQyJC6dlQHuTSnE7x/U2ddeie8c2p/i127Kqg
	Q3jPw==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jnh2wj1hw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Tue, 22 Dec 2026 12:55:29 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 12:55:24 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Tue, 22 Dec 2026 14:55:05 +0200
Subject: [PATCH v10 1/6] drm/imagination: Remove get_fw_obj_gpu_addr()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <20261222-b4-commonize-fw-segment-loading-v10-1-75e4b50c48e6@imgtec.com>
References: <20261222-b4-commonize-fw-segment-loading-v10-0-75e4b50c48e6@imgtec.com>
In-Reply-To: <20261222-b4-commonize-fw-segment-loading-v10-0-75e4b50c48e6@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797944120; l=1490;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=2n6xXeVhU67GKwWE5tFTn5ym/HP5v72x0+V5POAUCQ0=;
 b=p5n0kuNuod7QUMRgXvr4S4uRCLvRMOWkIxFtzLZ1ej+JGD+htcR2GWRmmMC/+vnlPk9p9/Ec8
 h+qNtnLl/6oBlbgL+gbe7JnTjtELxrtyz/4EkBKFUxowtO5975mDdMC
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-ORIG-GUID: Rs8vnVFrRUuRIhVISjXZ2zTLDRwS90kl
X-Authority-Analysis: v=2.4 cv=KdNHIgYD c=1 sm=1 tr=0 ts=6b2a7341 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=IP9JAmHCEJnWvg-4tKgA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfX/yJ8HNoxsjKR
 1bw5o3ZUKyu9Rau3EFxcKUpOuLjVA7GzesFr6XO/b+FbVCTf5A2jaJcTQpr6oLbkJA0TS2vFQ5q
 pVdE8xi+NujavGmTDad5wBynNizfnFkahujM2ufTeoqTsxx6JALt4BCauf0Jz5uc90jLQHt06xt
 938AMZvPsRYWUpRzz4F29m+C/WgpNb9slEgzonHe9jTQbsmVD3d5HVeCagJNPdmayjZDsQ4onK6
 h/pz+aaj/LdQpZxq1GKTrALa1yKgMtgpiXTX+ERk9iWIk30ppdMcWYIpq8gRjBa/tEl0b9ilGca
 Eui3gTnk60C1YHkKLwh96/4+NKYRhSUocla+NZvZTutB8EU62UojKfL5Brd1dig4iJi0Ag9ktl9
 BS0w3xkfWzmtOVxoDWQv/ivYPn8YUHtMl7LfcX2a+kgAlbnt96Kp2i1WhvJsCDSMkYUd4UpSUFB
 hnVWhpvpyu8qSMFJFoA==
X-Proofpoint-GUID: Rs8vnVFrRUuRIhVISjXZ2zTLDRwS90kl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfXxl5wgdmSzft5
 LHIETdqfE4dk2j1+cuVrFK+8QdzUrBmNWv42yN6/OVl5F58DBwvzDsCsKIrjOtnT+dxfKJU3T8m
 PQvSDAdA4H5NbTBE5iMgGqfkwa5cuFM=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_045549_822389_C99AC89B 
X-CRM114-Status: GOOD (  10.49  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
