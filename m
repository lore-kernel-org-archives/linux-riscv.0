Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC85A606A32A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 15:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XBP4LPEu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K/WwvepP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dbjTapnmuVAXznMNt9eWIn3rvEeQlgBkf58BOQ828zM=; b=XBP4LPEum0LHypmpqmXAKv83rO
	LS0JexEj4pCfGNZNgdksaJoLKiZmwjy1cAnPbao1gw4BrVxqXD1ldsVoC2SO8ZCQVlbqpNUNkLicu
	klJkfl7Wds667FCgMmmB0/k6OoRT4dcsF0l3hYLJEraDs7fdruND66SfTUCrwuypBoRyuVjQa/xQP
	T4E4apUYKRny/NcpmEKgTeh02qfdkKMnk5saJK/pfw8Lcw4Azv8kLYgqQ/kNE++QpXQaiJ5WQiZPC
	/7egCdBYgSzxUQemI8wxWOKFKeBADADWbYnz6OjZTRXDYFAdK1d4YsfdqSW0ZrQs55XbXYIr0u995
	kt9WFn4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm9m-0000000Bw6L-43Dr;
	Wed, 02 Dec 2026 15:22:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm9k-0000000Bw3W-29PD
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 15:22:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 476CC458B6;
	Wed,  2 Dec 2026 15:22:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796224924;
	b=f3V0PysDkXmo5Djt1nimh//KnPbiIqWw1xEcJJSaF9OuSKmfurIl3BYpUWDiE9zsRxCy
	 j4/x1RY2PXFaWb+RuDuRpc4I9S8Q0yza5YY8aTosQO5GaskT2ZTcEUPurYR+2WrfHTMVg
	 Vy6fj10PqJgmNg4Z99WFdyVY+2C3ymIzEYcZCYe6TUHa7WayiovdH3C8Dm6bu6v9Vk5bn
	 pTQHOvGDP/C27jixfvFQISWwf3kAN3Luf800RpJK7LFzbB/wcnzMlHguNvfb2rqS7lT39
	 Xeoe/Z6GL8crhZEzqaesf0rcn2BR8C3TY1k4HPz4uyU38sH5GpwwUHbdr6OxonW0l+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796224924;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nSKsB4jxpm4xyyNflDDqZwB6al7srQ4yYCsAAvWGnvI=;
	b=RcrBDK1vn59tiiPnVP+Z6qaNE0uF9be2mjqrQZX0YQz68rIVDp8aEXc17BSNSdlA+Q16
	 9qko7UxZmn18mm1NH8maYOqFDw58rhdgB5903k/DQjx7wMtP/a0ioJ5ErI94PSadMLhGD
	 QJIRi8Exeb9UKGj4xITY5ktXdP6Kzudd91b3d+FUiFpbwjy/LJh0Ojit4WE0vV84VZIKG
	 5ANf+BZh1x+JrL9+AzBX5uXKEOlExG8MX9syKApJgz6K5DwpOlhOuu35fFPcnIZuRN3My
	 5QlnmfBCdRNePrWj5I/6+Qn0qzzX04mIjKnnjkzpOE8QdlrwpxiZEIYxKGDjfMpZsqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B95161F00919;
	Wed,  2 Dec 2026 15:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224924;
	bh=nSKsB4jxpm4xyyNflDDqZwB6al7srQ4yYCsAAvWGnvI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=K/WwvepPRpnQgmwK9zFr78vbCW+QKjWXxXtg7gskzPLfDyIt33AKLPTHdzIflT8GK
	 QjWscBzzrAjj811f6xHUIXqPr3X8RemMH6iUvoMXUz18skR7gL9ZkKab2bErfpbRWd
	 Oi8OF4F7RMYb447yLM44c7dtOrSV6iUsuE8SfWK5AtVB6s9Zvbm2RptGZyH9nN85QQ
	 bAy3OMXM9hFXgvhJnih+MMKtcwthrVybJALi0qS4Rzk3b6oPaRtTgLf6/gEn2Cwy7M
	 zygCec/T2Et3BMYWfOM0NrRKmVOtOm/Wntzu2DYeqUXd/xwuovxqlYK3wOycGB3Lfs
	 t6COI0kYfGdBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1225C4F4C9;
	Wed,  2 Dec 2026 15:21:33 +0000 (UTC)
From: Aleksa Paunovic via B4 Relay <devnull+aleksa.paunovic.htecgroup.com@kernel.org>
Date: Wed, 02 Dec 2026 16:21:27 +0100
Subject: [PATCH v5 7/8] MAINTAINERS: Add entry for MIPS RISC-V SoC support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-p8700-dts-v5-7-9d8829ef4841@htecgroup.com>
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
 Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796224891; l=913;
 i=aleksa.paunovic@htecgroup.com; s=20250806; h=from:subject:message-id;
 bh=ZJvf49si5KqHQv1isXMeLQqxt/Hhb8/bQsfjW00EDHE=;
 b=hasXP+9L9x2bNWS1UGjWlgHeBGOz8J91jZ7lqK+r4NUJGg1JbU4NxPBd21bpNXCXHZrDr8/tZ
 yXIVuwyfy+sAJf650JyRYkIQKgOpZ7zOzGvk2c75L/OfazeHqyXmmKG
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>

Add a MAINTAINERS entry covering the MIPS RISC-V devicetree sources
and the board binding.

Signed-off-by: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index c2414447892c24d58595059ca27b18775919ac12..7b6cd49a4fe2626a946a9153f1ca545d6ad28960 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23542,6 +23542,14 @@ F:	drivers/spi/spi-mpfs.c
 F:	drivers/usb/musb/mpfs.c
 F:	include/soc/microchip/mpfs.h
 
+RISC-V MIPS SoC SUPPORT
+M:	Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
+L:	linux-riscv@lists.infradead.org
+S:	Supported
+T:	git https://github.com/aleksapaunovic-htec/linux.git
+F:	Documentation/devicetree/bindings/riscv/mips.yaml
+F:	arch/riscv/boot/dts/mips/
+
 RISC-V MISC SOC SUPPORT
 M:	Conor Dooley <conor@kernel.org>
 L:	linux-riscv@lists.infradead.org

-- 
2.43.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
