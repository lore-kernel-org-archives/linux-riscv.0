Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D87606A32C
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 21:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rApkmq5y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=q3xlPRvM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bA4oFjEt7E42vt276PiQaq78GDkWyD0jdW5wxCesjBU=; b=rApkmq5yABxvMCX+DzL2gKi7Ag
	5SmzgVr53YXUkSpvlqX8VqfFE7ApTuzHcNBrSh6cXuPT4HpSWPN1RwaL3cOwvs+QXyxTj5XsbJRmg
	wuPqHj5TQWNlfmORKjmke3nwbBboDhHP4XLBs181R5epTQ1EBdCUfMFwlo8PODnNO7+n5Gu2W/Det
	rnoxB8lxQJNZkwmUzJFYMh2ryGB51JUSq5itep6vjFI4dxFcEaDZEUGNk5K2aLl84kcTjpJHonKMS
	xUyYxbHDQ7VP+diKDXp9qCGZayhsMHklnx6Fy5bchRqdr9ycyQgTpVYt3umac9LLxkGWioN+YrD84
	bFHOrxRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEF2-0000000G08y-2cSR;
	Thu, 03 Dec 2026 21:21:24 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEEx-0000000G07d-3dXQ
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 21:21:21 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 787271A1926;
	Thu,  3 Dec 2026 21:21:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2FAAA60767;
	Thu,  3 Dec 2026 21:21:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 045DE11EA18E7;
	Thu, 03 Dec 2026 22:20:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796332866; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=qN4tCiJahs4KDw4yaCEmaU7ocjCmQGQZ4KORP0ohgfM=;
	b=q3xlPRvM4Fz2wVO9C7Mcvu7oJF9ymjNjHsy4qMEBJkM8NSvOM7a+nrv0tz+IaB+8rqiv2C
	sjsdMrfd3RQxxMqESG01pstraqlac7IzufUURLioevwM6tjTsjtZkYFd5G//dCsLb54IQQ
	zEVSuNgelKsQRpG4plIQw+fUjr0kFv+zFCuogk3e896ka4PNDtscUc3Oy3QjOfQJdk8Zzb
	0wn6YePEm3BilLlnKq80hdiRc/0QZS+BS9+7ilKU0K5GOaA6je18ekBtQpFgHY+JBlKS8P
	+02ko48axBbPVzsVE56BW3kKdnA+xihnrz4Zj41OK51nPrUSdPWN1qGiGl9CUg==
Date: Thu, 3 Dec 2026 22:20:27 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek
 <michal.simek@amd.com>, Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay
 Shah <tanmay.shah@amd.com>, Tejas Patel <tejas.patel@xilinx.com>, Rajan
 Vaja <rajan.vaja@xilinx.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Abhyuday Godhasara
 <abhyuday.godhasara@xilinx.com>, Paul Walmsley <pjw@kernel.org>, Palmer
 Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre
 Ghiti <alex@ghiti.fr>, Heinrich Schuchardt
 <heinrich.schuchardt@canonical.com>, Anup Patel <apatel@ventanamicro.com>,
 Conor Dooley <conor.dooley@microchip.com>, Caleb James DeLisle
 <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre
 Torgue <alexandre.torgue@foss.st.com>, Chris Packham
 <chris.packham@alliedtelesis.co.nz>, Markus Stockhausen
 <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla
 <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>, "Rafael J.
 Wysocki" <rafael@kernel.org>, Christian Loehle <christian.loehle@arm.com>,
 Anup Patel <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>, Suzuki
 K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, James
 Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Alexander
 Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun
 <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJu?=
 =?UTF-8?B?IFTDtnBlbA==?= <bjorn@rivosinc.com>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>,
 Sumit Garg <sumit.garg@kernel.org>, Etienne Carriere
 <etienne.carriere@linaro.org>, Andrew Morton <akpm@linux-foundation.org>,
 Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian
 Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, Mao Han
 <han_mao@c-sky.com>, Mete Durlu <meted@linux.ibm.com>, Heiko Carstens
 <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev
 <agordeev@linux.ibm.com>, Christian Borntraeger
 <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Palmer
 Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org,
 linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org,
 coresight@lists.linaro.org, linux-leds@vger.kernel.org,
 op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org,
 linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, Prasanna Kumar T S
 M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>,
 Thara Gopinath <tgopinath@linux.microsoft.com>
Subject: Re: [PATCH 04/14] clocksource/drivers, hotplug: Update name &
 callbacks to match their hotplug states
Message-ID: <20261203222027.2f964fe6@bootlin.com>
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-4-32e62361ce1d@csail.mit.edu>
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
	<20261204-fix-cpuhp-state-names-v1-4-32e62361ce1d@csail.mit.edu>
Organization: Bootlin
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_132120_202203_51EEA2C6 
X-CRM114-Status: GOOD (  15.72  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgU3JpdmF0c2EsCgpPbiBGcmksIDA0IERlYyAyMDI2IDAwOjQ2OjM2ICswNTMwCiJTcml2YXRz
YSBTLiBCaGF0IChNaWNyb3NvZnQpIiA8c3JpdmF0c2FAY3NhaWwubWl0LmVkdT4gd3JvdGU6Cgo+
IFRoZSBFY29OZXQsIE5YUCBQSVQsIE5YUCBTVE0gYW5kIFJlbmVzYXMgUlovTjEgdGltZXIgZHJp
dmVycyByZWdpc3Rlcgo+IENQVUhQX0FQX09OTElORV9EWU4gc3RhdGVzIGJ1dCBuYW1lIHRoZW0g
dXNpbmcgdGhlICc6c3RhcnRpbmcnIHN1ZmZpeC4KPiBDb252ZXJzZWx5LCB0aGUgUmVhbHRlayBP
dHRvIHRpbWVyIGxhYmVscwo+IENQVUhQX0FQX1JFQUxURUtfVElNRVJfU1RBUlRJTkcgd2l0aCBh
biAnOm9ubGluZScgc3VmZml4Lgo+IAo+IFVzZSAnOm9ubGluZScgZm9yIHRoZSBPTkxJTkUgc3Rh
dGVzIGFuZCAnOnN0YXJ0aW5nJyBmb3IgdGhlIFNUQVJUSU5HCj4gc3RhdGUsIGFzIGRvY3VtZW50
ZWQgaW4gRG9jdW1lbnRhdGlvbi9jb3JlLWFwaS9jcHVfaG90cGx1Zy5yc3QuIFRoaXMKPiBtYWtl
cyB0aGUgaG90cGx1ZyBzdGF0ZSBuYW1lcyBkZXNjcmliZSB0aGUgYWN0dWFsIGNhbGxiYWNrIGV4
ZWN1dGlvbgo+IHNlY3Rpb25zLgo+IAo+IEFsc28sIHJlbmFtZSB0aGUgcmVnaXN0ZXJlZCBDUFUg
aG90cGx1ZyBzdGFydHVwIGFuZCB0ZWFyZG93biBjYWxsYmFja3MKPiB0byBtYXRjaCB0aGUgc3Rh
dGVzIHRoYXQgdGhleSBhcmUgYXNzb2NpYXRlZCB3aXRoLgo+IAo+IE5vIGZ1bmN0aW9uYWwgY2hh
bmdlIGludGVuZGVkLCBleGNlcHQgZm9yIHRoZSB1cGRhdGUgdG8gdGhlIG5hbWUgc3RyaW5nLAo+
IHdoaWNoIGdldHMgcmVmbGVjdGVkIGluIHN5c2ZzIG91dHB1dCBhbmQgaW5zdHJ1bWVudGF0aW9u
Lgo+IAo+IEZpeGVzOiAzYjRjMzNhYzg3ZDAgKCJjbG9ja3NvdXJjZS9kcml2ZXJzOiBBZGQgRWNv
TmV0IFRpbWVyIEhQVCBkcml2ZXIiKQo+IEZpeGVzOiBiZWUzM2YyMmQ3YzMgKCJjbG9ja3NvdXJj
ZS9kcml2ZXJzL254cC1waXQ6IEFkZCBOWFAgQXV0b21vdGl2ZSBzMzJnMiAvIHMzMmczIHN1cHBv
cnQiKQo+IEZpeGVzOiBjZWMzMmFjNzU4MjcgKCJjbG9ja3NvdXJjZS9kcml2ZXJzL254cC10aW1l
cjogQWRkIHRoZSBTeXN0ZW0gVGltZXIgTW9kdWxlIGZvciB0aGUgczMyZ3ggcGxhdGZvcm1zIikK
PiBGaXhlczogNGJkYzNlYWExMDJiICgiY2xvY2tzb3VyY2UvZHJpdmVycy9yZWFsdGVrOiBBZGQg
dGltZXIgZHJpdmVyIGZvciBydGwtb3R0byBwbGF0Zm9ybXMiKQo+IEZpeGVzOiA0MzUxNjdiNGYz
MDEgKCJjbG9ja3NvdXJjZS9kcml2ZXJzOiBBZGQgc3VwcG9ydCBmb3IgdGhlIFJlbmVzYXMgUlov
TjEgdGltZXJzIikKPiBTaWduZWQtb2ZmLWJ5OiBTcml2YXRzYSBTLiBCaGF0IChNaWNyb3NvZnQp
IDxzcml2YXRzYUBjc2FpbC5taXQuZWR1Pgo+IC0tLQo+ICBkcml2ZXJzL2Nsb2Nrc291cmNlL3Rp
bWVyLWVjb25ldC1lbjc1MTIyMS5jIHwgIDYgKysrLS0tCj4gIGRyaXZlcnMvY2xvY2tzb3VyY2Uv
dGltZXItbnhwLXBpdC5jICAgICAgICAgfCAgNiArKystLS0KPiAgZHJpdmVycy9jbG9ja3NvdXJj
ZS90aW1lci1ueHAtc3RtLmMgICAgICAgICB8ICA2ICsrKy0tLQo+ICBkcml2ZXJzL2Nsb2Nrc291
cmNlL3RpbWVyLXJ0bC1vdHRvLmMgICAgICAgIHwgIDIgKy0KPiAgZHJpdmVycy9jbG9ja3NvdXJj
ZS90aW1lci1yem4xLmMgICAgICAgICAgICB8IDEwICsrKysrLS0tLS0KPiAgNSBmaWxlcyBjaGFu
Z2VkLCAxNSBpbnNlcnRpb25zKCspLCAxNSBkZWxldGlvbnMoLSkKPiAKCk1haW5seSBmb3IgdGlt
ZXItcnoxIGJ1dCBhbHNvIGZvciBvdGhlcnM6CgpSZXZpZXdlZC1ieTogSGVydmUgQ29kaW5hIDxo
ZXJ2ZS5jb2RpbmFAYm9vdGxpbi5jb20+CgpCZXN0IHJlZ2FyZHMsCkhlcnbDqQoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGlu
ZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
