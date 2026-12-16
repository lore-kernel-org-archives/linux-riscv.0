Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF65606A332
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 17:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eBeAUhOo;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EqVJZ6+J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vTPY5EMpvNAklrLthZKcPICCE6sNPagnnNS1Bp8zyI4=; b=eBeAUhOoP0EJrKUmIM7tJd4XGT
	lFc6zSrxlqWSnlH+GRdmKHaFY7b85yRnA5uZ6jqYb+rMJ8ZP7r/8ZJe83Q/330HQ9PuEIBPF1x9H/
	r64bVzzswZn4vn0ogyYMvvOPnzZspGugDk75NtPYaPUoQ++tdYUzvMuQRE7UI8QsmJBci05JZGoua
	5xr/JxFNHbelC3v49uNJF7m3xkQnZ74TMRvjGrzL8iYoX5mrVV8kHdIc0EWlN7oU1JIaMtNlc52tu
	5eceXGN1mmDJoC6Pj/jB4vToxi8UPODb+NIV1JwUSoWzwxqaytfNokM4cdCydzcsU0FenQtvn4+qe
	kh6wyQ6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsM5-0000000EWKi-2nkE;
	Wed, 16 Dec 2026 16:59:53 +0000
Received: from out-242.mta0.migadu.com ([2001:41d0:1004:224b::f2] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsM2-0000000EWIA-46IH
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 16:59:52 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=mh4iP8nlEkBVXTJj0O7qyxdM/XwySiu3Gcsq4ydGnvI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440388; v=1; x=1798045188;
 b=EqVJZ6+JIhGvGv5akJj0q0hxZqhPuKw8QCt7Z4Cfs7lY8BFwPjpozOdHAmefUfj5+8YaAtK5
 ZYIt6q2kj0KDLTyA6swKgAeA4co8MAkvnGvGkHgIO7DAD8rdSQtufwwwL9NQWCebzF22kJ4ksGN
 4QW23oT+QyCzn5+lRtU4B5x0=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id b2033c9abaf9c963;
	Wed, 16 Dec 2026 16:59:48 +0000
X-Mizu-Trace-ID: b2033c9abaf9c963
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Thu, 17 Dec 2026 00:58:43 +0800
Subject: [PATCH v2 1/4] dt-bindings: gpio: dw-apb: Add Canaan K230
 compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-zehuang-k230-b4-gpio-v2-1-e12d4ad43fe9@linux.dev>
References: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
In-Reply-To: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Conor Dooley <conor@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Hoan Tran <hoan@os.amperecomputing.com>, Conor Dooley <conor+dt@kernel.org>, 
 Serge Semin <fancer.lancer@gmail.com>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440336; l=951;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=mh4iP8nlEkBVXTJj0O7qyxdM/XwySiu3Gcsq4ydGnvI=;
 b=ttO72bVh8i1cn291gtjcp80vutyrXSoUfbxlClKkQSRlB7eFoQfIXcaEUqw5gDLiJSbjnGgcu
 HdEpWV76FbdAsP1JGpgNZFjeb5c2bwbRV93X43cWW5LRXCYS7Uw9Xwy
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_085951_239320_97CC562D 
X-CRM114-Status: UNSURE (   6.41  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Identify the DesignWare APB GPIO integration on the Canaan K230.
Keep snps,dw-apb-gpio as the fallback for the existing driver.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml b/Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml
index 55069533f6d9..a93d1b9ae1a6 100644
--- a/Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml
+++ b/Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml
@@ -20,7 +20,12 @@ properties:
     pattern: "^gpio@[0-9a-f]+$"
 
   compatible:
-    const: snps,dw-apb-gpio
+    oneOf:
+      - const: snps,dw-apb-gpio
+      - items:
+          - enum:
+              - canaan,k230-gpio
+          - const: snps,dw-apb-gpio
 
   "#address-cells":
     const: 1

-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
