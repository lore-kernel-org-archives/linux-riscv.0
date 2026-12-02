Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADBAA606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 15:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pis3Wcf6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCWxqPqu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1EODZIVPaAfCdXoD7qT6wzn5cdYAz5kXV/cX6HHX9rI=; b=Pis3Wcf6sCmOynPeupqVYST6Hn
	gU8nzKpFQeYjm900U7RfP0i7n6QSOjG/oTRwQX2Qv4pYIA1W9y3qEWY5jPQ+DehWt3mtnUKApgq7r
	JfDfxuLiyZlod5dDCbRYJp7q6kkwNHFtX4vzDzOUaALVQKmPEIxRCjUB0Jo7fTRjBoePfZ/SsLOP3
	klDNrQHyxZHGTj3gJrJIDHu67BYmmqxqdcHBheWUOJ54pMlTloqMwLW4MJXTSWZUQUS+GT/OQ0bW7
	Bt4dieJ9QbcqU3i/dLkafTPDH3Vh+XOH325xP8BJhp/I3dHUZIOyQu4Kz8BkBgzAgZbqz+JWA5K7y
	fnQjJPsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm9S-0000000BvtX-3Wlz;
	Wed, 02 Dec 2026 15:21:46 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm9R-0000000BvtB-2XKF
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 15:21:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CC3A8628B8;
	Wed,  2 Dec 2026 15:21:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796224904;
	b=nEioXUPh6+0VstGb/2CQ1TbTaj+3LqkNZXLkTDlqIB+B5+2aYyuLxXyVQbhUiUDGQQmA
	 HJLFbrcSVe8l/7UQZyveLxpbpX2yTUcUV/ZAiNK7T/rfIY4TBOPSTqq/fkv+64YPdFIeM
	 VcZQamsneE+wnq9zTUCg/eYgqYiG1Y8XhmBubgGvJsV00AfCl0EHNVFm5qqxYw5VWNFwI
	 62wj4gVFAmlQyTIc0FJtEkzGZPhiRxutberdLUACX25y4Zic3Y1mGtdXTxuzR0jHRu/TL
	 uvygXwGL+lA28Ens9XOLR6CLpe/YFFXF/7l/zfA1tFv+VbxInArYVfHWlrKhU40l57w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796224904;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WWM/XkHqroywPq1Y6qjpupk851Qi+MmSf1AGGFT1YEQ=;
	b=AFgO0GWB+9VGEOZkL+qPU7bjY4wBtQrUUizsl2/LLjzf3J+86DpAa72HZih23WrYIWpO
	 zX0BtuE3b3eTgStXJQvnwOLCVOHvU0Jey9oq3kLfd8VtOFNzZYFBolqQUl73/+Yp2gSg4
	 tkUrXRSM9AdkQCE5C5zyuh1oe6n79PZP4x/ptMShVQq8/EIiAu+nd95efe2fXwFz145lV
	 FT0yiYwminTr8yCJtC3sNLgujhiWSkFbs/Thc3pDvBVQemPxwIMzJgk8mR24/N7i3AL2o
	 2+sdlOL4o7nsGpjcPcDZ21lgjhTyFUWAcfXeUZ2gWh+T/uzlT4zTAho5SlUwxNLxqTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E96211F00927;
	Wed,  2 Dec 2026 15:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224904;
	bh=WWM/XkHqroywPq1Y6qjpupk851Qi+MmSf1AGGFT1YEQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oCWxqPqu9wkLjjzKCaKOlArSuYZpm4GwjytGdZBl8HITfnVHwWEarXgxBgtNi4h0/
	 W0ZNSLRXYYzewQrmCeVga40zU0LGSBdwjZ5dbXD9MbLzY4VBtbxrEMniZ/y/SlIiTt
	 z4UW5M66XQwza6cNgaWhGy7KbFHrN+4SRKAdTX/vUNwPoUQAspembL15dP0cL1691n
	 la3uBxk9akFYZzJPo+oEWRiDHzxjQ44Otq0POaYPcncBBLAVlswFvH2pA/Ny9weIh6
	 Ec43wrED1rBAKY10lHW60E4g//Q7R4SBNfKNy+vOywq5Q34+F05Aki/IBfi2PzZR9A
	 /EwJC4DEJkI8g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7480C4F4B9;
	Wed,  2 Dec 2026 15:21:32 +0000 (UTC)
From: Aleksa Paunovic via B4 Relay <devnull+aleksa.paunovic.htecgroup.com@kernel.org>
Date: Wed, 02 Dec 2026 16:21:23 +0100
Subject: [PATCH v5 3/8] dt-bindings: interrupt-controller: Add MIPS P8700
 APLIC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-p8700-dts-v5-3-9d8829ef4841@htecgroup.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796224891; l=913;
 i=aleksa.paunovic@htecgroup.com; s=20250806; h=from:subject:message-id;
 bh=nrrwazwcP9azGUHCUTNRCM9hJiAPuvFJXrmCXH0ud7s=;
 b=TWtwZx2mp2jHR8eaDAQxaMziW2mQfYypZEuu7myJmI9+QaTuN2oIxDly2eNkThQzygZavYLA9
 VrcI7Hy6rA6DICH0pX4fEfHbkhGvazBfJUixJK1w6tXHsbL4lOSzznj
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

Document the aplic compatible for the MIPS P8700.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
---
 Documentation/devicetree/bindings/interrupt-controller/riscv,aplic.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/riscv,aplic.yaml b/Documentation/devicetree/bindings/interrupt-controller/riscv,aplic.yaml
index 0718071444d29fbfa36283fc9666e8cecd6f77e7..2ab60031ac5d2379a361dfa2bb334796472cf039 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/riscv,aplic.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/riscv,aplic.yaml
@@ -27,6 +27,7 @@ properties:
   compatible:
     items:
       - enum:
+          - mips,p8700-aplic
           - qemu,aplic
           - spacemit,k3-aplic
       - const: riscv,aplic

-- 
2.43.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
