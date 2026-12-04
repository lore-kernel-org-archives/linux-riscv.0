Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8BC606A334
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 07:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4R0+YbfF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Pu+tqwWV;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=FiXo5bgF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9wqPJrRm0ls1FkUX/5gPobc4J+a6Qsy71LB8RQUy/GE=; b=4R0+YbfFaEKZaS7iZBCIocqkU9
	eJEJDy7wEouCzHrTJ/+uM65KQtRvHAUdbYT3n4qyCV7+yNEehmsPdhUbL3HL+Y5HVo1P0lW5d4/9A
	1Ry8smJyVW8vEEsXJdfyFzfbC/uVRbquTPm74abxOMBkkfxCWIIfA9w4os2LCz/MvjzdO+ppTT+Oq
	6Y5aJQ/f2VGVZsb+mHQsXVMqqiXGxkH6h5e5N2UWPQm9ugI4cRX5kOUX1Df3a3gH8suZQpqekpiAB
	d8XPRTeg4lHrACkmaiYFWZrCZkpCCLGIDx9grVaJKSJRd6GEUImfa9ctkq5sXn/pQ7pRM2g+st1T6
	CjS5KSxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNmc-0000000Gx9Z-2TKF;
	Fri, 04 Dec 2026 07:32:42 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNkq-0000000Gwq4-0B0f;
	Fri, 04 Dec 2026 07:31:25 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369450;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F+ET2vfkBj+K8Or5+/M3VT/lYmlDSCbRsvYIMkuHGAA=;
	b=Pu+tqwWVe7WE8U8QwI+xQADpO37GDAAT+O7ugSLCDdqC07N3CndpHYpZ9Vfac86Ks1gV3u
	4BLPEos5DXZyiL4C6zPTFgdQH0Lh911naZkTmXqpGWCGzZWSxhyodvfXFixdBYk7jwqEcR
	GS+OR3CFEmPoKVwqKpyrVspM0fwsiFHRZqaaH0OuJ4VIbzfGYqVa2QdKT88Pc8PyASF41M
	9VBmNNFLCRqOEZ165vbaKuCzkKMf3GvxcJzq4rs8u/p4mhj/8QTa+YvATRHCFVbAq2Ozv1
	31qKNx0TXkRbmdW3swl80iv28xYMlLkPsoaEuWDOhtmTL3xQMBwLDklLz1ICPA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369450;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F+ET2vfkBj+K8Or5+/M3VT/lYmlDSCbRsvYIMkuHGAA=;
	b=FiXo5bgFE3yWMTEjUajqg6j1PORldx10MPus73+oCrCYFxkKsJrRutw/2Xmtbxp9iEyeow
	AAZXNLl/09lXexCQ==
Date: Fri, 04 Dec 2026 08:30:31 +0100
Subject: [PATCH 4/9] LoongArch: vDSO: Directly include the generic vDSO
 implementations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-vdso-generic-include-v1-4-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=2054;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=liUdTD3LeIWDg9uYZteMpzTzYtMli2R6jkA62MhZML8=;
 b=tg7QCJHnrPAJWlq64fErqBkPSVzwiyfIYxHjqM2zZ3mANSxXrddWoBTYJ5YD+krVOCtjFdw81
 UP7bpKbtQuwAchYQjybzT0hsaioDnc9S0Jwm1Z5RPt38er6cuKNr9Sp
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_233113_574209_389C1D17 
X-CRM114-Status: UNSURE (   7.36  )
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

VGhlIGluY2x1c2lvbiBvZiB0aGUgZ2VuZXJpYyB2RFNPIGltcGxlbWVudGF0aW9uIHRocm91Z2gg
Y29tcGlsZXIKYXJndW1lbnRzIGlzIGNvbXBsaWNhdGVkIGFuZCBub24tb2J2aW91cy4KCkRpcmVj
dGx5IGluY2x1ZGUgdGhlIC5jIGZpbGVzIGluc3RlYWQuCgpTaWduZWQtb2ZmLWJ5OiBUaG9tYXMg
V2Vpw59zY2h1aCA8dGhvbWFzLndlaXNzc2NodWhAbGludXRyb25peC5kZT4KLS0tCiBhcmNoL2xv
b25nYXJjaC92ZHNvL01ha2VmaWxlICAgICAgICB8IDggLS0tLS0tLS0KIGFyY2gvbG9vbmdhcmNo
L3Zkc28vdmdldHJhbmRvbS5jICAgIHwgMiArKwogYXJjaC9sb29uZ2FyY2gvdmRzby92Z2V0dGlt
ZW9mZGF5LmMgfCAyICsrCiAzIGZpbGVzIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgOCBkZWxl
dGlvbnMoLSkKCmRpZmYgLS1naXQgYS9hcmNoL2xvb25nYXJjaC92ZHNvL01ha2VmaWxlIGIvYXJj
aC9sb29uZ2FyY2gvdmRzby9NYWtlZmlsZQppbmRleCAwYjg0ODkyZDA4NGIuLjcyNDRjNmIxNTdh
NCAxMDA2NDQKLS0tIGEvYXJjaC9sb29uZ2FyY2gvdmRzby9NYWtlZmlsZQorKysgYi9hcmNoL2xv
b25nYXJjaC92ZHNvL01ha2VmaWxlCkBAIC0zNCwxNCArMzQsNiBAQCBjZmxhZ3MtdmRzbyA6PSAk
KGNjZmxhZ3MtdmRzbykgXAogYWZsYWdzLXZkc28gOj0gJChjY2ZsYWdzLXZkc28pIFwKIAktRF9f
QVNTRU1CTFlfXyAtV2EsLWdkd2FyZi0yCiAKLWlmbmVxICgkKGMtZ2V0dGltZW9mZGF5LXkpLCkK
LSAgQ0ZMQUdTX3ZnZXR0aW1lb2ZkYXkubyArPSAtaW5jbHVkZSAkKGMtZ2V0dGltZW9mZGF5LXkp
Ci1lbmRpZgotCi1pZm5lcSAoJChjLWdldHJhbmRvbS15KSwpCi0gIENGTEFHU192Z2V0cmFuZG9t
Lm8gKz0gLWluY2x1ZGUgJChjLWdldHJhbmRvbS15KQotZW5kaWYKLQogIyBWRFNPIGxpbmtlciBm
bGFncy4KIGxkZmxhZ3MteSA6PSAtQnN5bWJvbGljIC0tbm8tdW5kZWZpbmVkIC1zb25hbWU9bGlu
dXgtdmRzby5zby4xIFwKIAkkKGZpbHRlciAtRSUsJChLQlVJTERfQ0ZMQUdTKSkgLXNoYXJlZCAt
LWJ1aWxkLWlkIC0tZWgtZnJhbWUtaGRyIC1UCmRpZmYgLS1naXQgYS9hcmNoL2xvb25nYXJjaC92
ZHNvL3ZnZXRyYW5kb20uYyBiL2FyY2gvbG9vbmdhcmNoL3Zkc28vdmdldHJhbmRvbS5jCmluZGV4
IGQ1ZjI1OGFjNGEzNi4uZTcyY2RkZTBiOGRiIDEwMDY0NAotLS0gYS9hcmNoL2xvb25nYXJjaC92
ZHNvL3ZnZXRyYW5kb20uYworKysgYi9hcmNoL2xvb25nYXJjaC92ZHNvL3ZnZXRyYW5kb20uYwpA
QCAtNCw2ICs0LDggQEAKICAqLwogI2luY2x1ZGUgPGxpbnV4L3R5cGVzLmg+CiAKKyNpbmNsdWRl
ICIuLi8uLi8uLi9saWIvdmRzby9nZXRyYW5kb20uYyIKKwogc3NpemVfdCBfX3Zkc29fZ2V0cmFu
ZG9tKHZvaWQgKmJ1ZmZlciwgc2l6ZV90IGxlbiwgdW5zaWduZWQgaW50IGZsYWdzLCB2b2lkICpv
cGFxdWVfc3RhdGUsIHNpemVfdCBvcGFxdWVfbGVuKQogewogCXJldHVybiBfX2N2ZHNvX2dldHJh
bmRvbShidWZmZXIsIGxlbiwgZmxhZ3MsIG9wYXF1ZV9zdGF0ZSwgb3BhcXVlX2xlbik7CmRpZmYg
LS1naXQgYS9hcmNoL2xvb25nYXJjaC92ZHNvL3ZnZXR0aW1lb2ZkYXkuYyBiL2FyY2gvbG9vbmdh
cmNoL3Zkc28vdmdldHRpbWVvZmRheS5jCmluZGV4IDA4ODVjMWYzYTg5ZC4uMjUwZDE4OGI2NWFm
IDEwMDY0NAotLS0gYS9hcmNoL2xvb25nYXJjaC92ZHNvL3ZnZXR0aW1lb2ZkYXkuYworKysgYi9h
cmNoL2xvb25nYXJjaC92ZHNvL3ZnZXR0aW1lb2ZkYXkuYwpAQCAtNyw2ICs3LDggQEAKICNpbmNs
dWRlIDxsaW51eC90eXBlcy5oPgogI2luY2x1ZGUgPHZkc28vZ2V0dGltZS5oPgogCisjaW5jbHVk
ZSAiLi4vLi4vLi4vbGliL3Zkc28vZ2V0dGltZW9mZGF5LmMiCisKIGludCBfX3Zkc29fY2xvY2tf
Z2V0dGltZShjbG9ja2lkX3QgY2xvY2ssIHN0cnVjdCBfX2tlcm5lbF90aW1lc3BlYyAqdHMpCiB7
CiAJcmV0dXJuIF9fY3Zkc29fY2xvY2tfZ2V0dGltZShjbG9jaywgdHMpOwoKLS0gCjIuNTYuMQoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJp
c2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
