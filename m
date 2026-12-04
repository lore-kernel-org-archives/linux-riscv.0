Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB614606A32C
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 07:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZvBDL5Ym;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FPmb3o6E;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=I/Zxn/KZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=21XvYxIADDW9TU2u+J6/wTseT7A442ofqD23ObNpO5I=; b=ZvBDL5YmplH0GYAbbjQsdQNeKI
	k+j7PcE2SZUIfCecQG7ozbAFQfM+NOc1pMWjLIgL6h1X85PQzDprLfUqEggB8Nk801w5y/7+/AjEf
	jMWS5ZiVZzr5q+4XL2PBHI/hjMuJeVKjfCt68LKIacli98jYxRFMNUB9RdPRIvw7fi7elVNlAMcSg
	FkhVBoo15+M+aNl2jJoCmzd2aowyqdgtFTTgo7WalwRveWUff3DMqzD12H0/fKhLksgVorQkkoGp2
	I/rcOHh2hByl+letBcUokIrdiV96BQRvOQHaRJYsdA5TpzWiGF1XLXPEZ7yUpRXm18lNq7XWAYC78
	9Nmg25/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNnx-0000000GxuA-3mEM;
	Fri, 04 Dec 2026 07:34:25 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNla-0000000GwxD-2Kwq;
	Fri, 04 Dec 2026 07:32:16 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369452;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2zdkSpqYJqAMVYTIQ4ZKQ2AeSNwFaFz5e14AZwa4bYQ=;
	b=FPmb3o6EO8sxfPofGI646mVNhpzjpqnAjGtKyej71uXIrQhwzyt5Cb2S55XTkw1YU6QR31
	8sodCc7j5ySG68b+H1LsSJh7P+IOy+xRBIq8DcoYiZZlfGoriPLbm+pEZyoG5fe4cR5mzY
	NMstGT0ofXJBLfHnQlSDtVSMAOm1+0ChrUOAxdZInj2rZ7yyqbGWrtzBtXrn9C2z0JaD5r
	hbkqy/vemeCsL9/LOzYKpNi690e6iBRxLPxx6Fe9tUganH3Dg8KgoyuVKydVIu/nRR5iN3
	0+bVmlcdVLArD1+ZsGi9FFNewQtZvw1lruXIAivI3mE3/+wFmJvg4ZuU426jCQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369452;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2zdkSpqYJqAMVYTIQ4ZKQ2AeSNwFaFz5e14AZwa4bYQ=;
	b=I/Zxn/KZr41/ExQKYDoR8YVGwyssuSm/bFKIrdzJWBECxZ1CLjLjYFXTw3n3UGjU0mF1Mw
	Z6AE5VtoZwil91DA==
Date: Fri, 04 Dec 2026 08:30:36 +0100
Subject: [PATCH 9/9] vdso: Drop the old inclusion machinery
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-vdso-generic-include-v1-9-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=940;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=IfXcrhU1ofRFzs4gxXq+r0Md0wfWBE8lh1+UpnK7xfI=;
 b=dqQGpccIvixgvbjlHLDVKqWaHFEnMGW3O6QTbl/zh9wEbHIYe8q6lHFtMa9vndqA5bFGx0wQy
 hbWkGIRoc0yDKUsBM8p7/FgJNX9XZ5K8XJUkCG0dYWTbiK31irLZTk8
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_233156_061504_D53D3186 
X-CRM114-Status: UNSURE (   6.09  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QWxsIHVzZXJzIGhhdmUgYmVlbiByZXBsYWNlZCBieSBkaXJlY3QgaW5jbHVzaW9ucy4KClNpZ25l
ZC1vZmYtYnk6IFRob21hcyBXZWnDn3NjaHVoIDx0aG9tYXMud2Vpc3NzY2h1aEBsaW51dHJvbml4
LmRlPgotLS0KIGxpYi92ZHNvL01ha2VmaWxlLmluY2x1ZGUgfCA2IC0tLS0tLQogMSBmaWxlIGNo
YW5nZWQsIDYgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvbGliL3Zkc28vTWFrZWZpbGUuaW5j
bHVkZSBiL2xpYi92ZHNvL01ha2VmaWxlLmluY2x1ZGUKaW5kZXggY2VkYmYxNWY4MDg3Li4yNWFh
NTNjZmRjM2IgMTAwNjQ0Ci0tLSBhL2xpYi92ZHNvL01ha2VmaWxlLmluY2x1ZGUKKysrIGIvbGli
L3Zkc28vTWFrZWZpbGUuaW5jbHVkZQpAQCAtMSwxMSArMSw1IEBACiAjIFNQRFgtTGljZW5zZS1J
ZGVudGlmaWVyOiBHUEwtMi4wCiAKLUdFTkVSSUNfVkRTT19NS19QQVRIIDo9ICQoYWJzcGF0aCAk
KGxhc3R3b3JkICQoTUFLRUZJTEVfTElTVCkpKQotR0VORVJJQ19WRFNPX0RJUiA6PSAkKGRpciAk
KEdFTkVSSUNfVkRTT19NS19QQVRIKSkKLQotYy1nZXR0aW1lb2ZkYXktJChDT05GSUdfR0VORVJJ
Q19HRVRUSU1FT0ZEQVkpIDo9ICQoYWRkcHJlZml4ICQoR0VORVJJQ19WRFNPX0RJUiksIGdldHRp
bWVvZmRheS5jKQotYy1nZXRyYW5kb20tJChDT05GSUdfVkRTT19HRVRSQU5ET00pIDo9ICQoYWRk
cHJlZml4ICQoR0VORVJJQ19WRFNPX0RJUiksIGdldHJhbmRvbS5jKQotCiAjIFRoaXMgY21kIGNo
ZWNrcyB0aGF0IHRoZSB2ZHNvIGxpYnJhcnkgZG9lcyBub3QgY29udGFpbiBkeW5hbWljIHJlbG9j
YXRpb25zLgogIyBJdCBoYXMgdG8gYmUgY2FsbGVkIGFmdGVyIHRoZSBsaW5raW5nIG9mIHRoZSB2
ZHNvIGxpYnJhcnkgYW5kIHJlcXVpcmVzIGl0CiAjIGFzIGEgcGFyYW1ldGVyLgoKLS0gCjIuNTYu
MQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4
LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
