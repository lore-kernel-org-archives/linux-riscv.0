Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA081606A339
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 06:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UECJNYas;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=W/xeEXoI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sgenYq0jYDKj48miNaRhQ6BCgvJy8d3g8kA71YVJw6c=; b=UECJNYasIKUGwm7qJ/ob6ygeWj
	tQCTVnQwGEhdl6cMoCr9F2mB0ifrrlnWiMMrayZfF1n4xL51J2XlNCzl4IuumwTl0UuKbn/e9mPx+
	luhsNqDPSlwlSk3fcfre1mbTKU30iL0NLyEgwIPoXWkRulZ3pZIo7F6Eot1JfjkYcve4LHUxhoFNu
	MIIoaifTK5o4NjYFVu2Hmad68LVjxrQ5Dgnksxiw7bgk7wh90ftVAOP91VQrMxUN52zOJz7dQtGlP
	yQgNgyKbZryJ8hu/s6lRdlbzqS3j6ej75FqE6NM6VgAdoZ6lOhYzGuZDnVsHVE5OPA0B2OyPjGbRb
	pNfA0kjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGxB-00000006lpi-05uc;
	Tue, 01 Dec 2026 06:03:01 +0000
Received: from smtpbguseast1.qq.com ([54.204.34.129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGwx-00000006lfD-3Oug
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 06:02:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796104933;
	bh=DFofFTmucjTJVOkDi0rs2OaFF93pPM6OPumy36OrhBA=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=W/xeEXoIbLfa1FZHR2NhRl/reYRtV+Y9VEypSwjyJFqjwn2XhzHhdOblvArcsX0b1
	 XHzbFKKoEyfORkbWyIFQagIoW/8WZgD0xV7x+RilwvchequtMJQeGoSzw0JjjCA99K
	 VZt+ZA1Xywg/9VS0B5fBJvOj6i31lwOL0WipUDEg=
X-QQ-mid: esmtpgz15t1796104927t0d97a492
X-QQ-Originating-IP: XIycrYS2uHIykjoSfGcG78JNmB+ODnOvc1ZLqn99kN8=
Received: from = ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 01 Dec 2026 14:02:03 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2779523790404864836
EX-QQ-RecipientCnt: 19
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Tue, 01 Dec 2026 06:01:36 +0000
Subject: [PATCH v4 3/5] riscv: dts: spacemit: Add the K1 APB timer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-spacemit-soc-timer-v4-3-738bd5a1f8ec@linux.spacemit.com>
References: <20261201-spacemit-soc-timer-v4-0-738bd5a1f8ec@linux.spacemit.com>
In-Reply-To: <20261201-spacemit-soc-timer-v4-0-738bd5a1f8ec@linux.spacemit.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1463;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=dju2cjwL+dklb+gY4s3VaBV/GJM199usGcRTbx/+4PU=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNl8Scc51Tauunb+4vnjvXFbHx2uuDLP6ivfJbUdsuu6A
 p9XZZxo7ShlYRDjYpAVU2TpfsCzrcAnyrZAoNAXZg4rE8gQBi5OAZhI2VOG/346t7+FZC9ecdyE
 ry2Dg7HkNHO/G3/edDEfDb71W65JNDIyzC16d0/sNLvik9ZZn3gVVKc0td1g5TdUL5628PP+I0X
 3+AA=
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NKKlDaIUwjrcNtIdLwVdrNFQ95SjWOpMJe+o8yrVCk/u9d6CL4LHKvSU
	3PyoTORO5IF3rRyDccLwXICW4eSpLh9riWQ1nCX+LoC8/PEfVgtRM6ZaDlNFyRwnbIDbN1G
	HcOJ+yNmuKSzmA+uxMQinOEEqn7pGESAEtj9JoHMiaAc2JITNSHrCEa2g9k0OyhyXrAVTZy
	DEBz6B5fqnTjqVYd5ry2Oybt8u19u6gPRPQwu2IbFqroerzJvXrLrTFHTVpcNlvTd9yKg7H
	xOExMtVA5RbkrNLmqVDeeyrMTyXRyBXa/AtFWJQXfpUIkzf46a7N53P6bDgMjuktMqBtMob
	GgymT5V94noH+Rki4RyOvr5L5IDQXCIEPSPfMGSQlVN4vYIl3985tSCw+CAOF70T+rqK8z/
	xHUH9zceA6nobU60tihI92C8RHn1GyWtDsZDzL5Mxt+a9lhFnzfcPpFWXBD2x8obZspMmRu
	w/bz2+BoPJFfwd6/2KarZzPmMebFZXoGSm3NE73MBCZObGl9M+66bU5Kd538cEd/ZeN7Wvj
	G/wvF/k1cxGiVqwSxHV6DQcTlETFrBmOtkYgPPu5MXqH5inNeuaXSllqvnwUQGp0e9VCSV/
	pcAhjyEKpIMfvB2LkefKlx1BksIN2Zeix+Nw3g4TTRqpsFAPX2yUi22V+BFVITmbtmdysKV
	Vq3ZBIe5Q0a/3Zv/hg/ioHYtuy67w4DFtTPAaJDL1uNp+umR74eLWOzCgQ75JqMzGVkiZzX
	nIoAfXjTqHIIi+h1agegYRCqrp6bJDDuNS6YswbpuF1VEBUqVEAD5iSUQXRxJLXsH/tjyZQ
	QL/8iu7MYxLCN0WjEA8zhIvHZQg3ndJ5WZ24FlpGANx4lq5f1ouHgpa0DIMlM/4mW0f1D5R
	1vShgkl4Rpbq6cFKa+YFBy8Dnnz7dV7wLbBSo5MHJCxDn3xpH9SJh2nMZIHc6g3zKhkSXfm
	+P8I3UTmIMVsjRO9hMyKwsPCZsN196OUYIb3qoOZlWQAs/jAkQBsCnuyEqs/JzPWdNEpTnX
	z2tUx390UVCJnt3ANqHjs9YTUF4ltDI+QC1/mV4IY9hfJ67LfqX+ahXDkLtf8KfkmMoSVAQ
	LkYbSdGPFavy8DEyCxRQWF4EIgBmGOc74CWOFBc1aGaL7tdaIhDSKq/TMGEHsWRfA==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_220248_374333_C5D40FBC 
X-CRM114-Status: UNSURE (   7.01  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: devicetree@vger.kernel.org, =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, Iker Pedrosa <ikerpedrosam@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RGVzY3JpYmUgdGhlIGZpcnN0IEFQQiB0aW1lciBibG9jayBhbmQgaXRzIGNvdW50ZXIgMCBpbnRl
cnJ1cHQgc28gaXQgY2FuCnByb3ZpZGUgYSBzaGFyZWQgY2xvY2tldmVudC4gQ29ubmVjdCBpdHMg
ZnVuY3Rpb25hbCBhbmQgYnVzIGNsb2NrcyBhbmQKcmVzZXQsIGFuZCBzZWxlY3QgdGhlIG9zY2ls
bGF0b3ItZGVyaXZlZCAxIE1IeiBpbnB1dCBmb3IgYSBzdGFibGUgY291bnRlcgpyYXRlIGluZGVw
ZW5kZW50IG9mIHRoZSBQTExzLgoKVGVzdGVkLWJ5OiBGcsOpZMOpcmljIE1haMOpIDxmcmVkZXJp
Yy5tYWhlQGNpcmFkLmZyPiAjIEJQSS1GMwpSZXZpZXdlZC1ieTogSWtlciBQZWRyb3NhIDxpa2Vy
cGVkcm9zYW1AZ21haWwuY29tPgpSZXZpZXdlZC1ieTogQW5hbmQgTW9vbiA8bGludXguYW1vb25A
Z21haWwuY29tPgpUZXN0ZWQtYnk6IEFuYW5kIE1vb24gPGxpbnV4LmFtb29uQGdtYWlsLmNvbT4K
U2lnbmVkLW9mZi1ieTogVHJveSBNaXRjaGVsbCA8dHJveS5taXRjaGVsbEBsaW51eC5zcGFjZW1p
dC5jb20+Ci0tLQogYXJjaC9yaXNjdi9ib290L2R0cy9zcGFjZW1pdC9rMS5kdHNpIHwgMTIgKysr
KysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgMTIgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBh
L2FyY2gvcmlzY3YvYm9vdC9kdHMvc3BhY2VtaXQvazEuZHRzaSBiL2FyY2gvcmlzY3YvYm9vdC9k
dHMvc3BhY2VtaXQvazEuZHRzaQppbmRleCA1NDJiZmMwZDE5ZjUuLmNhYTZhZjM4YjU1NSAxMDA2
NDQKLS0tIGEvYXJjaC9yaXNjdi9ib290L2R0cy9zcGFjZW1pdC9rMS5kdHNpCisrKyBiL2FyY2gv
cmlzY3YvYm9vdC9kdHMvc3BhY2VtaXQvazEuZHRzaQpAQCAtNTgzLDYgKzU4MywxOCBAQCBpMmM1
OiBpMmNAZDQwMTM4MDAgewogCQkJc3RhdHVzID0gImRpc2FibGVkIjsKIAkJfTsKIAorCQl0aW1l
cjA6IHRpbWVyQGQ0MDE0MDAwIHsKKwkJCWNvbXBhdGlibGUgPSAic3BhY2VtaXQsazEtdGltZXIi
OworCQkJcmVnID0gPDB4MCAweGQ0MDE0MDAwIDB4MCAweDEwMD47CisJCQljbG9ja3MgPSA8JnN5
c2Nvbl9hcGJjIENMS19USU1FUlMxPiwKKwkJCQkgPCZzeXNjb25fYXBiYyBDTEtfVElNRVJTMV9C
VVM+OworCQkJY2xvY2stbmFtZXMgPSAiZnVuYyIsICJidXMiOworCQkJYXNzaWduZWQtY2xvY2tz
ID0gPCZzeXNjb25fYXBiYyBDTEtfVElNRVJTMT47CisJCQlhc3NpZ25lZC1jbG9jay1yYXRlcyA9
IDwxMDAwMDAwPjsKKwkJCWludGVycnVwdHMgPSA8MjM+OworCQkJcmVzZXRzID0gPCZzeXNjb25f
YXBiYyBSRVNFVF9USU1FUlMxPjsKKwkJfTsKKwogCQlzeXNjb25fYXBiYzogc3lzdGVtLWNvbnRy
b2xsZXJAZDQwMTUwMDAgewogCQkJY29tcGF0aWJsZSA9ICJzcGFjZW1pdCxrMS1zeXNjb24tYXBi
YyI7CiAJCQlyZWcgPSA8MHgwIDB4ZDQwMTUwMDAgMHgwIDB4MTAwMD47CgotLSAKMi41Ni4wCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlz
Y3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
