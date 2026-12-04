Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0ED606A32F
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 07:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DNVKHE0J;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=H8xFjpsI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References:Message-ID
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dg4BvVvTn6jxCYlHezkCoU5gdG1YiUinrVT0+038/9o=; b=DNVKHE0JZADEo1cPAB33BVdcdy
	3GRecU+RR2VXyBOlZz/mRqrd2fZ6LJLglD3pfs+CYDe4NIjsErKJg2cRW7jqVhU/h9XGVV+Aq4JD2
	b59ydQ3i+9rWPe86BzHRq313HVbrzqHbyr6zZQlHEKQ0iGy2wPY0JamQriOM/pw0N6a2VTr9UJKxA
	NERgYjOwrR+Nf2UMN71xR6kO/nm/f8oc4yvk/iNyAQvoVyUkh0RyxaBNR1oJ5213jMZnRLq8kJA6M
	j2dXzdSGYzZgeQ2UsJ9ZGVZsBdWYvqDsaMIUHkESZ9rvL/l+5akveZnOs45PGw5crFQa3NK/pqKiz
	raPeHSEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNx6-0000000Gzux-2KM0;
	Fri, 04 Dec 2026 07:43:32 +0000
Received: from mx07-00376f01.pphosted.com ([185.132.180.163])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNw0-0000000Gzfk-0A4m
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 07:42:43 +0000
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B47YMfI515055;
	Fri, 4 Dec 2026 07:41:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=D
	T6kM67LeVqubhl/XQzUsjrbwfVvqg+O4AplUmwA+EM=; b=H8xFjpsIaGWhxAgrO
	IDQ2CyxfOZliuEdazeL5FUslvcOaJv8kw801DeJH4gxPkaPPmayKLXX0qB/a8uyG
	zQL9zD9CkqIyiBCcPoa3DsPChbiXG0mSII147HBjR5YWcF0rFG6WztU87Qe/lSr+
	9X/Pma9bs6Qp2A1//adAQ4v5FwLIU9K7p335czZl7q6CDmCVC2W9QY+WWwOv15zR
	vn3mMRFxv3DhTpKYbZpEZMgdpZnC7MvTTsvrJfoOfjqzSrmrrRaUmHam5NtM5CRv
	+EwdIjl+ZIvHo3xIOBijiIySsODZ48o8aAfz9UvdVwWRSfncW7ktcrVRBozD9G07
	yr+Yg==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jaud3h5rv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Fri, 04 Dec 2026 07:41:52 +0000 (GMT)
Received: from [127.0.1.1] (172.25.5.26) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 07:41:50 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Fri, 4 Dec 2026 09:41:28 +0200
Subject: [PATCH v3 2/6] drm/imagination: Fix size of FW header members
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <20261204-b4-commonize-fw-segment-loading-v3-2-84b4435fb634@imgtec.com>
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
        Alexandru Dadu
	<alexandru.dadu@imgtec.com>,
        Matt Coster <opensource@mtcoster.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796370107; l=1243;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=wSXEtBNYX4VW/9eHmVJwMwRIUWDpaPN0ooAORqioPRs=;
 b=YjOPKs+EpuEjS6pVxlgrQuS0m7FurH/V0Dyo8vNChi9bP8jvRzZb+U3i9RIlhWog6VVNV9D5N
 ilcS+UpNiHrAwRYPfrr9sUmLq8gDNkQXSL8M/8vJhuILP7+Umjgvo/7
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMCBTYWx0ZWRfX3DKvK621Ky2h
 GmoGVLSAqoUN/jYvAWMMLxuUoFx8s0lqHll5pDFnhWGvY+jGFZY6NtnwaubOVsfCNyTcac8rC01
 0wlWZBdD2C1E4GPnaguBGsQjGIWe1gw=
X-Proofpoint-GUID: GXRJStUr8m3jAjV0yU6c75bvt7dRx0d5
X-Proofpoint-ORIG-GUID: GXRJStUr8m3jAjV0yU6c75bvt7dRx0d5
X-Authority-Analysis: v=2.4 cv=B8csQ+tM c=1 sm=1 tr=0 ts=6b126ec0 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=h_3jC4m0AyQA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=iNbrFeQbgqLfWq_HSDUA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMCBTYWx0ZWRfX0A1qGItB6B2j
 b08fopWIZiXJI0NOpBNqZubd3K3F1M8gwc8ZacEYB+qIQqkNoTw/xewfgxRdFQIqVF4oUbKizcT
 92WbhQShDxGyk65sW9F+ALeC1GhSEV+143sTRNnNWdpwFzDSJxVLlJKiUQ5TtL3WJmd5wMN5xvD
 6PZvOoT1YqYco+XCQtaiCg5eMLmI7YMhAXdKDdptUvn4rCzXlBOSR9012ToKyugAn0SIksqEebp
 rccWXOFGu51zl+H7LQfhTFXWYAJepMBNmtI+5D6tYs1o69mDDRaIdDkjNwBmoSos2oCdx8SM3I6
 FzTlLjNbGM5nkP0C+XzqKp1coIQAnITGOLVvig0NfCu+NJJoRV3PZPx80jxAK7nEF6GXTmmgJyG
 GsAF1+R0zIV54/ErqIvvegpO2FnyLsj2X1ds3shod2tugw6pijczNW7Y+rExr2UH6ThAzLf3OrH
 ekl7s8yKRv8oJFZxjkw==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_234225_378994_1378FD31 
X-CRM114-Status: GOOD (  11.09  )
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

From: Matt Coster <matt.coster@imgtec.com>

Don't use enum types directly in the FW header structures, since these
are not guaranteed to be the required 32-bits.

Signed-off-by: Matt Coster <matt.coster@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_fw_info.h | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw_info.h b/drivers/gpu/drm/imagination/pvr_fw_info.h
index c3639440610e..3ad79c59d5b1 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_info.h
+++ b/drivers/gpu/drm/imagination/pvr_fw_info.h
@@ -104,10 +104,18 @@ struct pvr_fw_info_header {
  *                              section of the firmware image
  */
 struct pvr_fw_layout_entry {
-	/** @id: Section ID. */
-	enum pvr_fw_section_id id;
-	/** @type: Section type. */
-	enum pvr_fw_section_type type;
+	/**
+	 * @id: Section ID.
+	 *
+	 * Values are given by enum pvr_fw_section_id.
+	 */
+	u32 id;
+	/**
+	 * @type: Section type.
+	 *
+	 * Values are given by enum pvr_fw_section_type.
+	 */
+	u32 type;
 	/** @base_addr: Base address of section in FW address space. */
 	u32 base_addr;
 	/** @max_size: Maximum size of section, in bytes. */

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
