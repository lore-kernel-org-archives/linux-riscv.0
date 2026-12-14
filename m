Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259FC606A6B3
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 06:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZIaeed9x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=625ZnqXiGGxrxuZgKK3Xnl7kQNtU8gRR8GWwolyxQRk=; b=ZIaeed9xat0iMukVii+uYwzCK/
	0xVzpBggBqi3ZbZlV/zudLk0amplgm8cmXAQ4F4RiUY89KsXCPKKHX6VczaawdpZNNUK95g8T3l/F
	GA5NEbNl8d0hV4KrwIN7et/2Zxitcd77AXsctweAmMY0A1xAIRLVs/1Zb+hBo/Tr3HxfnFxtVjIfD
	5hNy1vCcTQ7/eUUDQ8vk8/wVh8TioK3ljonxwgBYL0DI8pQke+0WRu/xsFydimrh86hvEgUoZuMBj
	lkXwcDsnBG4Un01jRpk8IEHG31F69mKN+T48a6HMUUl08gbU+3XlX1Y1i7znAawtAFuK1NLS6kwFX
	R7rX1aig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczb5-00000006KP8-3Xis;
	Mon, 14 Dec 2026 06:31:43 +0000
Received: from smtp25.cstnet.cn ([159.226.251.25] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczax-00000006KJt-3Sgg
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 06:31:41 +0000
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-05 (Coremail) with SMTP id zQCowAAXsrc3jR9rv409Aw--.1685S9;
	Mon, 14 Dec 2026 14:31:26 +0800 (CST)
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Date: Mon, 14 Dec 2026 14:31:19 +0800
Subject: [PATCH 07/12] mailbox: th1520: acquiring remote ACK polling info
 from flags
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-mailbox-th1520-add-a210-v1-7-248d1d2eb083@iscas.ac.cn>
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
X-CM-TRANSID: zQCowAAXsrc3jR9rv409Aw--.1685S9
X-Coremail-Antispam: 1UD129KBjvJXoWxXw1DJw1fuw1UtryrZry3XFb_yoW5CF18pF
	4ayFWSqFWrXF13WFn3Aw1akrW5ArZ5KasFq3Waka17J3sIqr98Gr1kJ3WY9r95Jr1S9r1a
	v3W5XF1UCF1DXF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmS14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_JF0E3s1l82xGYI
	kIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2
	z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr1j6r
	xdM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq
	3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7
	IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4U
	M4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628vn2
	kIc2xKxwCY1x0262kKe7AKxVW8ZVWrXwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkE
	bVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67
	AF67kF1VAFwI0_GFv_WrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI
	42IY6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF
	4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBI
	daVFxhVjvjDU0xZFpf9x0pRQJ5wUUUUU=
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_223136_372198_088810CF 
X-CRM114-Status: GOOD (  15.07  )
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

Now the device tree could encode the remote ACK polling status in
mailbox channel flags, add support for parsing this.

When the flags doesn't exist, fallback to hardcoded channels for
compatibility.

Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
---
 drivers/mailbox/mailbox-th1520.c | 43 +++++++++++++++++++++++++++++++---------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/drivers/mailbox/mailbox-th1520.c b/drivers/mailbox/mailbox-th1520.c
index 2bd45234d0bfa..7df1b78252b54 100644
--- a/drivers/mailbox/mailbox-th1520.c
+++ b/drivers/mailbox/mailbox-th1520.c
@@ -13,6 +13,8 @@
 #include <linux/platform_device.h>
 #include <linux/slab.h>
 
+#include <dt-bindings/mailbox/thead,th1520-mbox.h>
+
 /* Status Register */
 #define TH_1520_MBOX_STA 0x0
 #define TH_1520_MBOX_CLR 0x4
@@ -62,6 +64,7 @@ struct th1520_mbox_con_priv {
 	void __iomem *comm_remote_base;
 	char irq_desc[TH_1520_MBOX_CHAN_NAME_SIZE];
 	struct mbox_chan *chan;
+	bool remote_polls_ack;
 };
 
 struct th1520_mbox_priv {
@@ -239,8 +242,7 @@ static irqreturn_t th1520_mbox_isr(int irq, void *p)
 		/* notify remote cpu */
 		th1520_mbox_chan_wr_ack(cp, &ack_magic, true);
 		/* CPU1 902/906 use polling mode to monitor info7 */
-		if (cp->idx != TH_1520_MBOX_ICU_CPU1 &&
-		    cp->idx != TH_1520_MBOX_ICU_CPU2)
+		if (!cp->remote_polls_ack)
 			th1520_mbox_chan_rmw(cp, TH_1520_MBOX_GEN,
 					     TH_1520_MBOX_GEN_TX_ACK, 0, true);
 
@@ -356,27 +358,50 @@ static struct mbox_chan *th1520_mbox_xlate(struct mbox_controller *mbox,
 					   const struct of_phandle_args *sp)
 {
 	struct th1520_mbox_priv *priv = to_th1520_mbox_priv(mbox);
-	u32 chan;
+	struct th1520_mbox_con_priv *con_priv;
+	struct mbox_chan *chan;
+	u32 chan_id;
+	u32 flags;
 
-	if (sp->args_count != 1) {
+	if (sp->args_count != 1 && sp->args_count != 2) {
 		dev_err(mbox->dev, "Invalid argument count %d\n",
 			sp->args_count);
 		return ERR_PTR(-EINVAL);
 	}
 
-	chan = sp->args[0]; /* comm remote channel */
+	chan_id = sp->args[0]; /* comm remote channel */
 
-	if (chan >= mbox->num_chans) {
-		dev_err(mbox->dev, "Not supported channel number: %d\n", chan);
+	if (chan_id >= mbox->num_chans) {
+		dev_err(mbox->dev, "Not supported channel number: %u\n", chan_id);
 		return ERR_PTR(-EINVAL);
 	}
 
-	if (chan == priv->data->idx) {
+	if (chan_id == priv->data->idx) {
 		dev_err(mbox->dev, "Cannot communicate with yourself\n");
 		return ERR_PTR(-EINVAL);
 	}
 
-	return &mbox->chans[chan];
+	chan = &mbox->chans[chan_id];
+	con_priv = chan->con_priv;
+
+	if (sp->args_count == 2) {
+		flags = sp->args[1];
+
+		con_priv->remote_polls_ack = !!(flags & TH1520_MBOX_REMOTE_POLL_ACK);
+	} else {
+		/* Handle legacy device trees for TH1520 */
+		switch (chan_id) {
+		case TH_1520_MBOX_ICU_CPU1:
+		case TH_1520_MBOX_ICU_CPU2:
+			con_priv->remote_polls_ack = true;
+			break;
+		default:
+			con_priv->remote_polls_ack = false;
+			break;
+		}
+	}
+
+	return chan;
 }
 
 static void __iomem *th1520_map_mmio(struct platform_device *pdev,

-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
