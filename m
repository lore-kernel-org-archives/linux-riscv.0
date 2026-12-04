Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304DB606A32C
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 07:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NbHT/itX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=WD8PPlgF;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wdGo7jhh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WtYwq+issByHibTmSs9oikjxvTo7YH+VdmLsWl4CZi8=; b=NbHT/itXdTpe8peYzH1grwHfzc
	wnjGmiVWYK5unvix+3mATS+uXOPbNQTrmaGcGnRpP2X73M5udaa1tVqz3nh/rhjbWq0cZmPY6LvXk
	Lt0+IOA/ldAybt8eJ5MjyztHKyWG7Zvt1+/9FRdDQdZlxgiOo9qIz5YPTpsI7XeUBnMXo1mbvRy3x
	jkJhHO+znLmc0rV62gWaCv/wtaxi3CQRItUi3fD8NKo8Q3Cww80fV8x3lUJGr81pPBwS5BbYlntTx
	uSHHZIc59aGWqGCJFuGkivFqWnVQTmietlGqu8l3pYzUp8t0XXuiWXgdX07O3nrMTIAkqoj/YRC4I
	sFmqx06A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNnx-0000000GxtJ-1uwA;
	Fri, 04 Dec 2026 07:34:05 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNla-0000000GwxB-2BwS;
	Fri, 04 Dec 2026 07:32:16 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369451;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=a3ykjeZxfq+4Ci6jS63KKfa6ryu5U9+bR/MQ4u6wF+8=;
	b=WD8PPlgFi1UBZ0sgA95gFxGekT9t55aEhAGUk14kJyVIZ9qoyanv+Xn1jBJ7OhGmeoK9n3
	b3P7+n2zmi+kLWc11U8yg0iKQWG1iL8cZ/b3+hx9RtW3sGUlTV2/aroa2UTw0LDaP7XxLt
	Wi9xp/lYZf+M4MENClsiW2G6lr4KNIgTx7VrjTtxCIlpSyibZ1fe3KX7cYo/LPXh7kTBBs
	WHwt4wBT1T4uRAZxfVmTUWSP8BYox9Jx6wbmogDmQrfUhq1Un4RwXLeVTyXSUpDzr/JVMm
	ZYx4E+kh0L9XQz05fgiVTRPUomaQzG33gUWMuKq0s2tlwCsJIkzYxWKq//33Lw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369451;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=a3ykjeZxfq+4Ci6jS63KKfa6ryu5U9+bR/MQ4u6wF+8=;
	b=wdGo7jhh8qX+wGTaaT+aOFHX2k5hPSs2syX3KNtxFXEO5o2YV5GbJJbIhrL+zA5nXShxoW
	Ybmib0BUIBQXKpDQ==
Date: Fri, 04 Dec 2026 08:30:33 +0100
Subject: [PATCH 6/9] MIPS: VDSO: Directly include the generic vDSO
 implementations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-vdso-generic-include-v1-6-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=1821;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=EM25WQqBspz+Jky7+ayRsL2+x0iZ5Swrpzoi3MLKqk8=;
 b=4IaZZ1ScUDiDbemoUNXsEdF1HlbYgl2p3xMAQ7pKHqwYtTziV6uNJw+9ZdO8ylFkp8XAZYHul
 fY0qCHSFGN4B//meF0H0TJSHt+tWw9RHld+0Ya6+CUeC9HYYxqMmsU0
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_233156_018975_A4986C04 
X-CRM114-Status: UNSURE (   7.39  )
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
V2Vpw59zY2h1aCA8dGhvbWFzLndlaXNzc2NodWhAbGludXRyb25peC5kZT4KLS0tCiBhcmNoL21p
cHMvdmRzby9NYWtlZmlsZSAgICAgICAgfCAxMCArKystLS0tLS0tCiBhcmNoL21pcHMvdmRzby92
Z2V0dGltZW9mZGF5LmMgfCAgMiArKwogMiBmaWxlcyBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyks
IDcgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvYXJjaC9taXBzL3Zkc28vTWFrZWZpbGUgYi9h
cmNoL21pcHMvdmRzby9NYWtlZmlsZQppbmRleCAwMGQzYmEyYzQ4MmEuLmZkMDdlYWVkYzJkNSAx
MDA2NDQKLS0tIGEvYXJjaC9taXBzL3Zkc28vTWFrZWZpbGUKKysrIGIvYXJjaC9taXBzL3Zkc28v
TWFrZWZpbGUKQEAgLTM1LDE2ICszNSwxMiBAQCBjZmxhZ3MtdmRzbyA6PSAkKGNjZmxhZ3MtdmRz
bykgXAogYWZsYWdzLXZkc28gOj0gJChjY2ZsYWdzLXZkc28pIFwKIAktRF9fQVNTRU1CTFlfXyAt
V2EsLWdkd2FyZi0yCiAKLWlmbmVxICgkKGMtZ2V0dGltZW9mZGF5LXkpLCkKLW9iai12ZHNvLXkg
Kz0gdmdldHRpbWVvZmRheS5vCi1DRkxBR1NfdmdldHRpbWVvZmRheS5vID0gLWluY2x1ZGUgJChj
LWdldHRpbWVvZmRheS15KQorb2JqLXZkc28tJChDT05GSUdfTUlQU19HRU5FUklDX0dFVFRJTUVP
RkRBWSkgKz0gdmdldHRpbWVvZmRheS5vCiAKICMgY29uZmlnLW4zMi1vMzItZW52LmMgcHJlcGFy
ZXMgdGhlIGVudmlyb25tZW50IHRvIGJ1aWxkIGEgMzJiaXQgdkRTTwogIyBsaWJyYXJ5IG9uIGEg
NjRiaXQga2VybmVsLgotIyBOb3RlOiBOZWVkcyB0byBiZSBpbmNsdWRlZCBiZWZvcmUgdGhhbiB0
aGUgZ2VuZXJpYyBsaWJyYXJ5LgotQ0ZMQUdTX3ZnZXR0aW1lb2ZkYXktbzMyLm8gPSAtaW5jbHVk
ZSAkKHNyYykvY29uZmlnLW4zMi1vMzItZW52LmMgLWluY2x1ZGUgJChjLWdldHRpbWVvZmRheS15
KQotQ0ZMQUdTX3ZnZXR0aW1lb2ZkYXktbjMyLm8gPSAtaW5jbHVkZSAkKHNyYykvY29uZmlnLW4z
Mi1vMzItZW52LmMgLWluY2x1ZGUgJChjLWdldHRpbWVvZmRheS15KQotZW5kaWYKK0NGTEFHU192
Z2V0dGltZW9mZGF5LW8zMi5vID0gLWluY2x1ZGUgJChzcmMpL2NvbmZpZy1uMzItbzMyLWVudi5j
CitDRkxBR1NfdmdldHRpbWVvZmRheS1uMzIubyA9IC1pbmNsdWRlICQoc3JjKS9jb25maWctbjMy
LW8zMi1lbnYuYwogCiBDRkxBR1NfUkVNT1ZFX3ZnZXR0aW1lb2ZkYXkubyA9ICQoQ0NfRkxBR1Nf
RlRSQUNFKQogCmRpZmYgLS1naXQgYS9hcmNoL21pcHMvdmRzby92Z2V0dGltZW9mZGF5LmMgYi9h
cmNoL21pcHMvdmRzby92Z2V0dGltZW9mZGF5LmMKaW5kZXggYTFmYjA2Yjg5NzNlLi42MDgzMTQ1
MWJhM2UgMTAwNjQ0Ci0tLSBhL2FyY2gvbWlwcy92ZHNvL3ZnZXR0aW1lb2ZkYXkuYworKysgYi9h
cmNoL21pcHMvdmRzby92Z2V0dGltZW9mZGF5LmMKQEAgLTExLDYgKzExLDggQEAKICNpbmNsdWRl
IDxsaW51eC90eXBlcy5oPgogI2luY2x1ZGUgPHZkc28vZ2V0dGltZS5oPgogCisjaW5jbHVkZSAi
Li4vLi4vLi4vbGliL3Zkc28vZ2V0dGltZW9mZGF5LmMiCisKICNpZiBfTUlQU19TSU0gIT0gX01J
UFNfU0lNX0FCSTY0CiAKICNpZmRlZiBDT05GSUdfQ09NUEFUXzMyQklUX1RJTUUKCi0tIAoyLjU2
LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51
eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
