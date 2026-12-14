Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28A6606A6A2
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 06:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RbhVZufS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:MIME-Version:Message-Id:Date:Subject
	:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wy3ZcVqKUDAO/upVxw6FGkdglYAAnUrLBv1NIy6uBIY=; b=RbhVZufSotMDaeWabXJmdiG453
	hD18tK1KHfkPAMWLE1IonaYQPKIOMvpM+tXru9V0cl2DSHrCN0BVMIQ/kXn8PRngWAGcqAox7irjX
	2PFzcMb98D17C3TiX3nHTwAH3qs64AQDy+Vc+wdq4yk4VCrFKrhUDFSUZN5L1THVeL54BWwnPm+YK
	zAwM9Iio4QSEaMfgzQA0H3d4gs0nBbQpxtvn8BYT3D472CShrBoo6mG4KTFacCnleoa7juy4goBmZ
	GeeXUg/e+HSy7Q6rEoSW1AEpy3BlR8NSzhoYi2CLZz/WGwvn/M60/uTd6D/PY1H4U0SoOGCMW6AIt
	ulDY9poQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczb5-00000006KOx-2aor;
	Mon, 14 Dec 2026 06:31:43 +0000
Received: from smtp25.cstnet.cn ([159.226.251.25] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczax-00000006KJn-3S8A
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 06:31:40 +0000
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-05 (Coremail) with SMTP id zQCowAAXsrc3jR9rv409Aw--.1685S2;
	Mon, 14 Dec 2026 14:31:20 +0800 (CST)
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Subject: [PATCH 00/12] mailbox: th1520: add support for Zhihe A210
Date: Mon, 14 Dec 2026 14:31:12 +0800
Message-Id: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTtJZ6QGvIpx0dJBhiiYFg0J4
 e4UWL7F/wskiSoJ7sUCUf6adBwy6FJA07nhJaghG9jwjZhK/Dh9+3HGqSPLBl0I6JgMXuuK27K
 27K2HXH+jtDof58fzdPr5Xppp38G6bi4htwl7AAAA
X-Change-ID: 20261214-mailbox-th1520-add-a210-3982f4952b5b
To: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.15.0
X-CM-TRANSID: zQCowAAXsrc3jR9rv409Aw--.1685S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uF1rZw43AF1xZF4UGF45KFg_yoW8Zw48pa
	9xKrWfXFZ5JFy3WrnFvr10yrykWF95X3s8Xw43KwnFy3s0qF15JryfKa1F9r97GF1Sqr17
	A3ZYyr98Gw12yaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9F14x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4U
	JVWxJr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7M4IIrI8v6xkF7I0E
	8cxan2IY04v7MxkF7I0En4kS14v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFV
	Cjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWl
	x4CE17CEb7AF67AKxVW8ZVWrXwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r
	1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcS
	sGvfC2KfnxnUUI43ZEXa7sRidbbtUUUUU==
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_223136_336127_8DD53ACE 
X-CRM114-Status: UNSURE (   7.88  )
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

Zhihe A210 uses the same mailbox IP with T-Head TH1520, but with
a different mailbox number and different arrangement.

Add support for it to the mailbox-th1520 driver. Many things are
de-hardcoded from this driver in this process, and support for protocols
bypassing ACK interrupts is added for ARM SCMI support.

I have communicated with Han Gao, and we agreed that this patchset would
deprecate his driver at [1].

The first binding patch is previously sent at [2]. Its commit message is
changed to add a TH1520 user manual link.

[1] https://patch.msgid.link/20261121-a210-scmi-v4-3-4a795a0a9fc9@iscas.ac.cn
[2] https://patch.msgid.link/20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn

Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
---
Icenowy Zheng (12):
      dt-bindings: mailbox: th1520: add compatibles for other mboxes
      dt-bindings: mailbox: th1520: add a cell for channel flags
      dt-bindings: mailbox: th1520: add definitions for channel ACK poll flags
      dt-bindings: mailbox: th1520: add compatibles for Zhihe A210 mailboxes
      mailbox: th1520: remove the hardcoded 0x4000 offset
      mailbox: th1520: de-hardcode the current mailbox ID
      mailbox: th1520: acquiring remote ACK polling info from flags
      mailbox: th1520: add support for client-side ACK
      mailbox: th1520: properly handle sending NULL message
      mailbox: th1520: drop th1520_mbox_icu_cpu_id enum
      mailbox: th1520: add support for Zhihe A210 AP mailbox
      riscv: dts: thead: th1520: adapt new mailbox binding

 .../bindings/mailbox/thead,th1520-mbox.yaml        |  19 ++-
 arch/riscv/boot/dts/thead/th1520.dtsi              |   5 +-
 drivers/mailbox/mailbox-th1520.c                   | 170 +++++++++++++--------
 include/dt-bindings/mailbox/thead,th1520-mbox.h    |  17 +++
 4 files changed, 144 insertions(+), 67 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261214-mailbox-th1520-add-a210-3982f4952b5b

Best regards,
--  
Icenowy Zheng <zhengxingda@iscas.ac.cn>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
