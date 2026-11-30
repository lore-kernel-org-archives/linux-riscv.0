Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4FE606A31C
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 09:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ba30dfU8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlYNWpik;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fea77hAS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/kqg8ShCsa3oTJLwq5Qgs2JpflPjDMM/WMWZ/knLDic=; b=Ba30dfU8gb21oa99s8sy8prDSN
	mxviiLflMLtRp4XP7GBmeTsIHLcWjqY40Qr7suXD9bzHGkmIG2CfeR3EMb14Bb5XzsdRMw8z/VHq8
	/pViTpMCzA4wnQv1PjZweI5enrdAyfe7B+m9v09M/qwcn068UoOWnbamF5igkCHDjcIB+h0/or6HK
	enBE+zH6+cYyTS9cYhL3UyAtdS8LmESxHmJzv1mDQXGZ0dE2sSL+L/8CrIVyuhBqGjdsfBHXuPyxH
	KbsQHg/GqT6YKcp6GzSU56oqKc6o2VRE/TtivZscnA4LsrbvkVxgMbnns4btvDlhK4e9aSp864qI7
	EZk1BI+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxtz-00000003xaQ-1nPB;
	Mon, 30 Nov 2026 09:42:27 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxtx-00000003xZi-0bJD
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 09:42:26 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V9tT367230
	for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 09:42:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=FnMg5UPKDMQ2nS31hHlaL15XFy8FWGHzw1W
	quYBXuJk=; b=ZlYNWpikUNdxca9YXdsaRz7CQ2ijHFkdMhoLuLxzgorx3HOTlRH
	Yvo6gbR7ORlVqbJBlthi60/KutTl676gcA0gLiPqMHDxhrPtjhgZQVzM1+Gz8Sp/
	dfsuiaiKArbLeDHTdo0TTyTqH0vPySTJcpu83bVRFdBZeore7yMoAVQgBVnvZ09w
	vw+VSHr0cCcTLC0gB7JFRiY/Uvgu37aWCBY5fj9/MZkyM1YfM0H5uuBmh0WkIvDh
	AINq7s8tETYf8H9Vc6ZORG11h/K4DY+e31XhJFqSrXT931Vs9rrZSawGuBQHoKjb
	nlcIzEraLmd4wrTgd0rNPp0bHSjedtIPWRw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1serj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 09:42:23 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b0a7cbf164so1622527a91.3
        for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 01:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796031742; x=1796636542; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FnMg5UPKDMQ2nS31hHlaL15XFy8FWGHzw1WquYBXuJk=;
        b=Fea77hAS4qss/6qiHAbPSELRPbzyF9kGVsqmBEiM59vyQpq4NKCafPc8hZ/+klgyt/
         6m6f3uSDwmAQev4uAkszFTzPlDLVnOcUVuni/BlIMszpbuvU26FacowM/ZNNgQ91JPYL
         PSWRF3VcU1vkDPdFLG+6Dwm8Bc37V7O7ZEzxLbbdf7p5iDxQ6bWTMTT6SbdJJv+w3wLL
         TEl/Ohje/IwLD0hMsOtTYG2sYHGRvpbxIFb9p84gxdaG+qGGaP1xzN0RAz0ZOU8r6rrA
         nufLjNbNinlpopKve8GIWbJ8yyV2XOIek/qIgJ7hrea7lueKVRZpaA1bXPL8pb8XCec2
         9VmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031742; x=1796636542;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FnMg5UPKDMQ2nS31hHlaL15XFy8FWGHzw1WquYBXuJk=;
        b=XL+AdSbFBazEgpXhHnAkaEoRHt7HxhWQxNkZrnvnp2nRaoCdKNVU88QDso6oLOrLqg
         9Qxnv3V1YMPsonzKfSetIB9Cr2aeG70lg6vAKXJgk0KaU5dQtBe/jQrBf5ziiYBGWnRT
         wOzuKlRn2jkhiBUuKe6DFBOLGggOeG925pM8qRfi/w17snbWK+FP+whvl7hnvF0k4MOI
         J8exC5ubhOpfxOV74d9crglxD2TmrNUqpHTM1r91dClAxV4t+DEkMmkumQndKt8ClJ2X
         HtNyqZT0vXqvFhUXYW8X9sc7kyKe/DZXDiZGD+NkDZz3WQxpF0Kv3nlBUDNHRWp8pY2d
         PfnA==
X-Gm-Message-State: APuU4Z8y5FZKrV3KPjBT80ZnJB3yRYrYi4nzVcbOsfvqr2vGHRJBE+X7
	8TzG0iKo3HC0c/nKTVxmUq6nHpduyOV1Tv0c0LKbn7FomMD5fz6X3xJQnZi8pLM/KPv16x1vBGb
	CGJEL7HNENqD/iTSR+MJ8vD8cxnDxOQAzUYtPfWqXxMhRrJuWnPL87biDvtHd5l7Q10seqwU=
X-Gm-Gg: AZFdTZdEIlqvY7QWBNaHIP4kq7dpdeXvVYVn9BtoyQk/r09vcGYMnXMTbHQA9fSa7pQ
	WrXRJt6oQvmt2zkFoQkf4bsuLdELF65j/DIiTNiKxHRrRC0I13Y/62JLq/QLVKB8ZouwedhPdvl
	6W09o6jj5vnmU3/H6Nusc/evw0o3cYc+t6K7ZAiwutpDeZV6u7VD5CSEN6vpguyDDeq50tXnw/v
	XFwtOhEN1wAcfLAvQxiE0Ln0qtNPu3Kpj/jBFCZXlMUMWvIJ1Q3BUlGpQAAJi584vmwqWpKa9J+
	7VmDZZyhTNsUpkkfDHkhlcUCHkphEPnnAXwiY+JC+fjL/JGGB0JFBCa8kLVR+mVmNWJ0WO1zE8M
	zHVW56esy+7cOf44SZw5MvnO/I6aQe9IAhIu/ZjpqjVC/sJHQflfFsnqef0zZKsHSs2C6OApZu0
	Q/nQL9GchwiJ3yB2i34z2SXMD/bJkKaiAZCVbjEllyOCs0MeRNW7GpYiM9tSnLi88LhFkEPg4CM
	EcfLDIBQDfCsN9l2R2YapIbfw==
X-Received: by 2002:a17:90b:2688:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3b41c955b9dmr31632082a91.46.1796031742376;
        Mon, 30 Nov 2026 01:42:22 -0800 (PST)
X-Received: by 2002:a17:90b:2688:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3b41c955b9dmr31632064a91.46.1796031741888;
        Mon, 30 Nov 2026 01:42:21 -0800 (PST)
Received: from QCOM-oorDxvP0dv.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5624d0b07sm9771578a91.15.2026.11.30.01.42.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:42:21 -0800 (PST)
From: Shankar C <shankar.c@oss.qualcomm.com>
To: anup@brainfault.org, tglx@kernel.org, radu@rendec.net, pjw@kernel.org,
        palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
        sunilvl@oss.qualcomm.com
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        shankar@fw64.net, Shankar C <shankar.c@oss.qualcomm.com>
Subject: [PATCH v2] irqchip/riscv-imsic: Use the global config for ACPI fwnode lookup
Date: Mon, 30 Nov 2026 09:42:14 +0000
Message-ID: <20261130094214.263404-1-shankar.c@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d44ff cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=SZpc4aGdpnbTbknyp7sA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: OihRl0snfslfuTJHOJI7CjqT3oUKP_fa
X-Proofpoint-GUID: OihRl0snfslfuTJHOJI7CjqT3oUKP_fa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX/G8aFbsSCRRq
 LHCu6bGdmPN3WRvZDy/o2SIpjLc0MGaY4l5asoNNhjRz6qaeMX02Ne6kf5Ki6NJ0uogf1Weuz7r
 oLqZGig0lAsElUgsBebcRiTypDX3hVObHgkfY5mjUoQhy6U2MaDd5Ybp607JdeiHZgRFvSs4G2Q
 V3+MeDtX1ok+83GbF/5YZAXmOw9QsS6q+hSVoc9PMApqqgzeBhoqMltyZi8qr0urMxe3xotNlP/
 lY2no7tlx/U1fnA34sUPhXLyIJ5nPo4YZc/lE1nlT2516g01u2vSc6sBjB5xL2cvFkUNap28dSm
 UPF0vWUfDTPn/wuxZ3tq5mrJw61PNskgfkov2boLOufHTLgv/gfA4uq5hHQq6eApbe+7gIoZciH
 lZmp5ujIBiIMWeU5qkHvg/imb6qa+//cWWpipYXZISP+KbjUf3ev2gAM4i1Q1xzutXnwebo+kNz
 oz73q9aEH5Rqa3tN5hA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXzAeus8NvcSPw
 X/ydzLOEGgbq4RfKCTo/U2dffd/LSZEACZM1ToivZjD11UiTIkPa8ZXpj3Fu7F5M4JGwhZpseBD
 4Ldn/ECbltk6OLtjax8MMoo7GuGKCts=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_014225_298123_774B645F 
X-CRM114-Status: GOOD (  13.23  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The IMSIC firmware node is already available through the global
configuration, so the separate ACPI fwnode pointer duplicates that
state.

Signed-off-by: Shankar C <shankar.c@oss.qualcomm.com>
---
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
