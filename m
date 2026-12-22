Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11780606A31A
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 19:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cxbnvxsQ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ObwV9I+h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rTNNRTlp4yhXOB9D04V1XgLWoHOC1rApJ127/Wkrp50=; b=cxbnvxsQ5xBMHrLbI4j4daqGo6
	AyqbJZXENlNuIr0BT48V7o/vluy81OFtRbRZDp7Swu1BvwMKIFpwKVMIe3GNjXjl0FdciTAgdSf8I
	+5Wd04paRYcONH3svjhR8KNAU1TjahocQ8l56vLu9FKnxkyhNAbhy3PA3ZjRjRoR7ldt/VA71Jw4n
	cWBN4A/TyVsTqc57WVGNGl3sTBkUeUo5geEhfoQFA3dQBRneWyat8yY6FJmyR5EYmeDvE/zhwLsgQ
	rqMvBviZrq9VZPLTldwb5gHrkUVwTf6pLgbwSRsUBE732+rc+enP6D9c94fRn3ouay9b/71CEAs5o
	wDT3teAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5pT-0000000BOfT-3aCh;
	Tue, 22 Dec 2026 19:47:23 +0000
Received: from out-66.mta1.migadu.com ([2001:41d0:203:375::42] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5pR-0000000BOeg-0tVX
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 19:47:22 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=Fs6cX6VlDiHjrJdPjpAc23cQTAzp1rjzntJa0AW146g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797968838; v=1; x=1798573638;
 b=ObwV9I+h7ZXCjqEyl3ZNL9GIxI/ErPKh/Tlpwg4RcaBqnooQqvBUTOOQQOPi8E1SCLqT2Wgl
 QiFcTmVxGsAxZn/9zdksIgQPHv1HpcWw4qau0A/PtluhBE4SViT9QD17aZpAQ3IOkyRzFJQapcV
 2CkmD9ORIRImmWdEs3U+ePcg=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 9c90cb4060db6ef8;
	Tue, 22 Dec 2026 19:47:18 +0000
X-Mizu-Trace-ID: 9c90cb4060db6ef8
X-Migadu-Flow: FLOW_OUT
Message-ID: <821fcc22-5390-4dd1-a03a-46c18d257f04@linux.dev>
Date: Tue, 22 Dec 2026 11:47:12 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [External] [PATCH 0/7] drivers/perf: riscv: Fix various issues
 reported by sashiko in counter delegation
To: yunhui cui <cuiyunhui@bytedance.com>
Cc: Anup Patel <anup@brainfault.org>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>,
 Charlie Jenkins <thecharlesjenkins@gmail.com>,
 linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
References: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
 <CAEEQ3wnfO97pc5tTCjrw0H7aWEw9uCgEtvV2WhneHCC0nSE8EQ@mail.gmail.com>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <CAEEQ3wnfO97pc5tTCjrw0H7aWEw9uCgEtvV2WhneHCC0nSE8EQ@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_114721_475286_6001916C 
X-CRM114-Status: GOOD (  20.09  )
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

Ck9uIDEyLzIyLzI2IDI6MzggQU0sIHl1bmh1aSBjdWkgd3JvdGU6Cj4gSGkgQXRpc2gsCj4KPiBP
biBUdWUsIERlYyAyMiwgMjAyNiBhdCA1OjMz4oCvUE0gQXRpc2ggUGF0cmEgPGF0aXNoLnBhdHJh
QGxpbnV4LmRldj4gd3JvdGU6Cj4+IEFkZHJlc3MgdGhlIGlzc3VlcyByZXBvcnRlZCBieSBTYXNo
aWtvJ3MgQUkgcmV2aWV3IFsyLTVdIGFnYWluc3QgdGhlIHYxMAo+PiBjb3VudGVyIGRlbGVnYXRp
b24gc2VyaWVzIFsxXSBjdXJyZW50bHkgaW4gcmlzY3YvZm9yLW5leHQsIGFzIG5vdGVkIGluCj4+
IFs2XS4gTW9zdCBvZiB0aGUgaXNzdWVzIGRvIG5vdCBhZmZlY3QgYW55IHJlZ3VsYXIgZnVuY3Rp
b25hbGl0eSBidXQgYXJlIG5lZWRlZAo+PiBmb3IgY29ycmVjdG5lc3MgYW5kIHRvIGF2b2lkIHVu
aW50ZW5kZWQgc2lkZSBlZmZlY3RzIG9mIG1pc2NvbmZpZ3VyYXRpb24uCj4+Cj4gVGhlIHNldmVu
IEZpeGVzIHRhZ3MgcG9pbnQgdG8gdjEwIGNvbW1pdHMgaW4gcmlzY3YvZm9yLW5leHQuCj4gSWYg
djEwIGlzIHJld29ya2VkLCB0aG9zZSBjb21taXQgSURzIGNvdWxkIGNoYW5nZS4gSXMgdGhlIGlk
ZWEKPiBmb3IgdGhlIG1haW50YWluZXIgdG8gZm9sZCB0aGUgZml4ZXMgaW50byB0aGUgY29ycmVz
cG9uZGluZyB2MTAKPiBjb21taXRzLCBvciB0byBzZW5kIHRoZW0gdXBzdHJlYW0gYXMgc2VwYXJh
dGUgY29tbWl0cyBhbG9uZ3NpZGUKPiB2MTA/IE15IHVuZGVyc3RhbmRpbmcgaXMgdGhlIGZvcm1l
ci4KCkkgYW0gZmluZSB3aXRoIGVpdGhlciB3YXkuIFRoZSBmaXhlcyB0YWcgYXJlIHRlbXBvcmFy
eSBiZWNhdXNlCkkgd2FzIG5vdCBzdXJlIHdoZW4gUGF1bCBpcyBnb2luZyB0byBzZW5kIHRoZSB0
aGUgUFIgdG8gTGludXMuCgpJZiB0aGlzIHNlcmllcyBtaXNzZXMgdGhlIG1lcmdlIHdpbmRvdywg
dGhlbiB0aGUgZml4ZXMgZ28gaW4gUkMKd2luZG93IGFuZCBmaXhlcyB0YWcgd2lsbCBiZSB1cGRh
dGVkIGFzIHBlciB0aGUgc2hhcyBwcmVzZW50IGluIDcuNS1yYzEKCj4KPiBTaW5jZSB2MTAgY2Fu
IHN0aWxsIGJlIHVwZGF0ZWQsIGNvdWxkIHlvdSBzZW5kIGEgdjExIGRpcmVjdGx5LAo+IHdpdGgg
dGhlc2Ugc2V2ZW4gZml4ZXMgYW5kIHRoZSBlYXJsaWVyIHBhdGNoCj4gImRyaXZlcnMvcGVyZjog
cmlzY3Y6IFJlc3RvcmUgU0JJIFBNVSBmaXhlcyBsb3N0IGluIGEgcmViYXNlIgo+IGZvbGRlZCBp
bnRvIHRoZSBjb3JyZXNwb25kaW5nIHYxMCBwYXRjaGVzPyBUaGF0IHdvdWxkIGdpdmUgdGhlCj4g
bWFpbnRhaW5lciBhIGNvbXBsZXRlIHNlcmllcyB0byBwaWNrIHVwIGFuZCBsZXQgdXMgcmV2aWV3
IGFuZAo+IHRlc3QgdGhlIHZlcnNpb24gaW50ZW5kZWQgZm9yIHVwc3RyZWFtLgoKVGhhdCdzIHdo
YXQgSSBzYWlkIGJlbG93IGFuZCBzZW5kaW5nIHYxMSBzb29uLgoKCj4gVGhhbmtzLAo+IFl1bmh1
aQo+Cj4+IFRoaXMgc2VyaWVzIGFwcGxpZXMgb24gdG9wIG9mIHJpc2N2L2Zvci1uZXh0IGluZGVw
ZW5kZW50bHkgb2YgWzddLgo+PiBQcmUtZXhpc3RpbmcgU0JJIFBNVSBidWdzIChzdWNoIGFzIHRo
ZSB1bnByaXZpbGVnZWQgZXhjbHVkZV9rZXJuZWwKPj4gYnlwYXNzIHZpYSBjb25maWcxKSBhcmUg
bGVmdCBvdXQgaW50ZW50aW9uYWxseSBhbmQgd2lsbCBiZSBhIHBhcnQgb2YKPj4gYSBmb2xsb3cg
dXAgc2VyaWVzLgo+Pgo+PiBUaGUgcGF0Y2hlcyBlbmQgdXAgaW4gYSBiaXQgbGFyZ2VyIGNsZWFu
dXAgdGhhdCBJIGV4cGVjdGVkIHNvIEkgd2lsbAo+PiBzcXVhc2ggdGhlc2UgdG8gdjEwIGFuZCBz
ZW5kIGEgdjExIGluIGNhc2UgUGF1bCBwcmVmZXIgdGhhdCBhcHByb2FjaAo+PiBhcyB3ZWxsLgo+
Pgo+PiBUZXN0ZWQgaW4gUUVNVSB3aXRoIE9wZW5TQkkgYWNyb3NzIFNCSSBhbmQgY291bnRlciBk
ZWxlZ2F0aW9uIG1vZGVzCj4+IChub24tcmV0ZW50aXZlIGlkbGUsIGtkdW1wLCBLVk0gd2l0aC93
aXRob3V0IFNCSSBQTVUsIGFuZCBTQkkgdjIuMCkuCj4+IFJWMzIgY2hhbmdlcyBhcmUgY29tcGls
ZS10ZXN0ZWQgb25seS4KPj4KPj4gWzFdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvMjAyNjEy
MTEtY291bnRlcl9kZWxlZ2F0aW9uLXYxMC0wLWYxY2YzZWJhODNhYkBtZXRhLmNvbQo+PiBbMl0g
aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci9zYXNoaWtvLW91dGJveC0yNjMyMDFAa2VybmVsLm9y
Zwo+PiBbM10gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci9zYXNoaWtvLW91dGJveC0yNjMyNDdA
a2VybmVsLm9yZwo+PiBbNF0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci9zYXNoaWtvLW91dGJv
eC0yNjMyODJAa2VybmVsLm9yZwo+PiBbNV0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci9zYXNo
aWtvLW91dGJveC0yNjMzMjVAa2VybmVsLm9yZwo+PiBbNl0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5v
cmcvci80ZWE0NmM5Zi04YjU0LTRkNTMtOTI1YS1jYTU0MTU0ODM2NmRAbGludXguZGV2Cj4+IFs3
XSBodHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjYxMjE1LXJpc2N2LXBtdS1yZXN0b3JlLXNi
aS1maXhlcy12MS0xLWM0ZmI3OTAzNThlN0BtZXRhLmNvbQo+Pgo+PiAtLS0KPj4gQXRpc2ggUGF0
cmEgKDcpOgo+PiAgICAgICAgZHJpdmVycy9wZXJmOiByaXNjdjogRml4IGN5Y2xlY2ZnIGFuZCBp
bnN0cmV0Y2ZnIHdyaXRlcyBmb3IgY291bnRlciBkZWxlZ2F0aW9uCj4+ICAgICAgICBkcml2ZXJz
L3BlcmY6IHJpc2N2OiBGaXggbGVnYWN5IHVzZXIgYWNjZXNzIHdpdGggY291bnRlciBkZWxlZ2F0
aW9uCj4+ICAgICAgICBkcml2ZXJzL3BlcmY6IHJpc2N2OiBSZWplY3QgcmF3IGV2ZW50IGNvZGVz
IHdpZGVyIHRoYW4gaHBtZXZlbnQKPj4gICAgICAgIGRyaXZlcnMvcGVyZjogcmlzY3Y6IEZpeCBj
b3VudGVyIHN0YXRlIGluaGVyaXRlZCBhY3Jvc3Mga2V4ZWMva2R1bXAKPj4gICAgICAgIGRyaXZl
cnMvcGVyZjogcmlzY3Y6IFJlcHJvZ3JhbSBkZWxlZ2F0ZWQgY291bnRlcnMgYWZ0ZXIgc3VzcGVu
ZAo+PiAgICAgICAgZHJpdmVycy9wZXJmOiByaXNjdjogSGFuZGxlIG1pc3Npbmcgb3IgcHJlLXYz
LjAgU0JJIFBNVSB3aXRoIGRlbGVnYXRpb24KPj4gICAgICAgIGRyaXZlcnMvcGVyZjogcmlzY3Y6
IFVuaWZ5IGNvdW50ZXIgbWFzayBsb29rdXAgYW5kIGZpeGVkLWNvdW50ZXIgc2VsZWN0aW9uCj4+
Cj4+ICAgZHJpdmVycy9wZXJmL3Jpc2N2X3BtdV9zYmkuYyB8IDI3OSArKysrKysrKysrKysrKysr
KysrKysrLS0tLS0tLS0tLS0tLS0tLS0tLS0tCj4+ICAgMSBmaWxlIGNoYW5nZWQsIDE0NCBpbnNl
cnRpb25zKCspLCAxMzUgZGVsZXRpb25zKC0pCj4+IC0tLQo+PiBiYXNlLWNvbW1pdDogNTc4OWYw
MzBhZDk3NmJlYWE3OGY1MjMxZmNhNmE2YzA0MDk4NTNlYQo+PiBjaGFuZ2UtaWQ6IDIwMjYxMjE2
LXJpc2N2LXBtdS1jZGVsZWctZml4ZXMtNTJhNGQ4ZDAzYTMyCj4+Cj4+IEJlc3QgcmVnYXJkcywK
Pj4gLS0KPj4gQXRpc2ggUGF0cmEgPGF0aXNocEBtZXRhLmNvbT4KPj4KPj4KCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcg
bGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
