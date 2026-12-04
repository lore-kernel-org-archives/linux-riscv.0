Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2718C606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 12:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4lH4jstE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGY7tK6r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qlF1x55OjNOgk7iJ9R1FAmI7T/nyMW7X8uPTAHRUPiI=; b=4lH4jstE80XDtsQ4+/X/fzr36Q
	K2HEZW+I2MBglBRSjhNLO/BWpOuSVL08tgR46akLecQHTFBsY4szmN7+FV2N4LkfLu1Oi3yi3/KSg
	br1OgyFACfkjWD37tYE4+U6mkm10ZF3SWALGNab4Dqf2cL2xjqfFicEg6bnInroyM37zHyCUcJZ5F
	xLdfGPswdJJOoz6dseOt8gEbl/8d641HoGzYee5fRB48ZK5D8w/mB+BiYXxc8NrBnqrhqFVaiWDh/
	DIUUvOjw/pJn/2ObQEWmMcV7bZKTxs2CIUENYavwXgr4OVHX06ByF2nDVT3EFkVGuHJdIKi9+l3aO
	NZWkp4Gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSZx-00000000JOU-3ci3;
	Fri, 04 Dec 2026 12:39:57 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSZv-00000000JNB-1aC4
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 12:39:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 07C75462B9
	for <linux-riscv@lists.infradead.org>; Fri,  4 Dec 2026 12:39:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E12011F0093B
	for <linux-riscv@lists.infradead.org>; Fri,  4 Dec 2026 12:39:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387994;
	bh=im0hMIkpTEYMcpZ8VGz4ik5jluaiuyHnHe44m7tXjg8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZGY7tK6rrwgrw3RtbJCp5D1133CsBu5egqVCpHoO1Ipn/R5lphxK++TycomIpfNtW
	 I3WJjrE9Vse2mSStP63E/V2BVS6fEl79AI7UAo59NsNuVID8ijpL2H9DVCFNMIQcgy
	 0QBnpo0EfUM/8VbZZgGYvgciSaKUTCQbOeSuHzGV4iP+ltjrhZu7P+K5qmIz5jc/5i
	 B/BSTSt6hAprpWFpMEy+PalElTTbNMBWEodlBHQsxrlxYeLYvnWYs7ilKBy2cCoZex
	 NviWvfztUQz8mY5aoxOGxN9SqJEU+kwHSu3jiNdsE/j3UkNSxrENy1SOoUA7GIx2O6
	 ILwGZPWOqd2Tw==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so5380761fa.0
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 04:39:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGNZAt6QOM8WdCuft1NI7Fn6PpnjuzEoodEVTsfZLYyDO/KEdTBiq4geFe2GUOWknitDlXeS0YFXyEECA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/jufla9bso+RNw9W0G1njqUR2UABmV/wzaR2WpuFqwpSOP+q62
	ug3WkZtozdsh+3FstD+LAyhNYw2SNr+y4APaiLtGvMxmdqqz/jCMy3++XkpTOnHKTMp2PKD2RAZ
	wU+U0z4Z+6p/dO5dFpP5jcmKyZcEZHAk=
X-Received: by 2002:a05:6512:3c92:b0:5c1:4974:c15e with SMTP id
 2adb3069b0e04-5c3861c9e26mr561455e87.52.1796387992758; Fri, 04 Dec 2026
 04:39:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu> <20261204-fix-cpuhp-state-names-v1-5-32e62361ce1d@csail.mit.edu>
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-5-32e62361ce1d@csail.mit.edu>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 13:39:39 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hSV4Pu8oopww_pvrfXLtBVmZvG1NS6+cTdXfgE76RgQw@mail.gmail.com>
X-Gm-Features: Aa3M54rIIP06jYka1nodIcMnd9jQiS99LO3HOgJF5Y_Q686NBBlf4SHoHehmnIk
Message-ID: <CAJZ5v0hSV4Pu8oopww_pvrfXLtBVmZvG1NS6+cTdXfgE76RgQw@mail.gmail.com>
Subject: Re: [PATCH 05/14] cpuidle, cpu/hotplug: Update name & callbacks to
 match their hotplug states
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, 
	Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
	Tejas Patel <tejas.patel@xilinx.com>, Rajan Vaja <rajan.vaja@xilinx.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Abhyuday Godhasara <abhyuday.godhasara@xilinx.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
	Anup Patel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, 
	Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>, 
	Chris Packham <chris.packham@alliedtelesis.co.nz>, 
	Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Christian Loehle <christian.loehle@arm.com>, Anup Patel <anup@brainfault.org>, 
	Atish Patra <atishp@rivosinc.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
	Etienne Carriere <etienne.carriere@linaro.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, 
	Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
	linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
	coresight@lists.linaro.org, linux-leds@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, 
	linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, 
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Thara Gopinath <tgopinath@linux.microsoft.com>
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

T24gVGh1LCBEZWMgMywgMjAyNiBhdCA4OjE44oCvUE0gU3JpdmF0c2EgUy4gQmhhdCAoTWljcm9z
b2Z0KQo8c3JpdmF0c2FAY3NhaWwubWl0LmVkdT4gd3JvdGU6Cj4KPiBUaGUgUFNDSSBhbmQgUklT
Qy1WIFNCSSBpZGxlIGRyaXZlcnMgcmVnaXN0ZXIgdGhlaXIgaG90cGx1ZyBjYWxsYmFja3MgYXQK
PiBDUFVIUF9BUF9DUFVfUE1fU1RBUlRJTkcsIGJ1dCBib3RoIHN0YXRlIG5hbWVzIGVuZCBpbiAn
Om9ubGluZScuCj4gVGhpcyBzdGF0ZSBiZWxvbmdzIHRvIHRoZSBTVEFSVElORyBzZWN0aW9uLCB3
aG9zZSBjYWxsYmFja3MgcnVuIHdpdGgKPiBpbnRlcnJ1cHRzIGRpc2FibGVkLCBub3QgdG8gdGhl
IE9OTElORSBzZWN0aW9uLgo+Cj4gQ2hhbmdlIGJvdGggc3VmZml4ZXMgdG8gJzpzdGFydGluZycs
IGZvbGxvd2luZyB0aGUgbmFtaW5nIGNvbnZlbnRpb24KPiBkb2N1bWVudGVkIGluIERvY3VtZW50
YXRpb24vY29yZS1hcGkvY3B1X2hvdHBsdWcucnN0Lgo+Cj4gQWxzbywgcmVuYW1lIHRoZSByZWdp
c3RlcmVkIENQVSBob3RwbHVnIHN0YXJ0dXAgYW5kIHRlYXJkb3duIGNhbGxiYWNrcwo+IHRvIG1h
dGNoIHRoZSBzdGF0ZXMgdGhhdCB0aGV5IGFyZSBhc3NvY2lhdGVkIHdpdGguCj4KPiBObyBmdW5j
dGlvbmFsIGNoYW5nZSBpbnRlbmRlZCwgZXhjZXB0IGZvciB0aGUgdXBkYXRlIHRvIHRoZSBuYW1l
IHN0cmluZywKPiB3aGljaCBnZXRzIHJlZmxlY3RlZCBpbiBzeXNmcyBvdXRwdXQgYW5kIGluc3Ry
dW1lbnRhdGlvbi4KPgo+IEZpeGVzOiA5YzZjZWVjYjY1NDEgKCJjcHVpZGxlOiBwc2NpOiBTdXBw
b3J0IENQVSBob3RwbHVnIGZvciB0aGUgaGllcmFyY2hpY2FsIG1vZGVsIikKPiBGaXhlczogNmFi
ZjMyZjFkOWM1ICgiY3B1aWRsZTogQWRkIFJJU0MtViBTQkkgQ1BVIGlkbGUgZHJpdmVyIikKClRo
ZXNlIHR3byBkcml2ZXJzIGFyZSBtYWludGFpbmVkIGJ5IGRpZmZlcmVudCBwZW9wbGUsIHNvIGl0
IHdvdWxkIGJlCmdvb2QgdG8gc2VuZCBzZXBhcmF0ZSBwYXRjaGVzIGZvciB0aGVtIHVubGVzcyB5
b3Ugd2FudCB0aGUgc2VyaWVzIHRvCmJlIHJvdXRlZCB0b2dldGhlci4KCj4gU2lnbmVkLW9mZi1i
eTogU3JpdmF0c2EgUy4gQmhhdCAoTWljcm9zb2Z0KSA8c3JpdmF0c2FAY3NhaWwubWl0LmVkdT4K
PiAtLS0KPiAgZHJpdmVycy9jcHVpZGxlL2NwdWlkbGUtcHNjaS5jICAgICAgfCAxMCArKysrKy0t
LS0tCj4gIGRyaXZlcnMvY3B1aWRsZS9jcHVpZGxlLXJpc2N2LXNiaS5jIHwgMTAgKysrKystLS0t
LQo+ICAyIGZpbGVzIGNoYW5nZWQsIDEwIGluc2VydGlvbnMoKyksIDEwIGRlbGV0aW9ucygtKQo+
Cj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvY3B1aWRsZS9jcHVpZGxlLXBzY2kuYyBiL2RyaXZlcnMv
Y3B1aWRsZS9jcHVpZGxlLXBzY2kuYwo+IGluZGV4IDNjNDg4NzZhZWY4NS4uZmJiMzQ5YTUzNTkx
IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvY3B1aWRsZS9jcHVpZGxlLXBzY2kuYwo+ICsrKyBiL2Ry
aXZlcnMvY3B1aWRsZS9jcHVpZGxlLXBzY2kuYwo+IEBAIC0xMTksNyArMTE5LDcgQEAgc3RhdGlj
IGludCBwc2NpX2VudGVyX3MyaWRsZV9kb21haW5faWRsZV9zdGF0ZShzdHJ1Y3QgY3B1aWRsZV9k
ZXZpY2UgKmRldiwKPiAgICAgICAgIHJldHVybiBfX3BzY2lfZW50ZXJfZG9tYWluX2lkbGVfc3Rh
dGUoZGV2LCBkcnYsIGlkeCwgdHJ1ZSk7Cj4gIH0KPgo+IC1zdGF0aWMgaW50IHBzY2lfaWRsZV9j
cHVocF91cCh1bnNpZ25lZCBpbnQgY3B1KQo+ICtzdGF0aWMgaW50IHBzY2lfaWRsZV9jcHVfc3Rh
cnRpbmcodW5zaWduZWQgaW50IGNwdSkKPiAgewo+ICAgICAgICAgc3RydWN0IGRldmljZSAqcGRf
ZGV2ID0gX190aGlzX2NwdV9yZWFkKHBzY2lfY3B1aWRsZV9kYXRhLmRldik7Cj4KPiBAQCAtMTMz
LDcgKzEzMyw3IEBAIHN0YXRpYyBpbnQgcHNjaV9pZGxlX2NwdWhwX3VwKHVuc2lnbmVkIGludCBj
cHUpCj4gICAgICAgICByZXR1cm4gMDsKPiAgfQo+Cj4gLXN0YXRpYyBpbnQgcHNjaV9pZGxlX2Nw
dWhwX2Rvd24odW5zaWduZWQgaW50IGNwdSkKPiArc3RhdGljIGludCBwc2NpX2lkbGVfY3B1X2R5
aW5nKHVuc2lnbmVkIGludCBjcHUpCj4gIHsKPiAgICAgICAgIHN0cnVjdCBkZXZpY2UgKnBkX2Rl
diA9IF9fdGhpc19jcHVfcmVhZChwc2NpX2NwdWlkbGVfZGF0YS5kZXYpOwo+Cj4gQEAgLTIwOCw5
ICsyMDgsOSBAQCBzdGF0aWMgdm9pZCBwc2NpX2lkbGVfaW5pdF9jcHVocCh2b2lkKQo+ICAgICAg
ICAgaW50IGVycjsKPgo+ICAgICAgICAgZXJyID0gY3B1aHBfc2V0dXBfc3RhdGVfbm9jYWxscyhD
UFVIUF9BUF9DUFVfUE1fU1RBUlRJTkcsCj4gLSAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICJjcHVpZGxlL3BzY2k6b25saW5lIiwKPiAtICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgcHNjaV9pZGxlX2NwdWhwX3VwLAo+IC0gICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICBwc2NpX2lkbGVfY3B1aHBfZG93bik7Cj4gKyAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICJjcHVpZGxlL3BzY2k6c3RhcnRpbmciLAo+
ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBwc2NpX2lkbGVfY3B1X3N0
YXJ0aW5nLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBwc2NpX2lk
bGVfY3B1X2R5aW5nKTsKPiAgICAgICAgIGlmIChlcnIpCj4gICAgICAgICAgICAgICAgIHByX3dh
cm4oIkZhaWxlZCAlZCB3aGlsZSBzZXR1cCBjcHVocCBzdGF0ZVxuIiwgZXJyKTsKPiAgfQo+IGRp
ZmYgLS1naXQgYS9kcml2ZXJzL2NwdWlkbGUvY3B1aWRsZS1yaXNjdi1zYmkuYyBiL2RyaXZlcnMv
Y3B1aWRsZS9jcHVpZGxlLXJpc2N2LXNiaS5jCj4gaW5kZXggZWFjZmZkNGMwMmZlLi45NGU5YzU0
ZWJkZDYgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9jcHVpZGxlL2NwdWlkbGUtcmlzY3Ytc2JpLmMK
PiArKysgYi9kcml2ZXJzL2NwdWlkbGUvY3B1aWRsZS1yaXNjdi1zYmkuYwo+IEBAIC0xNDQsNyAr
MTQ0LDcgQEAgc3RhdGljIGludCBzYmlfZW50ZXJfczJpZGxlX2RvbWFpbl9pZGxlX3N0YXRlKHN0
cnVjdCBjcHVpZGxlX2RldmljZSAqZGV2LAo+ICAgICAgICAgcmV0dXJuIF9fc2JpX2VudGVyX2Rv
bWFpbl9pZGxlX3N0YXRlKGRldiwgZHJ2LCBpZHgsIHRydWUpOwo+ICB9Cj4KPiAtc3RhdGljIGlu
dCBzYmlfY3B1aWRsZV9jcHVocF91cCh1bnNpZ25lZCBpbnQgY3B1KQo+ICtzdGF0aWMgaW50IHNi
aV9jcHVpZGxlX2NwdV9zdGFydGluZyh1bnNpZ25lZCBpbnQgY3B1KQo+ICB7Cj4gICAgICAgICBz
dHJ1Y3QgZGV2aWNlICpwZF9kZXYgPSBfX3RoaXNfY3B1X3JlYWQoc2JpX2NwdWlkbGVfZGF0YS5k
ZXYpOwo+Cj4gQEAgLTE1NCw3ICsxNTQsNyBAQCBzdGF0aWMgaW50IHNiaV9jcHVpZGxlX2NwdWhw
X3VwKHVuc2lnbmVkIGludCBjcHUpCj4gICAgICAgICByZXR1cm4gMDsKPiAgfQo+Cj4gLXN0YXRp
YyBpbnQgc2JpX2NwdWlkbGVfY3B1aHBfZG93bih1bnNpZ25lZCBpbnQgY3B1KQo+ICtzdGF0aWMg
aW50IHNiaV9jcHVpZGxlX2NwdV9keWluZyh1bnNpZ25lZCBpbnQgY3B1KQo+ICB7Cj4gICAgICAg
ICBzdHJ1Y3QgZGV2aWNlICpwZF9kZXYgPSBfX3RoaXNfY3B1X3JlYWQoc2JpX2NwdWlkbGVfZGF0
YS5kZXYpOwo+Cj4gQEAgLTE3NSw5ICsxNzUsOSBAQCBzdGF0aWMgdm9pZCBzYmlfaWRsZV9pbml0
X2NwdWhwKHZvaWQpCj4gICAgICAgICAgICAgICAgIHJldHVybjsKPgo+ICAgICAgICAgZXJyID0g
Y3B1aHBfc2V0dXBfc3RhdGVfbm9jYWxscyhDUFVIUF9BUF9DUFVfUE1fU1RBUlRJTkcsCj4gLSAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICJjcHVpZGxlL3NiaTpvbmxpbmUi
LAo+IC0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzYmlfY3B1aWRsZV9j
cHVocF91cCwKPiAtICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc2JpX2Nw
dWlkbGVfY3B1aHBfZG93bik7Cj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICJjcHVpZGxlL3NiaTpzdGFydGluZyIsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIHNiaV9jcHVpZGxlX2NwdV9zdGFydGluZywKPiArICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgc2JpX2NwdWlkbGVfY3B1X2R5aW5nKTsKPiAgICAgICAg
IGlmIChlcnIpCj4gICAgICAgICAgICAgICAgIHByX3dhcm4oIkZhaWxlZCAlZCB3aGlsZSBzZXR1
cCBjcHVocCBzdGF0ZVxuIiwgZXJyKTsKPiAgfQo+Cj4gLS0KPiAyLjQzLjAKPgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGlu
ZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
