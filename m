Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F5B606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 02:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lQsArY8O;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K6bGRGP5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:From:Cc:To:MIME-Version:Date:Message-ID:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PZiFBWcDnIWvSNRFx0a2yYuN9uUUAdOs85nkNktuCvg=; b=lQsArY8OlfXZmKf3dhM9wrb6ku
	fkn4gsomBUty/XuLg8KMM5TAj8uGc46WRakHA+CCNZPuYDAvRhxratEjRZS1Xh3XCIuOJ7+uPyapE
	t95eCGwP/KriExMqS3y0qVZdMJu5ZLtQaNIqCXAXDoibGCcXqeZd6Ho684B1yKo4dDZcTEVuKR9b9
	Pvp0U9T/drGC45CgZKj/8bGo7zfICTMyJssohcdUuZ9RTzeeEl5IgpW35rV4eMqtMS8JI8gfrc9o9
	IkwH6f8QKPfVrcX7P3Pv3doEpUnNrO6fK8L6AX6BTljTfuFcAgp6KRA3LKeOISaf8VOQHwy3GQ1GK
	rMy8C4/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7JG-0000000Aicp-2tBl;
	Wed, 09 Dec 2026 02:21:34 +0000
Received: from out-239.mta0.migadu.com ([2001:41d0:1004:224b::ef] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7J9-0000000AicN-0euf
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 02:21:33 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=teUAbOUHCXU8pI67f5Cp8Q72+rKVFFTXA4w+7SQS4x4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796782883; v=1; x=1797387683;
 b=K6bGRGP5Y2NcoC9GXHOV4LEIhqgbbGKl8omiLJiORPcrlhmyNS/q9XohZ28MMtpDEILLzU1w
 gmzVVMcbrheA4CT8nDH/eenWMy5WuDAX4oCnWD62pk6PftDxjepScVu7g3ykjW4u0qzGKMCiwJC
 KFHiFY4fDVJBpN62xEIn6xJw=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 1d3db24e48ec3e68;
	Wed, 09 Dec 2026 02:21:23 +0000
X-Mizu-Trace-ID: 1d3db24e48ec3e68
X-Migadu-Flow: FLOW_OUT
Message-ID: <eef5147c-f5e0-4337-aa16-b5a5f58e6e48@linux.dev>
Date: Wed, 9 Dec 2026 10:21:18 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: soc@kernel.org, Arnd Bergmann <arnd@arndb.de>
Cc: Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@gmail.com>,
 linux-riscv <linux-riscv@lists.infradead.org>, Han Gao <gaohan@iscas.ac.cn>,
 Hiago De Franco <hfranco@baylibre.com>,
 "sophgo@lists.linux.dev" <sophgo@lists.linux.dev>
From: Chen Wang <chen.wang@linux.dev>
Subject: [GIT PULL] RISC-V Sophgo Devicetrees for v7.5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_182127_341500_89D99697 
X-CRM114-Status: UNSURE (   4.42  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGV5IEFybmQsCgpQbGVhc2UgcHVsbCB0aGlzIGR0IGNoYW5nZXMgZm9yIFJJU0MtVi9Tb3BoZ28u
CgpUaGFua3MsCgpDaGVuCgpUaGUgZm9sbG93aW5nIGNoYW5nZXMgc2luY2UgY29tbWl0IDY2Mjhl
N2Q0YzZiMjVjOGQxOGYxMzQ1ZTNhMjBkMjE4MjlhYWU3ZTQ6CgogwqAgTGludXggNy40LXJjMSAo
MjAyNi0xMS0wMSAxMzoyNjozMSAtMDgwMCkKCmFyZSBhdmFpbGFibGUgaW4gdGhlIEdpdCByZXBv
c2l0b3J5IGF0OgoKIMKgIGh0dHBzOi8vZ2l0aHViLmNvbS9zb3BoZ28vbGludXguZ2l0IHRhZ3Mv
cmlzY3Ytc29waGdvLWR0LWZvci12Ny41Cgpmb3IgeW91IHRvIGZldGNoIGNoYW5nZXMgdXAgdG8g
MzI4MGM1OWQ5YzM3ZDI3ZjdmZTBiMzI3ZjFkNTRjOWI5MzJkYzBjMzoKCiDCoCByaXNjdjogZHRz
OiBzb3BoZ286IHNvcGhnby1zcmQzLTEwOiBJbmNyZWFzZSBQSFkgcmVzZXQgZGVhc3NlcnQgZGVs
YXkgCigyMDI2LTEyLTA3IDA5OjEwOjU5ICswODAwKQoKLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQpSSVNDLVYgRGV2aWNldHJl
ZXMgZm9yIHY3LjUKClNvcGhnbzoKCkZvciBDVjE4eHggc2VyaWFsczoKLSBSZXVzZSB0aGUgRXRo
ZXJuZXQgb3ZlcmxheSBmcm9tIHRoZSBEdW8gMjU2TSBmb3IKIMKgIHRoZSBEdW8uCgpGb3IgU0cy
MDQyOgotIEVuYWJsZSB0aGUgUlRDIG9uIFNHMjA0MiBFVkIgdjEvdjIuCgpGb3IgU0cyMDQ0Ogot
IEZvciBTUkQzLTEwIGJvYXJkLCBpbmNyZWFzZSByZXNldC1kZWFzc2VydC11cwogwqAgdG8gNTAg
bXMgc28gdGhhdCB0aGUgUEhZIGlzIHJlYWR5IGJlZm9yZSBpdHMKIMKgIHJlZ2lzdGVycyBhcmUg
YWNjZXNzZWQuCgpTaWduZWQtb2ZmLWJ5OiBDaGVuIFdhbmcgPGNoZW4ud2FuZ0BsaW51eC5kZXY+
CgotLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tCkhhbiBHYW8gKDMpOgogwqAgwqAgwqAgcmlzY3Y6IGR0czogc29waGdvOiBFbmFi
bGUgdGhlIFJUQyBvbiBTRzIwNDIgRVZCIHYxCiDCoCDCoCDCoCByaXNjdjogZHRzOiBzb3BoZ286
IEVuYWJsZSB0aGUgUlRDIG9uIFNHMjA0MiBFVkIgdjIKIMKgIMKgIMKgIHJpc2N2OiBkdHM6IHNv
cGhnbzogc29waGdvLXNyZDMtMTA6IEluY3JlYXNlIFBIWSByZXNldCBkZWFzc2VydCBkZWxheQoK
SGlhZ28gRGUgRnJhbmNvICgyKToKIMKgIMKgIMKgIHJpc2N2OiBkdHM6IHNvcGhnbzogbWFrZSBz
ZzIwMDItbWlsa3YtZHVvMjU2bS1ldGggb3ZlcmxheSBnZW5lcmljCiDCoCDCoCDCoCByaXNjdjog
ZHRzOiBzb3BoZ286IGFkZCBNaWxrLVYgRHVvIGV0aGVybmV0IERUQgoKIMKgYXJjaC9yaXNjdi9i
b290L2R0cy9zb3BoZ28vTWFrZWZpbGXCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoHzCoCA2ICsr
KystLQogwqAuLi5nMjAwMi1taWxrdi1kdW8yNTZtLWV0aC5kdHNvID0+IGN2MTh4eC1ldGguZHRz
b30gfMKgIDMgKystCiDCoGFyY2gvcmlzY3YvYm9vdC9kdHMvc29waGdvL3NnMjA0Mi1ldmItdjEu
ZHRzwqAgwqAgwqAgwqAgfCAyMSAKKysrKysrKysrKysrKysrKysrKysrCiDCoGFyY2gvcmlzY3Yv
Ym9vdC9kdHMvc29waGdvL3NnMjA0Mi1ldmItdjIuZHRzwqAgwqAgwqAgwqAgfCAyMSAKKysrKysr
KysrKysrKysrKysrKysrCiDCoC4uLi9yaXNjdi9ib290L2R0cy9zb3BoZ28vc2cyMDQ0LXNvcGhn
by1zcmQzLTEwLmR0cyB8wqAgMiArLQogwqA1IGZpbGVzIGNoYW5nZWQsIDQ5IGluc2VydGlvbnMo
KyksIDQgZGVsZXRpb25zKC0pCiDCoHJlbmFtZSBhcmNoL3Jpc2N2L2Jvb3QvZHRzL3NvcGhnby97
c2cyMDAyLW1pbGt2LWR1bzI1Nm0tZXRoLmR0c28gPT4gCmN2MTh4eC1ldGguZHRzb30gKDY2JSkK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1y
aXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
