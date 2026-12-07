Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AD4606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 08:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1UD8pbq2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzh/rTVF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SuWFRpBs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TwcmTrC8FdFSXCwXrJlShXmRBrxOVfGxpQJfhCRemgo=; b=1UD8pbq2eFbPO0rH5vyd+pUXRE
	l15aTkes8/+xyIbmOh2EJxhHcbYr18pvkjOyyRmeXVCJgSCC3lIrpiO8UlgJ7aOzAZqZyRZn8ADUv
	KPiuuQpp6JA1Jd6G2oEgaHOsOnROXUbR6tZHM7Mmu/VW/z52D0/50hfFbAkL3ZWn+NtznxY6c4LM+
	PG8jAUIN1bbevHozzSX/OEgZxFydSL2TsdOg3dGwkWypOoQmCq4zjUMlBXobriSr+umTajDU20EaR
	L0B1Md7h/SEZuCG5IcP2LNzIF+BBOkzSntqEH1RdTe1N6odwJkbusZQr9IuHxnJF0ZtmWmklBppq9
	SB9sbHnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTtu-00000004tLL-3C4R;
	Mon, 07 Dec 2026 08:16:46 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTtr-00000004tKZ-3w1T
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 08:16:45 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jxTx2839643
	for <linux-riscv@lists.infradead.org>; Mon, 7 Dec 2026 08:16:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=/P2ZkpWXyDDaxQxyd5HtjEGZZIwYO3BZtD5
	06207bzw=; b=mzh/rTVFVMIx4VfqEehQeyA2KuPSG/eUjd9HSMasLoCSClZs+A5
	Xn6AMwAzRAmQAOMiDp9+2vxkdMLJ0Af+kXZlKu1ZhsRGMqpXgqs8fsUIn4WEhJVF
	n1etgEBSrDXiDGSX2xGogt2TRxySvUBCkAoNWo6WXweYDlI2iqaOXqATxz9AQAt6
	Zbjq6HxENpyGBNKAuq+e+WDiryLHOIe+WngWW1KDS8XOctRCLry/n4RDMldCq3MP
	RSDZnS9NzfUy8CxPuzhbFyFu1X+nTpvnDCItxAa0kMRRBRQol2DB3qg5U9k0YUB5
	m4vpvfC2+N8BoCG2E+p+VQHu5gKa+FfQaLg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk56crq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 08:16:42 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd77f53db5so1484004a12.2
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 00:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796631402; x=1797236202; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/P2ZkpWXyDDaxQxyd5HtjEGZZIwYO3BZtD506207bzw=;
        b=SuWFRpBsuQJIPgqDQfWAC/dc9p4LV+MaIw1VmPK3sOwBBszqmZINptq87MBGCR5GbI
         P3oH4vHhc5v90uCW2fMdufi7O0b8ONw89QxlJjADYL1WZelEmHpzyp4l0ywdLG1xBZcE
         fsekI5TwntB5rEoSwAqBuGETExY8Vk2Bt0kKp+x3G/kjj6iJEyIRHMqZtnraysTURB5I
         q3ytxdBoPBlw5gXN8GoSBVV7n3Dyvln/uV9IGcbczm/UZPAOVZ2xU8ZFTusy8+KVcS72
         XsEOCwxjZ2dOVKXeCLnpg+p6hSnWxyQLL4JCoNY3XSVQd9uIvNz0mEc6wIIY4tBUlaOV
         OpQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631402; x=1797236202;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/P2ZkpWXyDDaxQxyd5HtjEGZZIwYO3BZtD506207bzw=;
        b=zXAYm6bOL+T/RVLarh78ARFbwgNCnZOe7gxZGPSn96VwNzJUje99iXHIMje1O4y2vM
         g+loDn0xyKE4FrDKJTFiMqpClH8AGW0vJ6DW6cd0jwq3KchYlFqBtrHznU8HPvK0q40W
         wrIW/Khf3yvifUUA01cUNNIRrwV/Jj1PFMNEK3TdrfgxNo9CI2fd7yBsY0Hftlyy5v6y
         eSQt4rsgN2zrb9DILXplchDX8467YnKjCrX9cLgPy25c5/1JIEgOXcMJ1xpmiGafVBV4
         uDVfOIE4vD7RkqUUJVSZ2W9TqiUDVQHSAZfOM+Cj/T5ipUXQzw8Sw+e0k3BB5NQTbuU9
         6Lcw==
X-Gm-Message-State: AB4q+uFchbg5XfRNrRuj2cNInPWi7Djkl83KvPpRGYY1jaOBiTKmtupi
	AXq3VlKhNOk061FMQGQs4XI4ggcdgf7I0R4MBcPQByzaaWYmHV80LvJVu3cCMPkOXhai7VZwo6h
	xJZmNik+osvsWdecaXoODh1a8KDoFa6LMfpTELGXQQVFppgAD9ZezmOceonH35/PI/2Mhv34=
X-Gm-Gg: AZFdTZe8YEdID0auwclhGF3erOzzPPcHACqiGmQPd0bYlfQf1kwmjTq1Bq4U3zJM7U4
	+c/SO1P54Z+CIJGMO6JKQLW9iuj8w+LV0vWcXzqFTsoCbhyp4YwtqqhSklq9ZS4/grOd7Mf+zd6
	IigpyZ3sW5vMeSH1cwy0yAKWiDC32s9njgKbV603iG0vD0cM04zwLPIpWi7sjn7b2j+wSyaCrwZ
	vlRM4otWWObHTy+x8iSOoH2a769R9fo6XS0bD8zTxWegC7fy84J4nDfOolA6L7KmKVcxXCiFXMi
	LCkNEdKwz5wT0qilNE1Hb+xXztMzOPPqW5NT3TfnG+PRKK2k8Xlf7HPL4RQJtadDTn2hrBnPsyn
	Mhcv3uL5l/3tP74v2wrxAqMGIL54fgqQFXHwybyzeE/IVsxe16oZ0IgNKTyk7TJcE8e5wWKqsOP
	gHPCqqDQVggIZ02EdTTCheIRcF5SadTrHma1TBc7o7SBJ62OoZNLuReAXWOkz4UWMm4oR0LN5zO
	SgiEEB0NtbRRk+HJmvbwUaMUA==
X-Received: by 2002:a17:90b:1e42:b0:3ac:a521:95e with SMTP id 98e67ed59e1d1-3b5e065388emr8705133a91.47.1796631401883;
        Mon, 07 Dec 2026 00:16:41 -0800 (PST)
X-Received: by 2002:a17:90b:1e42:b0:3ac:a521:95e with SMTP id 98e67ed59e1d1-3b5e065388emr8705113a91.47.1796631401352;
        Mon, 07 Dec 2026 00:16:41 -0800 (PST)
Received: from QCOM-oorDxvP0dv.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6168ca65bsm7049827a91.4.2026.12.07.00.16.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:16:40 -0800 (PST)
From: Shankar C <shankar.c@oss.qualcomm.com>
To: anup@brainfault.org, tglx@kernel.org, radu@rendec.net, pjw@kernel.org,
        palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
        sunilvl@oss.qualcomm.com
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        shankar@fw64.net, Shankar C <shankar.c@oss.qualcomm.com>
Subject: [PATCH v3] irqchip/riscv-imsic: Use the global config for ACPI fwnode lookup
Date: Mon,  7 Dec 2026 08:16:19 +0000
Message-ID: <20261207081619.11361-1-shankar.c@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfXzo7fQiP6d90I
 G8aQ/9abc4pyTLFv/j7b20YWaPKprBOv8GApOyMz/poEkQMTDjfoCpidIz5UX8hehHqxj5M2q0j
 kQA3rc9nCj7jCnkGbQhhvhnGV535jlE=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b166b6a cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=SZpc4aGdpnbTbknyp7sA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: WBYAp72AsDcPgE3dR8UqqDnYvUKK1RVZ
X-Proofpoint-ORIG-GUID: WBYAp72AsDcPgE3dR8UqqDnYvUKK1RVZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX/3YgQC8gjJTq
 LvJdObS9VBKTSQolGsXTkhHNKOV646xXtlQobuPOByhhHcx/YGJvHp2OKzQllCQgxdu9VokVtmp
 HdoZ/u+I8/P3Kw2Bnc4BRkMLMoHOfQua6afxZtKj8uemcxYlZdjoE9pXI5c4hEpjl4+K4xJZhNP
 yrBZFlDOlrDHk1bpGyqvNA69pf8ld1FI0tyvVbMUuXKww/KE3fiGF53tKTElM++rcrBM2rMnWh2
 O7VoZFI9ypn0W+2tnzcCbv52El6NU++YevwumaPeAXLISO1E/oopLCRQOlgEcFAfmVqVkhagd6Y
 QqyCWKCMh2za5GZNin8jH9uHmfjSwsz/3N1GHG2brg2tSc09OjI4+vDENLZISGKfqrmP6dyb2un
 qQDBjr+LyTzpP1tzB5ciQdPrdXhkeJwBs6lHIHplTXvVBlCYwyx0ELwhdVvziAl/UOp+VTYBTT/
 89RP4Bimrpfz3jjiJFw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070022
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_001643_978256_1F7AE4A9 
X-CRM114-Status: GOOD (  12.81  )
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

Use the fwnode exposed by the global configuration in commit
ff6f8cd2919b ("irqchip/riscv-imsic: Expose the fwnode via the global
config"). Remove the separate ACPI fwnode pointer to avoid duplicating
the reference.

Signed-off-by: Shankar C <shankar.c@oss.qualcomm.com>
---
Changes in v3:
- Fixed commit message.

Changes in v2:
- Store the global configuration pointer locally to avoid calling
  imsic_get_global_config() twice in imsic_acpi_get_fwnode().

 drivers/irqchip/irq-riscv-imsic-early.c | 9 +--------
 include/linux/irqchip/riscv-imsic.h     | 8 +++++++-
 2 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/drivers/irqchip/irq-riscv-imsic-early.c b/drivers/irqchip/irq-riscv-imsic-early.c
index 06726a062b75..0fb5484d0cd7 100644
--- a/drivers/irqchip/irq-riscv-imsic-early.c
+++ b/drivers/irqchip/irq-riscv-imsic-early.c
@@ -248,17 +248,10 @@ IRQCHIP_DECLARE(riscv_imsic, "riscv,imsics", imsic_early_dt_init);
 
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
+	struct fwnode_handle *imsic_acpi_fwnode;
 	struct acpi_madt_imsic *imsic = (struct acpi_madt_imsic *)header;
 	int rc;
 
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
