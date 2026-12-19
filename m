Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBB4606A32F
	for <linux-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 13:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DFX2cZXF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIqz1sbR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=D13ReSqTLdnOxQHNuxMDNf0YXI06/0vtowYsoF304qI=; b=DFX2cZXF/BcqercKZc3GG85BCu
	EXY8AaMnTszjs+S7XvRfsWjzXDhO+J8hkRP8nP6o4Bc0iUoz0C3+IgqEgQfost8uKcTPNP/hOSswG
	gr/1PJYhL0cLFiRxvmWUgVgnmY6NrP/Lqpfa37Kajbe6bxtTM9wDiG+UKjHqyx8PXsLH1a1ZvMm/i
	zhCJwF995NTkzH9L04YIM6sEHQUk8KMhVZ93QEzDN6lknTEkw6sQQ4pC0RHit5Gvtjw8aYNtyr7vZ
	taKy5XPM8+pjrDKuB37sXEnaEA9cp5u7yEho0Rt0yLUYBpsleZJBTi94RtjGM7WVb1dQebC7MhKMq
	Cdz6EtdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeubj-00000004swb-1NHy;
	Sat, 19 Dec 2026 13:36:19 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeubf-00000004svw-2cyL
	for linux-riscv@lists.infradead.org;
	Sat, 19 Dec 2026 13:36:17 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so3011172a12.0
        for <linux-riscv@lists.infradead.org>; Sat, 19 Dec 2026 05:36:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687373; x=1798292173; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iV/EsN951nGgXDbqkBlYnNy23UbhMVcnxuoDKkNar8g=;
        b=SIqz1sbRG/9s32RLyDFQi71LhBIvxldYyeAknwtjEWzLrV1TkpgxcNKIdxLWMq5pw2
         pXcUlAAeQCqYiGDjbKByq0xqTYjb7t7Toar7YEsBg+xAvoAjEblpbVSzlhB9yxEPQ2rR
         BzeVEBH4XjbE9nYEs604PR2WMJQnas6ijoVakdgotgYGqiXxWTFTEiNgIMCHyBozv9Mf
         agjoObNMKhIAEkYqxdgPtlH+AS+UeMLA28hVzm1izQAaiZRiDGzgfwTDwQgsrl/41iIV
         fGrU2HlYa28cDoBvCDchQptyu93lHyvr5ZRxex4TWsxYr/Tkr9VL42GM12vtUYp3+Z9w
         1C5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687373; x=1798292173;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iV/EsN951nGgXDbqkBlYnNy23UbhMVcnxuoDKkNar8g=;
        b=P0wjnM99skLvXR0v5ZOEY7DyXPi604wqO1rartlxHalIc+4mEhxVovl1Z5NHwFz1Ew
         qtMwTybtmIj3tkSAKVkaAzrv5eWliCOpwNtPuyAIK0oenm8ok1p5Xy24c8V6UYcuxDKu
         DUGjDm2HUPUVB3kr3YfkIePWAE4B9cT9rh+q1dEEglAtlxHkYYvTBTnAj1XqkWUjczvh
         Jq39DMR7zlAKm8r4fJiy2frOSIIXCQ9uS8v/Wo2QUvQYgwwLvm4AlUTp8Ww7aMJ0swOO
         3WR6ApniW4fkttExLwwBxNetofIHZgc0Qiwc7t3u1w4hRMmzXTriZ5mcoBhfNkgglPUL
         CZXg==
X-Forwarded-Encrypted: i=1; AL+hErE0IIz0FHooFpmn0xeSOqE9qKtPDvOiJvXC3H0Bj5LTdTRwKhXJv6MUjU9mzbPpTy0UWVFxrvPoMfYMuw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHKMLfQvq3D/yq9UC1Qcb1vgWkbZsqXFkTYFEaiKV4BkoeklX1V
	rNKdBdYOrvIpBIkmcntfvaVbak+YHZchiKdQX/9AqzAQ14Sbbvw3+rSb
X-Gm-Gg: AZFdTZfNljaiuk+tUS1ZGYmZxLPvsKv5sGEaWfvqKrBl+f8x7Y010YM+6mqJJpn4+IC
	uYmfLsflPIXeJOui47le7S86woZew9xDuQQLXfDVVw10QWtI/Hpcsfg8KHyqJsiFSQXaHIZRbtD
	eWNBy7WmFQtRGTaA2EQq/L+O3vPJ/qictDBHn57frg8iSwuau9lQZhcSIPqMK11eihwVMP+RAFs
	xkx3XlpaQ2u7uya6xt3KSLEzHneyhB1fUjwUr8VKSBXf5dWVTvgcvzaz/bF7s88jMOfTqhvGSQi
	ZZIo/iCMdit0bmmjphtxJBDEYfpFnALYMCdktiYZx56IA9bQfSh6jzKgY9w96lHI4Ve56pLmW/8
	4PbnYiO1fUIeLRki4jwB9XuB5uiaznVF+Yba7k1zA2pxOlGKgBPw2h3Zy7YaCAVR2JWozGdGwqu
	7S9DoxozS+kVx8UUs3kCgEXwDB+ChYpJjckaBTlAxXx6umRhvSgSgzMunrkWm8Fe/fGmf1weH1y
	AIWnrvI3r/rGlnBevLm2EW6jyWoIGNHtsY7Tx4GznCptccAXI3kBbeOS6afLbUa4V2yG4/w86y9
	aoIwauQ3G8ApbrXuUp/cr1SClWwwwq6g+mI9tN9XsPWD6bkRMhGSlNs7BA==
X-Received: by 2002:a05:6402:50cf:b0:6c5:6fb5:8829 with SMTP id 4fb4d7f45d1cf-6ce64493efamr591618a12.9.1797687373496;
        Sat, 19 Dec 2026 05:36:13 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.230])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f608b1sm438887a12.13.2026.12.19.05.36.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:36:13 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	guoren@kernel.org,
	qingfang.deng@linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] riscv: errata: use the T-Head cache operations on the C908
Date: Sat, 19 Dec 2026 13:36:01 +0000
Message-ID: <20261219133601.1600094-1-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_053615_777254_6E0C3E3C 
X-CRM114-Status: GOOD (  20.47  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIEM5MDggaW1wbGVtZW50cyBaaWNib20sIHNvIHRoZSBrZXJuZWwgdXNlcyBjYm8uY2xlYW4g
YW5kIGZyaWVuZHMgZm9yCmRldmljZXMgdGhhdCBkbyBub3Qgc25vb3AgdGhlIGNhY2hlcy4gQnV0
IG9uIHRoaXMgY29yZSB0aGUgZGF0YSBvZiBhCmNsZWFuIGNhbiBzdGlsbCBiZSBvbiBpdHMgd2F5
IHRvIHRoZSBtZW1vcnkgYWZ0ZXIgYSBmZW5jZSwgYW5kIGV2ZW4KYWZ0ZXIgdGhlIHdyaXRlIHRv
IGEgZGV2aWNlIHJlZ2lzdGVyIHRoYXQgZm9sbG93cyBpdC4gVGhlIGRldmljZSB0aGVuCnJlYWRz
IHdoYXQgd2FzIGluIHRoZSBtZW1vcnkgYmVmb3JlLgoKT24gYSBTaWZsb3dlciBTRjIxSDg4OTgg
YWJvdXQgb25lIG9mIDE0MCwwMDAgcGFja2V0cyBzZW50IGJ5IHRoZSBDUFUKbGVmdCB0aGUgRXRo
ZXJuZXQgcG9ydCB3aXRoIDE2IHRvIDIwMCBieXRlcyBvZiBvbGQgbWVtb3J5IGNvbnRlbnRzLgoK
SW4gZmxvb2RzIG9mIDIwMC1ieXRlIHBhY2tldHMsIHdpdGggdGhpcyBiZXR3ZWVuIGRtYV9tYXBf
c2luZ2xlKCkgYW5kCnRoZSB3cml0ZSBvZiB0aGUgZGVzY3JpcHRvcjoKCiAgbm90aGluZyAgICAg
MjMgYmFkIHBhY2tldHMgb2YgMy40IG1pbGxpb24KICBkbWFfd21iKCkgICAxMyBvZiAxLjQgbWls
bGlvbgogIG1iKCkgICAgICAgICA4IG9mIDEuNCBtaWxsaW9uCiAgdGguc3luYy5zICAgIDAgb2Yg
Mi4wIG1pbGxpb24KClRoZSBjYWNoZSBvcGVyYXRpb25zIGZvciB0aGUgb2xkZXIgVC1IZWFkIGNv
cmVzIGVuZCB3aXRoIHRoLnN5bmMucy4gVGhlCkM5MDggaGFzIHRoZSBzYW1lIGluc3RydWN0aW9u
cywgc28gdXNlIHRoZXNlIG9wZXJhdGlvbnMgdGhlcmUgdG9vLiBUaGV5CnRha2UgcHJlY2VkZW5j
ZSBvdmVyIHRoZSBaaWNib20gb25lcy4gV2l0aCB0aGlzIHBhdGNoIHRoZXJlIHdhcyBubyBiYWQK
cGFja2V0IGluIDMuNSBtaWxsaW9uLgoKQW4gQUkgYXNzaXN0YW50IChDbGF1ZGUpIGhlbHBlZCB0
byBmaW5kIHRoZSBidWcsIHdyaXRlIHRoZSBwYXRjaCBhbmQKdGVzdCBpdC4KClN1Z2dlc3RlZC1i
eTogUWluZ2ZhbmcgRGVuZyA8cWluZ2ZhbmcuZGVuZ0BsaW51eC5kZXY+ClNpZ25lZC1vZmYtYnk6
IE1hdGV1c3ogVHJ6ZXNpxYRza2kgPG1hdGpzczMzNDZAZ21haWwuY29tPgotLS0KdjI6Ci0gdXNl
IHRoZSBleGlzdGluZyBULUhlYWQgY2FjaGUgb3BlcmF0aW9ucyBpbnN0ZWFkIG9mIGEgbmV3IGVy
cmF0dW0gdGhhdAogIGFkZHMgdGguc3luYy5zIGFmdGVyIHRoZSBaaWNib20gb25lcywgYXMgc3Vn
Z2VzdGVkIGJ5IFFpbmdmYW5nIERlbmcuCi0gdjE6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xp
bnV4LXJpc2N2LzIwMjYxMjE4MTk0NjEzLjI4OTU0MjQtMS1tYXRqc3MzMzQ2QGdtYWlsLmNvbS8K
CkkgZm91bmQgdGhpcyB3aXRoIElQc2VjOiB0aGUgYmFkIHBhY2tldHMgZmFpbGVkIHRoZSBpbnRl
Z3JpdHkgY2hlY2ssIGFuZAphIGNhcHR1cmUgc2hvd2VkIG9sZCBwbGFpbnRleHQsIG9yIHBhcnRz
IG9mIG9sZGVyIHBhY2tldHMsIHdoZXJlIHRoZQpjaXBoZXJ0ZXh0IHNob3VsZCBiZS4KClRlc3Rl
ZCBvbiA2LjE4LjY4IG9uIGEgQmFuYW5hIFBpIEJQSS1SVjIsIHdpdGggQ09ORklHX1JJU0NWX0lT
QV9aSUNCT00KZW5hYmxlZCB0b28uIFRoZSBzcGVlZCBvZiBOQVQgYW5kIElQc2VjIGRpZCBub3Qg
Y2hhbmdlLiBPbiBmb3ItbmV4dCBJCm9ubHkgYnVpbHQgaXQsIGJlY2F1c2UgdGhlIFNvQyBpcyBu
b3Qgc3VwcG9ydGVkIGluIG1haW5saW5lLiBJIGhhdmUgbm8Kb3RoZXIgYm9hcmQgd2l0aCBhIEM5
MDggKHN1Y2ggYXMgdGhlIEsyMzApIGFuZCBubyBlcnJhdGEgZG9jdW1lbnQgZnJvbQpULUhlYWQs
IHNvIHRoZSBkZXNjcmlwdGlvbiBpcyBiYXNlZCBvbiB0aGUgdGVzdHMuCgogYXJjaC9yaXNjdi9l
cnJhdGEvdGhlYWQvZXJyYXRhLmMgfCA4ICsrKysrKystCiAxIGZpbGUgY2hhbmdlZCwgNyBpbnNl
cnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9lcnJhdGEv
dGhlYWQvZXJyYXRhLmMgYi9hcmNoL3Jpc2N2L2VycmF0YS90aGVhZC9lcnJhdGEuYwppbmRleCA2
ZjFjNjgzZjBlYzAuLjliMjhlOGY3YTNhMiAxMDA2NDQKLS0tIGEvYXJjaC9yaXNjdi9lcnJhdGEv
dGhlYWQvZXJyYXRhLmMKKysrIGIvYXJjaC9yaXNjdi9lcnJhdGEvdGhlYWQvZXJyYXRhLmMKQEAg
LTI0LDYgKzI0LDggQEAKICNkZWZpbmUgQ1NSX1RIX1NYU1RBVFVTCQkweDVjMAogI2RlZmluZSBT
WFNUQVRVU19NQUVFCQlfQUMoMHgyMDAwMDAsIFVMKQogCisjZGVmaW5lIFRIRUFEX0M5MDhfQVJD
SF9JRAkweDgwMDAwMDAwMDkxNDBkMDBVTAorCiBzdGF0aWMgYm9vbCBlcnJhdGFfcHJvYmVfbWFl
KHVuc2lnbmVkIGludCBzdGFnZSwKIAkJCSAgICAgdW5zaWduZWQgbG9uZyBhcmNoX2lkLCB1bnNp
Z25lZCBsb25nIGltcGlkKQogewpAQCAtMTEyLDcgKzExNCwxMSBAQCBzdGF0aWMgYm9vbCBlcnJh
dGFfcHJvYmVfY21vKHVuc2lnbmVkIGludCBzdGFnZSwKIAlpZiAoIUlTX0VOQUJMRUQoQ09ORklH
X0VSUkFUQV9USEVBRF9DTU8pKQogCQlyZXR1cm4gZmFsc2U7CiAKLQlpZiAoYXJjaF9pZCAhPSAw
IHx8IGltcGlkICE9IDApCisJLyoKKwkgKiBUaGUgQzkwOCBhbHNvIGhhcyBaaWNib20sIGJ1dCBh
IGZlbmNlIGRvZXMgbm90IHdhaXQgdW50aWwgdGhlIGRhdGEKKwkgKiBvZiBhIGNhY2hlIGNsZWFu
IGhhcyByZWFjaGVkIHRoZSBtZW1vcnkuIHRoLnN5bmMucyBkb2VzLgorCSAqLworCWlmIChhcmNo
X2lkICE9IFRIRUFEX0M5MDhfQVJDSF9JRCAmJiAoYXJjaF9pZCAhPSAwIHx8IGltcGlkICE9IDAp
KQogCQlyZXR1cm4gZmFsc2U7CiAKIAlpZiAoc3RhZ2UgPT0gUklTQ1ZfQUxURVJOQVRJVkVTX0VB
UkxZX0JPT1QpCi0tIAoyLjQ3LjMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMu
aW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LXJpc2N2Cg==
