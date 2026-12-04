Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92254606A33B
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 13:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lJKeR9Ka;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r6+XOyY9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K8kLkiv6B2IYkg4UadGOjso3+N71PpeJrs5J/i/RCDo=; b=lJKeR9KaSnnlWU9JSYbe2VtW+t
	VWPqnxF54qd4SC+wU+P2TvnnRyQQUj9maRHFqUzwAjn5GLIE95aqEWkz8lMQUlNlfIpRekiTOj1zj
	p3Am/7B7Qhj1PeFnpMqNFTsizj6jbENr1m3O5ICFOhBy5CGovymE/376W/UXXHjBRiy1NVzJDNuI9
	MLdcxUEWDScXFRrCUW1+m1Lwim0U19PCeLdKzl7tLyvvO6TexaRb8eC1cCjNPSgC8lUjJuPf5OXcs
	K4U0J6M0Pmn6+RVJ5ihUBnXJ6Bb9KEJwqQ1+AnRXwNZCwl5ts/IvPzbYgyhAX+acN6+1uyED3HFg4
	vOFMlvcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTOX-00000000PTb-0Jfv;
	Fri, 04 Dec 2026 13:32:13 +0000
Received: from out-114.mta0.migadu.com ([2001:41d0:1004:224b::72] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTOT-00000000PQg-25Vw
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 13:32:12 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=my9uD77m6GcN68AmjCJD9CZcsoc5E1YQ7e4U/UNpkg0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796391127; v=1; x=1796995927;
 b=r6+XOyY9g+NgID34fQNi55/mBmuiK+3ItL2z17NMvMUsJm3Gy07MEnjXXYIzBBggA085p8KA
 VeQFYj95iw5zPUgQXwn6KnmA8KigyoWf+tqV6FXqIPe0/OaGv29cZHdsWYz2dS4LtBCWXZ9lgzm
 R2Hkxez+eVQ6QjoZ2r3XFl4Y=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id df975fd7877a1d81;
	Fri, 04 Dec 2026 13:32:07 +0000
X-Mizu-Trace-ID: df975fd7877a1d81
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: linux-riscv@lists.infradead.org,
	iommu@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	tomasz.jeznach@linux.dev,
	jgg@ziepe.ca,
	jgg@nvidia.com,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	anup@brainfault.org,
	tglx@kernel.org,
	kevin.tian@intel.com,
	fangyu.yu@linux.alibaba.com,
	nutty.liu@hotmail.com
Subject: [PATCH v8 3/6] genirq/msi: Add msi_msg_set_addr_iova_offset()
Date: Fri,  4 Dec 2026 14:31:03 +0100
Message-ID: <20261204133106.664239-4-andrew.jones@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204133106.664239-1-andrew.jones@linux.dev>
References: <20261204133106.664239-1-andrew.jones@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_053210_850085_70C9E9BA 
X-CRM114-Status: GOOD (  10.99  )
X-Spam-Score: -2.1 (--)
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

IMSIC's MSI targets are mapped into one contiguous IOVA range and only
the base IOVA is cached in the MSI descriptor. Add a variant of
msi_msg_set_addr() that takes the target's offset from that base.

Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
---
 include/linux/msi.h | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/include/linux/msi.h b/include/linux/msi.h
index a4613de11960..2f672a58bed8 100644
--- a/include/linux/msi.h
+++ b/include/linux/msi.h
@@ -303,22 +303,25 @@ static inline void msi_desc_set_iommu_msi_iova(struct msi_desc *desc, u64 msi_io
 }
 
 /**
- * msi_msg_set_addr() - Set MSI address in an MSI message
+ * msi_msg_set_addr_iova_offset() - Set MSI address in an MSI message
  *
- * @desc:	MSI descriptor that may carry an IOVA base address for MSI via @iommu_msi_iova/shift
- * @msg:	Target MSI message to set its address_hi and address_lo
- * @msi_addr:	Physical address to set the MSI message
+ * @desc:		MSI descriptor that may carry an IOVA base address for MSI via
+ *			@iommu_msi_iova/shift
+ * @msg:		Target MSI message to set its address_hi and address_lo
+ * @msi_addr:		Physical address to set the MSI message
+ * @iova_offset:	Offset of the target's page from the IOVA base address in the @desc
  *
  * Notes:
- *  - Override @msi_addr using the IOVA base address in the @desc if @iommu_msi_shift is set
+ *  - Override @msi_addr using the IOVA base address in the @desc plus @iova_offset
+ *    if @iommu_msi_shift is set
  *  - Otherwise, simply set @msi_addr to @msg
  */
-static inline void msi_msg_set_addr(struct msi_desc *desc, struct msi_msg *msg,
-				    phys_addr_t msi_addr)
+static inline void msi_msg_set_addr_iova_offset(struct msi_desc *desc, struct msi_msg *msg,
+						phys_addr_t msi_addr, u64 iova_offset)
 {
 #ifdef CONFIG_IRQ_MSI_IOMMU
 	if (desc->iommu_msi_shift) {
-		u64 msi_iova = desc->iommu_msi_iova << desc->iommu_msi_shift;
+		u64 msi_iova = (desc->iommu_msi_iova << desc->iommu_msi_shift) + iova_offset;
 
 		msg->address_hi = upper_32_bits(msi_iova);
 		msg->address_lo = lower_32_bits(msi_iova) |
@@ -330,6 +333,12 @@ static inline void msi_msg_set_addr(struct msi_desc *desc, struct msi_msg *msg,
 	msg->address_lo = lower_32_bits(msi_addr);
 }
 
+static inline void msi_msg_set_addr(struct msi_desc *desc, struct msi_msg *msg,
+				    phys_addr_t msi_addr)
+{
+	msi_msg_set_addr_iova_offset(desc, msg, msi_addr, 0);
+}
+
 int msi_domain_insert_msi_desc(struct device *dev, unsigned int domid,
 			       struct msi_desc *init_desc);
 /**
-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
