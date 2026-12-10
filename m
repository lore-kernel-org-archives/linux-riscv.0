Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 974CE606A684
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 14:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gLh7sfz8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=xIIxv9gl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References:Message-ID
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5xL7Vz9u5pVOWRnfbO/YdpJD05qcW34unFKJurCWXng=; b=gLh7sfz8d83ZyO0eTGWtbwp51t
	eRUXWI/6chGOXHI0Fj4h6pm2KiJrdUPf4QFpzJRThLxcdO+L6zOL+oTpl9KSK4tkQ5mxj2m6krcmu
	oF4N5og+ZhYmZ0ei45+me1zJ/GkyHgVQFS5qsRASZ5kit8VAbSPNowp1DLTxfx2XZmtNyGK4pSTxy
	MdQi5Wxi8Fgx2Bna7lglQ5ojg+lmrVVtknLMsHySdX1yrLICr1kwdGycIejs/o6YcKxrCYOvJrdit
	Sv73f2QuaCFreMBvCGITKfXm4QGHeGAKV4q1wGaL/1iCMm3+ktPEpKmXyU3iQZhriFkAlO//WYLM2
	fNCuOO1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf68-0000000FVOk-3qDv;
	Thu, 10 Dec 2026 14:26:16 +0000
Received: from mx07-00376f01.pphosted.com ([185.132.180.163])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf62-0000000FVKa-3aNx
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 14:26:13 +0000
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BA6ulkI3725076;
	Thu, 10 Dec 2026 14:25:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=6
	LkyCLxlADR7QneOmt6PIqJqfFCpGJv/gzMc/PhCfX0=; b=xIIxv9gl7DC06SbIj
	wbq0REalqRyFaL6UoMXvR7Y23+CzHewYx9kqgDcDrrWGWoSFr8qms2M+4FfUT8YZ
	XxsF1k06TVJayKboqsatq/jrd98jSWJ1Rm/xYkpHovPKoHzTsz1VJynZxfPnTzTB
	KKCRRQVhivL+ewSD5MkU8UoK9zq23vYG4qz+yOdFKUvbJ8+ea8ZITMTakGUPUi4d
	TSkFDL2GjLUX6/kkkwWg44/AzjhLZH+7InSUKobSZwrKiAC8Qim/bUNxtjUWXMh2
	vD9z3Qen/jqC2+Y9CMjYANHk6qDMO9AMbZfYpKAIV29DobJGn6RSKQeRhC0DfCYr
	J0Zhg==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ffjjx0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Thu, 10 Dec 2026 14:25:45 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 14:25:42 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Thu, 10 Dec 2026 16:25:20 +0200
Subject: [PATCH v6 2/6] drm/imagination: Fix size of FW header members
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <20261210-b4-commonize-fw-segment-loading-v6-2-0fa295634bfc@imgtec.com>
References: <20261210-b4-commonize-fw-segment-loading-v6-0-0fa295634bfc@imgtec.com>
In-Reply-To: <20261210-b4-commonize-fw-segment-loading-v6-0-0fa295634bfc@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912739; l=1243;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=+c5DDJ6ClVo04VIdkn9uEl9I1KHJFMMNvZH3MIrXgWA=;
 b=/otJsXkF4aYBnrys8bHmsoMujbSXVqRk1Z4DwvkfG8TdD6qZwT4/3f6RWp4jXlzf0sxNbmZQ0
 DqvJhIIWvjUCSrrXi3bRVdgTF3UNBwy4W1TiF0W3LrmXXEm8wHf2r9z
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-GUID: 0XRzmnIlzor2GLta4Z7YH_X_6T-9q0XY
X-Proofpoint-ORIG-GUID: 0XRzmnIlzor2GLta4Z7YH_X_6T-9q0XY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX7i9YCQIsZkwe
 P1PIILz1MlmHP6ixJQSCn7Og26yn+E71Wn5RWwoHKP7IG6+Ctejl0aE1DaFfgN4st3ignnM4pp8
 hWhPjezxS4l7yjlkqok/6SG4WmtST8asi1pbHXw5rOOmnUMjyF47G/1IIJcVZjaF3eQoBA8+2uy
 z/G19D25K8PpHYMdFXYmZoOYYWmr7P93xYQ07l7uBXjBUGfxZ686s7NIZy0NsWtGsvl7JjEU8dC
 4pXlAs58F4pi7lKzkGrNys2zu61iIZK9P1WPEmuHALsaFBAkc//QfD8f587KSTs0IYRw1bDJtaw
 g1i3t49P5gmdYBX/t8PbQX1MvW/KWIpzuwZbewFh4rFhuYt2kMDTm86Crok9/K60kQLX0du2fqj
 /nAxQ1XHitr+uUOY4X0aNG/4iO/TAtk1r4zWhjWEVyxDrWvEiiNkkSqbObVPt0LOrc9HjEm21bD
 gwkPZ5oTwUycszYtANg==
X-Authority-Analysis: v=2.4 cv=G6uJgNk5 c=1 sm=1 tr=0 ts=6b1ab669 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=iNbrFeQbgqLfWq_HSDUA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX9EDnWz21yuNf
 by6xO0ebE4zhPpy+1ECKpY/CqjL6jmheuHS71DSX+U7zVcD+caTyvlmf0g6+62P4JIShgdHvRBa
 8cSDdp84TQ8yZYcCwsD0kGl4W34YxYA=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062611_195515_C95A385D 
X-CRM114-Status: GOOD (  10.48  )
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

Don't use enum types directly in the FW header structures, since these are
not guaranteed to be the required 32-bits.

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
