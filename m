Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A7E606A32D
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 07:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XnEmQBoS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ll0HqO8q;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=b3o/jYFF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kOGZa7vxXC0c+AS6nCUPOnVXHqIrRTH3B6VnzYf5V0A=; b=XnEmQBoSNKlZMdTm9WW+m0Dpz2
	mXs15n3/9UllK/AnQ886CnDHqO07y3mnrRT2JhhPaGeyT9LsSpZjFOIwniRwinP1LG2GVjRQKOSK6
	TGw7yyqiKh982cQzTw0vD8HYtpfHGXZNf3JBqhJMZVthewmmwSeT5J/X5kfV3n+7/tm7ey/CqIl1p
	n46CkbmXM6qvJRKVVWC5fHMXiUQcNwnCjDj6wBXbngHizn4fFRSpFtSJIHeE0+3P+QTqSvTW2Itpu
	PmywDiyKDyHVXS6J7znpOw83Ur79FpQGSBXfBXhk70pwz2+/sUH26UKRGqcgTuw7fuN+Kts/nok8U
	9zcnMBvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNhg-0000000GvlR-2EWT;
	Fri, 04 Dec 2026 07:27:36 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNhF-0000000Gvbz-2kBi;
	Fri, 04 Dec 2026 07:27:33 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369182;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ubMwKxo5fvFMCwQLXSCSOnV7giXXWePlqgqSb+TTIJI=;
	b=ll0HqO8qQ9fxCVX/diYfUt8nUwIcD5trztRyfVmdbKkiUBW2uXBnk6Pj6bXHmGC196VnBr
	/hfV61jn2J9q2Vzom/g6CUQK+KD9nwH+i7JlLNZvmqPcYb2ZsGybg6jnIJG5BcpYUaHd+T
	V6PXW+8UL01qpXmn1hSgBywfn2lNtQ08Y/ZHiBNBjZY+zL3Vp1oRMnI4+F9PkLNmIQlrtU
	RTXlGJOFxmyH25c4eZvVOtG0SmIWnB3FwfvH9ehK3K3mW4wgTuTP1jPWufMdPVAcywgv0L
	xjLqYDt/R6ptkyweb3npN+RCVpUwm+Oxc9nFt6nPUOYrulYbDcNLeKKzlIxSSA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369182;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ubMwKxo5fvFMCwQLXSCSOnV7giXXWePlqgqSb+TTIJI=;
	b=b3o/jYFFYGqzPCHis8E/hNFKATGhYUTXWqKz/9qs3NK7YYNQeiuzjS6Z+uOxJJuhpqym1S
	twtLDPHAVbD8shCw==
Subject: [PATCH 0/3] clocksource: Drop the inclusion of asm/clocksource.h
Date: Fri, 04 Dec 2026 08:26:06 +0100
Message-Id: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MwQqDMAyA4VcpOS/QZlCYryI7SJpqmNrRsCKI7
 27Z8Tv8/wkmVcVgcCdUaWpa9o7wcMDLtM+CmrqBPMVA/oktWcHJNuS18MfKr7KgjzG/OFAin6C
 n3ypZj/92fF/XDWtzK1JmAAAA
X-Change-ID: 20261203-vdso-asm-clocksource-066f9c12d20d
To: Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 sparclinux@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369181; l=1589;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=UN8saOYIdccXe5JDbV2Nc/exupgJ4bqmYkC1E7FVvdI=;
 b=DJLoe9y2QL82vYYlnrkT7rF71wnMe1mZQFshHrL6wfh+64gzGa96kCZmfPbBpdgaYMYwehYq1
 ubx4dWtxi1SC+1N3DDnqn6aAZYg50CRAIIKVz5u3sFyGWsr4hlBqDrB
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_232711_778251_F9102F49 
X-CRM114-Status: UNSURE (   5.25  )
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

T25seSB4ODYgcmVxdWlyZXMgYXNtL2Nsb2Nrc291cmNlLmguIEFzIHRoZSBnZW5lcmljIHZEU08g
aW5mcmFzdHJ1Y3R1cmUKaW5jbHVkZXMgdGhpcyBoZWFkZXIgYWxsIG90aGVyIGFyY2hpdGVjdHVy
ZXMgYXJlIGZvcmNlIHRvIHByb3ZpZGUgaXQuCkJ1dCBvbiB4ODYgYWxsIHVzZXJzIG9mIHRoZSBo
ZWFkZXIgYWxyZWFkeSBpbmNsdWRlIGl0IGV4cGxpY2l0bHksCm1ha2luZyB0aGUgaW5jbHVzaW9u
IGZyb20gbGludXgvY2xvY2tzb3VyY2UuaCB1bm5lY2Vzc2FyeS4KCkRyb3AgdGhlIGluY2x1c2lv
biBvZiBhc20vY2xvY2tzb3VyY2UuaCBmcm9tIGxpbnV4L2Nsb2Nrc291cmNlLmguCgpBbHNvIHJl
bW92ZSBhbGwgdGhlIG5vdyB1bnVzZWQgYXJjaGl0ZWN0dXJlLXNwZWNpZmljIGZpbGVzLgoKU2ln
bmVkLW9mZi1ieTogVGhvbWFzIFdlacOfc2NodWggPHRob21hcy53ZWlzc3NjaHVoQGxpbnV0cm9u
aXguZGU+Ci0tLQpUaG9tYXMgV2Vpw59zY2h1aCAoMyk6CiAgICAgIE1JUFM6IHZkc286IERyb3Ag
dGhlIGluY2x1ZGUgb2YgYXNtL2Nsb2Nrc291cmNlLmgKICAgICAgeDg2L3Zkc286IERyb3AgdGhl
IGluY2x1ZGUgb2YgYXNtL3Zkc28vY2xvY2tzb3VyY2UuaAogICAgICBjbG9ja3NvdXJjZTogRHJv
cCB0aGUgaW5jbHVzaW9uIG9mIGFzbS9jbG9ja3NvdXJjZS5oCgogYXJjaC9hcm0vaW5jbHVkZS9h
c20vY2xvY2tzb3VyY2UuaCAgICAgICAgfCAgNyAtLS0tLS0tCiBhcmNoL2FybTY0L2luY2x1ZGUv
YXNtL2Nsb2Nrc291cmNlLmggICAgICB8ICA3IC0tLS0tLS0KIGFyY2gvY3NreS9pbmNsdWRlL2Fz
bS9jbG9ja3NvdXJjZS5oICAgICAgIHwgIDggLS0tLS0tLS0KIGFyY2gvbG9vbmdhcmNoL2luY2x1
ZGUvYXNtL2Nsb2Nrc291cmNlLmggIHwgMTIgLS0tLS0tLS0tLS0tCiBhcmNoL21pcHMvaW5jbHVk
ZS9hc20vY2xvY2tzb3VyY2UuaCAgICAgICB8IDExIC0tLS0tLS0tLS0tCiBhcmNoL21pcHMvaW5j
bHVkZS9hc20vdmRzby9nZXR0aW1lb2ZkYXkuaCB8ICAxIC0KIGFyY2gvcG93ZXJwYy9pbmNsdWRl
L2FzbS9jbG9ja3NvdXJjZS5oICAgIHwgIDcgLS0tLS0tLQogYXJjaC9yaXNjdi9pbmNsdWRlL2Fz
bS9jbG9ja3NvdXJjZS5oICAgICAgfCAgNyAtLS0tLS0tCiBhcmNoL3MzOTAvaW5jbHVkZS9hc20v
Y2xvY2tzb3VyY2UuaCAgICAgICB8ICA3IC0tLS0tLS0KIGFyY2gvc3BhcmMvaW5jbHVkZS9hc20v
Y2xvY2tzb3VyY2UuaCAgICAgIHwgIDggLS0tLS0tLS0KIGFyY2gveDg2L2luY2x1ZGUvYXNtL2Ns
b2Nrc291cmNlLmggICAgICAgIHwgIDIgLS0KIGluY2x1ZGUvbGludXgvY2xvY2tzb3VyY2UuaCAg
ICAgICAgICAgICAgIHwgIDQgLS0tLQogMTIgZmlsZXMgY2hhbmdlZCwgODEgZGVsZXRpb25zKC0p
Ci0tLQpiYXNlLWNvbW1pdDogMTNjZTY0YjcyMmQxNWZjNzBiYTU0ZGQ1ZDRiYWZjOTlmMmExYmMx
MQpjaGFuZ2UtaWQ6IDIwMjYxMjAzLXZkc28tYXNtLWNsb2Nrc291cmNlLTA2NmY5YzEyZDIwZAoK
QmVzdCByZWdhcmRzLAotLSAgClRob21hcyBXZWnDn3NjaHVoIDx0aG9tYXMud2Vpc3NzY2h1aEBs
aW51dHJvbml4LmRlPgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
cmlzY3YK
