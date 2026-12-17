Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BB6606A329
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 09:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4j/H9cAe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lyPLGj5T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GK+079QB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xJcGymtIt9xPYB4UzUnDFN0tS3Ki5zALHuxFUr0w2WE=; b=4j/H9cAeli9r2u11eQNT62N8TX
	GOaFDawWv3gML2PSNr0L3L42FpLQ5ZK2HTZD5YB1g7PDsE+G6ijqqDpHI+/Z9uQOPx7jUSku4le7v
	YMT5v9QjRBryzw8m7jhDfIAe0EgTiTGG8RHK6Kd7RfpIEwSmeTOYg8LKxvN8839magLl+g0LReelb
	HYUTL4lPccgHGIxP00t1pP+Y0zPL3kwbcMBJwuUYCcuDbtMSPd1ECgI5iGwchnn6A/5ig+8GKluqi
	Oq8P8Kw7q/fCEAYd665qWvAF+2xzoBiZ14I9kJG2lictODCiwlwPLxpWsVA8CvLG+eBBZ9D0RiI3L
	4BGBs6kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7TE-0000000GAYC-0Ua3;
	Thu, 17 Dec 2026 09:08:16 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7TC-0000000GAXW-19VE
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 09:08:15 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bwiT4127806
	for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 09:08:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=6fyDugYe0i/AVhIzYL8ln+BKH5LhI0+kxjm
	bRMEINqQ=; b=lyPLGj5TO/mfUMx8eCMct5JxEKgf+AfJ9AKVsozV/l8lh5rC2EK
	uWDdm9ER7uRwSWAY1p9OmTh+J0MnDTCknPVmbrH0MaKJCFgarIompHFCZZwkWn+X
	LwRC0j5WUcaqGlSTrX/VeZq5/atQUdE/dylLfXu3UKHQaD9Y5s9MZnkiUbKL5Dwf
	924QmMVWHjYHXAY/y6Huk4FFV7uaDcExxcIbqg/HqND3mmACBBMB6bUu/IHFY+L1
	iE+sAuAyexeFv5FO2js9hlq6vMGPX9VNmLoj9ptnos671g1WIgx93rDpfNFn6EyW
	RhSVHe1mN5G4LNh3mD0LYRAQyqXCLxXxRoQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2rce0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 09:08:12 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb91e288d7so546186a12.3
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 01:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797498491; x=1798103291; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6fyDugYe0i/AVhIzYL8ln+BKH5LhI0+kxjmbRMEINqQ=;
        b=GK+079QB80JlOlJlWYe/LtF3zxWPk5xMeF/y6DH1kvRI81Y1I0YN1Xofbw3DNZRn8C
         zgk+oi+s8pSW2KugWT/J8RR3RL+kGegEzNvNkn9Hx0k9F9ngFlP8QLTkXn1DKxnZU0kD
         C+B0LMBI3IfLxsXUNZ5YZxJE02JjBjt8wo7NqBSRAeBE9Mh/Ctxjm8T0v1swTbDaXCV3
         ZAzaPuVoLwZpLwHlZXRtmzBswfUOmhOO1EDAgVHXYEjIzjo4XpB9KOz4O/by2pU5so6g
         M/Ot7rJoSUUKXyyBviCnkM3gXbaHMxKiOHxNvnfPPqejOTpS9AmFXGwfj1r4waUZb4rc
         hU5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498491; x=1798103291;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6fyDugYe0i/AVhIzYL8ln+BKH5LhI0+kxjmbRMEINqQ=;
        b=ektx0jCwQ7TPzPQYoDuS0wMX8QOfTwpvPBK58UtK99R4i1X07/R25lm7k7VhhmBAZv
         WfsQbsPruBrrPZIa/JRtNVCAdCb0LO3HcFb2E1j+KBGc37Z+r8AdeV7VrDkaS3G+xfeh
         kqGUO7MDKJ1fWgkI8LvO0fl/F4OxDEbh09rttaf5rrboiMlyJMPJjQCFuieICj4aQV2j
         L1jCHLLNtY6+IXrSdx21TmJyz6Mf+J1MeTYR4NPTthwMAAiHKQDETAczd1MhOpENRge5
         bKF+bZWDHKMdVcfy3Gr+2cUB1lwERFjWzBSlslE6ilxGD5X+oTj9VKIsqVgtItkCcUYn
         ubEw==
X-Gm-Message-State: AB4q+uHKNsdpYU3vmuJrh6uaKiMFIgEXbKhsYd2lO5elH99q6gCCNwF8
	S9YIXlRL748rutVqpZjACMRq4kWBsTuKTsCxbWGqGyMluF5W7Dr0V07zgDXSqrPUIlNhmxVxi0o
	4pJdchOqexcSpLwvGlK3GvnX2feagEMjXCEvEsDiebCs9dmYOrZG0VhUFmwzDuC7eMWMWMb8=
X-Gm-Gg: AZFdTZdObUZfRRhvL4oVy2XRnygWjpf9hu6d5+aRSTvSol+o8Mpa0g5dDp+1fFJu6dR
	OU2waoFzj4CtwtqKw992/eCN1252A/CLDMxrioC4eKokeCay4OWHn8j5ekqYZHJSB+v4NUftOCa
	k96C/edgdCtQ4l7wfBJ+SayNkdxysCDnBnJKlJWFR6L5WS1+lLuD7OCzffQpEaitA8dtYEsV3VL
	wsogCWGnEQw5YG6rMKxkXIczstT1wN28tctZqKVXDpziOIper7H5GTlXl8mPhElHBNiBdwUXaDE
	+XsFxjvoFX2o+TczhIqoFQo9/9zwqOuo2dpOVRlTt1D78B0+wQ55boxPlpBqPlRKnwEvfUoF7uP
	ocru1WIfPDUjazEmJd4HYiFtK76vE5P1GkEUIO8hmAtVlqkDwv4EioMmnQewJzXQeKn2ZOqO1R6
	zOrUVeGhw5Nw8S7ZlLj8hOa32m8mc8fLR73hf1+tqcekHtQYNVwxT5nqj19vYeLEqOiTnoQo0RN
	V7+exEsQKPPdJ5nABRpU86dUJJZvyTIoCCs
X-Received: by 2002:a05:6a20:10f6:b0:414:1abc:6ebc with SMTP id adf61e73a8af0-429e63d40c1mr1445268637.5.1797498491375;
        Thu, 17 Dec 2026 01:08:11 -0800 (PST)
X-Received: by 2002:a05:6a20:10f6:b0:414:1abc:6ebc with SMTP id adf61e73a8af0-429e63d40c1mr1445233637.5.1797498490870;
        Thu, 17 Dec 2026 01:08:10 -0800 (PST)
Received: from QCOM-oorDxvP0dv.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf69568sm5134872a12.14.2026.12.17.01.08.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:08:10 -0800 (PST)
From: Shankar C <shankar.c@oss.qualcomm.com>
To: anup@brainfault.org, tglx@kernel.org, radu@rendec.net, pjw@kernel.org,
        palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
        sunilvl@oss.qualcomm.com
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        shankar@fw64.net, Shankar C <shankar.c@oss.qualcomm.com>
Subject: [PATCH v4] irqchip/riscv-imsic: Use the global config for ACPI fwnode lookup
Date: Thu, 17 Dec 2026 09:07:57 +0000
Message-ID: <20261217090757.279294-1-shankar.c@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-ORIG-GUID: 7A9-WHICrxYJWt-PawKbi0cL0Q-9utbc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfX9Unfku6tqC/K
 /H7Sa7HEUxM3Eeq9TKuno5ZqxY1CwQTEy+dAh1b+QxF8SO3AoQJ1ybHfCBcJnvq5lFmIjpCZJp1
 VHVUjGgEQz/OA170LM4DC2D2YtjhPEU=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23a67c cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=W-_n0kkjAAAA:8 a=HYabIgl8u4gll2-zuz4A:9 a=x9snwWr2DeNwDh03kgHS:22
 a=qeNa2pbTr82C0GpJEZFS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfX3XT+hHeqWzjC
 KYk50dcPN0zRHsMla+GlL3mzRiigkAqGa9YRrX7JPMpkDeVCD/TaIAusrx3KXj7Ciq0FbJ7ZYLw
 wV7UeIu+gRc5yKl0B0yWaJ3CgvSYOsz4Dp6Th3eU7+DDYmQj+Ngz3CFob4esxhNl5mzpSMqD13A
 q4dz6ZnZkDlAsrbrXkPb7HeQ9pZTtRgKRPMsr6EWqlMSY6dYQ/dg8xbeoQzsZ2hVzXI1htY/j9v
 hUF0dDsIgZCU2it4TYQYJCNSJPiu9vnUfooYoxqI3WYPO0u5D+qA8tICauwQXUh05L7CjGCHdiT
 MT0RE8GurKf5P8cKnmd3938e+cn0t4TE9lGLDVfV0VbjCaUsVVmpMDeAtvIq2pyxODkfk/9Sxq7
 namhXEEi2r4Be+wB3HnZ4dgyndu1Z74Uidr4fdx+DQki8hrCXIdv82wTpvq5+o7i7kliY78fQQN
 ZMlR4soMo3KqZXLBoDw==
X-Proofpoint-GUID: 7A9-WHICrxYJWt-PawKbi0cL0Q-9utbc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170036
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_010814_429288_493DCA45 
X-CRM114-Status: GOOD (  15.12  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the fwnode exposed by the global configuration in commit
ff6f8cd2919b ("irqchip/riscv-imsic: Expose the fwnode via the global
config"). Remove the separate ACPI fwnode pointer to avoid duplicating
the reference.

Signed-off-by: Shankar C <shankar.c@oss.qualcomm.com>
Reviewed-by: Sunil V L <sunilvl@oss.qualcomm.com>
Reviewed-by: Anup Patel <anup@brainfault.org>
---
Changes in v4:
- Rename the local ACPI MADT IMSIC pointer to acpi_imsic to avoid
  shadowing the global IMSIC state pointer.
- Set imsic->global.fwnode to NULL on cleanup.

Changes in v3:
- Fixed commit message.

Changes in v2:
- Store the global configuration pointer locally to avoid calling
  imsic_get_global_config() twice in imsic_acpi_get_fwnode().

 drivers/irqchip/irq-riscv-imsic-early.c | 16 +++++-----------
 include/linux/irqchip/riscv-imsic.h     |  8 +++++++-
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/irqchip/irq-riscv-imsic-early.c b/drivers/irqchip/irq-riscv-imsic-early.c
index 06726a062b75..a6bfe452327f 100644
--- a/drivers/irqchip/irq-riscv-imsic-early.c
+++ b/drivers/irqchip/irq-riscv-imsic-early.c
@@ -248,18 +248,11 @@ IRQCHIP_DECLARE(riscv_imsic, "riscv,imsics", imsic_early_dt_init);
 
 #ifdef CONFIG_ACPI
 
-static struct fwnode_handle *imsic_acpi_fwnode;
-
-struct fwnode_handle *imsic_acpi_get_fwnode(struct device *dev)
-{
-	return imsic_acpi_fwnode;
-}
-EXPORT_SYMBOL_GPL(imsic_acpi_get_fwnode);
-
 static int __init imsic_early_acpi_init(union acpi_subtable_headers *header,
 					const unsigned long end)
 {
-	struct acpi_madt_imsic *imsic = (struct acpi_madt_imsic *)header;
+	struct fwnode_handle *imsic_acpi_fwnode;
+	struct acpi_madt_imsic *acpi_imsic = (struct acpi_madt_imsic *)header;
 	int rc;
 
 	imsic_acpi_fwnode = irq_domain_alloc_named_fwnode("imsic");
@@ -269,7 +262,7 @@ static int __init imsic_early_acpi_init(union acpi_subtable_headers *header,
 	}
 
 	/* Setup IMSIC state */
-	rc = imsic_setup_state(imsic_acpi_fwnode, imsic);
+	rc = imsic_setup_state(imsic_acpi_fwnode, acpi_imsic);
 	if (rc) {
 		pr_err("%pfwP: failed to setup state (error %d)\n", imsic_acpi_fwnode, rc);
 		goto cleanup;
@@ -299,8 +292,9 @@ static int __init imsic_early_acpi_init(union acpi_subtable_headers *header,
 	return 0;
 
 cleanup:
+	if (imsic && imsic->global.fwnode == imsic_acpi_fwnode)
+		imsic->global.fwnode = NULL;
 	irq_domain_free_fwnode(imsic_acpi_fwnode);
-	imsic_acpi_fwnode = NULL;
 	return rc;
 }
 IRQCHIP_ACPI_DECLARE(riscv_imsic, ACPI_MADT_TYPE_IMSIC, NULL,
diff --git a/include/linux/irqchip/riscv-imsic.h b/include/linux/irqchip/riscv-imsic.h
index b7be1aad7774..886f82e52546 100644
--- a/include/linux/irqchip/riscv-imsic.h
+++ b/include/linux/irqchip/riscv-imsic.h
@@ -96,7 +96,13 @@ static inline const struct imsic_global_config *imsic_get_global_config(void)
 
 #if IS_ENABLED(CONFIG_ACPI) && IS_ENABLED(CONFIG_RISCV_IMSIC)
 int imsic_platform_acpi_probe(struct fwnode_handle *fwnode);
-struct fwnode_handle *imsic_acpi_get_fwnode(struct device *dev);
+
+static inline struct fwnode_handle *imsic_acpi_get_fwnode(struct device *dev)
+{
+	const struct imsic_global_config *global = imsic_get_global_config();
+
+	return global ? global->fwnode : NULL;
+}
 #else
 static inline struct fwnode_handle *imsic_acpi_get_fwnode(struct device *dev) { return NULL; }
 #endif
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
