Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B92606A32C
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 12:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YVqT6dHF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GyyeG9LL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dbUSHah36RqEm/p0nLyU4wQ1wavJ5XpM7PEvgw39vhY=; b=YVqT6dHFXYlTtR5016a4mXDtic
	nqUSFuUc0uI9p8ivApTzWkXCspotOULRlWLqaYPVXKlAE6JbFaTOMajC+akT2w2iCoElXFZoWuLar
	/Tp7cYcWfn5Ryac6ycC935BQmC1mHlFQe4iutIGraColiZ59bxokiORiUOtmGd/HQoAu5w2jbZJ9r
	0bp/Pf0Ru9eZCSfM1Z8xXKW05AFunsU2vQhqINGHbIune3d5yNi0xXXyK/mjp6O7tgnFejQg9CyLh
	KBPnPL4HQua+pTz1RwZb/rdeu1Pv1+fd+zlFuidB7nsvu0JQ9CtNaULABx7RzWcmc42vf/1JWK+J7
	wK/fqxWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5bC-0000000EWvw-1qR0;
	Thu, 03 Dec 2026 12:07:42 +0000
Received: from mail-pj2-x0a.google.com ([2607:f8b0:4864:39::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5b6-0000000EWsc-1rci
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 12:07:39 +0000
Received: by mail-pj2-x0a.google.com with SMTP id d9443c01a7336-2f0f18feff0so22618135ad.1
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 04:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299655; x=1796904455; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lg4NiCX96LuJcuWlm+E/MTfgjkITSFPl/CFP+c+M4UI=;
        b=GyyeG9LL4j113c8LAuyMxjsvRoQuZcNbo71cWgKaJhSr0rbJUsNwimL1OtgrVJ1Ssr
         9JBE8hjdiR9ctKqxVnXWObvgUQTjQP8ljDvvk2youVXtun5t+QmTDXEI1fEyiGpBnYd2
         g2MwovSxqWbASM9KbglhZIU/UBISygQCsAkgyAi47IMObmO4tENMZVY+1iJDbPfwaWuv
         UmXZfR6igpxb7ah1FIAqseLRetGfOe8vzLOyMTM0D/YGCkNEz9ljiOpA1V3ZfYxI605N
         Xyoewki9Sl+lDim/wRFsKqNBcd4DC/zv6iMzl5YhJmFhVjKI3AHz8TPyaepnEPT08W8v
         3GOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299655; x=1796904455;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lg4NiCX96LuJcuWlm+E/MTfgjkITSFPl/CFP+c+M4UI=;
        b=uD1pVUwzGp3mVRidJW0N6oqXr7hPqMs4Nj+ojVFyfetw8NAtJ15bELaEONUxZVyp7r
         c01OWKPBADq6jVAMznxpRD9XG2q4tuf+1Qj/EMA8HEeY4YPruddwaKR0u/KoZDo1iCy/
         wkeV2/jEpyHEnnodr9iUyjqobfmeAxxCnY33YScDRvpfagAnFvR8NHe2IoLG5vGafKy3
         Lbb3/3w8dF1jBkISLjMg86pG6XS/Ut8wJsGAMYA17tcQywKpNE/kPa1fgErhGMCLdYNE
         LOfbUaWYZgvmCHB5M+FVwbYxrvC21mgFI+iyckSa68Xbqn5HBTJGsVO+6UHo986etmTd
         v65A==
X-Forwarded-Encrypted: i=1; AL+hErHywVcpMZvqCPRm9aaP+bp9IUp6jArdXtVbMPitGTVCekhCM7W1t+53AslndTJFQStWPqP1tW2pcbjZdg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9zeS0tNk8hj9G4WHQPudteu4Mci0frskf7dVEp+poeBWbqm6Dy
	puWYJo+RVgbiDE9kjD/1ve/rkh/7r1KeWADhgT4pWaMe3Cz7PxFHmgF/
X-Gm-Gg: AZFdTZcuCDCodqxt1JFFkjgrfWcK/kRvDra0y42wqbnFQwiviNvcjXYc6kwqMjINsol
	3BVAmXSeotPQnnX1ZJWYY98DlJ4SYEzl7pVti2O9HFE1hCnjDCZ+zwV3fKTrHSPh3h7BMAp70cm
	gtLhIzAWAYrs4YFYHSIoAgoQwUvSKy/voXvh7wWZC36BuMl1Yd3EbCy8A0+wUMy1dcK4c9UCYX+
	sJxk2PzAFg0hYgdiA4TigEOaZaxVwb008s5hxCkGLrrG3JnSS+cvB5eiKuPvrUulsRMff5rvRje
	4BmoKnMgRrmCd69x72SC51JvgS14sBI0kssnr7F25cQn8Ck5uXsdw4NYwAyZiwN4k4HOzQ3MR9g
	KphqCO9Vj2E41WyDX3ijRXpwMlY4gm8MYyFHCJuhVJ0ldcYc6U1/d48fbbAjZwT5UgBPgIsWiCQ
	VsOZM97u0DQjY5zwEgNl4ltR68f3SCUjU78/L2xBgT9/T9hG9soKm8ZGb54+9UBQ/aGcSmGg8h5
	i9KhL51VtNfXE7YbGaQ4QQIur/wgiEmB6Y/hwBZFLfBsFNafD4BRT1BuyCK8miA2bcjUjxMt+LR
	Zw990xKH5j9N+UQCBsCvVZnBXYvQzU0aEO0=
X-Received: by 2002:a17:902:f70f:b0:2df:90d4:7758 with SMTP id d9443c01a7336-2f03f118282mr386212085ad.23.1796299655195;
        Thu, 03 Dec 2026 04:07:35 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f14c8a7281sm70278855ad.61.2026.12.03.04.07.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:07:34 -0800 (PST)
Message-ID: <daf856ba-9a50-4979-b4a4-449b767dde14@gmail.com>
Date: Thu, 3 Dec 2026 20:07:10 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 02/11] kexec: Add helpers to load the elf core header,
 initrd and FDT
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
 chenhuacai@kernel.org, kernel@xen0n.name, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
 ritesh.list@gmail.com, sshegde@linux.ibm.com, pjw@kernel.org,
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, tglx@kernel.org,
 mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com,
 robh@kernel.org, saravanak@kernel.org, akpm@linux-foundation.org,
 baoquan.he@linux.dev, rppt@kernel.org, pasha.tatashin@soleen.com,
 pratyush@kernel.org, ben@cressey.dev, leitao@debian.org,
 mpilaniy@redhat.com, yeoreum.yun@arm.com, coiby.xu@gmail.com,
 Yeking@red54.com, prudo@redhat.com, bradley.morgan@linux.dev,
 sourabhjain@linux.ibm.com, blum@kernel.org, hbathini@linux.ibm.com,
 qirui.001@bytedance.com, hui.wang@canonical.com, sohammetha01@gmail.com,
 guoren@kernel.org, gaohan@iscas.ac.cn, ionut.nechita@windriver.com,
 vishal.l.verma@intel.com, seanjc@google.com, ardb@kernel.org, arnd@arndb.de,
 tzimmermann@suse.de, kas@kernel.org, rick.p.edgecombe@intel.com,
 mhklinux@outlook.com, piliu@redhat.com, shradhagupta@linux.microsoft.com,
 thuth@redhat.com, ebiggers@kernel.org, me@linux.beauty,
 mclapinski@google.com, graf@amazon.com, tangyouling@kylinos.cn,
 x86@kernel.org, linux-arm-kernel@lists.infradead.org,
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, kexec@lists.infradead.org
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-3-ruanjinjie@huawei.com>
 <6qertvtuc6g7lx2f2r4pmvivbhw6m3orwlg5m6k3kr3kshzaqy@w33lihepgyhd>
 <0f6c7c68-ef84-4e7f-90f7-e267d8d34756@huawei.com>
Content-Language: en-US
From: Wandun <chenwandun1@gmail.com>
In-Reply-To: <0f6c7c68-ef84-4e7f-90f7-e267d8d34756@huawei.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_040736_610350_4A494AE8 
X-CRM114-Status: GOOD (  29.04  )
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpPbiAxMi8zLzI2IDE5OjEyLCBKaW5qaWUgUnVhbiB3cm90ZToKPiAKPiBIaSBXYW5kdW4sCj4g
Cj4g5ZyoIDIwMjYvMTIvMyAxNzo0OCwgV2FuZHVuIENoZW4g5YaZ6YGTOgo+PiBPbiBGcmksIE5v
diAyNywgMjAyNiBhdCAwNjowOToxNlBNICswODAwLCBKaW5qaWUgUnVhbiB3cm90ZToKPj4+IGFy
bTY0LCBMb29uZ0FyY2ggYW5kIFJJU0MtViBsb2FkIHRoZSBrZHVtcCBrZXJuZWwncyBlbGYgY29y
ZSBoZWFkZXIgYW5kCj4+PiBpbml0cmQgYnkgaGFuZCwgYW5kIGFybTY0IGFuZCBSSVNDLVYgYWxz
byBidWlsZCB0aGUgZGV2aWNlIHRyZWUgZm9yIHRoZQo+Pj4ga2V4ZWMga2VybmVsIGFuZCBwbGFj
ZSBpdCBhcyBhIHNlZ21lbnQuICBBZGQgaGVscGVycyBmb3IgdGhlbSBzbyB0aGF0Cj4+PiBldmVy
eSBhcmNoaXRlY3R1cmUga2VlcHMgaXRzIG93biBwbGFjZW1lbnQgcG9saWN5LCB3aGljaCB0aGUg
Y2FsbGVyCj4+PiBwdXRzIGludG8gdGhlIGtleGVjX2J1ZjoKPj4+Cj4+PiAtIGtleGVjX3ByZXBh
cmVfZWxmX2NvcmVfaGVhZGVyKCkgYnVpbGRzIHRoZSBoZWFkZXIgb25jZSBwZXIgaW1hZ2UgYW5k
Cj4+PiAgIHJldHVybnMgdGhlIG51bWJlciBvZiBtZW1vcnkgcmFuZ2VzLCB3aGljaCB4ODYgbmVl
ZHMgdG8gc2l6ZSBpdHMKPj4+ICAgY3Jhc2ggaG90cGx1ZyByZXNlcnZhdGlvbi4KPj4+Cj4+PiAt
IGtleGVjX2FkZF9lbGZfY29yZV9oZWFkZXIoKSBwbGFjZXMgdGhlIHByZXBhcmVkIGhlYWRlciBh
cyBhIHNlZ21lbnQuCj4+PiAgIFRoZSBjYWxsZXIgcHJvdmlkZXMgdGhlIGtleGVjX2J1ZiB3aXRo
IGl0cyBwbGFjZW1lbnQgcG9saWN5IGFuZCB0aGUKPj4+ICAgc2l6ZSB0byByZXNlcnZlOiB4ODYg
YW5kIHBvd2VycGMgcHV0IHRoZWlyIGNyYXNoIGhvdHBsdWcgcmVzZXJ2YXRpb24KPj4+ICAgdGhl
cmUsIHRoZSBvdGhlciBhcmNoaXRlY3R1cmVzIHRoZSBoZWFkZXIgc2l6ZS4KPj4+Cj4+PiAtIGtl
eGVjX2FkZF9pbml0cmQoKSBwbGFjZXMgdGhlIGluaXRyZCBmcm9tIHRoZSBpbWFnZS4KPj4+Cj4+
PiAtIG9mX2tleGVjX2FkZF9mZHQoKSBidWlsZHMgdGhlIGRldmljZSB0cmVlIGZvciB0aGUga2V4
ZWMga2VybmVsLCBwYWNrcwo+Pj4gICBpdCBhbmQgcGxhY2VzIGl0Lgo+Pj4KPj4+IENjOiBBbmRy
ZXcgTW9ydG9uIDxha3BtQGxpbnV4LWZvdW5kYXRpb24ub3JnPgo+Pj4gQ2M6IEJhb3F1YW4gSGUg
PGJhb3F1YW4uaGVAbGludXguZGV2Pgo+Pj4gQ2M6IE1pa2UgUmFwb3BvcnQgPHJwcHRAa2VybmVs
Lm9yZz4KPj4+IFN1Z2dlc3RlZC1ieTogTWlrZSBSYXBvcG9ydCA8cnBwdEBrZXJuZWwub3JnPgo+
Pj4gU2lnbmVkLW9mZi1ieTogSmluamllIFJ1YW4gPHJ1YW5qaW5qaWVAaHVhd2VpLmNvbT4KPj4+
IC0tLQo+Pj4gIGRyaXZlcnMvb2Yva2V4ZWMuYyAgICB8IDM1ICsrKysrKysrKysrKysrKysrKysr
KysrKysKPj4+ICBpbmNsdWRlL2xpbnV4L2tleGVjLmggfCAgNiArKysrKwo+Pj4gIGluY2x1ZGUv
bGludXgvb2YuaCAgICB8ICA0ICsrKwo+Pj4gIGtlcm5lbC9rZXhlY19maWxlLmMgICB8IDYwICsr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKPj4+ICA0IGZpbGVzIGNo
YW5nZWQsIDEwNSBpbnNlcnRpb25zKCspCj4+Pgo+Pj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvb2Yv
a2V4ZWMuYyBiL2RyaXZlcnMvb2Yva2V4ZWMuYwo+Pj4gaW5kZXggYmI0ZTBkOWJmZDM4Li5hNmYw
N2MzM2ZjNDAgMTAwNjQ0Cj4+PiAtLS0gYS9kcml2ZXJzL29mL2tleGVjLmMKPj4+ICsrKyBiL2Ry
aXZlcnMvb2Yva2V4ZWMuYwo+Pj4gQEAgLTUzMywzICs1MzMsMzggQEAgdm9pZCAqb2Zfa2V4ZWNf
YWxsb2NfYW5kX3NldHVwX2ZkdChjb25zdCBzdHJ1Y3Qga2ltYWdlICppbWFnZSwKPj4+ICAKPj4+
ICAJcmV0dXJuIGZkdDsKPj4+ICB9Cj4+PiArCj4+PiAraW50IG9mX2tleGVjX2FkZF9mZHQoc3Ry
dWN0IGtpbWFnZSAqaW1hZ2UsIHN0cnVjdCBrZXhlY19idWYgKmtidWYsCj4+PiArCQkgICAgIHVu
c2lnbmVkIGxvbmcgaW5pdHJkX2xvYWRfYWRkciwgY29uc3QgY2hhciAqY21kbGluZSwKPj4+ICsJ
CSAgICAgdm9pZCAqKmZkdCkKPj4+ICt7Cj4+PiArCXZvaWQgKm5ld19mZHQ7Cj4+PiArCWludCBy
ZXQ7Cj4+PiArCj4+PiArCW5ld19mZHQgPSBvZl9rZXhlY19hbGxvY19hbmRfc2V0dXBfZmR0KGlt
YWdlLCBpbml0cmRfbG9hZF9hZGRyLAo+Pj4gKwkJCQkJICAgICAgIGltYWdlLT5pbml0cmRfYnVm
X2xlbiwKPj4+ICsJCQkJCSAgICAgICBjbWRsaW5lLCAwKTsKPj4+ICsJaWYgKCFuZXdfZmR0KSB7
Cj4+PiArCQlwcl9lcnIoIlByZXBhcmluZyBmb3IgbmV3IGR0YiBmYWlsZWRcbiIpOwo+Pj4gKwkJ
cmV0dXJuIC1FSU5WQUw7Cj4+PiArCX0KPj4+ICsKPj4+ICsJZmR0X3BhY2sobmV3X2ZkdCk7Cj4+
PiArCj4+PiArCWtidWYtPmJ1ZmZlciA9IG5ld19mZHQ7Cj4+PiArCWtidWYtPmJ1ZnN6ID0ga2J1
Zi0+bWVtc3ogPSBmZHRfdG90YWxzaXplKG5ld19mZHQpOwo+Pj4gKwlrYnVmLT5tZW0gPSBLRVhF
Q19CVUZfTUVNX1VOS05PV047Cj4+PiArCj4+PiArCXJldCA9IGtleGVjX2FkZF9idWZmZXIoa2J1
Zik7Cj4+PiArCWlmIChyZXQpIHsKPj4+ICsJCWt2ZnJlZShuZXdfZmR0KTsKPj4+ICsJCXJldHVy
biByZXQ7Cj4+PiArCX0KPj4+ICsKPj4+ICsJKmZkdCA9IG5ld19mZHQ7Cj4+PiArCj4+PiArCWtl
eGVjX2RwcmludGsoIkxvYWRlZCBkdGIgYXQgMHglbHggYnVmc3o9MHglbHggbWVtc3o9MHglbHhc
biIsCj4+PiArCQkgICAgICBrYnVmLT5tZW0sIGtidWYtPmJ1ZnN6LCBrYnVmLT5tZW1zeik7Cj4+
PiArCj4+PiArCXJldHVybiAwOwo+Pj4gK30KPj4+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2xpbnV4
L2tleGVjLmggYi9pbmNsdWRlL2xpbnV4L2tleGVjLmgKPj4+IGluZGV4IGJhYzExZTk0MGU3NC4u
NDkxMDQ2YTkwZmZhIDEwMDY0NAo+Pj4gLS0tIGEvaW5jbHVkZS9saW51eC9rZXhlYy5oCj4+PiAr
KysgYi9pbmNsdWRlL2xpbnV4L2tleGVjLmgKPj4+IEBAIC0yNTgsNiArMjU4LDEyIEBAIGludCBr
ZXhlY19rZXJuZWxfdmVyaWZ5X3BlX3NpZyhjb25zdCBjaGFyICprZXJuZWwsIHVuc2lnbmVkIGxv
bmcga2VybmVsX2xlbik7Cj4+PiAgCj4+PiAgZXh0ZXJuIGludCBrZXhlY19hZGRfYnVmZmVyKHN0
cnVjdCBrZXhlY19idWYgKmtidWYpOwo+Pj4gIGludCBrZXhlY19sb2NhdGVfbWVtX2hvbGUoc3Ry
dWN0IGtleGVjX2J1ZiAqa2J1Zik7Cj4+PiAraW50IGtleGVjX2FkZF9pbml0cmQoc3RydWN0IGtp
bWFnZSAqaW1hZ2UsIHN0cnVjdCBrZXhlY19idWYgKmtidWYpOwo+Pj4gKyNpZmRlZiBDT05GSUdf
Q1JBU0hfRFVNUAo+Pj4gK2ludCBrZXhlY19wcmVwYXJlX2VsZl9jb3JlX2hlYWRlcihzdHJ1Y3Qg
a2ltYWdlICppbWFnZSwgYm9vbCBuZWVkX2tlcm5lbF9tYXAsCj4+PiArCQkJCSAgdW5zaWduZWQg
bG9uZyAqbnJfcmFuZ2VzKTsKPj4+ICtpbnQga2V4ZWNfYWRkX2VsZl9jb3JlX2hlYWRlcihzdHJ1
Y3Qga2ltYWdlICppbWFnZSwgc3RydWN0IGtleGVjX2J1ZiAqa2J1Zik7Cj4+PiArI2VuZGlmCj4+
PiAgCj4+PiAgI2lmbmRlZiBhcmNoX2tleGVjX2FwcGx5X3JlbG9jYXRpb25zX2FkZAo+Pj4gIC8q
Cj4+PiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9saW51eC9vZi5oIGIvaW5jbHVkZS9saW51eC9vZi5o
Cj4+PiBpbmRleCA0NGQ4MzEzM2E2NWEuLjU5MzQwOTdlN2EyMSAxMDA2NDQKPj4+IC0tLSBhL2lu
Y2x1ZGUvbGludXgvb2YuaAo+Pj4gKysrIGIvaW5jbHVkZS9saW51eC9vZi5oCj4+PiBAQCAtNDgw
LDEwICs0ODAsMTQgQEAgaW50IG9mX21hcF9tc2lfaWQoY29uc3Qgc3RydWN0IGRldmljZV9ub2Rl
ICpucCwgdTMyIGlkLAo+Pj4gIHBoeXNfYWRkcl90IG9mX2RtYV9nZXRfbWF4X2NwdV9hZGRyZXNz
KHN0cnVjdCBkZXZpY2Vfbm9kZSAqbnApOwo+Pj4gIAo+Pj4gIHN0cnVjdCBraW1hZ2U7Cj4+PiAr
c3RydWN0IGtleGVjX2J1ZjsKPj4+ICB2b2lkICpvZl9rZXhlY19hbGxvY19hbmRfc2V0dXBfZmR0
KGNvbnN0IHN0cnVjdCBraW1hZ2UgKmltYWdlLAo+Pj4gIAkJCQkgICB1bnNpZ25lZCBsb25nIGlu
aXRyZF9sb2FkX2FkZHIsCj4+PiAgCQkJCSAgIHVuc2lnbmVkIGxvbmcgaW5pdHJkX2xlbiwKPj4+
ICAJCQkJICAgY29uc3QgY2hhciAqY21kbGluZSwgc2l6ZV90IGV4dHJhX2ZkdF9zaXplKTsKPj4+
ICtpbnQgb2Zfa2V4ZWNfYWRkX2ZkdChzdHJ1Y3Qga2ltYWdlICppbWFnZSwgc3RydWN0IGtleGVj
X2J1ZiAqa2J1ZiwKPj4+ICsJCSAgICAgdW5zaWduZWQgbG9uZyBpbml0cmRfbG9hZF9hZGRyLCBj
b25zdCBjaGFyICpjbWRsaW5lLAo+Pj4gKwkJICAgICB2b2lkICoqZmR0KTsKPj4+ICAjZWxzZSAv
KiBDT05GSUdfT0YgKi8KPj4+ICAKPj4+ICBzdGF0aWMgaW5saW5lIHZvaWQgb2ZfY29yZV9pbml0
KHZvaWQpCj4+PiBkaWZmIC0tZ2l0IGEva2VybmVsL2tleGVjX2ZpbGUuYyBiL2tlcm5lbC9rZXhl
Y19maWxlLmMKPj4+IGluZGV4IDFmMTI4YzZlNmZhMy4uNjZmMzg5MzQ2YzJiIDEwMDY0NAo+Pj4g
LS0tIGEva2VybmVsL2tleGVjX2ZpbGUuYwo+Pj4gKysrIGIva2VybmVsL2tleGVjX2ZpbGUuYwo+
Pj4gQEAgLTEwOSw2ICsxMDksNjYgQEAgc3RhdGljIHZvaWQga2V4ZWNfZnJlZV9lbGZfaGVhZGVy
cyhzdHJ1Y3Qga2ltYWdlICppbWFnZSkKPj4+ICAJaW1hZ2UtPmVsZl9oZWFkZXJzX3N6ID0gMDsK
Pj4+ICB9Cj4+PiAgCj4+PiArI2lmZGVmIENPTkZJR19DUkFTSF9EVU1QCj4+PiAraW50IGtleGVj
X3ByZXBhcmVfZWxmX2NvcmVfaGVhZGVyKHN0cnVjdCBraW1hZ2UgKmltYWdlLCBib29sIG5lZWRf
a2VybmVsX21hcCwKPj4+ICsJCQkJICB1bnNpZ25lZCBsb25nICpucl9yYW5nZXMpCj4+PiArewo+
Pj4gKwlpbnQgcmV0Owo+Pj4gKwo+Pj4gKwkvKgo+Pj4gKwkgKiBUaGUgaGVhZGVyIGRvZXMgbm90
IGRlcGVuZCBvbiB3aGVyZSB0aGUgc2VnbWVudHMgYXJlIHBsYWNlZCwgc28KPj4+ICsJICogdGhl
IGxvYWRlcnMnIHBsYWNlbWVudCByZXRyaWVzIGNhbiByZXVzZSB0aGUgc2FtZSBidWlsZC4KPj4+
ICsJICovCj4+PiArCWlmIChpbWFnZS0+ZWxmX2hlYWRlcnMpCj4+PiArCQlyZXR1cm4gMDsKPj4K
Pj4gVGhlIGhlYWRlciBpcyBub3cgYnVpbHQgb25seSBhdCB0aGUgZmlyc3QgYXR0ZW1wdCBhbmQg
cmV1c2VkIGFmdGVyd2FyZHMsCj4+IGlmIG5ldyBtZW1vcnkgaXMgaG90cGx1Z2dlZCBhZnRlciB0
aGF0IGJ1aWxkLCB0aGUgcmV1c2VkIGhlYWRlciB3b3VsZCBtaXNzCj4+IHRoZSBuZXdseSBhZGRl
ZCBtZW1vcnkgYW5kIHRoZSByZXN1bHRpbmcgdm1jb3JlIHdvdWxkIG5vdCBjb3ZlciBpdCwgaXMg
dGhhdAo+PiByaWdodD8KPiAKPiBUaGUgaGVhZGVyIGlzIGJ1aWx0IG9uY2UgcGVyIGltYWdlIHdo
ZW4gY2FsbGluZyBrZXhlY19maWxlX2xvYWQoKS4gVGhlCj4gYXJtNjQvTG9vbmdBcmNoIHJldHJp
ZXMgb25seSB0cnkgYW5vdGhlciBzZWdtZW50IHBsYWNlbWVudCwKPiB0aGV5IG5ldmVyIGNoYW5n
ZSB0aGUgbWVtb3J5IG1hcCwgc28gcmVidWlsZGluZyB0aGUgaGVhZGVyIG9uIGV2ZXJ5Cj4gcmV0
cnkgcmVwZWF0cyB0aGUgc2FtZSB3b3JrLgo+IAo+IEEgaG90cGx1ZyB0aGF0IGhhcHBlbnMgYWZ0
ZXIgdGhlIGltYWdlIGlzIGxvYWRlZCBpcyBhIHNlcGFyYXRlIHBhdGguCj4gT24geDg2LCBSSVND
LVYgYW5kIFBvd2VycGMsIGNyYXNoX2hhbmRsZV9ob3RwbHVnX2V2ZW50KCkgd2lsbCB1cGRhdGUK
PiB0aGUgZWxmY29yZWhkciBpbiBwbGFjZSB1c2luZyBjcmFzaF9wcmVwYXJlX2hlYWRlcnMoKSBk
aXJlY3RseSwgc28gdGhlCj4gdm1jb3JlIHN0aWxsIGNvdmVycyB0aGUgbmV3IG1lbW9yeS4KPiAK
PiBPbiBhcm02NCBhbmQgTG9vbmdBcmNoIHRoYXQgc3VwcG9ydCBkb2VzIG5vdCBleGlzdCB5ZXQg
YW5kIHRoZSBoZWFkZXIKPiBoYXMgYWx3YXlzIGJlZW4gYSBsb2FkLXRpbWUgc25hcHNob3Q7IHRo
aXMgY2hhbmdlIGRvZXMgbm90IGFsdGVyIHRoYXQuCgpDb25zaWRlciB0aGUgY2FzZSB3aGVyZSBs
b2FkX290aGVyX3NlZ21lbnRzKCkgcnVucyBtb3JlIHRoYW4gb25jZTogaWYKdGhlIGZpcnN0IGF0
dGVtcHQgZmFpbHMsIHRoZSBlbGYgaGVhZGVyIGhhcyBhbHJlYWR5IGJlZW4gYnVpbHQgYW5kCnN0
b3JlZCBpbiBpbWFnZS0+ZWxmX2hlYWRlcnMuIElmIGEgbWVtb3J5IGhvdHBsdWcgaGFwcGVucyBh
dCB0aGF0IHBvaW50LAp0aGUgbmV4dCByZXRyeSBzdGlsbCByZXVzZXMgdGhlIG9sZCBoZWFkZXIu
IEJlZm9yZSB0aGlzIHBhdGNoLCBlYWNoIHJldHJ5CmZyZWVkIHRoZSBwcmV2aW91c2x5IGJ1aWx0
IGhlYWRlciBhbmQgcmVidWlsdCBpdCBmcm9tIHNjcmF0Y2gsIHNvIGEgbGF0ZXIKcmV0cnkgd291
bGQgaGF2ZSBwaWNrZWQgdXAgdGhlIG5ldyBtZW1vcnkgbWFwLiBTbyB0aGVyZSBpcyBhIHNtYWxs
IGJlaGF2aW9yCmNoYW5nZSBoZXJlLCBpcyB0aGF0IHJpZ2h0PwoKClRoYW5rcywKV2FuZHVuCgo+
IAo+IEJlc3QgcmVnYXJkcywKPiBKaW5qaWUKPiAKPj4KPj4gVGhhbmtzLAo+PiBXYW5kdW4KPj4+
ICsKPj4+ICsJcmV0ID0gY3Jhc2hfcHJlcGFyZV9oZWFkZXJzKG5lZWRfa2VybmVsX21hcCwgJmlt
YWdlLT5lbGZfaGVhZGVycywKPj4+ICsJCQkJICAgICZpbWFnZS0+ZWxmX2hlYWRlcnNfc3osIG5y
X3Jhbmdlcyk7Cj4+PiArCWlmIChyZXQpCj4+PiArCQlwcl9lcnIoIlByZXBhcmluZyBlbGYgY29y
ZSBoZWFkZXIgZmFpbGVkXG4iKTsKPj4+ICsKPj4+ICsJcmV0dXJuIHJldDsKPj4+ICt9Cj4+PiAr
Cj4+PiAraW50IGtleGVjX2FkZF9lbGZfY29yZV9oZWFkZXIoc3RydWN0IGtpbWFnZSAqaW1hZ2Us
IHN0cnVjdCBrZXhlY19idWYgKmtidWYpCj4+PiArewo+Pj4gKwlpbnQgcmV0Owo+Pj4gKwo+Pj4g
KwlrYnVmLT5idWZmZXIgPSBpbWFnZS0+ZWxmX2hlYWRlcnM7Cj4+PiArCWtidWYtPmJ1ZnN6ID0g
aW1hZ2UtPmVsZl9oZWFkZXJzX3N6Owo+Pj4gKwlrYnVmLT5tZW0gPSBLRVhFQ19CVUZfTUVNX1VO
S05PV047Cj4+PiArCj4+PiArCXJldCA9IGtleGVjX2FkZF9idWZmZXIoa2J1Zik7Cj4+PiArCWlm
IChyZXQpCj4+PiArCQlyZXR1cm4gcmV0Owo+Pj4gKwo+Pj4gKwlpbWFnZS0+ZWxmX2xvYWRfYWRk
ciA9IGtidWYtPm1lbTsKPj4+ICsKPj4+ICsJa2V4ZWNfZHByaW50aygiTG9hZGVkIGVsZiBjb3Jl
IGhlYWRlciBhdCAweCVseCBidWZzej0weCVseCBtZW1zej0weCVseFxuIiwKPj4+ICsJCSAgICAg
IGltYWdlLT5lbGZfbG9hZF9hZGRyLCBrYnVmLT5idWZzeiwga2J1Zi0+bWVtc3opOwo+Pj4gKwo+
Pj4gKwlyZXR1cm4gMDsKPj4+ICt9Cj4+PiArI2VuZGlmIC8qIENPTkZJR19DUkFTSF9EVU1QICov
Cj4+PiArCj4+PiAraW50IGtleGVjX2FkZF9pbml0cmQoc3RydWN0IGtpbWFnZSAqaW1hZ2UsIHN0
cnVjdCBrZXhlY19idWYgKmtidWYpCj4+PiArewo+Pj4gKwlpbnQgcmV0Owo+Pj4gKwo+Pj4gKwlr
YnVmLT5idWZmZXIgPSBpbWFnZS0+aW5pdHJkX2J1ZjsKPj4+ICsJa2J1Zi0+YnVmc3ogPSBrYnVm
LT5tZW1zeiA9IGltYWdlLT5pbml0cmRfYnVmX2xlbjsKPj4+ICsJa2J1Zi0+bWVtID0gS0VYRUNf
QlVGX01FTV9VTktOT1dOOwo+Pj4gKwo+Pj4gKwlyZXQgPSBrZXhlY19hZGRfYnVmZmVyKGtidWYp
Owo+Pj4gKwlpZiAocmV0KQo+Pj4gKwkJcmV0dXJuIHJldDsKPj4+ICsKPj4+ICsJa2V4ZWNfZHBy
aW50aygiTG9hZGVkIGluaXRyZCBhdCAweCVseCBidWZzej0weCVseCBtZW1zej0weCVseFxuIiwK
Pj4+ICsJCSAgICAgIGtidWYtPm1lbSwga2J1Zi0+YnVmc3osIGtidWYtPm1lbXN6KTsKPj4+ICsK
Pj4+ICsJcmV0dXJuIDA7Cj4+PiArfQo+Pj4gKwo+Pj4gIC8qCj4+PiAgICogRnJlZSB1cCBtZW1v
cnkgdXNlZCBieSBrZXJuZWwsIGluaXRyZCwgYW5kIGNvbW1hbmQgbGluZS4gVGhpcyBpcyB0ZW1w
b3JhcnkKPj4+ICAgKiBtZW1vcnkgYWxsb2NhdGlvbiB3aGljaCBpcyBub3QgbmVlZGVkIGFueSBt
b3JlIGFmdGVyIHRoZXNlIGJ1ZmZlcnMgaGF2ZQo+Pj4gLS0gCj4+PiAyLjM0LjEKPj4+Cj4+Cj4g
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgt
cmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
