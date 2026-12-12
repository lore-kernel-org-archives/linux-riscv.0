Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67271606A31D
	for <linux-riscv@archiver.kernel.org>; Sat, 12 Dec 2026 10:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sMMUGfE2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mPNPezsq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Vp97fs8X/V9l76dCL2wQlcwTLXyIG2W5aIvJh8wJq2U=; b=sMMUGfE2iIcVx5HqvhYpF3Rfe/
	PmmnFYWtR+CzmvaFmv98u5l+1q7ZNJdxpgmn+ByyUqFRUH6fRDWq+UZbTRI/xGt9pMKyTjlAzTnUQ
	VS8JuIYBfYkrtXLPbu50/lP1LTQnnLFOKXoCXH5ckl2o/J/PbSERIGPU6yD5OoCC12M/14Uixjts6
	zdQCXWpfl39jBnpAYxatcEhzE7OX7KPBdhalQqbAHGUqXSEPVpC9Y/xGbMPbW6MMTln/qIepMNmsl
	J1EjfDhMAtlR9Z9bO1AkYX54koAVAG7BqQTg5wOPxgDF02sKHRJMt9aonKToq4PqjKh6vK8K+CnHW
	IQdO7Xpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKkr-00000002u2P-0zCl;
	Sat, 12 Dec 2026 10:55:05 +0000
Received: from m16.mail.163.com ([220.197.31.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKkn-00000002u1l-3Shw
	for linux-riscv@lists.infradead.org;
	Sat, 12 Dec 2026 10:55:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ao
	QhBoR9f85NUnv3DFTBCd/jhGbgfsuRuLgU7+kHCAI=; b=mPNPezsq4FKZAfPdAa
	PzftFZlXWxzZxJOTjJqeD2BxfZZqGP4VVqWW7ZALos1Yrmcuj1JSd6Gh4sIS3L5u
	vEwURA9gn2pD53i49ZFcmXpEJbnN7aTHimPdnsZctLs9ffC9GnIJIMsq9VlMST24
	+kbhjLmMkY20B6ja/2NyPSN1w=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgD3XzMAKB1rQ7LmKg--.50894S2;
	Sat, 12 Dec 2026 18:54:57 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Conor Dooley <conor.dooley@microchip.com>,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>
Cc: linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] soc: microchip: mpfs-sys-controller: remove extra of_node_put() in mpfs_sys_controller_get()
Date: Sat, 12 Dec 2026 18:54:56 +0800
Message-ID: <20261212105456.82980-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PSgvCgD3XzMAKB1rQ7LmKg--.50894S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF47Zw4kXw4fuFWUXF1fZwb_yoW8Gr17pF
	WUGrWayFy8KF45CF1v9348CFWYv3ZFyF4q9a97JF1xC3WfW34DAryav3yrWFyDArWfWw13
	Zr4UAw1xG3ZrZrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jgcTPUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC2wEsv2sdKAHgcwAA3F
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_025502_395768_D1056119 
X-CRM114-Status: UNSURE (   7.35  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mpfs_sys_controller_get() calls of_node_put(dev->parent->of_node) after
of_match_node(). Neither dev->parent->of_node nor of_match_node() takes
a reference on the parent node, so this drops a reference owned by the
parent device and can lead to a refcount underflow and use-after-free.

Drop the extra of_node_put() call.

LLM assistance was used for code review.
Runtime testing was not performed due to lack of the required hardware.

Fixes: d0054a470c33 ("soc: add microchip polarfire soc system controller")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/soc/microchip/mpfs-sys-controller.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/soc/microchip/mpfs-sys-controller.c b/drivers/soc/microchip/mpfs-sys-controller.c
index ef27e1083..eebb42929 100644
--- a/drivers/soc/microchip/mpfs-sys-controller.c
+++ b/drivers/soc/microchip/mpfs-sys-controller.c
@@ -241,7 +241,6 @@ struct mpfs_sys_controller *mpfs_sys_controller_get(struct device *dev)
 		goto err_no_device;
 
 	match = of_match_node(mpfs_sys_controller_of_match,  dev->parent->of_node);
-	of_node_put(dev->parent->of_node);
 	if (!match)
 		goto err_no_device;
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
