Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E8C606A32D
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 08:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iFYX5b0V;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T4WlhFYh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:From:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OR/Nh18AcXjntm/STjwvEdviE0NOZ0+8kDafx5yrSnM=; b=iFYX5b0VkPC/hQxPEFhZDzw/+Q
	4onZP8qT19xyyD548eIPgQKW1NcVeEhuc5vWKg1e6SZubIgxam+vFStXOjo82soduWoaWt8bXCLxy
	slQ1XkZQXBAR2nlxt7u1x7oOxWhrvhxhAczgrCSpKoibt9cgMh2I9Jv1FuF2qsV9vaLPn8PHhdVlB
	bGsWxLSt/UewtaFjyEUmYnHx3IPdT6zMO1FIQxhuKjJSZSsKAy59kGKhW+cnSjQsHjqpQCssH/wzX
	hoGzSH1qq5W+mm6DbVNulnubisrpnR4QP04t9XtOSD6LNotAjAiHCMKLBwkNQRcTrVzBr1kpYaz4n
	5aBR172Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeT1c-00000001Xu1-1oS7;
	Fri, 18 Dec 2026 08:09:13 +0000
Received: from out-179.mta0.migadu.com ([2001:41d0:1004:224b::b3] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeT1Y-00000001Xsz-3rSs
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 08:09:11 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=J19sXvOVC0StJSr+fKDtDzfctqXXSJ6XcL0pYxf7r4s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797581346; v=1; x=1798186146;
 b=T4WlhFYhbhtjaPODfbgSrIXKKASm1W1QUp+WuPP2q2GlvAYTRXt4qYiMzNli5elQBwVR/GzL
 hR8NDFaG1tQac65soqsX4qZJ7X4WRql/QglDeH4Zgpv1gHLOuinGR5RUbmwgBo2P/pt9rNvbnq8
 uT3jf/WoR+TWI3St/fDPVQEc=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 4b51bbb52d69934f;
	Fri, 18 Dec 2026 08:09:05 +0000
X-Mizu-Trace-ID: 4b51bbb52d69934f
X-Migadu-Flow: FLOW_OUT
Message-ID: <ccfe50d2-d42f-4927-99cf-e5d0f80b900d@linux.dev>
Date: Fri, 18 Dec 2026 09:09:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 02/10] riscv: add support for SBI Supervisor Software
 Events extension
From: Clement Leger <clement.leger@linux.dev>
To: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>, pjw@kernel.org,
 himanshu.chauhan@oss.qualcomm.com
Cc: cuiyunhui@bytedance.com, atish.patra@linux.dev, peterz@infradead.org,
 aou@eecs.berkeley.edu, mingo@redhat.com, acme@kernel.org,
 namhyung@kernel.org, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, alex@ghiti.fr,
 irogers@google.com, adrian.hunter@intel.com, palmer@dabbelt.com,
 james.clark@linaro.org, will@kernel.org, tglx@kernel.org, corbet@lwn.net,
 rdunlap@infradead.org, shuah@kernel.org, yuanzhu@bytedance.com,
 yang.susheng@zte.com.cn, conor@kernel.org, linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 anup.patel@oss.qualcomm.com
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
 <20261202070003.42491-14-zhangzhanpeng.jasper@bytedance.com>
 <9bb9b397-71a7-4e9c-9c21-977edf0ccf5b@linux.dev>
 <CACnXVncQZxm1PovnN2D8sV2WL+eos_cCh-NW1vurc+iO5uKCoA@mail.gmail.com>
 <e8adfe47-5e35-4e9b-8fc0-cf6fc3001b28@linux.dev>
Content-Language: en-US
In-Reply-To: <e8adfe47-5e35-4e9b-8fc0-cf6fc3001b28@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_000909_665290_A6DADE6F 
X-CRM114-Status: GOOD (  14.03  )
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
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpPbiAxMi8xNy8yNiAyMDowMCwgQ2xlbWVudCBMZWdlciB3cm90ZToKPiAKPiAKPiBPbiAxMi8x
Ni8yNiAxMDo1MCwgWmhhbnBlbmcgWmhhbmcgd3JvdGU6Cj4+IEhpIENsw6ltZW50LAo+Pgo+PiBP
biAxMi8xNi8yNiA0OjUxIFBNLCBDbGVtZW50IExlZ2VyIHdyb3RlOgo+Pj4KPj4+Cj4+PiBbLi4u
XQo+Pj4KPj4+IEhleSBaaGFucGVuZywKPj4+Cj4+PiBXaGlsZSBkZXZlbG9wbmlnIHRnaGUgS1ZN
IFNTRSBzdXBwb3J0LCBJIGVuY291bnRlcmVkIHNvbWUgY3Jhc2ggd2hlbiBWUy0KPj4+IG1vZGUg
aXMgaW50ZXJydXB0ZWQgYW5kIGFuIFNTRSBldmVudCBpcyBkZWxpdmVyZWQuIFRoZSBwcm9ibGVt
IGNvbWVzCj4+PiBmcm9tIHRoZSBmYWN0IHRoYXQgaHN0YXR1cy5TUFYgaXMgc2V0IGJ5IHRoZSBT
Qkkgd2hlbiBpbnRlcnJ1cHRpbmcgVmlydAo+Pj4gbW9kZS4gQnkgZG9pbmcgc28sIGlmIHRoZSBT
U0UgYXNzZW1ibHkgaGFuZGxlciBkb2Vzbid0IGNsZWFyIFNQViwgaWYgYQo+Pj4gdHJhcCBoYXBw
ZW5zIHdoaWxlIGluIHRoZcKgIGhhbmRsZXIgKHBhZ2UgZmF1bHQgb3Igd2hhdGV2ZXIpLCB1cG9u
IHRyYXAKPj4+IHJldHVybmluZyAoc3JldCksIHRoZSBleGVjdXRpb24gd2lsbCByZXN1bWUgaW4g
dmlydCBtb2RlIGFuZCBpdCB3aWxsIAo+Pj4gY3Jhc2guCj4+Pgo+Pj4gVGhlIGZpeCBpcyB0byBj
bGVhciBTUFYgd2hlbiBlbnRlcmluZyB0aGUgaGFuZGxlcjoKPj4+Cj4+PiDCoCDCoCBsaSBzNSwg
MAo+Pj4gwqAgwqAgbGkgdDAsIEhTVEFUVVNfU1BWCj4+PiDCoCDCoCBBTFRFUk5BVElWRSgibm9w
IiwgImNzcnJjIHM1LCBoc3RhdHVzLCB0MCIsIDAsIFJJU0NWX0lTQV9FWFRfSCwgMSkKPj4+Cj4+
PiBBbHNvLCB0cnkgdG8gZG8gdGhhdCBhcyBlYXJseSBhcyBwb3NzaWJsZSAoaWUgcmlnaHQgYWZ0
ZXIgc2F2aW5nIHRoZQo+Pj4gcmVnaXN0ZXJzIHNvIHRoYXQgYW55IHRyYXAgaGFwcGVuaW5nIGVh
cmx5IGluIHRoaXMgc2VjdGlvbiBiZWhhdmVzCj4+PiBjb3JyZWN0bHkuCj4+Pgo+PiBUaGFua3Mg
Zm9yIGNhdGNoaW5nIHRoaXMhCj4+Cj4+IFNpbmNlIHRoZSBQTVUgY291bnRlciBkZWxlZ2F0aW9u
IHNlcmllcyBoYXMgbGFuZGVkIGluCj4+IHJpc2N2L2Zvci1uZXh0LCBJJ2xsIHJlYmFzZSB0aGUg
U1NFIHNlcmllcyBhbmQgcG9zdCB2MTUgYmVmb3JlIG5leHQKPj4gd2Vla2VuZC4gSSdsbCBpbmNs
dWRlIHlvdXIgc3VnZ2VzdGVkIGNoYW5nZSB0byBjbGVhciBTUFYgZWFybHkgb24gZW50cnkuCj4+
Cj4+IFdoaWxlIHJldmlld2luZyB0aGUgZW50cnkgcGF0aCwgSSBhbHNvIG5vdGljZWQgdGhhdCB3
ZSBkb24ndAo+PiBwcmVzZXJ2ZSBgaHR2YWxgIGFuZCBgaHRpbnN0YCBhY3Jvc3MgU1NFIGhhbmRs
aW5nLgo+Pgo+PiBJZiBhbiBTU0UgaW50ZXJydXB0cyB0aGUgS1ZNIGd1ZXN0IGV4aXQgcGF0aCBi
ZWZvcmUgS1ZNIGhhcyBzYXZlZAo+PiB0aGVzZSBDU1JzLCBhIG5lc3RlZCB0cmFwIGludG8gSFMt
bW9kZSBjb3VsZCBvdmVyd3JpdGUgdGhlIG9yaWdpbmFsCj4+IHRyYXAgaW5mb3JtYXRpb24uCj4+
Cj4+IEknbSBpbmNsaW5lZCB0byBwcmVzZXJ2ZSBib3RoIENTUnMgYXMgd2VsbCwgYWxvbmcgdGhl
c2UgbGluZXM6Cj4+Cj4+IMKgwqDCoMKgwqAgLyogRW50cnkgKi8KPj4gwqDCoMKgwqDCoCBBTFRF
Uk5BVElWRSgibm9wIiwgImNzcnIgczEsIGh0dmFsIiwgMCwgUklTQ1ZfSVNBX0VYVF9ILCAxKQo+
PiDCoMKgwqDCoMKgIEFMVEVSTkFUSVZFKCJub3AiLCAiY3NyciBzMiwgaHRpbnN0IiwgMCwgUklT
Q1ZfSVNBX0VYVF9ILCAxKQo+Pgo+PiDCoMKgwqDCoMKgIC8qIEV4aXQgKi8KPj4gwqDCoMKgwqDC
oCBBTFRFUk5BVElWRSgibm9wIiwgImNzcncgaHR2YWwsIHMxIiwgMCwgUklTQ1ZfSVNBX0VYVF9I
LCAxKQo+PiDCoMKgwqDCoMKgIEFMVEVSTkFUSVZFKCJub3AiLCAiY3NydyBodGluc3QsIHMyIiwg
MCwgUklTQ1ZfSVNBX0VYVF9ILCAxKQo+Pgo+IAo+IEhleSBaaGFucGVuZywKPiAKPiBJcyB0aGVy
ZSBhbnkgc3BlY2lmaWMgcmVhc29uIHRvIHNhdmUgdGhlc2Ugb25lcyA/IEkgbWVhbiwgZGlkIHlv
dSAKPiBpZGVudGlmaWVkIGEgc2NlbmFyaW8gdGhhdCBpbnZvbHZlIGh0dmFsIGFuZCBodGluc3Qg
YmVpbmcgY2xvYmJlcmVkID8gaWUgCj4gY2FuIHNvbWUgY29kZSBiZSBleGVjdXRlZCBpbiBTU0Ug
Y29udGV4dCBhbmQgY2xvYmJlcnMgdGhlc2UgPwoKSGV5IFpoYW5ncGVuZywKCkFmdGVyIGZ1cnRo
ZXIgZGVidWdnaW5nLCBteSBwcm9ibGVtIHdhcyBkdWUgdG8gYXMgc3RhbGUgb3BlblNCSSB2ZXJz
aW9uLiAKWW91ciBwYXRjaGVzIGFjdHVhbGx5IGZpeGVkIHRoZSBTUFYgaGFuZGxpbmcuIFlvdXIg
YXNzdW1wdGlvbiB0byAKc2F2ZS9yZXN0b3JlIGh0dmFsL2h0aW5zdCBpcyBhbHNvIGNvcnJlY3Qg
c2luY2UgYSB0cmFwIGNsZWFycyAKaHR2YWwvaHRpbnN0LiBTbyBpZiBhbiBTU0UgZXZlbnQgaGFw
cGVucyByaWdodCBiZWZvcmUgaHR2YWwvaHRpbnN0IGlzIApzYXZlZCBpbiB0aGUgS1ZNIGd1ZXN0
IGV4aXQsIGFuZCBpZiBhIHRyYXAgaGFwcGVucyBkdXJpbmcgU1NFIGhhbmRsaW5nLCAKaHR2YWwv
aHRpbnN0IHdpbGwgYmUgemVyb2VkIGFkbiB0aHVzIHRoZSBndWVzdCBzYXZlZCBjb250ZXh0IHdp
bGwgYmUgCm1lc3NlZCB1cC4KCkkgdGhpbmsgeW91IGNhbiBzZW5kIGFub3RoZXIgdmVyc2lvbiB3
aXRoIG9ubHkgaHR2YWwvaHRpbnN0IHNhdmUvcmVzdG9yZSAKYnV0IHdpdGhvdXQgdGhlIFNQViBj
bGVhci4KClRoYW5rcywKCkNsw6ltZW50Cgo+IAo+IFRoYW5rcywKPiAKPiBDbMOpbWVudAo+IAo+
PiBJJ3ZlIHJ1biBzb21lIGJhc2ljIHRlc3RzIHdpdGggYm90aCBjaGFuZ2VzLCBhbmQgaXQgbG9v
a3MgZ29vZC4KPj4KPj4gVGhhbmtzLAo+PiBaaGFucGVuZwo+Pgo+Pj4gVGhhbmtzLAo+Pj4KPj4+
IENsw6ltZW50Cj4+Pgo+Pj4KPj4+PiBbLi4uXQo+IAoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1y
aXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtcmlzY3YK
