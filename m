Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D4E606A333
	for <linux-riscv@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JnjJIjeN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMcljc/X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=70gW0bRFjsP6I29+cYmXbCh9tHKTdwuOT61FvShw7P4=; b=JnjJIjeNrTBCi1bALCUNFLQBs/
	j0P5d0cUkpA2cC4kMbpU2f5Rd7xhlWPtS/n+r3cKowsI5nNMH+VjvPWlvZTWeNn+g/Tw+s80O9vgx
	6UBz8GjJJyweaUVEGcF+vOckNpSuisI5W4XMluKHXTN8V4AiX91jF7rnTBcNjIwAjzl5qFlbGVGbf
	/gq2DK4qyWp1C2HfxnvqLAx2dAJ/16lm+4+a6074QH+deOoWc0xwDvtjSYwe+Jbywu4ZNnk2zRckd
	Gdt0N0AsBV+jTB1tX3y9DIwrjBqcy/MwLtKXXbusJBkQO3oD2YNnr45ndcYgRAAnVL1vU7rYqOtBU
	gq8xWWSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLv-00000003mDq-3R1p;
	Sun, 06 Dec 2026 16:44:43 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLp-00000003lwY-1pgy
	for linux-riscv@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 027A4447A6;
	Sun,  6 Dec 2026 16:44:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796575476;
	b=kq5RyqcKbUxWdOasFOxjFOAPehe+UVOKIsXVw0QhvD/XNI6CKyxYqZ6Vo8B8jFAb3jpJ
	 4XT4a93MBr+5xZ5m8OMwBn4l66oiB/LOuB21msZlL2N6Plin0uVgkH10Lik3prxExtraE
	 MI7Tkh3lChmvh0M+rotphmHQgb44NGwtElPhLKCnI2SV5ke/6iYnAC9SjNveHFJ7UhoDy
	 WkZvJVDLgVCg/GmOU17gRsT+OB6DyrNrlNrfA8gS5Bov0T1aoaBDL+OX/2Jg5PwCXreqd
	 YYai7kZJOsJEC61IHf5KupM0ABgINYpMwAwGgYfWLn3cdmiYQT/v7np0GlV+22BS48A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796575476;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7O/57jAdVgcmiR/QL46QVvSwHVSKNlJ5cPjUSBHMvh0=;
	b=HfzuZs+FYcD89PeyDof96QmTqzMTjLDk5aAK+V4FIa9V5CEB1BGKHk/faMaw3AgPEble
	 33re7S3iuPODLF/f1AnHlYIGAIXoDUV1r0A3mkoo1q0iWpoMYkRDJOTV2d5MuGi5f1m0X
	 YuM6C0hWFhU0lTZtg4Y55GU15s3ChQGmACW92nOANKDzrrgqYx/MlZHsq48n4ln3QBAkP
	 JMrub/Vnj3tcQhQwyf4aQdvtsTvQZyhRgIrfr7Swvzb59BEIZSKkSxhchkunKEP+91B65
	 J3ewuI39LmwxzHqPZ3B4Io3V5G5HUJtpzS7TTK4rC2fy172LutvGShHBoONdSn1mKXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9F8CE1F0092B;
	Sun,  6 Dec 2026 16:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796575476;
	bh=7O/57jAdVgcmiR/QL46QVvSwHVSKNlJ5cPjUSBHMvh0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LMcljc/XoA2tc2LLK4MP5zu8bliv003lpvea75ZQYbD6Jc1ds8hgLk2oIrBOZ+L/R
	 +6zbeR2p62jOklCWinM6f8SKeMbCwivSAeTEA0rzo4Nqh9Phz+Zil9ZgLdqGgPQcLN
	 opTTQsBD+YK3YQ+G7m2DvE4H615M84FAHwhe7gnLgRwIoxKdMTv9L2zt6UffQvIymJ
	 JxegFyiFzTPVrkimI4sutEwVu9fbi4ZxHNlI1b5ediEKahJdGUHjDw8UUZnoPSjP88
	 IWsMHfp7fFqHVhYhx9axO2Qm0j/HAqDGLqlhidzhO/2ECp4zt75+yX5GS4XTuKZjnO
	 lU/2GUbeG0JtA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2641C50807;
	Sun,  6 Dec 2026 16:44:35 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 07 Dec 2026 00:44:21 +0800
Subject: [PATCH 2/4] dt-bindings: interrupt-controller:
 thead,c900-aclint-sswi: Add T-HEAD TH1520
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-th1520-aclint-v1-2-44c738580a61@iscas.ac.cn>
References: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
In-Reply-To: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@outlook.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Han Gao <rabenda.cn@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796575473; l=1017;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=LQjl2mj6bZk+By1NF8i9Q0ZHWzTLDWO72jrLWpM9c7A=;
 b=OkT+0OuLc3kU6sJsts7fHmnCBJscLNxRU533aiTu0TuwBublTjlbS6cIXgtiqYnwCpSiVU0t3
 ZFBmvTTrfcCCG/177oiLSCJSTRe4z6E7ZsHZj1e883KiRXVezFH/pzm
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: gaohan@iscas.ac.cn
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

The T-HEAD TH1520 CLINT uses the C900 ACLINT layout. Its SSWI is at
offset 0xc000. The SSWI raises supervisor software interrupts when
firmware sets MXSTATUS.CLINTEE. Add a TH1520 compatible.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 .../devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
index 0b34ed5b4639..fab444437d6a 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
@@ -30,6 +30,7 @@ properties:
       - items:
           - enum:
               - sophgo,sg2044-aclint-sswi
+              - thead,th1520-aclint-sswi
           - const: thead,c900-aclint-sswi
       - items:
           - enum:

-- 
2.55.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
