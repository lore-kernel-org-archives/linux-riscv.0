Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3DC7606A31F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 17:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C5HSW1hf;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=openrv64.org header.i=@openrv64.org header.a=rsa-sha256 header.s=mail header.b=L/JBV9Xt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Hwt3O6wPHXg8IntPmBYEuynM0hzGLZ0Qsb3V5ZY+/eg=; b=C5HSW1hfatnKi/EWnLBwMKuRVJ
	NhnxRwokBixK6f24EFo36mf79N9UyOafQegkw6FP/CaimGWYLa9gqqyxq/B3YwJFxPKycfZa9o8/M
	TiZQZwdGMB16uSqisD5HsKs7bDCan3tEt3fp6gPaZ5oaWHAIA1gfBcRZqZ23cNPOgSkxlFDa5fzyT
	4fa6bZKYPrf3ZKDxBXAbf8OQ0yfpYadoutj5rZN8s5ZwhntLzcru3yoDw/GBzaVF3lI/wG1yZ1Ww8
	laEm0gPnO1gZ7Q/Mcmb84YpgjNxAf8uANB8aq9WnXt42mewlSSHqiJ6kdP8V2f4UQpPvTYUcEhMaB
	dBeEa6YQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac6e-00000006c4i-3xCD;
	Mon, 07 Dec 2026 17:02:28 +0000
Received: from ec2-50-18-237-193.us-west-1.compute.amazonaws.com ([50.18.237.193] helo=mail.321.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac6c-00000006c3u-25ny
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 17:02:27 +0000
Received: from [10.1.8.167] (unknown [147.160.63.21])
	by mail.321.com (Postfix) with ESMTPSA id 2A0ED9EF34A;
	Mon,  7 Dec 2026 17:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=openrv64.org;
	s=mail; t=1796662945;
	bh=QuHGcdrZVNLgJOncJWQsqY2/oh47jKUVGlayqe1lyZs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=L/JBV9Xtlyh0RfpU9111W2i65wJBUYRRq4azuD1ElC1zSEuzY4WsrYagLsk/L1O62
	 zvDXQlrqEdwZoA6bD/ZKA9z3sP6XSxh9XaVDOJLX6YAjWUvw9qfZB/5UX6Lwbk/rJd
	 eUnrlbIQlbMj+EXHSzVaSi5ctXll5NKPIwNzhY+AeZLTi/hCWFvDjOJQwERTYabpaU
	 eombEaVFCsQyAAjKMkT6LSDUwKsgkihY3f4UVwY66o28Pqs+SJC2mfLa7GWj2j/sg/
	 A1Pgvqcs7/5RWbXH3gATb7XJZSG74uOBqYYGw73dhaAd0+jFqF9h+9pbKZmLIvsKxF
	 M/6UPiIzVnhpw==
Message-ID: <68f0b813-be4f-4d8b-a331-8de58ce700d0@openrv64.org>
Date: Mon, 7 Dec 2026 09:02:24 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/4] riscv: ELF affinity for asymmetric F+D systems
To: Conor Dooley <conor@kernel.org>
Cc: linux-riscv@lists.infradead.org, Palmer Dabbelt <palmer@dabbelt.com>,
 =?UTF-8?B?UmFkaW0gS3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>,
 Guodong Xu <guodong.xu@oss.qualcomm.com>, Andy Chiu <tchiu@tenstorrent.com>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>
References: <20261201-asymmetric-fpu-rfc-0-af15b40d06de@openrv64.org>
 <20261207-thing-override-b86f5450b23b@spud>
Content-Language: en-US
From: Ananth Jasty <ananth@openrv64.org>
In-Reply-To: <20261207-thing-override-b86f5450b23b@spud>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_090226_543541_A0D705A3 
X-CRM114-Status: GOOD (  11.73  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIDEyLzcvMjYgNTozNiBBTSwgQ29ub3IgRG9vbGV5IHdyb3RlOgo+IE9uIFdlZCwgRGVjIDAy
LCAyMDI2IGF0IDExOjA2OjA2QU0gKzAwMDAsIEFuYW50aCBKYXN0eSB3cm90ZToKPj4gVGhpcyBS
RkMgZW5hYmxlcyBoYXJkLWZsb2F0IHVzZXJzcGFjZSBvbiBtYWNoaW5lcyB3aGVyZSBvbmx5IGEg
c3Vic2V0IG9mCj4+IENQVXMgaW1wbGVtZW50IEYrRC4gSXQga2VlcHMgdGhlIGZpcnN0IHBvbGlj
eSBzbWFsbDogd2l0aCB0aGUgZXhwbGljaXQKPj4gYWxsb3dfbWlzbWF0Y2hlZF9mcHUgYm9vdCBv
cHRpb24sIGEgc2luZ2xlLSBvciBkb3VibGUtZmxvYXQgZXhlY3V0YWJsZSBPUgo+PiBFTEYgaW50
ZXJwcmV0ZXIgc2VsZWN0cyB0aGUgdXNhYmxlIEYrRCBDUFVzIGJlZm9yZSBlbnRlcmluZyB1c2Vy
c3BhY2UuCj4+IEZvcmsgaW5oZXJpdHMgdGhlIHJlcXVpcmVtZW50OyBleGVjIHJlY29tcHV0ZXMg
aXQuIEEgc29mdC1mbG9hdCBleGVjIGNhbgo+PiByZXN0b3JlIHRoZSBzYXZlZCB1c2VyIGFmZmlu
aXR5LiBBIGZvcmJpZGRlbiBhZmZpbml0eSByZXF1ZXN0IGZhaWxzIHdpdGgKPj4gRUlOVkFMLiBR
dWFkLWZsb2F0IGlzIHJlamVjdGVkIHdoaWxlIHRoaXMgcG9saWN5IGlzIGFjdGl2ZS4gVGhlIGxv
bmdlci10ZXJtCj4+IGdvYWwgaW5jbHVkZXMgYXN5bW1ldHJpYyBSVlYgYW5kIG90aGVyIGV4dGVu
c2lvbiBzdXBwb3J0Lgo+IEZXSVcsIG15IHZvdGUgb24gdGhpcyBpcyBhIG5vLiBJIGRvIG5vdCBi
ZWxpZXZlIHRoYXQgdGhpcyBraW5kIG9mCj4gY29tcGxpY2F0aW9uLCBlc3BlY2lhbGx5IGZvciBw
cmV0dHkgZnVuZGFtZW50YWwgZXh0ZW5zaW9ucywgaXMgd29ydGggdGhlCj4gY29zdCBvZiBtYWlu
dGFpbmluZyBpdC4KCldlIGNvdWxkIHN5bnRoZXNpemUgdHdvIGlkZW50aWNhbCBjb3Jlcy4gVGhl
IG1peGVkIEYrRCBjb25maWd1cmF0aW9uIGlzIApkZWxpYmVyYXRlLiBUaGUgdHdvLWNvcmUgRlBH
QSBpcyBhIHByZS1zaWxpY29uIHByb3RvdHlwZSB3ZSB1c2UgdG8gCnZhbGlkYXRlIElTQSBhc3lt
bWV0cnkgZm9yIGEgZGVzaWduIHdpdGggbWFueSwgbWl4ZWQsIHdpZGUgb3V0LW9mLW9yZGVyIApz
Y2FsYXIgY29yZXMgYW5kIG5hcnJvd2VyIGNvcmVzIHdpdGggUlZWIGZvciB2ZWN0b3IgdGhyb3Vn
aHB1dC4KCkkgc3RhcnRlZCB3aXRoIEYrRCBiZWNhdXNlIGl04oCZcyB0aGUgYXN5bW1ldHJ5IHdl
IGNhbiBleGVyY2lzZSBvbiAKaGFyZHdhcmUgdG9kYXksIHdoaWxlIGtlZXBpbmcgdmVjdG9yIHN0
YXRlIGFuZCBtaWdyYXRpb24gb3V0IG9mIHRoaXMgClJGQy4gSSB0YWtlIHlvdXIgcG9pbnQgdGhh
dCB0aGUgbGFyZ2VyIGRlc2lnbiBhbG9uZSBkb2VzbuKAmXQganVzdGlmeSB0aGUgCm1haW50ZW5h
bmNlIGNvc3Qgb2YgdGhlIEYrRCBwb2xpY3kuIFdvdWxkIGEgY29uY3JldGUgYXN5bW1ldHJpYyBS
VlYgdXNlIApjYXNlIGJlIGEgYmV0dGVyIHN0YXJ0aW5nIHBvaW50IGZvciB0aGUgdXBzdHJlYW0g
ZGlzY3Vzc2lvbj8KClRoYW5rcywKQW5hbnRoCgo+PiBUaGUgbW90aXZhdGlvbiBpcyB3b3JraW5n
IHR3by1jb3JlIFhDN0s0ODBUIEZQR0EgaGFyZHdhcmU6IHR3byBPcGVuUlY2NCBjb3Jlcwo+PiBh
dCAxNiBNSHosIHdpdGggRitEIG9ubHkgb24gQ1BVIDAuCj4gVGhpcyBzZWVtcyB0byBiZSBlc3Bl
Y2lhbGx5IHRydWUgd2hlbiB0aGUgcHVycG9ydGVkIHVzZXIgb2YgaXQgaXMKPiBzb21ldGhpbmcg
b24gYW4gRlBHQS4gSWYgeW91IGludGVuZCBydW5uaW5nIExpbnV4LCBhbmQgbmVlZCB0d28gY29y
ZXMsCj4gd2h5IGNhbiB5b3Ugbm90IHN5bnRoZXNpc2Ugc29tZXRoaW5nIHRoYXQgd29ya3Mgb3V0
IG9mIHRoZSBib3g/CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJp
c2N2Cg==
