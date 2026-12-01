Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6941606A33C
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 06:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cddLXA6/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=SHeqtlts
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U105q0oWJrbsNCnsywPSup8+AaOuXUUjoVXPfbDCaDw=; b=cddLXA6/teN/MTaQ/IgXs74Noy
	0vA6eAl8d4Qqjf1n7q+Xb2a9Nu8qscCcWeefdDv2rZBpwiWPqvRkBHFEYTViCLtx13ACYVkK79snt
	egYuYHS2o6pG0HlxiAhnLVvwQc2bPeNNXoqtc0l+U7JL75AlyfcuSj7viAdeyvLxUZsfff+7qh6FK
	FYwPK7lNeX9tkz9jffnKgulQSQc6MBD7sX4vJcfpoJkLgqn/AyYFPuvqb+9X7RcPBaTvUCf3KW88D
	zrvqHjpcHWLXT2ofP2PrpjL1o3ueGv2OUy0K560m0CvJw5ksZI+D5W0hQU+/rfmDfv9FBg5ZLOG6s
	WywosZ3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGwq-00000006lgN-2ZCo;
	Tue, 01 Dec 2026 06:02:40 +0000
Received: from smtpbguseast2.qq.com ([54.204.34.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGwk-00000006leS-2Kvj
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 06:02:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796104924;
	bh=9C52lpLiBLTqVNoMP6Pk+VG3W7y3HBDs9tcYTD0Fhy4=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=SHeqtlts+sCfAtqDkT0sYPMkGhstVj86eF8MDLfKj/XL8fXwl/X7tuVB//NQ36qvN
	 XYvrkS4invIQO5b/nteiwtaoB42QyUIypa3psuxkV8CY8pq1NViZh3O4vr8cAWGfwU
	 4ZkDeiecHQhvcfrOStRheKOE4bOPiGys9Zxywykc=
X-QQ-mid: zesmtpgz7t1796104917te71f9376
X-QQ-Originating-IP: 3hmhweGFTh+Dm2dv231nzPhOg79h2FUj/158hvPqhlc=
Received: from = ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 01 Dec 2026 14:01:53 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10261913326406226087
EX-QQ-RecipientCnt: 19
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Tue, 01 Dec 2026 06:01:34 +0000
Subject: [PATCH v4 1/5] dt-bindings: timer: Add SpacemiT K1 timer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-spacemit-soc-timer-v4-1-738bd5a1f8ec@linux.spacemit.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2756;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=TWUUxEaz342Ge9sbZBACWBfcGLPnf8wNgtYdi+ZPS+8=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNl8ScfP9Bs39hry/mQzPrTtg6iguoNDh3BfonbSm9ePi
 1kXp3J2lLIwiHExyIopsnQ/4NlW4BNlWyBQ6Aszh5UJZAgDF6cATOTieob/gauVY5guTJyc3KXE
 c1tsqTyr0MkVLzzZze1mRGbeTOkJYWSYreHz465lySc2sbXt7Ev4jjBu4M/eJWDw85PLSpuuQ6F
 sAA==
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: OJjygrmAaYksJhAVsKdOF8MT67G3toNRIyKERrEm9nO/vlNHsQdjsWTP
	oxs1j0+0DkV0HIAk0km0AAml2Alebkf/2JffBC78jWjqc5PQmAVagMWBPqKDc2mHgqHN8o/
	IibDgfNmIDnj9s3lbMZbQuJbVAsmA1E0c42bq9FIn8CpT8yhoR9wM1rHZ3Hft9PFi/IHjhT
	DIUaUI8G0a7FuJ4lnWW19XCsoBPpjNwy62Q0oPmAvsf7uZ8rBWQ/jPeTRhumjEET5jcIFo0
	1M+tX0+WHmTCWw17SadUfVw6JqYZyjj3D5p6SkCHKoo7vTWgGvXkFCMI00DVuGUsrFL9m9C
	KaLlFycJDPffM8rNhER4wXsc63dmMksjdMXFdPfFuV/+bctH2FvcEN0gnmGpi2K9Ag4Iv4M
	sscAtzJO+EWw1bwcY3+yOYAHSQIIdA3B/OqzCrfdAh5QofEWp7Q1aA3h5cDZYB4G0/tSlJz
	LtgqaBCpMzeK5i3t6khTKCudEoKNmkPEsQdIOjBioqbdfdmxMWgwDjH110p5xn2AiJa0siX
	DFRQec4hQmoCjCfldAPtGGUEO0AKcCP8K0KGnVuPkXNsWswcoix4bhGI4/ZgG6CrHeP5k1t
	Cpa6PcPUJbZX8LOiYaWdaYp0Ta8iZKaAClqeK/7oYPuvv1AVyNoWyrYHQ1fQ1ZJWxp4D80G
	ZuYy5YNcD96pfUsm/846iNJMUy990a83L3YlMl1m3NNO1UNRjfE+S2oVZ+kTO3xclHq6ZtK
	+Ve0YuHfDqEszKXW/JmyRyT5c08AKnubrenyPAvSE55aw9qlk+059hFyQxYA1SRf95L2nSm
	w87YSMUf2rO2aYfI6+O5hpaKuXkCEnLvDNdW213BdpD3jyeK/oGcJJLYXfIvBCbt57gnGFz
	qwTQcFrl3clrjNN6GNgfktnIlled8j1n8MAOCoA7fA4EYoV/FwNrSOzTd6WdOxCwvpjSK5+
	jfrG2Kl028FUAjoZhnvMvxQ2m1FwPfINMmKyIYJcvKY0rSUZy7H82CvyNVlSV1JyObXi45m
	xm1aES8qgLcIVF9avrynubD4bIgW1N/Im5vO6CT0X7q/3/u6SWTGSfsWr6t7hwHqsMnzHwQ
	dD+tHcCdgNJ8sGc1FEI+psBuqgaBH2iU+f03EafnqTzd1ldzqCdc8c=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_220235_124072_36BF7608 
X-CRM114-Status: UNSURE (   9.09  )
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

VGhlIFNwYWNlbWlUIHRpbWVyIGJsb2NrIHByb3ZpZGVzIHRocmVlIDMyLWJpdCBjb3VudGVycywg
ZWFjaCB3aXRoIHRocmVlCm1hdGNoIGNvbXBhcmF0b3JzIGFuZCBhbiBpbnRlcnJ1cHQgb3V0cHV0
LiBEZXNjcmliZSBpdHMgcmVnaXN0ZXIgcmFuZ2UsCmludGVycnVwdHMsIGZ1bmN0aW9uYWwgYW5k
IGJ1cyBjbG9ja3MsIGFuZCByZXNldC4KCkszIHVzZXMgdGhlIHNhbWUgcmVnaXN0ZXIgaW50ZXJm
YWNlLCBzbyBkZXNjcmliZSBpdHMgdGltZXIgd2l0aCBhClNvQy1zcGVjaWZpYyBjb21wYXRpYmxl
IGZvbGxvd2VkIGJ5IHRoZSBLMSBmYWxsYmFjay4KClRlc3RlZC1ieTogRnLDqWTDqXJpYyBNYWjD
qSA8ZnJlZGVyaWMubWFoZUBjaXJhZC5mcj4gIyBCUEktRjMKUmV2aWV3ZWQtYnk6IElrZXIgUGVk
cm9zYSA8aWtlcnBlZHJvc2FtQGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6IEFuYW5kIE1vb24gPGxp
bnV4LmFtb29uQGdtYWlsLmNvbT4KVGVzdGVkLWJ5OiBBbmFuZCBNb29uIDxsaW51eC5hbW9vbkBn
bWFpbC5jb20+ClNpZ25lZC1vZmYtYnk6IFRyb3kgTWl0Y2hlbGwgPHRyb3kubWl0Y2hlbGxAbGlu
dXguc3BhY2VtaXQuY29tPgotLS0KIC4uLi9iaW5kaW5ncy90aW1lci9zcGFjZW1pdCxrMS10aW1l
ci55YW1sICAgICAgICAgIHwgNzEgKysrKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5n
ZWQsIDcxIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2RldmljZXRy
ZWUvYmluZGluZ3MvdGltZXIvc3BhY2VtaXQsazEtdGltZXIueWFtbCBiL0RvY3VtZW50YXRpb24v
ZGV2aWNldHJlZS9iaW5kaW5ncy90aW1lci9zcGFjZW1pdCxrMS10aW1lci55YW1sCm5ldyBmaWxl
IG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMDAwMC4uNzY5Y2I3OGE4NDg3Ci0tLSAvZGV2L251
bGwKKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3RpbWVyL3NwYWNlbWl0
LGsxLXRpbWVyLnlhbWwKQEAgLTAsMCArMSw3MSBAQAorIyBTUERYLUxpY2Vuc2UtSWRlbnRpZmll
cjogKEdQTC0yLjAtb25seSBPUiBCU0QtMi1DbGF1c2UpCislWUFNTCAxLjIKKy0tLQorJGlkOiBo
dHRwOi8vZGV2aWNldHJlZS5vcmcvc2NoZW1hcy90aW1lci9zcGFjZW1pdCxrMS10aW1lci55YW1s
IworJHNjaGVtYTogaHR0cDovL2RldmljZXRyZWUub3JnL21ldGEtc2NoZW1hcy9jb3JlLnlhbWwj
CisKK3RpdGxlOiBTcGFjZW1pVCBLMSB0aW1lcgorCittYWludGFpbmVyczoKKyAgLSBUcm95IE1p
dGNoZWxsIDx0cm95Lm1pdGNoZWxsQGxpbnV4LnNwYWNlbWl0LmNvbT4KKworZGVzY3JpcHRpb246
CisgIFRoZSB0aW1lciBibG9jayBjb250YWlucyB0aHJlZSAzMi1iaXQgdXAgY291bnRlcnMsIGVh
Y2ggd2l0aCB0aHJlZSBtYXRjaAorICBjb21wYXJhdG9ycyBhbmQgYW4gaW50ZXJydXB0IG91dHB1
dC4gRWFjaCBjb3VudGVyIGNhbiB1c2UgdGhlIGZ1bmN0aW9uYWwKKyAgY2xvY2sgb3IgdGhlIGlu
dGVybmFsIDMyLjc2OCBrSHogY2xvY2sgYW5kIHN1cHBvcnRzIGZyZWUtcnVubmluZyBhbmQKKyAg
cGVyaW9kaWMgb3BlcmF0aW9uLgorCitwcm9wZXJ0aWVzOgorICBjb21wYXRpYmxlOgorICAgIG9u
ZU9mOgorICAgICAgLSBjb25zdDogc3BhY2VtaXQsazEtdGltZXIKKyAgICAgIC0gaXRlbXM6Cisg
ICAgICAgICAgLSBjb25zdDogc3BhY2VtaXQsazMtdGltZXIKKyAgICAgICAgICAtIGNvbnN0OiBz
cGFjZW1pdCxrMS10aW1lcgorCisgIHJlZzoKKyAgICBtYXhJdGVtczogMQorCisgIGNsb2NrczoK
KyAgICBpdGVtczoKKyAgICAgIC0gZGVzY3JpcHRpb246IEZ1bmN0aW9uYWwgY2xvY2sKKyAgICAg
IC0gZGVzY3JpcHRpb246IEFQQiBidXMgY2xvY2sKKworICBjbG9jay1uYW1lczoKKyAgICBpdGVt
czoKKyAgICAgIC0gY29uc3Q6IGZ1bmMKKyAgICAgIC0gY29uc3Q6IGJ1cworCisgIGludGVycnVw
dHM6CisgICAgbWluSXRlbXM6IDEKKyAgICBpdGVtczoKKyAgICAgIC0gZGVzY3JpcHRpb246IENv
dW50ZXIgMCBpbnRlcnJ1cHQKKyAgICAgIC0gZGVzY3JpcHRpb246IENvdW50ZXIgMSBpbnRlcnJ1
cHQKKyAgICAgIC0gZGVzY3JpcHRpb246IENvdW50ZXIgMiBpbnRlcnJ1cHQKKworICByZXNldHM6
CisgICAgbWF4SXRlbXM6IDEKKworcmVxdWlyZWQ6CisgIC0gY29tcGF0aWJsZQorICAtIHJlZwor
ICAtIGNsb2NrcworICAtIGNsb2NrLW5hbWVzCisgIC0gaW50ZXJydXB0cworICAtIHJlc2V0cwor
CithZGRpdGlvbmFsUHJvcGVydGllczogZmFsc2UKKworZXhhbXBsZXM6CisgIC0gfAorICAgICNp
bmNsdWRlIDxkdC1iaW5kaW5ncy9jbG9jay9zcGFjZW1pdCxrMS1zeXNjb24uaD4KKworICAgIHRp
bWVyQGQ0MDE0MDAwIHsKKyAgICAgICAgY29tcGF0aWJsZSA9ICJzcGFjZW1pdCxrMS10aW1lciI7
CisgICAgICAgIHJlZyA9IDwweGQ0MDE0MDAwIDB4MTAwPjsKKyAgICAgICAgY2xvY2tzID0gPCZz
eXNjb25fYXBiYyBDTEtfVElNRVJTMT4sCisgICAgICAgICAgICAgICAgIDwmc3lzY29uX2FwYmMg
Q0xLX1RJTUVSUzFfQlVTPjsKKyAgICAgICAgY2xvY2stbmFtZXMgPSAiZnVuYyIsICJidXMiOwor
ICAgICAgICBpbnRlcnJ1cHRzID0gPDIzPjsKKyAgICAgICAgcmVzZXRzID0gPCZzeXNjb25fYXBi
YyBSRVNFVF9USU1FUlMxPjsKKyAgICB9OwoKLS0gCjIuNTYuMAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdAps
aW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
