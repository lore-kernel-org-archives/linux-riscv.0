Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87986606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 15:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZIiw6eml;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9kDPIsL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wzgfDjEHGCVjYsIdozRel3C/262NhgIVxKl6CsPkSNM=; b=ZIiw6emlAoEf9M9S1JsJHSMg5d
	H4qSuQxja/2n5u62BwEyg0UOx2GjgmyLuI6zcw5xfPKjxKa+MUWK9VAZAu5Zb81KhF40/wR/0er8q
	wm079/nefOLfSSqpt5jcV8CXMJLDP4Tq8lBytpwAnZKsvdfmjob95RTGFYDbIJqJAA0FKiNC4t9M4
	J9gaiKWCV4wTeP1uatNC2xjTL4iRyzWYzyLiafRCOiTXN9gHuqatNKVH3SP7qjozdf6EvAs8WqEf3
	+jk7yiSnxvGtiSGGoF4X25v7RxAt/4FYqTQ5Jj9nTLSX8SfzG2dAhiX050QGUgUerA3wEOjNMHpwJ
	8NP1y4CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm9S-0000000BvtR-19Ql;
	Wed, 02 Dec 2026 15:21:46 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm9Q-0000000Bvss-3ARE
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 15:21:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 27DD4438E9;
	Wed,  2 Dec 2026 15:21:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796224903;
	b=h1F/RWJNa5JRWZB87cRLFVZR8ikBbomMaVGI8rfFMgN2IroLkZ5P4uolSsbV3g41patx
	 89plq2r5zCPmAiV4ApizDj/xEbdoPUilXpyB2f9JZQTjcY67T1ac6oaY7YR8Ow/bctt3E
	 KRc4t3cH9/xjBbRmz4AHi8MlsyjqmIXlEQEbVMr5RaJMmZRwXv8FLYmbitQ4RQpSRdfoh
	 O0enlkUhkYqYjWUHZ36vThOg97Dogs8V8jxU4niB+nQWs4pAP/odMoGHyiyorKZ5xyDv4
	 46e6ss2jPmGH3m+GWkIdL1DrQSmcNdrkW21XdtFyTKwSQaubKyFHHuyyUHuE1czn6xQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796224903;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hV/k/f5fbJcjPJ2ZODj4J4biesErKEozmiKxvry9Ils=;
	b=Gcc8JRQF6wyUqaYbaUXbEb2WXMlHXF5ihiWiDh90NzJ8UD+4B1cv4RiCK3ommaM7oOir
	 zClta6xxUceeilLPTiahZ0JZxVG2jBMuO7KzaKnfSHeL048ncbc7UdvQlIQt8jX3xPJUm
	 jBMbyf4XRBIN+Ce1JWLLY4oFYP/PgC03v+sq5WMOqGcAzn4BZLhuk/gZWnAYz3E+8DvNN
	 40+fj2QvhXyA3mIVLiwIVqtv3JcuPZ4aPcAdsbB+fiYXkwFJegcUX8O+VIpJKHHratbIo
	 SrRNQnuw1fG6fl7DOfS0LlUTinfqdcGSZ6rnLgxLZtUDKIIzzJBeIVD+91yIKlQwdOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A26391F00924;
	Wed,  2 Dec 2026 15:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224903;
	bh=hV/k/f5fbJcjPJ2ZODj4J4biesErKEozmiKxvry9Ils=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a9kDPIsL2KgWIHi/046oDBGxrs1ydLuky04K7MDedJNVMPwVPMMq9rF33q35h40nZ
	 4PWSNmgGkV3kzu1Jl1EHeRkuxT08SJk0UdoMoeY1SOvMZrOTkl4rK1txo/8u3agELP
	 M0ke1wHBb6c1GWQYtWWt1ufl6AfGn/9eKT2JHTsJGmGzjYTEmhBgQKAXEEnOY2HVbj
	 WHfCjQz6lARzL4hxzweWXlsuV4HkV43AmOdaLBM0xsgGpST8Sm7RBxTy5NRuUp9+Xm
	 Q60Uz10G9/pexuzZw99UMnjlNUflJK/ChMJ6K/Q3sWnKhNnGqN0QRN1RVhHTXilaWQ
	 fCaHOTlp/OG0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 29C634F49B;
	Wed,  2 Dec 2026 15:21:32 +0000 (UTC)
From: Aleksa Paunovic via B4 Relay <devnull+aleksa.paunovic.htecgroup.com@kernel.org>
Date: Wed, 02 Dec 2026 16:21:21 +0100
Subject: [PATCH v5 1/8] dt-bindings: riscv: cpus: add mips,p8700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-p8700-dts-v5-1-9d8829ef4841@htecgroup.com>
References: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
In-Reply-To: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, 
 Djordje Todorovic <djordje.todorovic@htecgroup.com>, 
 Anup Patel <anup@brainfault.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Inochi Amaoto <inochiama@outlook.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Conor Dooley <conor@kernel.org>, linux-riscv@lists.infradead.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Paul Walmsley <paul.walmsley@sifive.com>, 
 Palmer Dabbelt <palmer@sifive.com>, 
 Chao-Ying Fu <chao-ying.fu@globalfoundries.com>, 
 Aleksa Paunovic <aleksa.paunovic@htecgroup.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796224891; l=841;
 i=aleksa.paunovic@htecgroup.com; s=20250806; h=from:subject:message-id;
 bh=lv7fN/1sfes4OW73tQF/sEOIFoYV8Fh2hXDbsngJw9E=;
 b=NHz8ZXy5SStLNCxs24Rmy7tF7mphmk/iisXz5OzQeOIcFRDGNBZr28W7ht8LwEB4tnqKQiTmU
 UY9D7JeR4AHDZIgQL1rSJdiYc7jx+bNYRdv1J3UPJAyEjJamNLOdbeZ
X-Developer-Key: i=aleksa.paunovic@htecgroup.com; a=ed25519;
 pk=Dn4KMnDdgyhlXJNspQQrlHJ04i7/irG29p2H27Avd+8=
X-Endpoint-Received: by B4 Relay for aleksa.paunovic@htecgroup.com/20250806
 with auth_id=476
X-Original-From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: aleksa.paunovic@htecgroup.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>

Document the MIPS P8700 compatible.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
---
 Documentation/devicetree/bindings/riscv/cpus.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/riscv/cpus.yaml b/Documentation/devicetree/bindings/riscv/cpus.yaml
index 0da219ae6769767a9b7f41f179a3559ae7160d69..3e7016687fb67c53856310f97f4ba587ba6b89e0 100644
--- a/Documentation/devicetree/bindings/riscv/cpus.yaml
+++ b/Documentation/devicetree/bindings/riscv/cpus.yaml
@@ -48,6 +48,7 @@ properties:
               - amd,mbv64
               - andestech,ax45mp
               - canaan,k210
+              - mips,p8700
               - nuclei,ux900
               - sifive,bullet0
               - sifive,e5

-- 
2.43.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
