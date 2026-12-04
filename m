Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3AD0606A334
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 18:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Y51J3Q6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=mK491PNP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=x+glBL6L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vvr2buJ5WE8ERKBM30JUxRxtAaNDQPAi3cC2c5Cic0s=; b=0Y51J3Q6RigTN9ZMDdUr6N1lOk
	6s2kpjKH7HSqXEJSdzGbxjxDoghAVq6XXLpxIiZzYhPv5quu7evUwZYWaWoSxeTbvL7EF58uVZhZH
	EmAdMQTMfCLAiutq6y2DXTreiceKuiF2TnWVToA/LJFNWxayPd5Sn4E21Fk5ibNA0bDavRdNE49Og
	lGozch50oEI4nWoo2JsShW8vq1MxtlVtHciNZHtKCW4IBXt7rUOw7WTjnaxmVKMYl68TJFOoLrwFz
	hO158SfpIwlaRa02gaDozxVfGK+R38CVEaWwgGdZ4Pz3RkYgE+XbNYKFG+JU+VrMT2NzBiiOsGY+D
	VAPwQkSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXZZ-000000017oZ-3HL9;
	Fri, 04 Dec 2026 17:59:53 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXZT-000000017jq-0Obt;
	Fri, 04 Dec 2026 17:59:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=g7fyY6dBsU1D4XLjXhb9UGuM1jJhlLR6h/xxXIcYCwA=; b=mK491PNPMijp1VuUKdWXiJsOi3
	i2PCLXyGHgh0QtvvHu/6pPcSJOGoTRPnIVEU5fjwm4KhNa7Hn3BgfxshiYfNo+tiR0+ElIp5H57wP
	HCdtiRUagrpWcOUVlPZGJZP12BZb5jB77/Woc9ct/2LB2ESJEPgdZIJatpFvq9L8zAOeo/egrjWKm
	RN4lKktSJ8J92NSisjM8ds1T/Zfery1SEbe+8UUBK/1uwobJFA1uRZB7sKac4URWcN7twoolY7MZJ
	CjXF6ZNSKKKGu/xdRAPabp5NQexSEJEclI+BmDlJHqrKYwa8pWnJJFU05U8y78WTZycjV/FAtqo1N
	pUh1F1wg==;
Received: from outgoing2021.csail.mit.edu ([128.30.2.78])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXZQ-0000000EeXs-2nZb;
	Fri, 04 Dec 2026 17:59:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Id:List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=g7fyY6dBsU1D4XLjXhb9UGuM1jJhlLR6h/xxXIcYCwA=; t=1796407184;
	x=1797271184; b=x+glBL6LTqVW5ksAciYFxd4BGSlodSDxrN2ZvgL0YS4umaNFIvfoQI9Ya+ae3
	8riHZ6ThVh685OYfhCXnvaSDqRQGXOXGJn+RGzFvsSRll4D4Cv031WqAnV5pQJopPAWVEgIdZNgqP
	xFwJdz41wk72mA4YpqrDarCyyqHUpr3ug9SHr/H6q/f54LCbR9F3oN0FWW63ibktMBTSXnSWPR9zv
	wumKYxDm5C+fg6qBYXEgic5wfa3gn1xECqD/Z2gfX7b80VF9sZu4EZAc2aGN/zyQKr2uw+S8025v8
	G5e9y/P3wA8RfuiIk0NoZpZQvzDyWAzRW6INCJXCbSzctYoXLQ==;
Received: from [49.207.236.45] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xZXYt-006czi-R5;
	Fri, 04 Dec 2026 12:59:12 -0500
Date: Fri, 4 Dec 2026 23:28:50 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>,
	Michal Simek <michal.simek@amd.com>,
	Saeed Nowshadi <saeed.nowshadi@amd.com>,
	Tanmay Shah <tanmay.shah@amd.com>,
	Tejas Patel <tejas.patel@xilinx.com>,
	Rajan Vaja <rajan.vaja@xilinx.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Abhyuday Godhasara <abhyuday.godhasara@xilinx.com>,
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
	Christian Loehle <christian.loehle@arm.com>,
	Anup Patel <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>,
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
	Etienne Carriere <etienne.carriere@linaro.org>,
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
Subject: Re: [PATCH 10/14] powercap/dtpm_cpu, hotplug: Update name & callback
 to match the hotplug state
Message-ID: <axL_WkYPXoJCgg6e@csail.mit.edu>
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
 <20261204-fix-cpuhp-state-names-v1-10-32e62361ce1d@csail.mit.edu>
 <CAJZ5v0hJbs852_Bpz=kQAxQCG7kgZ-sOHGGadTXZYrE1fx7cWQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAJZ5v0hJbs852_Bpz=kQAxQCG7kgZ-sOHGGadTXZYrE1fx7cWQ@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_175944_591387_8111597A 
X-CRM114-Status: GOOD (  17.47  )
X-Spam-Score: -0.0 (/)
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMDQsIDIwMjYgYXQgMDE6NDA6NTRQTSArMDEwMCwgUmFmYWVsIEouIFd5c29j
a2kgKEludGVsKSB3cm90ZToKPiBPbiBUaHUsIERlYyAzLCAyMDI2IGF0IDg6MjDigK9QTSBTcml2
YXRzYSBTLiBCaGF0IChNaWNyb3NvZnQpCj4gPHNyaXZhdHNhQGNzYWlsLm1pdC5lZHU+IHdyb3Rl
Ogo+ID4KPiA+IFRoZSBwb3dlcmNhcCBkdHBtX2NwdSBkcml2ZXIgcmVnaXN0ZXJzIGEgQ1BVIGhv
dHBsdWcgdGVhcmRvd24gY2FsbGJhY2sKPiA+IGF0IENQVUhQX0FQX0RUUE1fQ1BVX0RFQUQsIGJ1
dCBuYW1lcyB0aGUgc3RhdGUgImR0cG1fY3B1Om9mZmxpbmUiLiBUaGlzCj4gPiBpcyBtaXNsZWFk
aW5nIGJlY2F1c2UgdGhlICdvZmZsaW5lJyBzdWZmaXggZGVub3RlcyB0aGUgKHRlYXJkb3duLW9u
bHkKPiA+IHN0YXRlIHdpdGhpbiB0aGUpIE9OTElORSBzZWN0aW9uLCBhbmQgbm90IHRoZSBQUkVQ
QVJFIHNlY3Rpb24gd2hlcmUgdGhpcwo+ID4gY2FsbGJhY2sgYWN0dWFsbHkgcnVucy4KPiA+Cj4g
PiBSZW5hbWUgaXQgdG8gImR0cG1fY3B1OmRlYWQiLCBmb2xsb3dpbmcgdGhlIG5hbWluZyBjb252
ZW50aW9uIGRvY3VtZW50ZWQKPiA+IGluIERvY3VtZW50YXRpb24vY29yZS1hcGkvY3B1X2hvdHBs
dWcucnN0Lgo+ID4KPiA+IEFsc28sIHJlbmFtZSB0aGUgcmVnaXN0ZXJlZCBDUFUgaG90cGx1ZyB0
ZWFyZG93biBjYWxsYmFjayB0byBtYXRjaCB0aGUKPiA+IHN0YXRlIHRoYXQgaXQgaXMgYXNzb2Np
YXRlZCB3aXRoLgo+ID4KPiA+IE5vIGZ1bmN0aW9uYWwgY2hhbmdlIGludGVuZGVkLAo+IAo+IFNv
IEZpeGVzOiBpcyBub3QgYXBwbGljYWJsZSBBRkFJQ1MuCj4gCgpHb3QgaXQsIHRoYW5rIHlvdSEg
SSdsbCBkcm9wIHRoZSBmaXhlcyB0YWcgdGhyb3VnaG91dCB0aGlzIHNlcmllcyBpbiB2Mi4KCj4g
PiBleGNlcHQgZm9yIHRoZSB1cGRhdGUgdG8gdGhlIG5hbWUgc3RyaW5nLAo+ID4gd2hpY2ggZ2V0
cyByZWZsZWN0ZWQgaW4gc3lzZnMgb3V0cHV0IGFuZCBpbnN0cnVtZW50YXRpb24uCj4gPgo+ID4g
Rml4ZXM6IDQ1NzBkZGRhNDMzOCAoInBvd2VyY2FwL2RyaXZlcnMvZHRwbTogRW5jYXBzdWxhdGUg
ZXZlbiBtb3JlIHRoZSBjb2RlIikKPiA+IFNpZ25lZC1vZmYtYnk6IFNyaXZhdHNhIFMuIEJoYXQg
KE1pY3Jvc29mdCkgPHNyaXZhdHNhQGNzYWlsLm1pdC5lZHU+Cj4gPiAtLS0KClJlZ2FyZHMsClNy
aXZhdHNhCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwps
aW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
