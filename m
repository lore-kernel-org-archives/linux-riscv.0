Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AEEC606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 07:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LsAzM95m;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PNrF7soJ;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Qkzx5MnF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xwP8dY8wwQIRo5spSM8dkHkqg/xHZJgkYXtu8jLbvSQ=; b=LsAzM95m80iRdSUPW6utB3KHe7
	uhOnw4TEi9HOr0SWFE6HSWIpkHLdmE5D6He9nZYmhrgWSClfBcDjed2KK/5QUuAZ6mjjPF9ssGN1u
	nwfshfTtqlGnxzYWenzyfT1xqoc74ftR54XrbOof8x2k4hbBJAgzFph57wqoIW9lvZ14gwizAWOJS
	VEZCSbuEmC9WCfNzD1FCZAEx2hwzsPgXUBJtPNckswLWAwgshHNRHveV+efP+JSg6ePPH2t4Y18X+
	m7Jcqt0x60fWwGSrBhpR7Saqm3keH0BpMmxIKJBChTZ6ljIy4HGxkkSw023BeguWq3dAQQ+AIGtkL
	/xe4RFSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNnx-0000000Gxsq-0fmN;
	Fri, 04 Dec 2026 07:34:05 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNla-0000000Gwx8-2Dmm;
	Fri, 04 Dec 2026 07:32:18 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369450;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1j4B1ERY4ZS/O/7sB8x3a0Pg9yV2kr2CWauDoHcJ3U0=;
	b=PNrF7soJ3U8OGsldTdofjcHFa9HOZpif5xfN0w4bdzIoCbK/119FGzVvMmLdp+8S1uD3AW
	fAMuGlVSAhALopbOqN3RJyQBpXq1Tkf+K9PHzQCQh8TKEBSX5r6FEux0Caqa0Y1LRH2e72
	bUwf8DaItR/Fu8MUUnnlXQYLsvSw/AUdGDlBPVsY2isCV/py2ajkGnIyBASy4DCIFqLvLC
	CrWbFJVHd0DQZsgMFZ3UziiwHQY+Pyv+tt9w+mP0h92ACoCsQPW3Zsqc/MZ8aS8zvX0b7y
	s1H2gVoZDowTjtYefoCJMZ49S0O4TnnHTk73XDuMKnbs4RKPZ6SORnvWZGp62g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369450;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1j4B1ERY4ZS/O/7sB8x3a0Pg9yV2kr2CWauDoHcJ3U0=;
	b=Qkzx5MnF+xyUXLAeXpy0ELiftBnLoDGWVBX0P69cYMlrIWfXRVtO0qf4UrZ0veBsQ6Mv3h
	8m9YjdS9YC0bXkBw==
Date: Fri, 04 Dec 2026 08:30:32 +0100
Subject: [PATCH 5/9] powerpc/vdso: Directly include the generic vDSO
 implementations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-vdso-generic-include-v1-5-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=2610;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=XEfc4F7KLKzRKhBCdfvKkyGNifLGyAsJ3Yp9Q/iFCps=;
 b=QFpeJa7YFwC+bJg/gPXnPi8K2ah7TBed7kyJBFKNoH1uf7Tn8X3X4N3N4YPHZseI4sfdmpVlR
 7G/IBBRqvsmAUpWClBr1QvPh7ZMFDPpe9+FF/3xLGcXHKrPld5CajQO
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_233156_029483_58C23397 
X-CRM114-Status: UNSURE (   9.46  )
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
V2Vpw59zY2h1aCA8dGhvbWFzLndlaXNzc2NodWhAbGludXRyb25peC5kZT4KLS0tCiBhcmNoL3Bv
d2VycGMva2VybmVsL3Zkc28vTWFrZWZpbGUgICAgICAgIHwgMTAgKy0tLS0tLS0tLQogYXJjaC9w
b3dlcnBjL2tlcm5lbC92ZHNvL3ZnZXRyYW5kb20uYyAgICB8ICAyICsrCiBhcmNoL3Bvd2VycGMv
a2VybmVsL3Zkc28vdmdldHRpbWVvZmRheS5jIHwgIDIgKysKIDMgZmlsZXMgY2hhbmdlZCwgNSBp
bnNlcnRpb25zKCspLCA5IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2FyY2gvcG93ZXJwYy9r
ZXJuZWwvdmRzby9NYWtlZmlsZSBiL2FyY2gvcG93ZXJwYy9rZXJuZWwvdmRzby9NYWtlZmlsZQpp
bmRleCAwZDFhNDk1Mjk4ODUuLjM4NmViMzc3ODkzNCAxMDA2NDQKLS0tIGEvYXJjaC9wb3dlcnBj
L2tlcm5lbC92ZHNvL01ha2VmaWxlCisrKyBiL2FyY2gvcG93ZXJwYy9rZXJuZWwvdmRzby9NYWtl
ZmlsZQpAQCAtMTEsMTkgKzExLDExIEBAIG9iai12ZHNvNjQgPSBzaWd0cmFtcDY0LTY0Lm8gZ2V0
dGltZW9mZGF5LTY0Lm8gZGF0YXBhZ2UtNjQubyBjYWNoZWZsdXNoLTY0Lm8gbm90CiBvYmotdmRz
bzMyICs9IGdldHJhbmRvbS0zMi5vIHZnZXRyYW5kb20tY2hhY2hhLTMyLm8KIG9iai12ZHNvNjQg
Kz0gZ2V0cmFuZG9tLTY0Lm8gdmdldHJhbmRvbS1jaGFjaGEtNjQubwogCi1pZm5lcSAoJChjLWdl
dHRpbWVvZmRheS15KSwpCi0gIENGTEFHU192Z2V0dGltZW9mZGF5LTMyLm8gKz0gLWluY2x1ZGUg
JChjLWdldHRpbWVvZmRheS15KQogIyBHbyBwcmlvciB0byAxLjE2LnggYXNzdW1lcyByMzAgaXMg
bm90IGNsb2JiZXJlZCBieSBhbnkgVkRTTyBjb2RlLiBUaGF0IHVzZWQgdG8gYmUgdHJ1ZQogIyBi
eSBhY2NpZGVudCB3aGVuIHRoZSBWRFNPIHdhcyBoYW5kLXdyaXR0ZW4gYXNtIGNvZGUsIGJ1dCBt
YXkgbm90IGJlIG5vdyB0aGF0IHRoZSBWRFNPIGlzCiAjIGNvbXBpbGVyIGdlbmVyYXRlZC4gVG8g
YXZvaWQgYnJlYWtpbmcgR28gdGVsbCBHQ0Mgbm90IHRvIHVzZSByMzAuIEltcGFjdCBvbiBjb2Rl
CiAjIGdlbmVyYXRpb24gaXMgbWluaW1hbCwgaXQgd2lsbCBqdXN0IHVzZSByMjkgaW5zdGVhZC4K
LSAgQ0ZMQUdTX3ZnZXR0aW1lb2ZkYXktNjQubyArPSAtaW5jbHVkZSAkKGMtZ2V0dGltZW9mZGF5
LXkpICQoY2FsbCBjYy1vcHRpb24sIC1mZml4ZWQtcjMwKQotZW5kaWYKLQotaWZuZXEgKCQoYy1n
ZXRyYW5kb20teSksKQotICBDRkxBR1NfdmdldHJhbmRvbS0zMi5vICs9IC1pbmNsdWRlICQoYy1n
ZXRyYW5kb20teSkKLSAgQ0ZMQUdTX3ZnZXRyYW5kb20tNjQubyArPSAtaW5jbHVkZSAkKGMtZ2V0
cmFuZG9tLXkpCi1lbmRpZgorQ0ZMQUdTX3ZnZXR0aW1lb2ZkYXktNjQubyArPSAkKGNhbGwgY2Mt
b3B0aW9uLCAtZmZpeGVkLXIzMCkKIAogIyBCdWlsZCBydWxlcwogCmRpZmYgLS1naXQgYS9hcmNo
L3Bvd2VycGMva2VybmVsL3Zkc28vdmdldHJhbmRvbS5jIGIvYXJjaC9wb3dlcnBjL2tlcm5lbC92
ZHNvL3ZnZXRyYW5kb20uYwppbmRleCBjYzc5Yjk2MGE1NDEuLmUxNjRlMjA1MjYxNSAxMDA2NDQK
LS0tIGEvYXJjaC9wb3dlcnBjL2tlcm5lbC92ZHNvL3ZnZXRyYW5kb20uYworKysgYi9hcmNoL3Bv
d2VycGMva2VybmVsL3Zkc28vdmdldHJhbmRvbS5jCkBAIC03LDYgKzcsOCBAQAogI2luY2x1ZGUg
PGxpbnV4L3RpbWUuaD4KICNpbmNsdWRlIDxsaW51eC90eXBlcy5oPgogCisjaW5jbHVkZSAiLi4v
Li4vLi4vLi4vbGliL3Zkc28vZ2V0cmFuZG9tLmMiCisKIHNzaXplX3QgX19jX2tlcm5lbF9nZXRy
YW5kb20odm9pZCAqYnVmZmVyLCBzaXplX3QgbGVuLCB1bnNpZ25lZCBpbnQgZmxhZ3MsIHZvaWQg
Km9wYXF1ZV9zdGF0ZSwKIAkJCSAgICAgc2l6ZV90IG9wYXF1ZV9sZW4pCiB7CmRpZmYgLS1naXQg
YS9hcmNoL3Bvd2VycGMva2VybmVsL3Zkc28vdmdldHRpbWVvZmRheS5jIGIvYXJjaC9wb3dlcnBj
L2tlcm5lbC92ZHNvL3ZnZXR0aW1lb2ZkYXkuYwppbmRleCA0YjcxMmZiMDFhM2YuLjExYTY5NDEx
ZTA0YSAxMDA2NDQKLS0tIGEvYXJjaC9wb3dlcnBjL2tlcm5lbC92ZHNvL3ZnZXR0aW1lb2ZkYXku
YworKysgYi9hcmNoL3Bvd2VycGMva2VybmVsL3Zkc28vdmdldHRpbWVvZmRheS5jCkBAIC01LDYg
KzUsOCBAQAogI2luY2x1ZGUgPGxpbnV4L3RpbWUuaD4KICNpbmNsdWRlIDxsaW51eC90eXBlcy5o
PgogCisjaW5jbHVkZSAiLi4vLi4vLi4vLi4vbGliL3Zkc28vZ2V0dGltZW9mZGF5LmMiCisKICNp
ZmRlZiBfX3Bvd2VycGM2NF9fCiBpbnQgX19jX2tlcm5lbF9jbG9ja19nZXR0aW1lKGNsb2NraWRf
dCBjbG9jaywgc3RydWN0IF9fa2VybmVsX3RpbWVzcGVjICp0cywKIAkJCSAgICAgY29uc3Qgc3Ry
dWN0IHZkc29fdGltZV9kYXRhICp2ZCkKCi0tIAoyLjU2LjEKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGlu
dXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
