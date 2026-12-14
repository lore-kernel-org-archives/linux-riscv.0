Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E07606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 17:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y/J/bG0X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QeUfjHh/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B0cL90BQJezsm1K81si9IUEml2zr4mFZWSF8iPMiyMI=; b=Y/J/bG0XpBeBjw30rvCde0Eroe
	wxcaQ7C67NfLhb7RpFnBLw8GVA4xWvUYwAn+8gMi23+FtSJiNzdq1eR5kYkIp8ZGGDT4SW8xuXLFk
	MbufQm9jPlkTvXC5bLfSFK7ij6xE91BraW0foPtdyWx0mvi8ekgJ0QdiiMCp3dne+Wl2M26Pip5JF
	Cavp2dxdqMOpHbVRP8C1FdViBaFcB7FloBQM574S6BFyqC48tHFLta6FNduUhPXe0BRstgmyAVa8J
	XsQzDykXu3tOfs9qAHMa13yc7dfhYAfKDAp32LPBNpUuQTBbdp29pDDX2apuPpcJqTbLzHpibdi2i
	3zSLB47g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9S7-00000008JqV-0iGg;
	Mon, 14 Dec 2026 17:03:07 +0000
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9S2-00000008Jom-2ASz
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 17:03:05 +0000
Received: by mail-dl1-x122b.google.com with SMTP id a92af1059eb24-1a2761c69fbso6479950c88.0
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 09:03:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267781; x=1797872581; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cHcKiskTNUk07tSRDvxVgEeC/qWMOBK0BJlQxPvlJL0=;
        b=QeUfjHh/PG2I0x9WPFXSvcY60gM5hlE8G+V3FsqQFr45vLwG/4kucqpAwMSI3U00yG
         YUQpEf4UDgsahEJuXMAXZ0HA+pHleI5CFG22njllxnf3V0Ua73kBFterWVA9Mmni7o7X
         tFLf2GZ+eDDIgssVvaK9oTlWZahqN3ZjdLioeIxjuaBEjSLS+xDtvxMUVgjqAYRQMkSu
         BMCbxKj7R+6opWEdFKN/rSkDrl8tjK0KBo9O7JITHuGOa+MErJYxO3XMonTVN4CvyV+l
         OOz5YU2ofe+2/gpj3SH1MvVwRogkZbL4Ttau86Sp7jbTJtYBanITvgbIOC1OmzN5Jh7s
         JUNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267781; x=1797872581;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cHcKiskTNUk07tSRDvxVgEeC/qWMOBK0BJlQxPvlJL0=;
        b=KuG7ZXfNKX2v6w3CNKX5KHcV/dQwJ4Epo6FRtl9gmEH2GK9SFTFOvN2RW9PTt1+Pwf
         7GY5RBJyJWFzIFiTUn72EXPiAcmsc/pu7OddQaFzIoiYRYaZ50Np7UIg2cfk+eEHdcYG
         r259xcMCe9n62tJl4v5+NBuqk2QssK97OWxXe103rqcUIP2CrW9Ib7UGC9+qde3y5GpY
         kJqc6yKmMLn+0YIYMRcw7FoSNvE0G+Gj3sOG6qMH8z0gJPLtKdVIzH5Z6SqgDtJFXfHM
         btjrEiDuMooBi5v/dIMe3shrltM+a/ZDrN4QT7r8jgJxR/Gl1rDzNokCSnL8lGa80n2T
         wQrQ==
X-Gm-Message-State: AB4q+uE408NjPSQmixtjv51iJlYBUss1wsorFsEiX6WjpCLZ2syz1/N8
	jnULYA3p7nyuOnCcerDIA/629w59OK2WZnfAUbJQTwegQnU1VZKCKaZhSjKAS02C
X-Gm-Gg: AZFdTZfZkf5v6kSPoVLd9ag0iaTgyoMoPSTISt/J5Y0bgMelR0LjmuoJe1PwKgekjb8
	5aHKa9OOBLAIZSFzXBxbtYoRVXmmlw4tBBXjYXO5Boo3LXMYBmycWPmGEjLGtm2nKYj0q/5Jl9y
	XVIuF5vRkJ9JAp7KbLWz5tatTpS16rlC1kR2rmlLtgmLiW+X/PbSl01G+RFZji4Cxsdg+dFCZHa
	0Fe7XtQsM3z6nhsQs8A3JS0fbBkCUodbtEFT0OrdskKP8w3wmXDDRPjGi/1jR4vuqbWJab0OfDF
	bGCd1N2RRF8na/oCpqUsjJM2gRsX4nzg37wHOycoomVmQPNaNCpNwUmFWdjCT4FMAyAV2S3rdmP
	BDp3R4TyuIo1/VGEJXRgr0IeHKFA0FjzIWPgGUR1FWRy2fOENai8Bwgx9YoAzCAPRnfhVKfjLzm
	vXrRO1p5EqV1jOiL7TfhNoGZRJxeSv/NhP0LZwZMt+LAPROqcynqB3xe4DE4M4xEi4ZK/05JW+k
	XYPrTR1/dtdHSIEIXXZbeIZU/XeiuBN02Vv3WleajxARReAsBhD2VrtX47TEmM9YDBEqcfOqXMS
	O7wQmfAJcFQOytzRjUJfrA0=
X-Received: by 2002:a05:7300:5410:b0:386:a1ae:6762 with SMTP id 5a478bee46e88-389f63fc98emr9621641eec.36.1797267781309;
        Mon, 14 Dec 2026 09:03:01 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm29795295eec.26.2026.12.14.09.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:03:00 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-riscv@lists.infradead.org
Cc: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Deepak Gupta <debug@rivosinc.com>,
	Zong Li <zong.li@sifive.com>,
	Jisheng Zhang <jszhang@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 2/2] selftests/riscv: shadow stack must not leak on a failed clone3
Date: Mon, 14 Dec 2026 14:02:50 -0300
Message-ID: <20261214170250.341275-3-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214170250.341275-1-ivanrwcm25@gmail.com>
References: <20261214170250.341275-1-ivanrwcm25@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_090302_563622_C2BC8C55 
X-CRM114-Status: GOOD (  19.79  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	HK_RANDOM_FROM,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U2FtZSBjbG9uZTMgYmFkLXBpZGZkIGNoZWNrIGFzIHRoZSBhcm02NCBHQ1Mgc2VsZnRlc3QuCgpT
aWduZWQtb2ZmLWJ5OiBJdsOhbiBFemVxdWllbCBSb2RyaWd1ZXogPGl2YW5yd2NtMjVAZ21haWwu
Y29tPgotLS0KQ2hhbmdlcyBpbiB2NDoKLSBSZXNlbmQgd2l0aCB0aGUgcmlzY3YgZml4LiBObyBj
b2RlIGNoYW5nZSBmcm9tIHYzLgoKdjM6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LXJp
c2N2LzIwMjYxMDI4MTU0MzE1LjEyNzI3MDUtNS1pdmFucndjbTI1QGdtYWlsLmNvbS8KCiB0b29s
cy90ZXN0aW5nL3NlbGZ0ZXN0cy9yaXNjdi9jZmkvTWFrZWZpbGUgICAgfCAgIDUgKy0KIC4uLi9z
ZWxmdGVzdHMvcmlzY3YvY2ZpL3Noc3RrLWNsb25lLXBpZGZkLmMgICB8IDE3MyArKysrKysrKysr
KysrKysrKysKIDIgZmlsZXMgY2hhbmdlZCwgMTc3IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24o
LSkKIGNyZWF0ZSBtb2RlIDEwMDY0NCB0b29scy90ZXN0aW5nL3NlbGZ0ZXN0cy9yaXNjdi9jZmkv
c2hzdGstY2xvbmUtcGlkZmQuYwoKZGlmZiAtLWdpdCBhL3Rvb2xzL3Rlc3Rpbmcvc2VsZnRlc3Rz
L3Jpc2N2L2NmaS9NYWtlZmlsZSBiL3Rvb2xzL3Rlc3Rpbmcvc2VsZnRlc3RzL3Jpc2N2L2NmaS9N
YWtlZmlsZQppbmRleCA0MThiNGI1MzI1YTUuLmRiZWNiMWZkM2I4MiAxMDA2NDQKLS0tIGEvdG9v
bHMvdGVzdGluZy9zZWxmdGVzdHMvcmlzY3YvY2ZpL01ha2VmaWxlCisrKyBiL3Rvb2xzL3Rlc3Rp
bmcvc2VsZnRlc3RzL3Jpc2N2L2NmaS9NYWtlZmlsZQpAQCAtMTMsMTAgKzEzLDEzIEBAIGVuZGlm
CiAKIAogaWZlcSAoJChzaGVsbCAkKENDKSAkKENGTEFHUykgLW5vc3RkbGliIC14YyAvZGV2L251
bGwgLW8gL2Rldi9udWxsID4gL2Rldi9udWxsIDI+JjE7IGVjaG8gJCQ/KSwwKQotVEVTVF9HRU5f
UFJPR1MgOj0gY2ZpdGVzdHMKK1RFU1RfR0VOX1BST0dTIDo9IGNmaXRlc3RzIHNoc3RrLWNsb25l
LXBpZGZkCiAKICQoT1VUUFVUKS9jZml0ZXN0czogY2ZpdGVzdHMuYyBzaGFkb3dzdGFjay5jCiAJ
JChDQykgLW8gJEAgJChDRkxBR1MpICQoTERGTEFHUykgJF4KKworJChPVVRQVVQpL3Noc3RrLWNs
b25lLXBpZGZkOiBzaHN0ay1jbG9uZS1waWRmZC5jCisJJChDQykgLW8gJEAgJChDRkxBR1MpICQo
TERGTEFHUykgJF4KIGVsc2UKIAogJChzaGVsbCBlY2hvICJUb29sY2hhaW4gZG9lc24ndCBzdXBw
b3J0IENGSSwgc2tpcHBpbmcgQ0ZJIGtzZWxmdGVzdC4iID4mMikKZGlmZiAtLWdpdCBhL3Rvb2xz
L3Rlc3Rpbmcvc2VsZnRlc3RzL3Jpc2N2L2NmaS9zaHN0ay1jbG9uZS1waWRmZC5jIGIvdG9vbHMv
dGVzdGluZy9zZWxmdGVzdHMvcmlzY3YvY2ZpL3Noc3RrLWNsb25lLXBpZGZkLmMKbmV3IGZpbGUg
bW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwMDAwLi4xZjE2ZDljNTEzZTYKLS0tIC9kZXYvbnVs
bAorKysgYi90b29scy90ZXN0aW5nL3NlbGZ0ZXN0cy9yaXNjdi9jZmkvc2hzdGstY2xvbmUtcGlk
ZmQuYwpAQCAtMCwwICsxLDE3MyBAQAorLy8gU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEdQTC0y
LjAKKy8qCisgKiBjbG9uZTMoQ0xPTkVfVk18Q0xPTkVfUElERkQpIHdpdGggYW4gdW53cml0YWJs
ZSBwaWRmZCBwb2ludGVyIG11c3QKKyAqIG5vdCBsZWFrIGEgc2hhZG93LXN0YWNrIFZNQS4gY29w
eV90aHJlYWQoKSBtYXBzIG9uZSwgdGhlbiBwdXRfdXNlcigpCisgKiBmYWlscyBhbmQgY29weV9w
cm9jZXNzKCkgY2FsbHMgZXhpdF90aHJlYWQoKS4gV2l0aG91dCBIQVZFX0VYSVRfVEhSRUFECisg
KiB0aGF0IGZyZWUgaXMgYSBuby1vcCBhbmQgdGhlIFZNQSBzdGF5cyBpbiB0aGUgcGFyZW50J3Mg
bW0uCisgKgorICogQWZ0ZXIgZW5hYmxpbmcgdGhlIHNoYWRvdyBzdGFjaywgZG8gbm90IHJldHVy
biBmcm9tIG1haW4oKTogbGliYworICogZnJhbWVzIGFib3ZlIHRoYXQgcG9pbnQgaGF2ZSBubyBz
aGFkb3ctc3RhY2sgZW50cmllcy4KKyAqLworI2RlZmluZSBfR05VX1NPVVJDRQorCisjaW5jbHVk
ZSA8ZXJybm8uaD4KKyNpbmNsdWRlIDxsaW51eC9wcmN0bC5oPgorI2luY2x1ZGUgPGxpbnV4L3Nj
aGVkLmg+CisjaW5jbHVkZSA8c2NoZWQuaD4KKyNpbmNsdWRlIDxzaWduYWwuaD4KKyNpbmNsdWRl
IDxzdGRpbnQuaD4KKyNpbmNsdWRlIDxzdGRpby5oPgorI2luY2x1ZGUgPHN0ZGxpYi5oPgorI2lu
Y2x1ZGUgPHN0cmluZy5oPgorI2luY2x1ZGUgPHN5cy9tbWFuLmg+CisjaW5jbHVkZSA8c3lzL3N5
c2NhbGwuaD4KKyNpbmNsdWRlIDxzeXMvd2FpdC5oPgorI2luY2x1ZGUgPHVuaXN0ZC5oPgorCisj
aW5jbHVkZSAiLi4vLi4va3NlbGZ0ZXN0LmgiCisjaW5jbHVkZSAiY2ZpX3J2X3Rlc3QuaCIKKwor
I2lmbmRlZiBfX05SX2Nsb25lMworI2RlZmluZSBfX05SX2Nsb25lMyA0MzUKKyNlbmRpZgorCisj
aWZuZGVmIFBSX0dFVF9TSEFET1dfU1RBQ0tfU1RBVFVTCisjZGVmaW5lIFBSX0dFVF9TSEFET1df
U1RBQ0tfU1RBVFVTCTc0CisjZW5kaWYKKyNpZm5kZWYgUFJfU0VUX1NIQURPV19TVEFDS19TVEFU
VVMKKyNkZWZpbmUgUFJfU0VUX1NIQURPV19TVEFDS19TVEFUVVMJNzUKKyNlbmRpZgorI2lmbmRl
ZiBQUl9TSEFET1dfU1RBQ0tfRU5BQkxFCisjZGVmaW5lIFBSX1NIQURPV19TVEFDS19FTkFCTEUJ
CSgxVUwgPDwgMCkKKyNlbmRpZgorCisjZGVmaW5lIE5DTE9ORQkJCTE2CisjZGVmaW5lIFNUQUNL
X1NJWkUJCSg2NCAqIDEwMjQpCisKK3N0YXRpYyBpbnQgY291bnRfc3Nfdm1hcyh2b2lkKQorewor
CUZJTEUgKmY7CisJY2hhciBsaW5lWzI1Nl07CisJaW50IHZtYXMgPSAwOworCisJZiA9IGZvcGVu
KCIvcHJvYy9zZWxmL3NtYXBzIiwgInIiKTsKKwlpZiAoIWYpCisJCWtzZnRfZXhpdF9mYWlsX21z
ZygiZm9wZW4gL3Byb2Mvc2VsZi9zbWFwczogJXNcbiIsCisJCQkJICAgc3RyZXJyb3IoZXJybm8p
KTsKKworCXdoaWxlIChmZ2V0cyhsaW5lLCBzaXplb2YobGluZSksIGYpKSB7CisJCWlmICghc3Ry
bmNtcChsaW5lLCAiVm1GbGFnczoiLCA4KSAmJiBzdHJzdHIobGluZSwgIiBzcyIpKQorCQkJdm1h
cysrOworCX0KKwlmY2xvc2UoZik7CisJcmV0dXJuIHZtYXM7Cit9CisKKy8qCisgKiBSYXcgZWNh
bGw6IHRoZSBjaGlsZCByZXN1bWVzIG9uIGFuIGVtcHR5IHNoYWRvdyBzdGFjaywgc28gYSBsaWJj
CisgKiByZXR1cm4gYWZ0ZXIgY2xvbmUzIHdvdWxkIGZhdWx0LgorICovCitzdGF0aWMgbG9uZyBj
bG9uZV9waWRmZCh2b2lkICpzdGFjaywgc2l6ZV90IHN0YWNrX3NpemUsIGludCAqcGlkZmRfcHRy
KQoreworCXN0cnVjdCBjbG9uZV9hcmdzIGFyZ3MgPSB7CisJCS5mbGFncyA9IENMT05FX1ZNIHwg
Q0xPTkVfUElERkQsCisJCS5waWRmZCA9ICh1aW50NjRfdCkodWludHB0cl90KXBpZGZkX3B0ciwK
KwkJLmV4aXRfc2lnbmFsID0gU0lHQ0hMRCwKKwkJLnN0YWNrID0gKHVpbnQ2NF90KSh1aW50cHRy
X3Qpc3RhY2ssCisJCS5zdGFja19zaXplID0gc3RhY2tfc2l6ZSwKKwl9OworCXJlZ2lzdGVyIGxv
bmcgbnVtIF9fYXNtX18oImE3IikgPSBfX05SX2Nsb25lMzsKKwlyZWdpc3RlciBsb25nIHJldCBf
X2FzbV9fKCJhMCIpID0gKGxvbmcpJmFyZ3M7CisJcmVnaXN0ZXIgbG9uZyBzeiBfX2FzbV9fKCJh
MSIpID0gc2l6ZW9mKGFyZ3MpOworCWludCBzdDsKKworCWFzbSB2b2xhdGlsZSgiZWNhbGwiCisJ
CSAgICAgOiAiK3IiKHJldCkKKwkJICAgICA6ICJyIihudW0pLCAiciIoc3opCisJCSAgICAgOiAi
bWVtb3J5IiwgImNjIik7CisJaWYgKHJldCA9PSAwKSB7CisJCXJlZ2lzdGVyIGxvbmcgbiBfX2Fz
bV9fKCJhNyIpID0gX19OUl9leGl0OworCQlyZWdpc3RlciBsb25nIGUgX19hc21fXygiYTAiKSA9
IDA7CisKKwkJYXNtIHZvbGF0aWxlKCJlY2FsbCIgOiA6ICJyIihuKSwgInIiKGUpIDogIm1lbW9y
eSIpOworCQlfX2J1aWx0aW5fdW5yZWFjaGFibGUoKTsKKwl9CisJaWYgKHJldCA8IDApCisJCXJl
dHVybiByZXQ7CisJaWYgKHdhaXRwaWQoKHBpZF90KXJldCwgJnN0LCAwKSA8IDApCisJCXJldHVy
biAtZXJybm87CisJaWYgKCFXSUZFWElURUQoc3QpIHx8IFdFWElUU1RBVFVTKHN0KSAhPSAwKQor
CQlyZXR1cm4gMTsKKwlyZXR1cm4gMDsKK30KKworaW50IG1haW4odm9pZCkKK3sKKwl2b2lkICpz
dGFjazsKKwl2b2lkICpiYWRfcGlkZmQ7CisJdW5zaWduZWQgbG9uZyBzc19tb2RlID0gMDsKKwls
b25nIHJjOworCWludCBwaWRmZCA9IC0xOworCWludCB2bWFzMCwgdm1hczE7CisJaW50IGksIG5f
ZWZhdWx0ID0gMDsKKworCWtzZnRfcHJpbnRfaGVhZGVyKCk7CisKKwlzdGFjayA9IG1tYXAoTlVM
TCwgU1RBQ0tfU0laRSwgUFJPVF9SRUFEIHwgUFJPVF9XUklURSwKKwkJICAgICBNQVBfUFJJVkFU
RSB8IE1BUF9BTk9OWU1PVVMgfCBNQVBfU1RBQ0ssIC0xLCAwKTsKKwlpZiAoc3RhY2sgPT0gTUFQ
X0ZBSUxFRCkKKwkJa3NmdF9leGl0X2ZhaWxfbXNnKCJtbWFwIHN0YWNrOiAlc1xuIiwgc3RyZXJy
b3IoZXJybm8pKTsKKworCWJhZF9waWRmZCA9IG1tYXAoTlVMTCwgNDA5NiwgUFJPVF9OT05FLAor
CQkJIE1BUF9QUklWQVRFIHwgTUFQX0FOT05ZTU9VUywgLTEsIDApOworCWlmIChiYWRfcGlkZmQg
PT0gTUFQX0ZBSUxFRCkKKwkJa3NmdF9leGl0X2ZhaWxfbXNnKCJtbWFwIHBpZGZkIHBhZ2U6ICVz
XG4iLCBzdHJlcnJvcihlcnJubykpOworCisJcmMgPSBteV9zeXNjYWxsNShfX05SX3ByY3RsLCBQ
Ul9HRVRfU0hBRE9XX1NUQUNLX1NUQVRVUywgJnNzX21vZGUsCisJCQkgMCwgMCwgMCk7CisJaWYg
KHJjID09IC1FTk9TWVMgfHwgcmMgPT0gLUVJTlZBTCB8fCByYyA9PSAtRU9QTk9UU1VQUCkKKwkJ
a3NmdF9leGl0X3NraXAoInNoYWRvdyBzdGFjayBub3QgYXZhaWxhYmxlOiAlbGRcbiIsIHJjKTsK
KwlpZiAocmMpCisJCWtzZnRfZXhpdF9mYWlsX21zZygiUFJfR0VUX1NIQURPV19TVEFDS19TVEFU
VVM6ICVsZFxuIiwgcmMpOworCisJaWYgKCEoc3NfbW9kZSAmIFBSX1NIQURPV19TVEFDS19FTkFC
TEUpKSB7CisJCXJjID0gbXlfc3lzY2FsbDUoX19OUl9wcmN0bCwgUFJfU0VUX1NIQURPV19TVEFD
S19TVEFUVVMsCisJCQkJIFBSX1NIQURPV19TVEFDS19FTkFCTEUsIDAsIDAsIDApOworCQlpZiAo
cmMgPT0gLUVPUE5PVFNVUFAgfHwgcmMgPT0gLUVJTlZBTCB8fCByYyA9PSAtRUJVU1kpCisJCQlr
c2Z0X2V4aXRfc2tpcCgiY2Fubm90IGVuYWJsZSBzaGFkb3cgc3RhY2s6ICVsZFxuIiwKKwkJCQkg
ICAgICAgcmMpOworCQlpZiAocmMpCisJCQlrc2Z0X2V4aXRfZmFpbF9tc2coIlBSX1NFVF9TSEFE
T1dfU1RBQ0tfU1RBVFVTOiAlbGRcbiIsCisJCQkJCSAgIHJjKTsKKwl9CisKKwlyYyA9IGNsb25l
X3BpZGZkKHN0YWNrLCBTVEFDS19TSVpFLCAmcGlkZmQpOworCWlmIChyYyA9PSAtRU5PU1lTIHx8
IHJjID09IC1FSU5WQUwgfHwgcmMgPT0gLUVQRVJNKQorCQlrc2Z0X2V4aXRfc2tpcCgiY2xvbmUz
IHZhbGlkIHBpZGZkIHVuYXZhaWxhYmxlOiAlc1xuIiwKKwkJCSAgICAgICBzdHJlcnJvcigtcmMp
KTsKKworCWtzZnRfc2V0X3BsYW4oMyk7CisKKwlrc2Z0X3Rlc3RfcmVzdWx0KHJjID09IDAgJiYg
cGlkZmQgPj0gMCwKKwkJCSAiY2xvbmUzIHZhbGlkIHBpZGZkIChyYz0lbGQgcGlkZmQ9JWQpXG4i
LAorCQkJIHJjLCBwaWRmZCk7CisJaWYgKHBpZGZkID49IDApCisJCWNsb3NlKHBpZGZkKTsKKwor
CXZtYXMwID0gY291bnRfc3Nfdm1hcygpOworCisJZm9yIChpID0gMDsgaSA8IE5DTE9ORTsgaSsr
KSB7CisJCXJjID0gY2xvbmVfcGlkZmQoc3RhY2ssIFNUQUNLX1NJWkUsIGJhZF9waWRmZCk7CisJ
CWlmIChyYyA9PSAtRUZBVUxUKQorCQkJbl9lZmF1bHQrKzsKKwl9CisJa3NmdF90ZXN0X3Jlc3Vs
dChuX2VmYXVsdCA9PSBOQ0xPTkUsCisJCQkgImNsb25lMyBiYWQgcGlkZmQgcmV0dXJucyAtRUZB
VUxUIHglZFxuIiwgTkNMT05FKTsKKworCXZtYXMxID0gY291bnRfc3Nfdm1hcygpOworCWtzZnRf
dGVzdF9yZXN1bHQodm1hczEgPT0gdm1hczAsCisJCQkgIm5vIHNoYWRvdy1zdGFjayBWTUEgbGVh
ayAoJWQgLT4gJWQpXG4iLAorCQkJIHZtYXMwLCB2bWFzMSk7CisKKwlrc2Z0X2ZpbmlzaGVkKCk7
Cit9Ci0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFk
ZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXJpc2N2Cg==
