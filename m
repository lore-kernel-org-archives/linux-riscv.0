Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1B8606A32C
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 09:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LmJGA62D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:Message-Id:MIME-Version:Subject:Date
	:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QsLqMtfyOwXVOjO1OKvEHzOBXeBqGx5D9SpyBSazrJ4=; b=LmJGA62DVit1lgWGN5FmWDCEDN
	yt1ICuTKl1+iMoL143nrELCP/O/NHjFnkhwCbSgDzaIFdJ5fPc5O8px2iyJ/JPcUSHFSl8fl3gz+2
	xn0WnLI3pMmRaskfJ069PoD905Rky/Ei9apea3FH70I534jb6a77l5G36k+DD2SgyijdxZaF/LBLl
	I9oYqeQ0/QIJvzuesLn2sd9Rzab8Zf4zMQ6iPWiUHikOWSxcPiotm4h6vcpANxWnL01uqorgm+ifu
	wmrKvrTZrJWOO0bwZFxVpquLthtUvGrOJE6VOgNruV1gilHRma85oQtd0BAxU1nV3txzirT4H7jcG
	r8QSqiuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPeQ-0000000HNDT-0a6H;
	Fri, 04 Dec 2026 09:32:22 +0000
Received: from smtp81.cstnet.cn ([159.226.251.81] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPeI-0000000HNCD-2O1g
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 09:32:21 +0000
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.103.171])
	by APP-03 (Coremail) with SMTP id rQCowAA3RpeViBJrc0lcAg--.676S2;
	Fri, 04 Dec 2026 17:32:07 +0800 (CST)
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Date: Fri, 04 Dec 2026 17:32:03 +0800
Subject: [PATCH] dt-bindings: mailbox: th1520: add compatibles for other
 mboxes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNywrCMBCF4Vcps3YgEy8VX0W6SNpJM4KJZKIUS
 t/dWJffWfxnBeUirHDrVij8EZWcGujQwRhdmhllagZr7IWsOWGNdLYGnz4v6CVNkmbMNXLZJ1b
 s6dizIxeuHKBlXoWDLPvFffhb3/7BY/11Ydu+h94F2YQAAAA=
X-Change-ID: 20261204-th1520-mbox-binding-other-mboxes-7137ea1af8ef
To: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michal Wilczynski <m.wilczynski@samsung.com>
X-Mailer: b4 0.15.0
X-CM-TRANSID: rQCowAA3RpeViBJrc0lcAg--.676S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Kw45WFykGw45Xry7tr48Crg_yoW8XFWkp3
	y2kFW8tF4kXFnxuwnrtF1fCF42qFZ5ZFZ0kwn8KasrJr90gFyfX3yakFn0gF95XFyFqFWa
	yanYgr15CFn2y3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Y14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gc
	CE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E
	2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJV
	W8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v4I1lFIxGxcIEc7CjxVA2
	Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2
	zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF
	4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWU
	CwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCT
	nIWIevJa73UjIFyTuYvjfUonmRUUUUU
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_013216_194056_1586E13D 
X-CRM114-Status: UNSURE (   7.67  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.2 (----)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: devicetree@vger.kernel.org, Han Gao <gaohan@iscas.ac.cn>, linux-kernel@vger.kernel.org, Icenowy Zheng <zhengxingda@iscas.ac.cn>, linux-riscv@lists.infradead.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The TH1520 mailbox has a weird design: for the Nth mailbox, the overall
interrupt control registers is in the Nth 4K page, and the other 4K
pages are 3 individual channels, so mailboxes with different ID behave
differently.

As the user manual assigned names for all individual mailboxes, add
compatible strings for the previously unsupported mailbox with their
name at the end of the compatible string. The currently supported first
mailbox, called C910T, has its compatible string kept unchanged for
compatibility.

Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
---
 Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
index 0971fb97896ef..2d548abe8fd6f 100644
--- a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
+++ b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
@@ -17,7 +17,11 @@ maintainers:
 
 properties:
   compatible:
-    const: thead,th1520-mbox
+    enum:
+      - thead,th1520-mbox # C910T
+      - thead,th1520-mbox-e902
+      - thead,th1520-mbox-c906
+      - thead,th1520-mbox-c910r
 
   clocks:
     items:

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261204-th1520-mbox-binding-other-mboxes-7137ea1af8ef

Best regards,
--  
Icenowy Zheng <zhengxingda@iscas.ac.cn>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
