Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D399F606A32F
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 18:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uxYDSkcB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=EiYzsXn4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=y3EofOhp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oym42iCZlFHSxA4s7n1WHPiywofb39yx3+ezYADYd2Y=; b=uxYDSkcBCbR8gyG3yl18YnuOAs
	hkdBfBq0a7tQNg7sa7VC3kqKr6yKPwDf3N5jC3fehMML2BwnqJ9EUa8g+P4GOj8G3hktE37CHyeYW
	ojevVALcvGOs9Dp6AspI10Kr8wmv4L2DSvFOewbz5w3uYAuYvUclGsD8j0bWw/MstKw81bi62dNC0
	KTWBqbZcq05RlkGCk5DKpxBlSqXiFRnYA/tSql/Zcj1KQXO7qfvJiK3rGpbQOKBSrUtt0dbTQxC03
	mYvHdL2P7VMJx+Le8gIVv3EZAWa/UpXfetFM3yJivr5QpSLS4F9NzYe/L5G1VCqw/NJ/+mOkfty19
	BZ1ksJwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXge-000000018eY-2g4H;
	Fri, 04 Dec 2026 18:07:13 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXfa-000000018Yy-37ha;
	Fri, 04 Dec 2026 18:07:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=4J6kqaFQRAHDLxgBiDcQdHmxyz2IOS7NwYtIbrW4dmE=; b=EiYzsXn45eQ4zeBJNd4bJu6dwI
	3ufjvlf8nsUXBHq9BMo7BlRxV/ypEUluXIrWeVvV/NwML/3uRz0CItW/NGCDmkeGkxbi6/9l2yK+j
	hwEjqV4Q/a7ODl0qj2F1APFIw/fXw4vwFM9rstr1hfTYYOJSoek15Pf+T9LUzKHNpDmShpCGxxq7z
	Yz2F0QAI38dOaGf6OppfpiTdCSMPhyT2mNBLMBSDgZc9KKa5uTUYAdyN1+nVtrW10CvPh2tukJplz
	zsxNbhm4TF17P4Q89uKhNmP8+rW1W1h9osC87VLjPITHBFek2cF+WyN9Ua7M2bcde3vpddHncdPst
	aj7H0Kcw==;
Received: from outgoing2021.csail.mit.edu ([128.30.2.78])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXfY-0000000EfNt-160e;
	Fri, 04 Dec 2026 18:06:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Id:List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=4J6kqaFQRAHDLxgBiDcQdHmxyz2IOS7NwYtIbrW4dmE=; t=1796407564;
	x=1797271564; b=y3EofOhpjyqmLHxhH5YO2fIDQOpV0zSsjIZI7EGVCohbu2Z+otzrt0weH0ltw
	H5DsTo55bfkvU4l1j9PcxxjUHet7n+F+kzUh5eCmCmfdzSjEN97x7L7+sCuDYzOs5sfMMVETtNCoq
	0AtJ7yUBwCAPrm0rt9p+CIs1tExiZVBjEa56C9fTUZJvizcFRznxsrbRTirzkvSwJIlecnCW+GPwl
	Cpgkn5zDryOUAq2CJifJ9HiIMuayXDM4eEhohzYe7N64rZ+Y7tDwnipQnlN21wTF14LX9ybwIyBbg
	60UxiIcqS8F+zAPF2OcuNRjEa3xYfJ/Zy8uSTMnek+vsX2wHOg==;
Received: from [49.207.236.45] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xZXew-006eMe-Q6;
	Fri, 04 Dec 2026 13:05:27 -0500
Date: Fri, 4 Dec 2026 23:35:05 +0530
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
Subject: Re: [PATCH 05/14] cpuidle, cpu/hotplug: Update name & callbacks to
 match their hotplug states
Message-ID: <axMA0VpAjG0kCQnl@csail.mit.edu>
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
 <20261204-fix-cpuhp-state-names-v1-5-32e62361ce1d@csail.mit.edu>
 <CAJZ5v0hSV4Pu8oopww_pvrfXLtBVmZvG1NS6+cTdXfgE76RgQw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAJZ5v0hSV4Pu8oopww_pvrfXLtBVmZvG1NS6+cTdXfgE76RgQw@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_180604_159927_21BDD093 
X-CRM114-Status: GOOD (  23.80  )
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMDQsIDIwMjYgYXQgMDE6Mzk6MzlQTSArMDEwMCwgUmFmYWVsIEouIFd5c29j
a2kgKEludGVsKSB3cm90ZToKPiBPbiBUaHUsIERlYyAzLCAyMDI2IGF0IDg6MTjigK9QTSBTcml2
YXRzYSBTLiBCaGF0IChNaWNyb3NvZnQpCj4gPHNyaXZhdHNhQGNzYWlsLm1pdC5lZHU+IHdyb3Rl
Ogo+ID4KPiA+IFRoZSBQU0NJIGFuZCBSSVNDLVYgU0JJIGlkbGUgZHJpdmVycyByZWdpc3RlciB0
aGVpciBob3RwbHVnIGNhbGxiYWNrcyBhdAo+ID4gQ1BVSFBfQVBfQ1BVX1BNX1NUQVJUSU5HLCBi
dXQgYm90aCBzdGF0ZSBuYW1lcyBlbmQgaW4gJzpvbmxpbmUnLgo+ID4gVGhpcyBzdGF0ZSBiZWxv
bmdzIHRvIHRoZSBTVEFSVElORyBzZWN0aW9uLCB3aG9zZSBjYWxsYmFja3MgcnVuIHdpdGgKPiA+
IGludGVycnVwdHMgZGlzYWJsZWQsIG5vdCB0byB0aGUgT05MSU5FIHNlY3Rpb24uCj4gPgo+ID4g
Q2hhbmdlIGJvdGggc3VmZml4ZXMgdG8gJzpzdGFydGluZycsIGZvbGxvd2luZyB0aGUgbmFtaW5n
IGNvbnZlbnRpb24KPiA+IGRvY3VtZW50ZWQgaW4gRG9jdW1lbnRhdGlvbi9jb3JlLWFwaS9jcHVf
aG90cGx1Zy5yc3QuCj4gPgo+ID4gQWxzbywgcmVuYW1lIHRoZSByZWdpc3RlcmVkIENQVSBob3Rw
bHVnIHN0YXJ0dXAgYW5kIHRlYXJkb3duIGNhbGxiYWNrcwo+ID4gdG8gbWF0Y2ggdGhlIHN0YXRl
cyB0aGF0IHRoZXkgYXJlIGFzc29jaWF0ZWQgd2l0aC4KPiA+Cj4gPiBObyBmdW5jdGlvbmFsIGNo
YW5nZSBpbnRlbmRlZCwgZXhjZXB0IGZvciB0aGUgdXBkYXRlIHRvIHRoZSBuYW1lIHN0cmluZywK
PiA+IHdoaWNoIGdldHMgcmVmbGVjdGVkIGluIHN5c2ZzIG91dHB1dCBhbmQgaW5zdHJ1bWVudGF0
aW9uLgo+ID4KPiA+IEZpeGVzOiA5YzZjZWVjYjY1NDEgKCJjcHVpZGxlOiBwc2NpOiBTdXBwb3J0
IENQVSBob3RwbHVnIGZvciB0aGUgaGllcmFyY2hpY2FsIG1vZGVsIikKPiA+IEZpeGVzOiA2YWJm
MzJmMWQ5YzUgKCJjcHVpZGxlOiBBZGQgUklTQy1WIFNCSSBDUFUgaWRsZSBkcml2ZXIiKQo+IAo+
IFRoZXNlIHR3byBkcml2ZXJzIGFyZSBtYWludGFpbmVkIGJ5IGRpZmZlcmVudCBwZW9wbGUsIHNv
IGl0IHdvdWxkIGJlCj4gZ29vZCB0byBzZW5kIHNlcGFyYXRlIHBhdGNoZXMgZm9yIHRoZW0gdW5s
ZXNzIHlvdSB3YW50IHRoZSBzZXJpZXMgdG8KPiBiZSByb3V0ZWQgdG9nZXRoZXIuCj4gCgpJIHNl
ZSwgdGhhbmsgeW91IGZvciB0aGUgaGVhZHMtdXAhIEknbGwgc3BsaXQgdGhlbSBpbnRvIHNlcGFy
YXRlIHBhdGNoZXMgZm9yIHYyLgoKQXMgZm9yIHJvdXRpbmcgdGhlIHBhdGNoZXMsIEkgZG9uJ3Qg
aGF2ZSBhbnkgcHJlZmVyZW5jZSBhcyBzdWNoIC0tIGFsbCB0aGUgcGF0Y2hlcwphcmUgaW5kZXBl
bmRlbnQsIHNvIHRoZXkgY2FuIGdvIHRocm91Z2ggZGlmZmVyZW50IHRyZWVzIHdpdGhvdXQgaW50
cm9kdWNpbmcgYW55CmRlcGVuZGVuY2llcywgaWYgdGhhdCdzIGNvbnZlbmllbnQuCgpPciwgQFRo
b21hcywgaWYgeW91IHdvdWxkIGxpa2UgdG8gdGFrZSB0aGUgZW50aXJlIHNlcmllcyB0aHJvdWdo
IHRoZSB0aXAgdHJlZQpjb25zaWRlcmluZyB0aGVzZSBhcmUgY2hhbmdlcyByZWxhdGVkIHRvIENQ
VSBob3RwbHVnIGNhbGxzaXRlcywgdGhhdCB3b3VsZCBiZQpncmVhdCB0b28gKGkuZS4sIGlmIHlv
dSBhcmUgb2sgd2l0aCB0aGUgY2hhbmdlcyBwcm9wb3NlZCwgb2YgY291cnNlISA6LSkpLgoKPiA+
IFNpZ25lZC1vZmYtYnk6IFNyaXZhdHNhIFMuIEJoYXQgKE1pY3Jvc29mdCkgPHNyaXZhdHNhQGNz
YWlsLm1pdC5lZHU+Cj4gPiAtLS0KPiA+ICBkcml2ZXJzL2NwdWlkbGUvY3B1aWRsZS1wc2NpLmMg
ICAgICB8IDEwICsrKysrLS0tLS0KPiA+ICBkcml2ZXJzL2NwdWlkbGUvY3B1aWRsZS1yaXNjdi1z
YmkuYyB8IDEwICsrKysrLS0tLS0KPiA+ICAyIGZpbGVzIGNoYW5nZWQsIDEwIGluc2VydGlvbnMo
KyksIDEwIGRlbGV0aW9ucygtKQo+ID4KClJlZ2FyZHMsClNyaXZhdHNhCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxp
c3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
