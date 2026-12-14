Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097ED606A32D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 06:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YU3YB0O0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YC9/kHrNilC6NWF03NM2EuIa2PzEK88lKx0vfuata4s=; b=YU3YB0O0aWNJ9KU+LQ0J6089s/
	idvyHOmRSWBxNiRtlHBCGQvMGGupGRMfadUTxA4Awr0JuNoWBulg71ODipS+cTjEa9V8eYnDeRT0D
	JiGlwQEDHm7y4F8FFKujc31FWE8U3IZ7eKAkDKie3Fbr+e7NEpqMbrlzTQ7Elfr5RpdhrthIV/SHR
	y+GINH/wYYltaudDHt1TRg4EUxfu6N9txUIC2gkvEb22lgE0LmgOZQUzXVfBVLKrRyuT0z3IHVxBZ
	rnMXMhkii7XuTIlhR7AwVDz03sWOCBjitT5+GSPeGQQvVeMf6xX6jcxYU4mbmLbvqOIYEQXCj+FM8
	TtLq+NrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczb5-00000006KP2-308G;
	Mon, 14 Dec 2026 06:31:43 +0000
Received: from smtp25.cstnet.cn ([159.226.251.25] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczax-00000006KJy-3SGl
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 06:31:40 +0000
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-05 (Coremail) with SMTP id zQCowAAXsrc3jR9rv409Aw--.1685S10;
	Mon, 14 Dec 2026 14:31:27 +0800 (CST)
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Date: Mon, 14 Dec 2026 14:31:20 +0800
Subject: [PATCH 08/12] mailbox: th1520: add support for client-side ACK
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-mailbox-th1520-add-a210-v1-8-248d1d2eb083@iscas.ac.cn>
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
X-CM-TRANSID: zQCowAAXsrc3jR9rv409Aw--.1685S10
X-Coremail-Antispam: 1UD129KBjvJXoWxXw1fur13trW5ZF4DuryDKFg_yoW5ZrW3pa
	y3AFySqFW5J3ZrWrs8Zw13trs5C3s3tay2q3ZIkrWfXwnxGr98uFy7Aa1v9r18GryavFW2
	gws8XF47GF4DtFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
	CEb7AF67AKxVW8ZVWrXwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF
	0xvE2Ix0cI8IcVCY1x0267AKxVW8Jr0_Cr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCw
	CI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsG
	vfC2KfnxnUUI43ZEXa7sRiHUDtUUUUU==
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_223136_337393_49DA24DA 
X-CRM114-Status: GOOD (  13.73  )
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

Some upper-level protocols contain their own ACK and don't send back ACK
interrupts.

Add support for client-side ACK handling using the LOCAL_POLL_ACK flag
bit.

Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
---
 drivers/mailbox/mailbox-th1520.c | 41 ++++++++++++++++++++++++++--------------
 1 file changed, 27 insertions(+), 14 deletions(-)

diff --git a/drivers/mailbox/mailbox-th1520.c b/drivers/mailbox/mailbox-th1520.c
index 7df1b78252b54..78b9ff81c4a8d 100644
--- a/drivers/mailbox/mailbox-th1520.c
+++ b/drivers/mailbox/mailbox-th1520.c
@@ -222,6 +222,8 @@ static irqreturn_t th1520_mbox_isr(int irq, void *p)
 	u32 sta, dat[TH_1520_MBOX_DATA_INFO_NUM];
 	u32 ack_magic = TH_1520_MBOX_ACK_MAGIC;
 	u32 info0_data, info7_data;
+	bool incoming = true;
+	bool handled = false;
 
 	sta = th1520_mbox_read(priv, TH_1520_MBOX_STA);
 	if (!(sta & BIT(mapbit)))
@@ -230,9 +232,13 @@ static irqreturn_t th1520_mbox_isr(int irq, void *p)
 	/* clear chan irq bit in STA register */
 	th1520_mbox_rmw(priv, TH_1520_MBOX_CLR, BIT(mapbit), 0);
 
-	/* info0 is the protocol word, should not be zero! */
-	info0_data = th1520_mbox_chan_read(cp, TH_1520_MBOX_INFO0, false);
-	if (info0_data) {
+	if (chan->txdone_method == MBOX_TXDONE_BY_IRQ) {
+		/* info0 is the protocol word, should not be zero! */
+		info0_data = th1520_mbox_chan_read(cp, TH_1520_MBOX_INFO0, false);
+		incoming = info0_data != 0;
+	}
+
+	if (incoming) {
 		/* read info0~info6 data */
 		th1520_mbox_chan_rd_data(cp, dat, false);
 
@@ -248,22 +254,25 @@ static irqreturn_t th1520_mbox_isr(int irq, void *p)
 
 		/* transfer the data to client */
 		mbox_chan_received_data(chan, (void *)dat);
+
+		handled = true;
 	}
 
-	/* info7 magic value mean the real ack signal, not generate bit7 */
-	info7_data = th1520_mbox_chan_read(cp, TH_1520_MBOX_INFO7, false);
-	if (info7_data == TH_1520_MBOX_ACK_MAGIC) {
-		/* clear local info7 */
-		th1520_mbox_chan_write(cp, 0x0, TH_1520_MBOX_INFO7, false);
+	if (chan->txdone_method == MBOX_TXDONE_BY_IRQ) {
+		/* info7 magic value mean the real ack signal, not generate bit7 */
+		info7_data = th1520_mbox_chan_read(cp, TH_1520_MBOX_INFO7, false);
+		if (info7_data == TH_1520_MBOX_ACK_MAGIC) {
+			/* clear local info7 */
+			th1520_mbox_chan_write(cp, 0x0, TH_1520_MBOX_INFO7, false);
 
-		/* notify framework the last TX has completed */
-		mbox_chan_txdone(chan, 0);
-	}
+			/* notify framework the last TX has completed */
+			mbox_chan_txdone(chan, 0);
 
-	if (!info0_data && !info7_data)
-		return IRQ_NONE;
+			handled = true;
+		}
+	}
 
-	return IRQ_HANDLED;
+	return handled ? IRQ_HANDLED : IRQ_NONE;
 }
 
 static int th1520_mbox_send_data(struct mbox_chan *chan, void *data)
@@ -388,6 +397,10 @@ static struct mbox_chan *th1520_mbox_xlate(struct mbox_controller *mbox,
 		flags = sp->args[1];
 
 		con_priv->remote_polls_ack = !!(flags & TH1520_MBOX_REMOTE_POLL_ACK);
+
+		/* TODO: implement poll for non-knows_txdone clients */
+		if (flags & TH1520_MBOX_LOCAL_POLL_ACK)
+			chan->txdone_method = MBOX_TXDONE_BY_ACK;
 	} else {
 		/* Handle legacy device trees for TH1520 */
 		switch (chan_id) {

-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
