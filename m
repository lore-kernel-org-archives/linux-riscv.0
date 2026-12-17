Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702DF606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 06:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YD0Yhrk6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T15kNjlP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=en4ZONYFqMrNKM9xXAmsGlPlSdY6F0G3o/UpLkmvZCI=; b=YD0Yhrk6CosY+tq2i457Hlsv7v
	/BVE25oU1vZgTNlxUAPvfocWy/Mai2Xwl831qkVNw8eMzdrkOhMozby6YUH5bdULlMwAEe053gK9H
	hhhtbaVTndWAl/ImmP7Kay990JxdAqBM4vOCYDLxqJtxMi7YpLnbLQkCVSQCugMl7NAz2k/O0odwh
	oXIHC03Xxk2/gphl16NkiNBkeJxwok45HgNXuvR+WwOX5HYIaaso4RDMOWi/v+Vcxq145WGHgDwom
	bkZydGcfhNRF9NMU9miOTdiTE5e6ElEsP8Y7d2adI2QpolGAx4YoyYIS1NTi6dMQ2wHDyab7FxOwa
	NHnG/m8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4XC-0000000FpSE-0EMD;
	Thu, 17 Dec 2026 06:00:10 +0000
Received: from mail-qt1-x834.google.com ([2607:f8b0:4864:20::834])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4X8-0000000FpRS-2dSo
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 06:00:08 +0000
Received: by mail-qt1-x834.google.com with SMTP id d75a77b69052e-54492d8a988so203171cf.0
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 22:00:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797487204; cv=none;
        d=google.com; s=arc-20260327;
        b=p5sj2OB5dCRnaQQ0DEnskCAUNogMoUnI6kHBfVosvfHj+zBnVgkKpMp3OwHWvAacBQ
         V3cOdPCK4OoGnzG5aRexVjthHAUZRA0OywV19yYx+Fboui0yzItzvQ+S9BiPBsmTjpde
         /fmQL075ZSuBu8m5XuWF6WzxCszNlLU69zs+vHVU4l8dMqyUJjOTOKURz5M9MMBe5+qh
         mT/FZ2aX8p7h7LrCZZr3pEDyP5+0hxVEJ1yPIc/c49pQyQYvm2wBKxe3I33hZ9y8SGRD
         d418KkWD63zREwjCHwHuGGf1943oHIyZ8fS+vTLFhztsQGpQiNc9QKUwU1qlllGSV4cD
         rAJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        fh=B6Ca66VQLWxdCtQCdgRG5A4tLLleaPwuvIsnOsud60E=;
        b=h47UEvB++LWYhM6AW4S3KmHPlWriuK89OQqFQKTONdptEbNVwrr2seIlpOFcxu4lvS
         7UOQoc4FJpyuzEaDHCkbkDGpWUo2ZTpX67fwFcbazCxgoDorXJpccKfyrrdgpSis/0kh
         a/CfBi7y6ni88KBYCe/VxJAgXrn4daA558ajlhDGsuNK8SfL9XTRKupH8IKljW8c4TkU
         ncJpdTtMv4bMXf4Lw9cahB1K723EcvA8cDaRjZp8Sg/cSWYBbmUU34/OOYn75Zv/6zhf
         EGJoW90DdeP+mJqLxUe0lcC0ickGkPKblpdmaxRjgx7Q0k7AAEtif5ULs7Rbsd/iL5F0
         S21w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797487204; x=1798092004; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        b=T15kNjlP+Y0CwMHGaASKmRXf8CUeNGoFfkeezuPLjkIWOWF+eWSc3bPAaRMAG7Odq/
         AeLiYq9jJIOH0BKCiSElrclmZle01JQ632AaWD/IWbaLm4lkIpdDP7da/A0uZ9LCjFsM
         Gepg+DjPcp18+Md4bAllKAb6zOzYbkHASSgRSq7w8GXHqyYtWHtnGTR/XdVzHlcAbe37
         k3SW1KmWKtDBjjA/cg14pRAltb86gXkBth9n4tGPHyb2ae/HQ18CEFziI6z8wf33Zq3v
         hIHcEMtwf0h/v8erws+1FsVTTVNk/Gqh2X0xdr9zdUQT16WRLhLqMW24Q4HWrvLHPQHB
         UVuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487204; x=1798092004;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        b=j2TWjKqDwzJfomNZX8dIxdnQIzCTnBqgsYOk0ACqWSidJTQZ9ZjaBf+sxQM/1fa4ta
         MdFpY8ZjFX5jjvWlW7jtwbLQfHUUfsvha97TNyDgiLqw/o2iE+9tn+/hTD710K9rRpa5
         LG1e2A78puzBiqq09oQlpeVAWxOnl7IgtXx1+FuuDkGrwOb0NGrp7ZjQuAI96iv4sIGa
         kXtUQzdHqfvbCidfyMdkVPjOoGngH79QbdqIxntrXZme81m+0CdWA/8bOi9x6fBKxkdy
         B39fydX5RvbegOvTTkr1iDo7R4iOiMn7T10bcp3fwRlUwAU/7eWTS2I4N4dlaEX7sh3c
         r2tw==
X-Forwarded-Encrypted: i=1; AL+hErE3YsDMHM2XfFLtPBVT/nDtTidPk1kXS1U7jgFnnxql4CfPzrofNyKQYNDn0zZmkSL5rBYbi6DC/yoQ3A==@lists.infradead.org
X-Gm-Message-State: AB4q+uHpstmlPXa2A4BrEYNjBti+isX7m5vXShZs7PpGlPpxKqFQqUiw
	kd2eY1JA0OBV7NIhPOq1uf7/VRB3R17igUsYcE0ecxWL2o8U7VrGS73x7UxNIWaecjlzTa9sG+F
	TrfYAqp4PvpzX+zK0pqABqAWVBW/vQhMLR/iyz4K0
X-Gm-Gg: AZFdTZeA3dKd8kKpGqi2cTCYu3LuQxQS3za/rGKH1DSv6lSnJ12SY4yGYTwmh5dWdvL
	1RAUOdRA4UrTYN07kvtqeskga+VSfkEX2MNLBVxClEMnSYdGiux4nIm5xUOI3gW3li+UC7y7d7L
	lLIKsEg5fyrYIBaimjqQ+f2t9wqXbDNkw7AYMp26v3+g+pQGuv/BKgzh1qRLGEzkWaSRoRde8vM
	m+eenel4b/AQbyCp5OF1i40VtHXHLLH3ActcC71g1QrMrBDJHz+scehdj5QYuIgTEOEUE8dhAI8
	KvQkVwv7S1RUjuC0XzcfamRqLnTr0/AnNAbZasRNOl9XUL4MP9piZSh6H2npPZ2RROd22Co0H+g
	+CKjkDrDxesr8M+TTSSzpjsRSr9L/29oVP9AX/3s6p+RqLDJf8cOIituNAg==
X-Received: by 2002:a05:622a:410a:b0:560:2907:1a61 with SMTP id
 d75a77b69052e-5604af6eecdmr7323851cf.31.1797487203609; Wed, 16 Dec 2026
 22:00:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com> <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
In-Reply-To: <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 21:59:52 -0800
X-Gm-Features: Aa3M54pbfH-qHn3TWg_3psMmlg-B3dGPjeE1zSB75wh8o4wIjuRaQELFJ8zBVEE
Message-ID: <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Borislav Petkov <bp@alien8.de>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org, jpoimboe@kernel.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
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
X-CRM114-CacheID: sfid-20261216_220006_673518_1F4C180F 
X-CRM114-Status: GOOD (  14.07  )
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

T24gV2VkLCBEZWMgMTYsIDIwMjYgYXQgOTo1MuKAr1BNIEJvcmlzbGF2IFBldGtvdiA8YnBAYWxp
ZW44LmRlPiB3cm90ZToKPgo+IE9uIFdlZCwgRGVjIDE2LCAyMDI2IGF0IDA5OjQ2OjE1UE0gLTA4
MDAsIElhbiBSb2dlcnMgd3JvdGU6Cj4gPiBPdmVydmlldwo+ID4gPT09PT09PT0KPgo+IEMgRGVj
IDE0IElhbiBSb2dlcnMgW1JGQyBQQVRDSCB2NCAwMC8xNV0gdW53aW5kX3VzZXI6IE1pbmltYWwg
RFdBUkYgQ0ZJIHVzZXItc3BhY2UgdW53aW5kaW5nCj4gQyBEZWMgMTUgSWFuIFJvZ2VycyBbUkZD
IFBBVENIIHY1IDAwLzE2XSB1bndpbmRfdXNlcjogTWluaW1hbCBEV0FSRiBDRkkgdXNlci1zcGFj
ZSB1bndpbmRpbmcKPiBDIERlYyAxNiBJYW4gUm9nZXJzIFtSRkMgUEFUQ0ggdjYgMDAvMTVdIHVu
d2luZF91c2VyOiBNaW5pbWFsIERXQVJGIENGSSB1c2VyLXNwYWNlIHVud2luZGluZwo+Cj4gU3Rv
cCBzcGFtbWluZyEKPgo+IFlvdSdyZSBzZW5kaW5nIGEgbmV3IHZlcnNpb24gZXZlcnkgZGF5IQoK
VGhpcyBmb2xsb3dzIHVwIG9uIHRvZGF5J3MgU0ZyYW1lIG1lZXRpbmcgYW5kIHdhcyByZXF1ZXN0
ZWQgYnkgdGhvc2UKYXR0ZW5kaW5nLiBJJ20gaGFwcHkgdG8gZHJvcCB5b3UgZnJvbSBmdXR1cmUg
ZW1haWxzLgoKPiBGcm9tOiBEb2N1bWVudGF0aW9uL3Byb2Nlc3Mvc3VibWl0dGluZy1wYXRjaGVz
LnJzdAoKWW91IGFyZSBxdW90aW5nIGd1aWRhbmNlIG9uIHJlc3VibWl0dGluZyB0aGUgc2FtZSBz
ZXJpZXMgb3IgcGluZ2luZwpyZXZpZXdlcnMgYWJvdXQgdGhlIHNhbWUgc2VyaWVzLiBUaGlzIGlz
bid0IHRoZSBzYW1lIHNlcmllcyBhcyBtYWRlCmNsZWFyIGluIHRoZSBjb3ZlciBsZXR0ZXIuIElu
ZGVlZCwgeW91ciBxdW90ZSBhYm92ZSBzaG93cyBhIGRpZmZlcmluZwpudW1iZXIgb2YgcGF0Y2hl
cy4gQW55d2F5LCBkb24ndCBsZXQgdGhlIGNvbnRlbnQgb2YgYSBzZXJpZXMgb2YKY2hhbmdlcyBn
ZXQgaW4gdGhlIHdheSBvZiB3YW50aW5nIHRvIHNob3V0IGF0IHNvbWVib2R5IG9uIExLTUwuIFlv
dQptYXkgd2FudCB0byB3YXRjaCB0aGUgeW91dHViZSB0YWxrcyBmcm9tIExQQyBvbiBBSSBjb2Rl
IHJldmlldyB3aGVyZQp0aGUgZXhwZWN0YXRpb24gb2Ygc2xvd2VyIGZlZWRiYWNrIHdhcyBjYWxs
ZWQgb3V0IGFzIGJlaW5nCnVucmVhc29uYWJsZS4KClRoYW5rcywKSWFuCgo+IERvbid0IGdldCBk
aXNjb3VyYWdlZCAtIG9yIGltcGF0aWVudAo+IC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLQo+Cj4gQWZ0ZXIgeW91IGhhdmUgc3VibWl0dGVkIHlvdXIgY2hhbmdlLCBiZSBwYXRp
ZW50IGFuZCB3YWl0LiAgUmV2aWV3ZXJzIGFyZQo+IGJ1c3kgcGVvcGxlIGFuZCBtYXkgbm90IGdl
dCB0byB5b3VyIHBhdGNoIHJpZ2h0IGF3YXkuCj4KPiBPbmNlIHVwb24gYSB0aW1lLCBwYXRjaGVz
IHVzZWQgdG8gZGlzYXBwZWFyIGludG8gdGhlIHZvaWQgd2l0aG91dCBjb21tZW50LAo+IGJ1dCB0
aGUgZGV2ZWxvcG1lbnQgcHJvY2VzcyB3b3JrcyBtb3JlIHNtb290aGx5IHRoYW4gdGhhdCBub3cu
ICBZb3Ugc2hvdWxkCj4gcmVjZWl2ZSBjb21tZW50cyB3aXRoaW4gYSB3ZWVrIG9yIHNvOyBpZiB0
aGF0IGRvZXMgbm90IGhhcHBlbiwgbWFrZSBzdXJlCj4gdGhhdCB5b3UgaGF2ZSBzZW50IHlvdXIg
cGF0Y2hlcyB0byB0aGUgcmlnaHQgcGxhY2UuICBXYWl0IGZvciBhIG1pbmltdW0gb2YKPiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIF5eXl5eXl5e
Xl5eXl5eXl5eXl5eXgo+Cj4gb25lIHdlZWsgYmVmb3JlIHJlc3VibWl0dGluZyBvciBwaW5naW5n
IHJldmlld2VycyAtIHBvc3NpYmx5IGxvbmdlciBkdXJpbmcKPiBeXl5eXl5eXgo+Cj4gYnVzeSB0
aW1lcyBsaWtlIG1lcmdlIHdpbmRvd3MuCj4KPiAtLQo+IFJlZ2FyZHMvR3J1c3MsCj4gICAgIEJv
cmlzLgo+Cj4gaHR0cHM6Ly9wZW9wbGUua2VybmVsLm9yZy90Z2x4L25vdGVzLWFib3V0LW5ldGlx
dWV0dGUKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxp
bnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
