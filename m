Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56C0D606A31C
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 12:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uw3ITALZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8y3OaLS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Dh69HxTFqm0clfi/2kDiSpkc+X6yTgrbqoqztRS9AWA=; b=Uw3ITALZj1A5BINQHG1CcZ++EF
	IIK26O3rKQxM3lPMet8wUXPqgALyWLao+bWAz9e/26e9vY051LR+Nf9zpJFKiXylM/AieE416X7dA
	w/530+8q4WjYPn1u32gezecxCynnujStIfYNWS2wBB9LNaelyHLEY/9vTiOFGOi/UgisTy/gfXR8B
	TC/2BGZj2p601DWEgVsW3jLxDH2iwKO0/vho+z+YeM9zVnm7+Etl6ujZH4K0jZlSUIjfi6Yse3g8P
	v7pdK20XHniPi/r5lRTJjqThWoFoeAMHmb1CHc3Va+GbfGYsvN2rewhqaUY3Rw3wrcwnf3S+u1qno
	qLbap2kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0iH-00000004WTl-3wC8;
	Mon, 30 Nov 2026 12:42:33 +0000
Received: from mail-pj2-x0a.google.com ([2607:f8b0:4864:39::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0iE-00000004WSS-1d4d
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 12:42:32 +0000
Received: by mail-pj2-x0a.google.com with SMTP id d9443c01a7336-2f0f18feff0so11842395ad.1
        for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 04:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796042549; x=1796647349; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=thHOxD2lQ6lJC0BExzIl7exTmv2k2FidRoyVHlhewQg=;
        b=G8y3OaLSWsRe+uwDTieBSaUXlQb2dFl2j1AH/h+nGRna0KqVOlGpl7fuzNn1dxpjCu
         uN7/iYDXuOCGO8pNnTejEgvw8+ifpm7H845/1qGYWR5yWlEPYPnbxdtgVaj6NEZQaptx
         L8fFQN9mafbX1lzowWeM5lL3IKBvetvJWqgfVO+FXDxuwSEV7YiUQGBLak3n/i2USvC5
         DdR8rEMmcWClMoMXdYV3HC0SwO/UiK4p0uUikNq5RusFiDdQUSL7shf7C/V9SuU8bRES
         2YWslnqygn3XJDVz2t6SLZIcbIPE8ASFsdv5d4DC6cCOadegSejlgXUQJ92N1uMaFsqD
         og9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042549; x=1796647349;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thHOxD2lQ6lJC0BExzIl7exTmv2k2FidRoyVHlhewQg=;
        b=YgqER87Q1HoSFCt3+/3kNzHAPLMPxjLA0WT0A0qoqdc8ktwk/KuQQMtPZ15gDXJkpo
         pMEtDBKfLKPEhfXCqpckmp3m5hiVwJDHILdm7/4WlvN1WtI05bJ3RDfnH5r2dh61MeBd
         gQ3jn9VjXPQ20VOdV5BlLoNDhCNnAiP+MoE25prafooEArQpGXHGmYk6kx7SrW6yFGs2
         Ljwmnt6ZJw76FHaLEZMzf+DPr4plt7ueMQcTu3sbbWNxY0QH4uqJx8YWBfoLvMIAJaXy
         Ci2IW5MY5FhbETcU2aw02PvpX+uYF4i3Z8r/8Zm0NmmiuQGmfxKUE5g5fmbIh3gEWv8Y
         t8AQ==
X-Gm-Message-State: APuU4Z/YFaeOzcBZQ6XD54yqhadV+kdJsz+Ic5cZPdvoFkMb3J0FWAeN
	0LQz8LEfV0Hebk8yCN0xpxB5iEciQsAFhII1/4/6/KtpbzHe0GhyCd5m01WYsmvoJb5zkw==
X-Gm-Gg: AZFdTZcCyv+hYPsbYc/ozHSeG5CincFGsERMRd3MiOasqAAdgMhT+cu04kVe/fmj+gf
	N7H0GoVlCWke+UgOTXZ7NdHg4z3H8S1Tw7ZhC64DoOqrd9ZAxBm+Hs8cTwq+uJ5q8hsWtkZxEhQ
	qksDFULYYkJW8ceORwdymkaZgx84WqqsP5U01kHAN8n0qJ16tsy3SRf9EbsuV2EgWH6+JkNVgJS
	DT/2rs3Rplps4TTiVf+tPWJtur0E3O5zIdfNBnZSLctWvxZx1AMZbhX7PFK/COMUGD4+RO4za+w
	taaZcPY/JKfmw2r2MpCBFmXe/3UZZEdwR7YPM+hSyMj8WvztEdLplwASCznw5UrgW2oSba6+/4A
	UkVdQ+nQtPqZn2APolIOCA5COwTBOM1z95LiZumcla1FIiENivGMJQNCrtFdjETulbBTcZcxwbm
	aWiBLDsrDYGxDp/dQDnJnpGUcLnYU7rGxtA3TIDPOg1G5okEn0bk7msmGq9pwxPGHJINIUswG8P
	azMVR097tT12+bW3lgTI99baUlsUn7U1bYt6JN8bhw5IVj1pNcAjBi3cvnccJuk/eK6W0qmgexL
	RdIDknuarHKJ2CTqPBEuqxKomkqURYxRd0MwdRS4Kg==
X-Received: by 2002:a17:902:f70f:b0:2dd:ad73:5b68 with SMTP id d9443c01a7336-2f03f11823emr308533535ad.24.1796042549009;
        Mon, 30 Nov 2026 04:42:29 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f147a9esm163380775ad.72.2026.11.30.04.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:42:28 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	mick@ics.forth.gr
Cc: linux-riscv@lists.infradead.org
Subject: [PATCH] riscv: Skip add_resource() for memory regions without a full page
Date: Mon, 30 Nov 2026 20:42:21 +0800
Message-ID: <20261130124221.2500317-1-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_044230_433756_D8498120 
X-CRM114-Status: GOOD (  10.74  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

If a memblock.memory region contains no full page, rounding it inward can
leave the end address below the start address. add_resource() rejects
such a range, and init_resources() discards the entries already in the
iomem resource tree.

Skip memblock.memory regions that contain no full page.

Fixes: 00ab027a3b82 ("RISC-V: Add kernel image sections to the resource tree")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-181183@kernel.org
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
---
 arch/riscv/kernel/setup.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/riscv/kernel/setup.c b/arch/riscv/kernel/setup.c
index 1bc57e20c0ae..5d602013079d 100644
--- a/arch/riscv/kernel/setup.c
+++ b/arch/riscv/kernel/setup.c
@@ -191,6 +191,10 @@ static void __init init_resources(void)
 
 	/* Add /memory regions to the resource tree */
 	for_each_mem_region(region) {
+		if (memblock_region_memory_base_pfn(region) >=
+		    memblock_region_memory_end_pfn(region))
+			continue;
+
 		res = &mem_res[res_idx--];
 		non_resv_res++;
 
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
