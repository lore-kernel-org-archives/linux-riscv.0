Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D6D606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zpVGbwYC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=Z3+QLEcq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+ckQax+m5lFAx86nQ+x1e7H99LSQX/kTZMrGqN1FfIQ=; b=zpVGbwYCvmc7JXgeyqyDD670n1
	wRtM1IYdq4tqKUsbbTVxsAXdK9mO9hc0mgIoBR+sXH3OQb+/RswHGLgPL0BkMRWMqO+gj/uW7d52y
	bmOu5qoHJAhffM4t9igVomytmJce+jfFDiGLix1lsLCqkpic709MhdH5etVQojO4Jhm8AJWW7Vtgf
	8mbHVoqn9d2UzoHvgH0bEt7NBQsOTQuuDTTpXXNzXUPnNBwa683x5w2lHsADKOSeMhplRxlTxAmE0
	3B3n/xEOGb8t0YDIDbdrgvCaRyg7Bym9+bXmiFJK6h3XRbbZ3iZPyccrDCkZRWOHmTBziKib3HV9g
	vDZEhRCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ1K-0000000AE16-0jSI;
	Tue, 15 Dec 2026 10:44:34 +0000
Received: from outgoing2021.csail.mit.edu ([128.30.2.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0v-0000000ADAV-087d;
	Tue, 15 Dec 2026 10:44:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Id:List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=M+oe9aN4f/DOZgcyENj9Blc5mmv14Ggp/dNploSwhco=; t=1797331448;
	x=1798195448; b=Z3+QLEcq+vl0S+8g47QFeShBt6Q8P77WQUeTKZOeRW1+8MFfcTjfoDYao0qUC
	+acHJPOPqJQ8q8HX2a82Xju2R3wdGdLS1O2lUNf+r/CYqpevZJnO5jQy7X5j7CWmlVzIjMAcQNhif
	A2XKBSi+fS17vSJAEu+7gm6ujOAjlBKtsBkqmu99u8U2IpGafzg9JyVG3y17vZrtQCDd+5MrQdQoL
	btFVCylBZpHGH0gMD2fhu/oCwHiO367rpiUKJN2bpqjPGe0aOjWrO2uJ/bx4JjMY6Sbz+cMrWRL7F
	MwLxvKxhLpsjexFFmvLeYtNC3P8N6WHcpc0x+/Ax0aUXxjByQQ==;
Received: from [167.220.238.95] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xdPzk-009B4m-9W;
	Tue, 15 Dec 2026 05:42:56 -0500
Date: Tue, 15 Dec 2026 16:12:33 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Anup Patel <anup@brainfault.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>,
	Michal Simek <michal.simek@amd.com>,
	Saeed Nowshadi <saeed.nowshadi@amd.com>,
	Tanmay Shah <tanmay.shah@amd.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
	Anup Patel <apatel@ventanamicro.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Caleb James DeLisle <cjd@cjdns.fr>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Herve Codina <herve.codina@bootlin.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Markus Stockhausen <markus.stockhausen@gmx.de>,
	Sander Vanheule <sander@svanheule.net>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Christian Loehle <christian.loehle@arm.com>,
	Atish Patra <atishp@rivosinc.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Yeoreum Yun <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>,
	=?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>,
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Zqiang <qiang.zhang@windriver.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>,
	Mete Durlu <meted@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Palmer Dabbelt <palmer@rivosinc.com>,
	linux-riscv@lists.infradead.org, linux-mips@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org,
	coresight@lists.linaro.org, linux-leds@vger.kernel.org,
	op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org,
	linux-csky@vger.kernel.org, linux-s390@vger.kernel.org,
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Thara Gopinath <tgopinath@linux.microsoft.com>
Subject: Re: [PATCH v2 09/15] irqchip/riscv-aplic, hotplug: Update name &
 callbacks to match their hotplug states
Message-ID: <ayEZmfiNgTo7Fw7Z@csail.mit.edu>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
 <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
 <CAAhSdy3gnV=k0Q62r7cN-r32pkyZHujt-wMXyXH5pHkCnsFh+A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAAhSdy3gnV=k0Q62r7cN-r32pkyZHujt-wMXyXH5pHkCnsFh+A@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024409_671940_FC322FC3 
X-CRM114-Status: GOOD (  32.20  )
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQW51cCwKCk9uIFdlZCwgRGVjIDA5LCAyMDI2IGF0IDA1OjM0OjE5UE0gKzA1MzAsIEFudXAg
UGF0ZWwgd3JvdGU6Cj4gT24gVHVlLCBEZWMgOCwgMjAyNiBhdCAyOjAy4oCvUE0gU3JpdmF0c2Eg
Uy4gQmhhdCAoTWljcm9zb2Z0KQo+IDxzcml2YXRzYUBjc2FpbC5taXQuZWR1PiB3cm90ZToKPiA+
Cj4gPiBUaGUgQVBMSUMgZGlyZWN0LW1vZGUgZHJpdmVyIHJlZ2lzdGVycyBpdHMgQ1BVIGhvdHBs
dWcgY2FsbGJhY2tzIGF0Cj4gPiBDUFVIUF9BUF9PTkxJTkVfRFlOLCBidXQgbGFiZWxzIHRoZSBz
dGF0ZSAiaXJxY2hpcC9yaXNjdi9hcGxpYzpzdGFydGluZyIuCj4gPiBUaGlzIGlzIG1pc2xlYWRp
bmcgYmVjYXVzZSB0aGUgJ3N0YXJ0aW5nJyBzdWZmaXggZGVub3RlcyB0aGUgZWFybGllciwKPiA+
IGludGVycnVwdHMtZGlzYWJsZWQgU1RBUlRJTkcgc2VjdGlvbiwgYW5kIG5vdCB0aGUgT05MSU5F
IHNlY3Rpb24uCj4gPgo+ID4gUmVuYW1lIGl0IHRvICJpcnFjaGlwL3Jpc2N2L2FwbGljOm9ubGlu
ZSIsIGZvbGxvd2luZyB0aGUgbmFtaW5nCj4gPiBjb252ZW50aW9uIGRvY3VtZW50ZWQgaW4gRG9j
dW1lbnRhdGlvbi9jb3JlLWFwaS9jcHVfaG90cGx1Zy5yc3QuCj4gPgo+ID4gQWxzbywgcmVuYW1l
IHRoZSByZWdpc3RlcmVkIENQVSBob3RwbHVnIHN0YXJ0dXAgYW5kIHRlYXJkb3duIGNhbGxiYWNr
cwo+ID4gdG8gbWF0Y2ggdGhlIHN0YXRlcyB0aGF0IHRoZXkgYXJlIGFzc29jaWF0ZWQgd2l0aC4K
PiA+Cj4gPiBObyBmdW5jdGlvbmFsIGNoYW5nZSBpbnRlbmRlZCwgZXhjZXB0IGZvciB0aGUgdXBk
YXRlIHRvIHRoZSBuYW1lIHN0cmluZywKPiA+IHdoaWNoIGdldHMgcmVmbGVjdGVkIGluIHN5c2Zz
IG91dHB1dCBhbmQgaW5zdHJ1bWVudGF0aW9uLgo+ID4KPiA+IFJldmlld2VkLWJ5OiBQcmFzYW5u
YSBLdW1hciBUIFMgTSA8cHRzbUBsaW51eC5taWNyb3NvZnQuY29tPgo+ID4gU2lnbmVkLW9mZi1i
eTogU3JpdmF0c2EgUy4gQmhhdCAoTWljcm9zb2Z0KSA8c3JpdmF0c2FAY3NhaWwubWl0LmVkdT4K
PiAKPiBMR1RNLgo+IAo+IFJldmlld2VkLWJ5OiBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQu
b3JnPgo+IAoKVGhhbmsgeW91IGZvciB0aGUgcmV2aWV3ISBCdXQgU2FzaGlrbyBmbGFnZ2VkIGEg
ZGlmZmVyZW50IGlzc3VlIChhbmQgdHJ1bmNhdGVkCnRoZSBDQyBsaXN0IGZvciBzb21lIHJlYXNv
biwgd2hpY2ggaXMgd2h5IGl0IGRpZG4ndCByZWFjaCB5b3UgYW5kIHNldmVyYWwgb3RoZXJzCkND
J2VkIGluIHRoaXMgcGF0Y2gpLgoKVGhlIEFJIHJldmlldyBwb2ludGVkIG91dCB0aGF0IHRoZXJl
IGlzIGEgcmVhbCB1bmRlcmx5aW5nIG9yZGVyaW5nIGJ1ZyBoZXJlIHRoYXQKbmVlZHMgdG8gYmUg
YWRkcmVzc2VkLCBhbmQgb25lIHdheSB0byBkbyB0aGF0IGlzIHRvIGFsbG9jYXRlIGEgc3RhdGlj
IFNUQVJUSU5HCmhvdHBsdWcgc3RhdGUgc2ltaWxhciB0byBob3cgaXQgaXMgZG9uZSBpbiBpcnEt
c2lmaXZlLXBsaWMuYwooQ1BVSFBfQVBfSVJRX1NJRklWRV9QTElDX1NUQVJUSU5HKQoKU2FzaGlr
bydzIHJldmlldyBmZWVkYmFjayBpcyByZXByb2R1Y2VkIGJlbG93IGZvciBjb250ZXh0OgpodHRw
czovL2xvcmUua2VybmVsLm9yZy9hbGwvc2FzaGlrby1vdXRib3gtMjU2MDA1QGtlcm5lbC5vcmcv
Cgo9PT09CgpbU2V2ZXJpdHk6IEhpZ2hdClNob3VsZCB0aGlzIG1vdmUgdGhlIEFQTElDIGRpcmVj
dC1tb2RlIGhvdHBsdWcgcmVnaXN0cmF0aW9uIHRvIGEgc3RhdGljCnN0YXJ0aW5nIHN0YXRlIGlu
c3RlYWQgb2Yga2VlcGluZyBDUFVIUF9BUF9PTkxJTkVfRFlOPwoKT24gQ1BVIG9mZmxpbmUsIENQ
VUhQX0FQX09OTElORV9EWU4gdGVhcmRvd24gbWFza3MgUlZfSVJRX0VYVCB2aWEKZGlzYWJsZV9w
ZXJjcHVfaXJxKCkgd2hpbGUgdGhlIG91dGdvaW5nIENQVSBpcyBzdGlsbCBvbmxpbmUgYW5kIHRh
cmdldGVkIGJ5CndpcmVkIEFQTElDIGludGVycnVwdHMuICBFeHRlcm5hbCBJUlFzIGFyZSBub3Qg
bWlncmF0ZWQgb2ZmIHRoYXQgQ1BVIHVudGlsCkNQVUhQX1RFQVJET1dOX0NQVSAtPiBfX2NwdV9k
aXNhYmxlKCkgLT4gaXJxX21pZ3JhdGVfYWxsX29mZl90aGlzX2NwdSgpLgoKQWNyb3NzIGFsbCBp
bnRlcnZlbmluZyBvbmxpbmUgdGVhcmRvd24gc3RhdGVzLCB3aXJlZCBBUExJQyBpbnRlcnJ1cHRz
IHJvdXRlZAp0byB0aGUgb3V0Z29pbmcgQ1BVIGNhbm5vdCBiZSBkZWxpdmVyZWQsIHJpc2tpbmcg
SS9PIHN0YWxscyBvciBDUFUgaG90cGx1ZwpkZWFkbG9ja3MuCgpTeW1tZXRyaWNhbGx5LCBvbiBD
UFUgb25saW5lLCBzbXBfY2FsbGluKCkgbWFya3MgdGhlIENQVSBvbmxpbmUgYW5kCkNQVUhQX0FQ
X0lSUV9BRkZJTklUWV9PTkxJTkUgcmVzdG9yZXMgbWFuYWdlZCBhZmZpbml0aWVzIGJlZm9yZQpD
UFVIUF9BUF9PTkxJTkVfRFlOIHVubWFza3MgUlZfSVJRX0VYVCwgYWxsb3dpbmcgaW50ZXJydXB0
cyB0byBiZSByb3V0ZWQgdG8KYSBDUFUgdGhhdCBjYW5ub3QgeWV0IHJlY2VpdmUgdGhlbS4KCktl
ZXBpbmcgQ1BVSFBfQVBfT05MSU5FX0RZTiBhbHNvIGNvbnN1bWVzIGEgc2xvdCBmcm9tIHRoZSBm
aW5pdGUgZHluYW1pYwpzdGF0ZSBwb29sLiAgTGlrZSBpcnEtc2lmaXZlLXBsaWMuYyAoQ1BVSFBf
QVBfSVJRX1NJRklWRV9QTElDX1NUQVJUSU5HKSwKYWRkaW5nIGEgc3RhdGljIENQVUhQX0FQX0lS
UV9SSVNDVl9BUExJQ19TVEFSVElORyBzdGF0ZSB3b3VsZCBmaXggdGhlCmhvdHBsdWcgb3JkZXJp
bmcuCgo9PT09CgpBdCBhIGhpZ2gtbGV2ZWwgdGhpcyBmZWVkYmFjayBtYWtlcyBzZW5zZSB0byBt
ZSwgYnV0IEkgZG9uJ3Qga25vdyBlbm91Z2ggYWJvdXQKcmlzY3YvaXJxIGludGVybmFscyB0byBj
cml0aWNhbGx5IGV2YWx1YXRlIHRoZSBhbGxlZ2VkIGJ1ZyBhbmQgZml4LiBDYW4geW91CnBsZWFz
ZSB0YWtlIGEgbG9vayBhbmQgc3VnZ2VzdCBob3cgdG8gcHJvY2VlZD8KClRoYW5rIHlvdSB2ZXJ5
IG11Y2ghCgpSZWdhcmRzLApTcml2YXRzYQoKPiAKPiA+IC0tLQo+ID4gIGRyaXZlcnMvaXJxY2hp
cC9pcnEtcmlzY3YtYXBsaWMtZGlyZWN0LmMgfCAxMCArKysrKy0tLS0tCj4gPiAgMSBmaWxlIGNo
YW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkKPiA+Cj4gPiBkaWZmIC0tZ2l0
IGEvZHJpdmVycy9pcnFjaGlwL2lycS1yaXNjdi1hcGxpYy1kaXJlY3QuYyBiL2RyaXZlcnMvaXJx
Y2hpcC9pcnEtcmlzY3YtYXBsaWMtZGlyZWN0LmMKPiA+IGluZGV4IGJmZDExYTg4NDMxNi4uMmI1
OGRiNDUyODI0IDEwMDY0NAo+ID4gLS0tIGEvZHJpdmVycy9pcnFjaGlwL2lycS1yaXNjdi1hcGxp
Yy1kaXJlY3QuYwo+ID4gKysrIGIvZHJpdmVycy9pcnFjaGlwL2lycS1yaXNjdi1hcGxpYy1kaXJl
Y3QuYwo+ID4gQEAgLTE4MSw3ICsxODEsNyBAQCB2b2lkIGFwbGljX2RpcmVjdF9yZXN0b3JlX3N0
YXRlcyhzdHJ1Y3QgYXBsaWNfcHJpdiAqcHJpdikKPiA+ICAgICAgICAgICAgICAgICBhcGxpY19p
ZGNfc2V0X2RlbGl2ZXJ5KHBlcl9jcHVfcHRyKCZhcGxpY19pZGNzLCBjcHUpLCB0cnVlKTsKPiA+
ICB9Cj4gPgo+ID4gLXN0YXRpYyBpbnQgYXBsaWNfZGlyZWN0X2R5aW5nX2NwdSh1bnNpZ25lZCBp
bnQgY3B1KQo+ID4gK3N0YXRpYyBpbnQgYXBsaWNfZGlyZWN0X2NwdV9vZmZsaW5lKHVuc2lnbmVk
IGludCBjcHUpCj4gPiAgewo+ID4gICAgICAgICBpZiAoYXBsaWNfZGlyZWN0X3BhcmVudF9pcnEp
Cj4gPiAgICAgICAgICAgICAgICAgZGlzYWJsZV9wZXJjcHVfaXJxKGFwbGljX2RpcmVjdF9wYXJl
bnRfaXJxKTsKPiA+IEBAIC0xODksNyArMTg5LDcgQEAgc3RhdGljIGludCBhcGxpY19kaXJlY3Rf
ZHlpbmdfY3B1KHVuc2lnbmVkIGludCBjcHUpCj4gPiAgICAgICAgIHJldHVybiAwOwo+ID4gIH0K
PiA+Cj4gPiAtc3RhdGljIGludCBhcGxpY19kaXJlY3Rfc3RhcnRpbmdfY3B1KHVuc2lnbmVkIGlu
dCBjcHUpCj4gPiArc3RhdGljIGludCBhcGxpY19kaXJlY3RfY3B1X29ubGluZSh1bnNpZ25lZCBp
bnQgY3B1KQo+ID4gIHsKPiA+ICAgICAgICAgaWYgKGFwbGljX2RpcmVjdF9wYXJlbnRfaXJxKSB7
Cj4gPiAgICAgICAgICAgICAgICAgZW5hYmxlX3BlcmNwdV9pcnEoYXBsaWNfZGlyZWN0X3BhcmVu
dF9pcnEsCj4gPiBAQCAtMzE0LDkgKzMxNCw5IEBAIGludCBhcGxpY19kaXJlY3Rfc2V0dXAoc3Ry
dWN0IGRldmljZSAqZGV2LCB2b2lkIF9faW9tZW0gKnJlZ3MpCj4gPiAgICAgICAgICAgICAgICAg
ICAgICAgICAgKiBpbnRlcnJ1cHQgb24gYWxsIENQVXMKPiA+ICAgICAgICAgICAgICAgICAgICAg
ICAgICAqLwo+ID4gICAgICAgICAgICAgICAgICAgICAgICAgY3B1aHBfc2V0dXBfc3RhdGUoQ1BV
SFBfQVBfT05MSU5FX0RZTiwKPiA+IC0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICJpcnFjaGlwL3Jpc2N2L2FwbGljOnN0YXJ0aW5nIiwKPiA+IC0gICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIGFwbGljX2RpcmVjdF9zdGFydGluZ19jcHUsCj4g
PiAtICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBhcGxpY19kaXJlY3Rf
ZHlpbmdfY3B1KTsKPiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICJpcnFjaGlwL3Jpc2N2L2FwbGljOm9ubGluZSIsCj4gPiArICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBhcGxpY19kaXJlY3RfY3B1X29ubGluZSwKPiA+ICsgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGFwbGljX2RpcmVjdF9jcHVfb2ZmbGlu
ZSk7Cj4gPiAgICAgICAgICAgICAgICAgfQo+ID4gICAgICAgICB9Cj4gPgo+ID4KPiA+IC0tCj4g
PiAyLjQzLjAKPiA+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJp
c2N2Cg==
