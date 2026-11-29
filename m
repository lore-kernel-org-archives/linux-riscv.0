Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31CE606A323
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 03:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QiWv+b7j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXgBFfI/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=beRkWXwpGfdmtXtsvkpaxR6/hoe6xC8vob+sQ2Ntxys=; b=QiWv+b7jhIPqebRBAemWQw8Tkr
	tSz+mCc6wCUeLPxI2Ns9d05XcLmfZiJ6PFk/izI0uS4RqEfqzM6sE1kBVtSpapf5AvuCxHtCZdlc+
	QL84lwWj794wy9tjyYuOGq5nXV+3zIaAJmPujsOn/7iXiR3LTaajYxHhXlfM4Q2T+ADtpVqilkQJ9
	KA05EOn/e1saFpLqZVddIlttR23sYFFlymzSdVmSvf6nGzTgTVhLn/2V/KzAM6toJHO9NHzILwDd6
	PjUA2Z6lKkaNoN1VsctaDJK4F8PrMvW7TldGp349Ap6i01/BBkLpt6M8y4NwRlT/9A6xMCMQ4MxtR
	Jt8EjXew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVYt-00000001X11-3OIT;
	Sun, 29 Nov 2026 03:26:47 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVYp-00000001X0a-1vMX
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 03:26:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4BCB060E93;
	Sun, 29 Nov 2026 03:26:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 728EF1F000C1;
	Sun, 29 Nov 2026 03:26:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795922802;
	bh=RrUxRvwdtFP61DaaQHMC7qqTtMMujpjX5ImBEhymNzc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IXgBFfI/DWZZY5wWLoQ/vr4cYO4GCQ/7t4FxLqfye0mDotL8sM+7wE06fHdIwkN/C
	 ZrDVeKBU2uot2yJ6pUAtasStcAlVgqMoGw+Q1u/ox/vjEPVwm/FNobyjfKHCenOP2o
	 tbyyqCQDnmA2y5RgElH21CLmSVY349oMT8lVEzRojUBFbF9IXFgy3jMR3aRzuHHyE1
	 6DGwlyCgQbLeBKr8hbktwkttnaEunuriRvHRXPdFYYqVFBnk7iOiJcZR+rLGfnyKSB
	 eXycXHuxl+8ZV9+KTYlYaS1t+oOjiQUuqHANsfdiS9N853/f9DdziMqaA+atPYuM4Q
	 Td+6H0No0uWGQ==
From: "GUO Ren (XuanTie)" <guoren@kernel.org>
Date: Sun, 29 Nov 2026 03:25:21 +0000
Subject: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
In-Reply-To: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@outlook.com>, 
 Inochi Amaoto <inochiama@gmail.com>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Chen Wang <chen.wang@linux.dev>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-csky@vger.kernel.org, 
 "GUO Ren (XuanTie)" <guoren@kernel.org>
X-Mailer: b4 0.16.0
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

Add the "csky,c900-aclint-sswi" compatible for the XuanTie C9XX SSWI
device. The "thead,c900-aclint-sswi" compatible is deprecated.

Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
---
 .../bindings/interrupt-controller/thead,c900-aclint-sswi.yaml         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
index 0b34ed5b4639..edaf3af49912 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
@@ -18,13 +18,15 @@ description:
 
   Following variants of the SSWI ACLINT supported, using dedicated
   compatible string
-  - THEAD C900
+  - THEAD C900 (deprecated)
   - MIPS P8700
+  - C-SKY C900
 
 properties:
   compatible:
     oneOf:
       - enum:
+          - csky,c900-aclint-sswi
           - mips,p8700-aclint-sswi
           - spacemit,k3-aclint-sswi
       - items:

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
