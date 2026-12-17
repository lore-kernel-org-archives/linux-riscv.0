Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6295B606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 13:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N3b6wznp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TDQBNIB5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2QSl/NDGzJFD9u+OLCZPV2B95g5NzBzZdrlQWldSv/E=; b=N3b6wznpKzy0k4WUaticSP/g04
	noj+Wnzb3JWY1esxQVo0hLQ4f4RSdh3LT7+JH9O2hC2DlKTmZIohvabDBv906ZoziGvh0oDp9OA6H
	xEyseWd6SLUsVUN2tlFGOLQeBMOvmJy2bkcAN/dik7laUHVTon0dvO9CuyRBCkMCtO/JKv6RmCTfc
	2OAqreT5hzig2deWqnnx2H/RcJO+38qQeKt/mFqujcepeTmtXSZ738JbGvumjXYEYC9/8ZE/wLspT
	NmVBFcUlKlr0CeT5Grb9Y+z7fjfT1nq2s5fxqgi4nP/8UhfbIofuY/Laxb8JIQfCiLEbVKjosLn9G
	CqOELLkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBiV-0000000GuUt-0Fw9;
	Thu, 17 Dec 2026 13:40:19 +0000
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBiQ-0000000GuTh-3REA
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 13:40:16 +0000
Received: by mail-qt1-x832.google.com with SMTP id d75a77b69052e-54492d8a988so314061cf.0
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 05:40:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514813; cv=none;
        d=google.com; s=arc-20260327;
        b=svmMHNkX+6N0j2TkLByVC2Ko9qslQOW150ytdd0RRqe4xjgIj0MkU4xVgNHTOaz1Yl
         FHFQOUsn8EllKSszuNOOZpDGeB9UAZ/ETstkP6Jihak2e/OjhgUJEHYLPpHUtjT4MQrl
         POX6uaxnoZ6uWwNbkXBk6oebJtGnNpyBV3788Ijhfro4A6fOURlWjSx/oyBm6RvMD6nw
         PYa3gqu+tsJgbEa8vmclWfMAmQB74G5f2PaaWa3bjzBrg9oBB/pGGiRA/l9Ay8HM89UR
         aLEc1OUYZYwKyAQC7Mc6+eDA1i98q0FeImFmABZ3eetsibK/rWtJcY29Gr+z54vZGVNR
         r7ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        fh=rfvY8DsZJMDZdnaIRzKKbJSLd19q6cOgCCDOeTHWPRg=;
        b=RtP+ij7RLmMUYkjVPQeEJyNqSIRPSJ6S0TL6xs/vbZQmqG2K7Eh1DlsO9//BiSf3kT
         vUleVsAHn0/niIa7ZX2XjCB1v5OSTX3lIs0gRT8g3Z25MiKzjb35jnMXmVk2T23Xc4og
         m7WJMESCR/SeXI8ndZyoRL3vKbrtUlqXMZ2KYu9ntnvq37c3THIk/sSWrANULdf3V2qC
         CTA1qeFgGF7JIuHzYtJy/F5i2SeV+dcvEmQLtfVkCnAh60/I7RnSxTtyXLP6K7TVZ0Uq
         zAQp/oz8cgHGjPUBpOExYdKbgJ1Ey3kgTq46TDjA7n9tJLMfKCM+7bWVg5M+hDdU20JZ
         UM6A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797514813; x=1798119613; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        b=TDQBNIB5FD/yv1g8FMK+EcgdSPlDnUwtbxKeGc4sK7SaZLNVtdo/4y74omJ7w14DcQ
         m+o75kwqdLclljKaKC7Fs2YhfMshzFL9eCDB6hHaw4rHK+1bJDwRuldShtsgMc2V6b5r
         gzxZdj+FqaPfwnl3V82KEteLITS3z6lC7KM2+QQVErR4Y/pCP2yi4bCSr9J592Ook4N/
         Q/81fEYbZweyq6iw41JtczYd/+TNedL0AR6GW0hP5VQ22LOEeriwlpnkHDS8EkFSijZw
         qrxHTC1dPmj1//kqhB3Cm4/JJ+hIUh7LuMgrht5hKv/ZQzwefUCYhL4o5NW+h4iP/LYX
         bs5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514813; x=1798119613;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        b=r6Shcn6VJs2Ly+rmWyrGzS4DBtvtr4Tza9AHP+HpbSfJlFlhSeRiiYQTizVztHzSlf
         Hz/MMJbZpTOYUioiXyFjDDWgJWW2pvIAwtGZxw/n7F71wA46UPuXBqvnHt6P0UqtBuq7
         eL5Zt56Vp3HZ3/7fEvWIA9Qc3gYXQRFlr7OBSn3x+MzHmDr5dJH0kOZm9HjLgJjhqKB7
         9nH3CNBmck0gduC0ijPuRX3jlCH+x31ZwLnNwI6dw82DSuikK+XpifiMEWoqXQIFtAcN
         c7d92QoZvUWeSr6TB+LI0SAHNCIN3hGexGScFGTyEkgdN6wz2wE4Yc23T3Z0MOZaEpYg
         f3fw==
X-Forwarded-Encrypted: i=1; AL+hErFp63qcAYyyTylWUi7+n8f3naSd8P7DSn5E+SBrxj3C5ogEi7Enwe+wCkcbbZ3jn+ollVwont7g+0MiPA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFubUTqi9U027WTdzp1Lpyztkexvj2b7Cbh8zhvinrZcwTzCaAG
	Y3yLejjCkbfg5I5xeSOaqYGCQuVpvuwNpUELGwsV3xAXW1soapk6ZvaWC7aGrqzOxAKWcbCU2Ic
	SUqOCU0k5+z9x0etSsZqx5Yb34xrHtDmf4HI2WGze
X-Gm-Gg: AZFdTZfpux+xbX96xHhXn61rKgvNdHoZ+DhKeOgnk/UXsHpQbLiFemCAj4AlGRvigy0
	+f8bOnVD1/65S3A2SX+X3aW/QLt0Wq3Gd58l92DztURsUFOdJxKL7g4rablSyhpea3KSzLGxEcG
	RJafBDIeSqSEjJ/oUdtwEHkjBlhsXnfKYqRDDK04tjzBg40/9LSls98TUXBtnFffD8vAcSj2daN
	cxyYycSO8oEkO1I4oRByrh2eB0nK+YKTcg6wbok1s5p/jD4wHok/9qotCbj5RtE3afABbtYzmpT
	WO32Ps2BrnwzNhpnx/GdUpWP70odpfh+HX9nAtxj67asO+MOSJ7dXYFh8p0gHAomI24DcC1Ss5l
	mE6BlgRcx62i+DNZu95h7LEVJxvO5ZcvOyv4rFfomAw7nboMXOTQPO+GW8g==
X-Received: by 2002:a05:622a:5c10:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-5604a199a65mr11601241cf.7.1797514812594; Thu, 17 Dec 2026
 05:40:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com> <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com> <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
In-Reply-To: <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
From: Ian Rogers <irogers@google.com>
Date: Thu, 17 Dec 2026 05:39:59 -0800
X-Gm-Features: Aa3M54q_IzCpwNPkkOYKe36jdV9YwGkMFADHtbKF2CdA2RIavb7Oka27OicZ_io
Message-ID: <CAP-5=fX4vh-Y_7MY1++avQPveJhT-+qQu9HiEGDid6M3EfPSkw@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Mark Rutland <mark.rutland@arm.com>
Cc: Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, jremus@linux.ibm.com, rostedt@goodmis.org, 
	jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	catalin.marinas@arm.com, will@kernel.org, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_054014_865253_BF0B2596 
X-CRM114-Status: GOOD (  28.35  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMTcsIDIwMjYgYXQgMToyMuKAr0FNIE1hcmsgUnV0bGFuZCA8bWFyay5ydXRs
YW5kQGFybS5jb20+IHdyb3RlOgo+Cj4gT24gV2VkLCBEZWMgMTYsIDIwMjYgYXQgMDk6NTk6NTJQ
TSAtMDgwMCwgSWFuIFJvZ2VycyB3cm90ZToKPiA+IE9uIFdlZCwgRGVjIDE2LCAyMDI2IGF0IDk6
NTLigK9QTSBCb3Jpc2xhdiBQZXRrb3YgPGJwQGFsaWVuOC5kZT4gd3JvdGU6Cj4gPiA+Cj4gPiA+
IE9uIFdlZCwgRGVjIDE2LCAyMDI2IGF0IDA5OjQ2OjE1UE0gLTA4MDAsIElhbiBSb2dlcnMgd3Jv
dGU6Cj4gPiA+ID4gT3ZlcnZpZXcKPiA+ID4gPiA9PT09PT09PQo+ID4gPgo+ID4gPiBDIERlYyAx
NCBJYW4gUm9nZXJzIFtSRkMgUEFUQ0ggdjQgMDAvMTVdIHVud2luZF91c2VyOiBNaW5pbWFsIERX
QVJGIENGSSB1c2VyLXNwYWNlIHVud2luZGluZwo+ID4gPiBDIERlYyAxNSBJYW4gUm9nZXJzIFtS
RkMgUEFUQ0ggdjUgMDAvMTZdIHVud2luZF91c2VyOiBNaW5pbWFsIERXQVJGIENGSSB1c2VyLXNw
YWNlIHVud2luZGluZwo+ID4gPiBDIERlYyAxNiBJYW4gUm9nZXJzIFtSRkMgUEFUQ0ggdjYgMDAv
MTVdIHVud2luZF91c2VyOiBNaW5pbWFsIERXQVJGIENGSSB1c2VyLXNwYWNlIHVud2luZGluZwo+
ID4gPgo+ID4gPiBTdG9wIHNwYW1taW5nIQo+ID4gPgo+ID4gPiBZb3UncmUgc2VuZGluZyBhIG5l
dyB2ZXJzaW9uIGV2ZXJ5IGRheSEKPiA+Cj4gPiBUaGlzIGZvbGxvd3MgdXAgb24gdG9kYXkncyBT
RnJhbWUgbWVldGluZyBhbmQgd2FzIHJlcXVlc3RlZCBieSB0aG9zZQo+ID4gYXR0ZW5kaW5nLiBJ
J20gaGFwcHkgdG8gZHJvcCB5b3UgZnJvbSBmdXR1cmUgZW1haWxzLgo+Cj4gSWFuLCB0aGF0IHdh
c24ndCBhIHVuaXZlcnNhbCBzZW50aW1lbnQgZnJvbSB0aGUgcGVvcGxlIHByZXNlbnQgaW4gdGhh
dAo+IG1lZXRpbmcuCj4KPiBTdGV2ZW4gaGFkIHNhaWQgdGhhdCBzaW5jZSB5b3UgcGxhbm5lZCB0
byBkZWxldGUgc3R1ZmYsIGl0IHdhcyB3b3J0aAo+IHNlbmRpbmcgYSBuZXcgdmVyc2lvbiB3aXRo
IHRoYXQgZGVsZXRlZCBiZWZvcmUgaGUgd291bGQgcmV2aWV3LiBUaGF0Cj4gZGlkbid0IG5lZWQg
dG8gYmUgKnRvZGF5Ki4KPgo+IEkgcmVxdWVzdGVkIHRoYXQgeW91IHdhaXQgdW50aWwgSmFudWFy
eSwgZ2l2ZW4gdGhhdCBwZW9wbGUgbmVlZGVkIHRpbWUKPiB0byBpbmdlc3QgdGhlIHNlcmllcywg
YW5kIGl0IHdvdWxkIHRyaXZpYWxseSB0YWtlIGRheXMgdG8gZ28gb3ZlciBvbmUKPiB2ZXJzaW9u
IG9mIHRoZSBzZXJpZXMuCj4KPiBHb2luZyBmb3J3YXJkcywgcGxlYXNlIHdhaXQuIFRoaXMgaXMg
b24gbXkgcXVldWUgdG8gbG9vayBhdCBpbiBKYW51YXJ5LgoKSGkgTWFyaywKCldoZW4geW91IGV4
cHJlc3NlZCB0aGlzIGluIHRoZSBtZWV0aW5nIHRoZXJlIHdhcyBnZW5lcmFsIGRpc2FncmVlbWVu
dAp3aXRoIHdoYXQgeW91IHNhaWQgYW5kIHBlb3BsZSBzYWlkIHRoZXknZCBwcmVmZXIgSSBkaWRu
J3Qgd2FpdC4gR2l2ZW4KdGhlIGxpbWl0YXRpb25zIGZvciB5b3VyL2xpbnV4LWFybSBpbnZvbHZl
bWVudCBvbiB0aGlzIHNlcmllcywgSSdtCmhhcHB5IHRvIGRyb3AgdGhvc2UgcGFydHMgb2YgdGhl
IHNlcmllcyBnb2luZyBmb3J3YXJkLCBtYWtpbmcgQVJNCnN1cHBvcnQgYSBmb2xsb3ctdXAgaXRl
bS4gTGV0IG1lIGtub3cuCgpUaGFua3MsCklhbgoKPiBNYXJrLgo+Cj4gPgo+ID4gPiBGcm9tOiBE
b2N1bWVudGF0aW9uL3Byb2Nlc3Mvc3VibWl0dGluZy1wYXRjaGVzLnJzdAo+ID4KPiA+IFlvdSBh
cmUgcXVvdGluZyBndWlkYW5jZSBvbiByZXN1Ym1pdHRpbmcgdGhlIHNhbWUgc2VyaWVzIG9yIHBp
bmdpbmcKPiA+IHJldmlld2VycyBhYm91dCB0aGUgc2FtZSBzZXJpZXMuIFRoaXMgaXNuJ3QgdGhl
IHNhbWUgc2VyaWVzIGFzIG1hZGUKPiA+IGNsZWFyIGluIHRoZSBjb3ZlciBsZXR0ZXIuIEluZGVl
ZCwgeW91ciBxdW90ZSBhYm92ZSBzaG93cyBhIGRpZmZlcmluZwo+ID4gbnVtYmVyIG9mIHBhdGNo
ZXMuIEFueXdheSwgZG9uJ3QgbGV0IHRoZSBjb250ZW50IG9mIGEgc2VyaWVzIG9mCj4gPiBjaGFu
Z2VzIGdldCBpbiB0aGUgd2F5IG9mIHdhbnRpbmcgdG8gc2hvdXQgYXQgc29tZWJvZHkgb24gTEtN
TC4gWW91Cj4gPiBtYXkgd2FudCB0byB3YXRjaCB0aGUgeW91dHViZSB0YWxrcyBmcm9tIExQQyBv
biBBSSBjb2RlIHJldmlldyB3aGVyZQo+ID4gdGhlIGV4cGVjdGF0aW9uIG9mIHNsb3dlciBmZWVk
YmFjayB3YXMgY2FsbGVkIG91dCBhcyBiZWluZwo+ID4gdW5yZWFzb25hYmxlLgo+ID4KPiA+IFRo
YW5rcywKPiA+IElhbgo+ID4KPiA+ID4gRG9uJ3QgZ2V0IGRpc2NvdXJhZ2VkIC0gb3IgaW1wYXRp
ZW50Cj4gPiA+IC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQo+ID4gPgo+ID4g
PiBBZnRlciB5b3UgaGF2ZSBzdWJtaXR0ZWQgeW91ciBjaGFuZ2UsIGJlIHBhdGllbnQgYW5kIHdh
aXQuICBSZXZpZXdlcnMgYXJlCj4gPiA+IGJ1c3kgcGVvcGxlIGFuZCBtYXkgbm90IGdldCB0byB5
b3VyIHBhdGNoIHJpZ2h0IGF3YXkuCj4gPiA+Cj4gPiA+IE9uY2UgdXBvbiBhIHRpbWUsIHBhdGNo
ZXMgdXNlZCB0byBkaXNhcHBlYXIgaW50byB0aGUgdm9pZCB3aXRob3V0IGNvbW1lbnQsCj4gPiA+
IGJ1dCB0aGUgZGV2ZWxvcG1lbnQgcHJvY2VzcyB3b3JrcyBtb3JlIHNtb290aGx5IHRoYW4gdGhh
dCBub3cuICBZb3Ugc2hvdWxkCj4gPiA+IHJlY2VpdmUgY29tbWVudHMgd2l0aGluIGEgd2VlayBv
ciBzbzsgaWYgdGhhdCBkb2VzIG5vdCBoYXBwZW4sIG1ha2Ugc3VyZQo+ID4gPiB0aGF0IHlvdSBo
YXZlIHNlbnQgeW91ciBwYXRjaGVzIHRvIHRoZSByaWdodCBwbGFjZS4gIFdhaXQgZm9yIGEgbWlu
aW11bSBvZgo+ID4gPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIF5eXl5eXl5eXl5eXl5eXl5eXl5eXgo+ID4gPgo+ID4gPiBvbmUgd2VlayBiZWZv
cmUgcmVzdWJtaXR0aW5nIG9yIHBpbmdpbmcgcmV2aWV3ZXJzIC0gcG9zc2libHkgbG9uZ2VyIGR1
cmluZwo+ID4gPiBeXl5eXl5eXgo+ID4gPgo+ID4gPiBidXN5IHRpbWVzIGxpa2UgbWVyZ2Ugd2lu
ZG93cy4KPiA+ID4KPiA+ID4gLS0KPiA+ID4gUmVnYXJkcy9HcnVzcywKPiA+ID4gICAgIEJvcmlz
Lgo+ID4gPgo+ID4gPiBodHRwczovL3Blb3BsZS5rZXJuZWwub3JnL3RnbHgvbm90ZXMtYWJvdXQt
bmV0aXF1ZXR0ZQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNj
dgo=
