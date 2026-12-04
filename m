Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7EA606A333
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 07:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TJSsPT7I;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=lNZmLmkB;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sdJNLDsD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZKPijkUUBTDwn9rhDJnsN36bms7qgQ+IIUKCRqyuS1o=; b=TJSsPT7IW1ImcnY7fX8nmCnftb
	RoV8xIFRvg5qn7WpyNKZxGZwxO8cJvppoaBRU2UxfMk+y6NOn+QaGOg9JaRZqkhrdQuoMU1d7Lyhx
	E/bIyMl4RA0ECb+M+azzW1KebnOY0c0kvQEm6nHHo1kx9zcw/A3G2WVEFkXc2Auaczu5OSSBRkbZ2
	lwAbTdhDGP9nrcXtTmXGyiyXjILNY3mSV7RnlwyCKN9CYCyhtHOj9J2rOA2DZrhXCTELyjACY3hVI
	i4Sh6BYa9QBxQOhPFRx3pXXaumyMgLz9qRlCxVBhc1/5GTC6VKrWFqOZejS/HX7tvIrZrWEQ43pR1
	cG2xR/7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNmc-0000000Gx9q-3s2P;
	Fri, 04 Dec 2026 07:32:42 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNkp-0000000Gwpz-0AA8;
	Fri, 04 Dec 2026 07:31:30 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=L0aGZ4Fso3870MXqX0Efn+lHPPoTGBz8PKP3XNBU+WQ=;
	b=lNZmLmkB9nSxbZNeFrYHKQG4lD7GX0cSzdou+shIcwCx9N9jn6LncSiSnWunbt3oJRfLDw
	G5k8bDkL0Gsa6Ss+Qe8hvgGpzYKmxao/LX6lnQiLxqqjTl0khhGhdwRcvRfLEdPIBjRktC
	ZysADIOLL7eKCpJH1YhG00GlHBf/YGssSbd5Awn8fXcQrZ0yaOuE72CoKxqDiQUGQ6CR0O
	kCZpAfPxC+tdhOvzy3XKel968pJLxsRC7K+9Tk08Jivr/ypUTraL6MtXnUGLHrqlwcFir5
	7Hsy3K4SNc5DNTVADErUkw2Zcs+DieacRHeFqbCXlmTKB4I50euGz5o7JnaY9w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=L0aGZ4Fso3870MXqX0Efn+lHPPoTGBz8PKP3XNBU+WQ=;
	b=sdJNLDsDB2neCBenccDIhQ9XYGxaryhqBoS8SfM1YELa5L8aaA+lDozYWdqOXLGvaqwm+p
	WqPTKAgg9d/OJgCg==
Date: Fri, 04 Dec 2026 08:30:29 +0100
Subject: [PATCH 2/9] arm64/vdso: Directly include the generic vDSO
 implementations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-vdso-generic-include-v1-2-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=3195;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=TmZxgfp85eUyCPXrgd/WTq83PKEDLMiFmJdPM41y5Fw=;
 b=ZRXgacTK48Te7Fjyj5UzpuRd7X6ZqUOXa3Cs0Z8BVFFkQeZYk1gceL1OQR3gboBOpALIfA8kr
 TvSkPPnlZ93BZJblQNtKDD1h3sbfg+PpMEaB0DcGZmuOLTBKSubwnOa
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_233113_583120_0333E6A0 
X-CRM114-Status: UNSURE (   8.35  )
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
V2Vpw59zY2h1aCA8dGhvbWFzLndlaXNzc2NodWhAbGludXRyb25peC5kZT4KLS0tCiBhcmNoL2Fy
bTY0L2tlcm5lbC92ZHNvL01ha2VmaWxlICAgICAgICAgIHwgOCAtLS0tLS0tLQogYXJjaC9hcm02
NC9rZXJuZWwvdmRzby92Z2V0cmFuZG9tLmMgICAgICB8IDIgKysKIGFyY2gvYXJtNjQva2VybmVs
L3Zkc28vdmdldHRpbWVvZmRheS5jICAgfCAyICsrCiBhcmNoL2FybTY0L2tlcm5lbC92ZHNvMzIv
TWFrZWZpbGUgICAgICAgIHwgNCAtLS0tCiBhcmNoL2FybTY0L2tlcm5lbC92ZHNvMzIvdmdldHRp
bWVvZmRheS5jIHwgMiArKwogNSBmaWxlcyBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKyksIDEyIGRl
bGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2FyY2gvYXJtNjQva2VybmVsL3Zkc28vTWFrZWZpbGUg
Yi9hcmNoL2FybTY0L2tlcm5lbC92ZHNvL01ha2VmaWxlCmluZGV4IGY2NjE5ZTFjYjJjZS4uYjEx
OWYwOGExNGRhIDEwMDY0NAotLS0gYS9hcmNoL2FybTY0L2tlcm5lbC92ZHNvL01ha2VmaWxlCisr
KyBiL2FyY2gvYXJtNjQva2VybmVsL3Zkc28vTWFrZWZpbGUKQEAgLTQ5LDE0ICs0OSw2IEBAIENG
TEFHU19SRU1PVkVfdmdldHJhbmRvbS5vID0gJChDQ19GTEFHU19SRU1PVkVfVkRTTykKIENGTEFH
U192Z2V0dGltZW9mZGF5Lm8gPSAkKENDX0ZMQUdTX0FERF9WRFNPKQogQ0ZMQUdTX3ZnZXRyYW5k
b20ubyA9ICQoQ0NfRkxBR1NfQUREX1ZEU08pCiAKLWlmbmVxICgkKGMtZ2V0dGltZW9mZGF5LXkp
LCkKLSAgQ0ZMQUdTX3ZnZXR0aW1lb2ZkYXkubyArPSAtaW5jbHVkZSAkKGMtZ2V0dGltZW9mZGF5
LXkpCi1lbmRpZgotCi1pZm5lcSAoJChjLWdldHJhbmRvbS15KSwpCi0gIENGTEFHU192Z2V0cmFu
ZG9tLm8gKz0gLWluY2x1ZGUgJChjLWdldHJhbmRvbS15KQotZW5kaWYKLQogdGFyZ2V0cyArPSB2
ZHNvLmxkcwogQ1BQRkxBR1NfdmRzby5sZHMgKz0gLVAgLUMgLVUkKEFSQ0gpCiAKZGlmZiAtLWdp
dCBhL2FyY2gvYXJtNjQva2VybmVsL3Zkc28vdmdldHJhbmRvbS5jIGIvYXJjaC9hcm02NC9rZXJu
ZWwvdmRzby92Z2V0cmFuZG9tLmMKaW5kZXggODMyZmUxOTUyOTJiLi5lNzdmNDVlMWZhMWQgMTAw
NjQ0Ci0tLSBhL2FyY2gvYXJtNjQva2VybmVsL3Zkc28vdmdldHJhbmRvbS5jCisrKyBiL2FyY2gv
YXJtNjQva2VybmVsL3Zkc28vdmdldHJhbmRvbS5jCkBAIC0yLDYgKzIsOCBAQAogCiAjaW5jbHVk
ZSA8dWFwaS9hc20tZ2VuZXJpYy9lcnJuby5oPgogCisjaW5jbHVkZSAiLi4vLi4vLi4vLi4vbGli
L3Zkc28vZ2V0cmFuZG9tLmMiCisKIHR5cGVvZihfX2N2ZHNvX2dldHJhbmRvbSkgX19rZXJuZWxf
Z2V0cmFuZG9tOwogCiBzc2l6ZV90IF9fa2VybmVsX2dldHJhbmRvbSh2b2lkICpidWZmZXIsIHNp
emVfdCBsZW4sIHVuc2lnbmVkIGludCBmbGFncywgdm9pZCAqb3BhcXVlX3N0YXRlLCBzaXplX3Qg
b3BhcXVlX2xlbikKZGlmZiAtLWdpdCBhL2FyY2gvYXJtNjQva2VybmVsL3Zkc28vdmdldHRpbWVv
ZmRheS5jIGIvYXJjaC9hcm02NC9rZXJuZWwvdmRzby92Z2V0dGltZW9mZGF5LmMKaW5kZXggOTk0
MWM1YjA0ZjE1Li4wOTBlNmE0NTc1MWQgMTAwNjQ0Ci0tLSBhL2FyY2gvYXJtNjQva2VybmVsL3Zk
c28vdmdldHRpbWVvZmRheS5jCisrKyBiL2FyY2gvYXJtNjQva2VybmVsL3Zkc28vdmdldHRpbWVv
ZmRheS5jCkBAIC02LDYgKzYsOCBAQAogICoKICAqLwogCisjaW5jbHVkZSAiLi4vLi4vLi4vLi4v
bGliL3Zkc28vZ2V0dGltZW9mZGF5LmMiCisKIGludCBfX2tlcm5lbF9jbG9ja19nZXR0aW1lKGNs
b2NraWRfdCBjbG9jaywgc3RydWN0IF9fa2VybmVsX3RpbWVzcGVjICp0cyk7CiBpbnQgX19rZXJu
ZWxfZ2V0dGltZW9mZGF5KHN0cnVjdCBfX2tlcm5lbF9vbGRfdGltZXZhbCAqdHYsIHN0cnVjdCB0
aW1lem9uZSAqdHopOwogaW50IF9fa2VybmVsX2Nsb2NrX2dldHJlcyhjbG9ja2lkX3QgY2xvY2tf
aWQsIHN0cnVjdCBfX2tlcm5lbF90aW1lc3BlYyAqcmVzKTsKZGlmZiAtLWdpdCBhL2FyY2gvYXJt
NjQva2VybmVsL3Zkc28zMi9NYWtlZmlsZSBiL2FyY2gvYXJtNjQva2VybmVsL3Zkc28zMi9NYWtl
ZmlsZQppbmRleCAwMGVmZGM1ZDIzNTQuLmY1MjFkNWU0YjVjZCAxMDA2NDQKLS0tIGEvYXJjaC9h
cm02NC9rZXJuZWwvdmRzbzMyL01ha2VmaWxlCisrKyBiL2FyY2gvYXJtNjQva2VybmVsL3Zkc28z
Mi9NYWtlZmlsZQpAQCAtOTUsMTAgKzk1LDYgQEAgaG9zdHByb2dzIDo9ICQobXVuZ2UpCiBjLW9i
ai12ZHNvIDo9IG5vdGUubwogYy1vYmotdmRzby1nZXR0aW1lb2ZkYXkgOj0gdmdldHRpbWVvZmRh
eS5vCiAKLWlmbmVxICgkKGMtZ2V0dGltZW9mZGF5LXkpLCkKLVZEU09fQ0ZMQUdTX2dldHRpbWVv
ZmRheV9vICs9IC1pbmNsdWRlICQoYy1nZXR0aW1lb2ZkYXkteSkKLWVuZGlmCi0KIFZEU09fQ0ZM
QUdTX1JFTU9WRV92Z2V0dGltZW9mZGF5Lm8gPSAkKENDX0ZMQUdTX0ZUUkFDRSkgLU9zCiAKICMg
QnVpbGQgcnVsZXMKZGlmZiAtLWdpdCBhL2FyY2gvYXJtNjQva2VybmVsL3Zkc28zMi92Z2V0dGlt
ZW9mZGF5LmMgYi9hcmNoL2FybTY0L2tlcm5lbC92ZHNvMzIvdmdldHRpbWVvZmRheS5jCmluZGV4
IDEyZDAyNTVjYzJjZi4uMWUzZjE0MWYwZmQ0IDEwMDY0NAotLS0gYS9hcmNoL2FybTY0L2tlcm5l
bC92ZHNvMzIvdmdldHRpbWVvZmRheS5jCisrKyBiL2FyY2gvYXJtNjQva2VybmVsL3Zkc28zMi92
Z2V0dGltZW9mZGF5LmMKQEAgLTgsNiArOCw4IEBACiAjZGVmaW5lIEJVSUxEX1ZEU08zMl82NAog
I2luY2x1ZGUgPHZkc28vZ2V0dGltZS5oPgogCisjaW5jbHVkZSAiLi4vLi4vLi4vLi4vbGliL3Zk
c28vZ2V0dGltZW9mZGF5LmMiCisKICNpZmRlZiBDT05GSUdfQ09NUEFUXzMyQklUX1RJTUUKIGlu
dCBfX3Zkc29fY2xvY2tfZ2V0dGltZShjbG9ja2lkX3QgY2xvY2ssCiAJCQkgc3RydWN0IG9sZF90
aW1lc3BlYzMyICp0cykKCi0tIAoyLjU2LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LXJpc2N2Cg==
