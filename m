Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E187606A698
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 06:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hxDrZf55
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gQGzRjT4aVuC3OTu8ARfi422LXCmARBc4J2BH9AEs0Y=; b=hxDrZf550M3tmH+Ua6+MVU26sc
	bDtuCIwjc3uQ4WlYSlHEG7hc4f4+3Wx1a8DqwOgNXz1lwYzgEKvXB2pHNyxEQAXCHUvs//cwW3nyj
	h6OyY/akq7yRYjr/qvg664l5z4s5ZZj75L4h1OvU4Q9vuUQ7LnrE06SFn+MvjKmqv7hwq4kAqeiQ/
	YrPNzFBpezSBvfIT7L5qaMOpNKMpYdcsEKtfijUIk8Y5/yJzqRZS+AmAg21LybOzKrF+MONUmH1Dk
	s+TEdrTjxUAvqffMp9MnThoFl/2Wq+IeqQ8txipNHO1y3DL3usuZ6/p+GjihQl2DWGIqoboUJSaH3
	6eW5Gnuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczhh-00000006MEU-3mbe;
	Mon, 14 Dec 2026 06:38:33 +0000
Received: from smtp25.cstnet.cn ([159.226.251.25] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczhf-00000006MDo-3AUR
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 06:38:33 +0000
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-05 (Coremail) with SMTP id zQCowAAXsrc3jR9rv409Aw--.1685S13;
	Mon, 14 Dec 2026 14:31:29 +0800 (CST)
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Date: Mon, 14 Dec 2026 14:31:23 +0800
Subject: [PATCH 11/12] mailbox: th1520: add support for Zhihe A210 AP
 mailbox
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-mailbox-th1520-add-a210-v1-11-248d1d2eb083@iscas.ac.cn>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
In-Reply-To: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
To: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.15.0
X-CM-TRANSID: zQCowAAXsrc3jR9rv409Aw--.1685S13
X-Coremail-Antispam: 1UD129KBjvJXoW7tF1furW5GFykCr43uF13XFb_yoW8GFyrpa
	9IvryftFW8XF4agw4vya4jyFnxJF95XrWagwnIgw43Xr9xJry5JFy7KFW0g34kXry3ur12
	q3WDJr1DJFykJ3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUma14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_JF0E3s1l82xGYI
	kIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2
	z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr1j6r
	xdM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s0D
	M2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjx
	v20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1l
	F7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7M4IIrI8v6xkF7I0E8cxan2
	IY04v7MxkF7I0En4kS14v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY
	6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17
	CEb7AF67AKxVW8ZVWrXwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r4j6ryUMIIF
	0xvE2Ix0cI8IcVCY1x0267AKxVW8Jr0_Cr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCw
	CI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsG
	vfC2KfnxnUUI43ZEXa7sRiHUDtUUUUU==
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_223832_176819_569CA5A2 
X-CRM114-Status: UNSURE (   8.64  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, Icenowy Zheng <zhengxingda@iscas.ac.cn>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Zhihe A210 has the same mailbox design with T-Head TH1520, but comes
with only two mailboxes. The second mailbox of A210 is designated for
its C920/C908 application processors which run Linux.

Add support for this mailbox.

Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
---
 drivers/mailbox/mailbox-th1520.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/mailbox/mailbox-th1520.c b/drivers/mailbox/mailbox-th1520.c
index 323790502b424..c0fa2ffd0fe0c 100644
--- a/drivers/mailbox/mailbox-th1520.c
+++ b/drivers/mailbox/mailbox-th1520.c
@@ -45,6 +45,9 @@
 #define TH_1520_MBOX_ICU_CPU2 2 /* 906 */
 #define TH_1520_MBOX_ICU_CPU3 3 /* 910R */
 
+#define A210_MBOX_ICU_AON 0
+#define A210_MBOX_ICU_AP 1
+
 #ifdef CONFIG_PM_SLEEP
 /* store MBOX context across system-wide suspend/resume transitions */
 struct th1520_mbox_context {
@@ -557,8 +560,13 @@ static const struct th1520_mbox_driver_data th1520_c910t_data = {
 	.idx = TH_1520_MBOX_ICU_KERNEL_CPU0,
 };
 
+static const struct th1520_mbox_driver_data a210_ap_data = {
+	.idx = A210_MBOX_ICU_AP,
+};
+
 static const struct of_device_id th1520_mbox_dt_ids[] = {
 	{ .compatible = "thead,th1520-mbox", .data = &th1520_c910t_data },
+	{ .compatible = "zhihe,a210-mbox-ap", .data = &a210_ap_data },
 	{}
 };
 MODULE_DEVICE_TABLE(of, th1520_mbox_dt_ids);

-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
