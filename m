Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57D6606A31A
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 22:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S03tyxZc;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LqyaU49g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:From:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IeYFjkXipxHkCE9nb4wDmN204rxbufDctOZyoFMr7uI=; b=S03tyxZcJhNR+AN5DkEgCz/Uyi
	Mw/+a/E8wYm0sWaIdEMpFSa/SE8WtCBlL2aI7M2oigGKI1JIdQ0t8wZg+Gqz95InRzqt6NTLUqv+n
	aKnVM6uYL3vOKIY5wea97j3NnbJ8QE4p/g/Peqea0lLVPtcMPmGxpcXXjHb40oA4G3HehzT2bY8Up
	fRVYfaPPGM2SQJajwUZ6G0O3Hlf6EzoynUHeZn64eNHuElKsY97m74SvfRxDbaAhuQCvLXrTLjuFw
	y5hZrwxgDbTNSXy4l2FtKbO8iu7x5PJYbeg/R64d/TPKnlgzo6cH2ezlrm7sgjyvQhWTne6hfXbsf
	WyTvUemQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg8hV-0000000BktX-261B;
	Tue, 22 Dec 2026 22:51:21 +0000
Received: from out-1.mta1.migadu.com ([2001:41d0:203:375::1] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg8hS-0000000Bksr-01gn
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 22:51:20 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=MO3gDJhKvqKwCu+ScrjfCIrf0a/H9t48bXMwW4G/buY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797979876; v=1; x=1798584676;
 b=LqyaU49g2OugSS4GDmp5v7UJOtKCpjMvkfH0u0K/8/7+/Ss+oPEBbAqMQUJfoZOk6hfBGdJI
 /gtGguL8zr/nZdlEUfn/DLSEd0vfPUj51WrRDyOOkxLrUeyn6wS0AwVjqsltSGSR7DgZ4RFalRi
 lgOHUsZQVlLqRPxNEQN3fuYs=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 2cc069afb8447558;
	Tue, 22 Dec 2026 22:51:15 +0000
X-Mizu-Trace-ID: 2cc069afb8447558
X-Migadu-Flow: FLOW_OUT
Message-ID: <1e73b6d3-6eeb-4de7-a47f-6bd1838b9152@linux.dev>
Date: Tue, 22 Dec 2026 14:51:07 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [External] [PATCH 0/7] drivers/perf: riscv: Fix various issues
 reported by sashiko in counter delegation
From: Atish Patra <atish.patra@linux.dev>
To: yunhui cui <cuiyunhui@bytedance.com>, Paul Walmsley <pjw@kernel.org>
Cc: Anup Patel <anup@brainfault.org>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Charlie Jenkins <thecharlesjenkins@gmail.com>,
 linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
References: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
 <CAEEQ3wnfO97pc5tTCjrw0H7aWEw9uCgEtvV2WhneHCC0nSE8EQ@mail.gmail.com>
 <821fcc22-5390-4dd1-a03a-46c18d257f04@linux.dev>
Content-Language: en-US
In-Reply-To: <821fcc22-5390-4dd1-a03a-46c18d257f04@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_145118_208268_F6246F2F 
X-CRM114-Status: GOOD (  21.31  )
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
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpPbiAxMi8yMi8yNiAxMTo0NyBBTSwgQXRpc2ggUGF0cmEgd3JvdGU6Cj4gCj4gT24gMTIvMjIv
MjYgMjozOCBBTSwgeXVuaHVpIGN1aSB3cm90ZToKPj4gSGkgQXRpc2gsCj4+Cj4+IE9uIFR1ZSwg
RGVjIDIyLCAyMDI2IGF0IDU6MzPigK9QTSBBdGlzaCBQYXRyYSA8YXRpc2gucGF0cmFAbGludXgu
ZGV2PiAKPj4gd3JvdGU6Cj4+PiBBZGRyZXNzIHRoZSBpc3N1ZXMgcmVwb3J0ZWQgYnkgU2FzaGlr
bydzIEFJIHJldmlldyBbMi01XSBhZ2FpbnN0IHRoZSB2MTAKPj4+IGNvdW50ZXIgZGVsZWdhdGlv
biBzZXJpZXMgWzFdIGN1cnJlbnRseSBpbiByaXNjdi9mb3ItbmV4dCwgYXMgbm90ZWQgaW4KPj4+
IFs2XS4gTW9zdCBvZiB0aGUgaXNzdWVzIGRvIG5vdCBhZmZlY3QgYW55IHJlZ3VsYXIgZnVuY3Rp
b25hbGl0eSBidXQgCj4+PiBhcmUgbmVlZGVkCj4+PiBmb3IgY29ycmVjdG5lc3MgYW5kIHRvIGF2
b2lkIHVuaW50ZW5kZWQgc2lkZSBlZmZlY3RzIG9mIAo+Pj4gbWlzY29uZmlndXJhdGlvbi4KPj4+
Cj4+IFRoZSBzZXZlbiBGaXhlcyB0YWdzIHBvaW50IHRvIHYxMCBjb21taXRzIGluIHJpc2N2L2Zv
ci1uZXh0Lgo+PiBJZiB2MTAgaXMgcmV3b3JrZWQsIHRob3NlIGNvbW1pdCBJRHMgY291bGQgY2hh
bmdlLiBJcyB0aGUgaWRlYQo+PiBmb3IgdGhlIG1haW50YWluZXIgdG8gZm9sZCB0aGUgZml4ZXMg
aW50byB0aGUgY29ycmVzcG9uZGluZyB2MTAKPj4gY29tbWl0cywgb3IgdG8gc2VuZCB0aGVtIHVw
c3RyZWFtIGFzIHNlcGFyYXRlIGNvbW1pdHMgYWxvbmdzaWRlCj4+IHYxMD8gTXkgdW5kZXJzdGFu
ZGluZyBpcyB0aGUgZm9ybWVyLgo+IAo+IEkgYW0gZmluZSB3aXRoIGVpdGhlciB3YXkuIFRoZSBm
aXhlcyB0YWcgYXJlIHRlbXBvcmFyeSBiZWNhdXNlCj4gSSB3YXMgbm90IHN1cmUgd2hlbiBQYXVs
IGlzIGdvaW5nIHRvIHNlbmQgdGhlIHRoZSBQUiB0byBMaW51cy4KPiAKPiBJZiB0aGlzIHNlcmll
cyBtaXNzZXMgdGhlIG1lcmdlIHdpbmRvdywgdGhlbiB0aGUgZml4ZXMgZ28gaW4gUkMKPiB3aW5k
b3cgYW5kIGZpeGVzIHRhZyB3aWxsIGJlIHVwZGF0ZWQgYXMgcGVyIHRoZSBzaGFzIHByZXNlbnQg
aW4gNy41LXJjMQo+IAo+Pgo+PiBTaW5jZSB2MTAgY2FuIHN0aWxsIGJlIHVwZGF0ZWQsIGNvdWxk
IHlvdSBzZW5kIGEgdjExIGRpcmVjdGx5LAo+PiB3aXRoIHRoZXNlIHNldmVuIGZpeGVzIGFuZCB0
aGUgZWFybGllciBwYXRjaAo+PiAiZHJpdmVycy9wZXJmOiByaXNjdjogUmVzdG9yZSBTQkkgUE1V
IGZpeGVzIGxvc3QgaW4gYSByZWJhc2UiCj4+IGZvbGRlZCBpbnRvIHRoZSBjb3JyZXNwb25kaW5n
IHYxMCBwYXRjaGVzPyBUaGF0IHdvdWxkIGdpdmUgdGhlCj4+IG1haW50YWluZXIgYSBjb21wbGV0
ZSBzZXJpZXMgdG8gcGljayB1cCBhbmQgbGV0IHVzIHJldmlldyBhbmQKPj4gdGVzdCB0aGUgdmVy
c2lvbiBpbnRlbmRlZCBmb3IgdXBzdHJlYW0uCj4gCj4gVGhhdCdzIHdoYXQgSSBzYWlkIGJlbG93
IGFuZCBzZW5kaW5nIHYxMSBzb29uLgo+IAoKVGhlIDcuNS1yYzEgUFIgaXMgYWxyZWFkeSBtZXJn
ZWQgaW4gbGFzdCBob3VyLiBTbyBJIHdpbGwgc3F1YXNoIHRoZQoiZHJpdmVycy9wZXJmOiByaXNj
djogUmVzdG9yZSBTQkkgUE1VIGZpeGVzIGxvc3QgaW4gYSByZWJhc2UiCgphbmQgc2VuZCB2MiBz
byB0aGF0IGl0IGNhbiBiZSBzZW50IGZvciByYyBmaXhlcy4KCj4gCj4+IFRoYW5rcywKPj4gWXVu
aHVpCj4+Cj4+PiBUaGlzIHNlcmllcyBhcHBsaWVzIG9uIHRvcCBvZiByaXNjdi9mb3ItbmV4dCBp
bmRlcGVuZGVudGx5IG9mIFs3XS4KPj4+IFByZS1leGlzdGluZyBTQkkgUE1VIGJ1Z3MgKHN1Y2gg
YXMgdGhlIHVucHJpdmlsZWdlZCBleGNsdWRlX2tlcm5lbAo+Pj4gYnlwYXNzIHZpYSBjb25maWcx
KSBhcmUgbGVmdCBvdXQgaW50ZW50aW9uYWxseSBhbmQgd2lsbCBiZSBhIHBhcnQgb2YKPj4+IGEg
Zm9sbG93IHVwIHNlcmllcy4KPj4+Cj4+PiBUaGUgcGF0Y2hlcyBlbmQgdXAgaW4gYSBiaXQgbGFy
Z2VyIGNsZWFudXAgdGhhdCBJIGV4cGVjdGVkIHNvIEkgd2lsbAo+Pj4gc3F1YXNoIHRoZXNlIHRv
IHYxMCBhbmQgc2VuZCBhIHYxMSBpbiBjYXNlIFBhdWwgcHJlZmVyIHRoYXQgYXBwcm9hY2gKPj4+
IGFzIHdlbGwuCj4+Pgo+Pj4gVGVzdGVkIGluIFFFTVUgd2l0aCBPcGVuU0JJIGFjcm9zcyBTQkkg
YW5kIGNvdW50ZXIgZGVsZWdhdGlvbiBtb2Rlcwo+Pj4gKG5vbi1yZXRlbnRpdmUgaWRsZSwga2R1
bXAsIEtWTSB3aXRoL3dpdGhvdXQgU0JJIFBNVSwgYW5kIFNCSSB2Mi4wKS4KPj4+IFJWMzIgY2hh
bmdlcyBhcmUgY29tcGlsZS10ZXN0ZWQgb25seS4KPj4+Cj4+PiBbMV0gaHR0cHM6Ly9sb3JlLmtl
cm5lbC5vcmcvci8yMDI2MTIxMS1jb3VudGVyX2RlbGVnYXRpb24tdjEwLTAtIAo+Pj4gZjFjZjNl
YmE4M2FiQG1ldGEuY29tCj4+PiBbMl0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci9zYXNoaWtv
LW91dGJveC0yNjMyMDFAa2VybmVsLm9yZwo+Pj4gWzNdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3Jn
L3Ivc2FzaGlrby1vdXRib3gtMjYzMjQ3QGtlcm5lbC5vcmcKPj4+IFs0XSBodHRwczovL2xvcmUu
a2VybmVsLm9yZy9yL3Nhc2hpa28tb3V0Ym94LTI2MzI4MkBrZXJuZWwub3JnCj4+PiBbNV0gaHR0
cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci9zYXNoaWtvLW91dGJveC0yNjMzMjVAa2VybmVsLm9yZwo+
Pj4gWzZdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvNGVhNDZjOWYtOGI1NC00ZDUzLTkyNWEt
IAo+Pj4gY2E1NDE1NDgzNjZkQGxpbnV4LmRldgo+Pj4gWzddIGh0dHBzOi8vbG9yZS5rZXJuZWwu
b3JnL3IvMjAyNjEyMTUtcmlzY3YtcG11LXJlc3RvcmUtc2JpLWZpeGVzLSAKPj4+IHYxLTEtYzRm
Yjc5MDM1OGU3QG1ldGEuY29tCj4+Pgo+Pj4gLS0tCj4+PiBBdGlzaCBQYXRyYSAoNyk6Cj4+PiDC
oMKgwqDCoMKgwqAgZHJpdmVycy9wZXJmOiByaXNjdjogRml4IGN5Y2xlY2ZnIGFuZCBpbnN0cmV0
Y2ZnIHdyaXRlcyBmb3IgCj4+PiBjb3VudGVyIGRlbGVnYXRpb24KPj4+IMKgwqDCoMKgwqDCoCBk
cml2ZXJzL3BlcmY6IHJpc2N2OiBGaXggbGVnYWN5IHVzZXIgYWNjZXNzIHdpdGggY291bnRlciAK
Pj4+IGRlbGVnYXRpb24KPj4+IMKgwqDCoMKgwqDCoCBkcml2ZXJzL3BlcmY6IHJpc2N2OiBSZWpl
Y3QgcmF3IGV2ZW50IGNvZGVzIHdpZGVyIHRoYW4gaHBtZXZlbnQKPj4+IMKgwqDCoMKgwqDCoCBk
cml2ZXJzL3BlcmY6IHJpc2N2OiBGaXggY291bnRlciBzdGF0ZSBpbmhlcml0ZWQgYWNyb3NzIGtl
eGVjLyAKPj4+IGtkdW1wCj4+PiDCoMKgwqDCoMKgwqAgZHJpdmVycy9wZXJmOiByaXNjdjogUmVw
cm9ncmFtIGRlbGVnYXRlZCBjb3VudGVycyBhZnRlciBzdXNwZW5kCj4+PiDCoMKgwqDCoMKgwqAg
ZHJpdmVycy9wZXJmOiByaXNjdjogSGFuZGxlIG1pc3Npbmcgb3IgcHJlLXYzLjAgU0JJIFBNVSB3
aXRoIAo+Pj4gZGVsZWdhdGlvbgo+Pj4gwqDCoMKgwqDCoMKgIGRyaXZlcnMvcGVyZjogcmlzY3Y6
IFVuaWZ5IGNvdW50ZXIgbWFzayBsb29rdXAgYW5kIGZpeGVkLSAKPj4+IGNvdW50ZXIgc2VsZWN0
aW9uCj4+Pgo+Pj4gwqAgZHJpdmVycy9wZXJmL3Jpc2N2X3BtdV9zYmkuYyB8IDI3OSArKysrKysr
KysrKysrKysrKysrKysgCj4+PiArLS0tLS0tLS0tLS0tLS0tLS0tLS0tCj4+PiDCoCAxIGZpbGUg
Y2hhbmdlZCwgMTQ0IGluc2VydGlvbnMoKyksIDEzNSBkZWxldGlvbnMoLSkKPj4+IC0tLQo+Pj4g
YmFzZS1jb21taXQ6IDU3ODlmMDMwYWQ5NzZiZWFhNzhmNTIzMWZjYTZhNmMwNDA5ODUzZWEKPj4+
IGNoYW5nZS1pZDogMjAyNjEyMTYtcmlzY3YtcG11LWNkZWxlZy1maXhlcy01MmE0ZDhkMDNhMzIK
Pj4+Cj4+PiBCZXN0IHJlZ2FyZHMsCj4+PiAtLSAKPj4+IEF0aXNoIFBhdHJhIDxhdGlzaHBAbWV0
YS5jb20+Cj4+Pgo+Pj4KPiAKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwo+IGxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdAo+IGxpbnV4LXJpc2N2QGxpc3Rz
LmluZnJhZGVhZC5vcmcKPiBodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2xpbnV4LXJpc2N2CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJh
ZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1yaXNjdgo=
