Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED03F606A31C
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 06:57:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YJnWGezl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=YWczOBeH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+0mqSt89fwG/YZG5Xlq48q/vpsL19nwBy3FWqub6TXs=; b=YJnWGezlj6l17n8D51cWFZ8zLE
	5fmImf80E6ErJDBasu3M4pqW8WeF6S6V331s+ClNi3gVAaTD54WsGqmjqjTwYekOIc1QaW+uKnJRU
	ndpFdQ5hX6hvncpBOCq1qwBK73FzfN2Y7F7QIsvvWQtOz60ymuDVNPHW9Pfo9RGdBlacEsPrL4mMp
	b6hd4sQ7/bMIyKpPNMBdTR1yUDjq3Eow39/Ea7vjR8FjPVP84gw7pX6tJtyRjEJTKt7WtIIclIW0b
	fAyE9vMe2yyY9HSXo6BYIhdUqPF80sUouKtqckcWxzl5ya9EAihXgnActScO5L/hcF56KUUOEshJ+
	uHYZj8gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvJt-00000003Tqr-3XGW;
	Mon, 30 Nov 2026 06:57:01 +0000
Received: from mail-ot1-x335.google.com ([2607:f8b0:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvJp-00000003Tpt-0EL3
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 06:57:00 +0000
Received: by mail-ot1-x335.google.com with SMTP id 46e09a7af769-843b6f8e2c7so9386988a34.1
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 22:56:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796021815; cv=none;
        d=google.com; s=arc-20260327;
        b=bRUCkl0mlJo3e0ecwoy+fv4lNLSWK96d0pCdkpSFSdIm9DlrIYtDwnuk+n3EkulN1L
         VWQUyhTT3QiiWdNdZYB39Q3vm5jk+FDsQpLrH4t3yP72awuE1UUWR5nZ73874v/wtpfZ
         kzUJsTjxGTFFiLlORQO4I+/nq9Aff2SwIXy0SYcR//c0tlYrFR/0bGdxpTovhGfegKgm
         0nrhmEZ+M/laC3HvkcWwMndoeJ1w5FU9OQXIS7fsGUSNpMpTv1dJpfEI/kgMazfFmcSS
         picFgfOsiF0CFgMnvza3IYG6dEl1INBacu6mpAvS2fPQ6G/T+psWdTxyoJ8tktu7Xs2j
         aYMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZKDzT2VGW/6wMfCFye2BqT0W1v7iiUGk3Q0UHW1aM1A=;
        fh=idoHx9T42xg/KmU0jmYuJsW+5gsEwJ6Xruq15/Uyceg=;
        b=TshLXDaVYn6WePpyZisqgt5cGr4wC9SrBGI4cEEiHibz//kwVBV1Kz6eDgSyA46Jys
         BGWGV7s3fK+OnJv5NTp8aw6sL6ytN8f4QI5/8lBCSHd2/Mc5aREuq27VHvmV9imLsQmy
         JdsT85CU4FPOpnX8HXyqd+YwVV/5tDdAEaQYVR7Ctf/mY+6esTI7sUXyU25trqhcXrKs
         MBJ8Lhd1tF3HZToaIUbucZpbJwVYGvMZ9IPtMyGeecWTfUypLdjFlDcFDTXFsJl9svL1
         ioQ9Cu5dkq7jSoxhMgxIsegRWcPeG39uwfYLLJaDYoCMyInN2tHWWIlcJLLWyfWLXeNj
         ON1Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796021815; x=1796626615; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZKDzT2VGW/6wMfCFye2BqT0W1v7iiUGk3Q0UHW1aM1A=;
        b=YWczOBeHLmgiFdXsqGQ9dq12wLvhx+DTU1IIH8+koTSnEyDUj5GbT8rs6/R3c2e2A5
         0j6AdP3HcEiSL4MSphs7KIEZ8Rjpt6VjTt6Mwkn/XQTvM6VeP4vfhJanOxOQtVRvnfbp
         OZK3WIdKcXbO+GiAUgvLFA0W9ZreguOIs9DMRN8ROhC2TcJshH4GXR5MVd5czH35azXN
         G5ZQ5F9Hk2uSemUw4WEie0KJnBFd9k2cM5or05wktdzpe4B5cFRYMrKlTnqG/17T5WPy
         uPqLR2T7Rer5bsx9unMQFSf+v9JGrnbd8ZaZVi8cSApeFqd8PdYbAtng/s6V19D4rvIO
         C4+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021815; x=1796626615;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZKDzT2VGW/6wMfCFye2BqT0W1v7iiUGk3Q0UHW1aM1A=;
        b=Qs+0krn6ZudsXUfxry05YC3BYzeCU+r9dQRS6gXKK0wKpGAWzr01Rm50qePPRqW/P6
         kSzrVRfQzNMOcUktYbEcmYxBM2GTN1kaJBECexiAaVRF61BGlCJufOBDqBSprqMhZl4H
         Z49+EK83FG8UJ/wvQDFA84wMoGuEfgvOt59+o6+DFFaH+5+Lw9yZSyRlyBxj1HbyCFM1
         SU8Z2nlruKaXCxHk//rcJP6ugB7CRhg3q7+9LBi7+Je3tmhIoa2h9378UIizwD5HSxV4
         TeBXNTMPTM9YzGaBANXKT598jK/qfIHhT7QXO3xI+OXjo0yawCuq8z6f5Cksckjoxnd0
         HWnA==
X-Forwarded-Encrypted: i=1; AL+hErHyZE9xvMiE/TaX+fgrNmLSU3bp/fuhao8274fw8ZoJi79SJ7IdpOHZR6ku5cyTey67KFuagZryIkCSHA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8eDFkp3dVLEahWU2knMrMc3Y3saehAP8N/FihRLvB0RtGKPPTs
	luSQ+isW8S9i+E5+tR+6/l6Vvrh/tdtweoRFRlPGUfrbxwAdOKBG6NPLqDDkdAZ5vIJaov8cm0j
	PR9GTJkU7hv217QUri6XB0rGkdrME7zuRFF30ffy9Vg==
X-Gm-Gg: AZFdTZcsdI3gTF0JiMlHikTJhEtzJiAe7W6VLuUqdIUNa7aMlQPe6IgEU9HVIBIsTvJ
	0Xsb8feboMNkjg6tboKleG6/Y+SotuVrzYeK+UIdNIz9R5GFFwu8yZPKfygiYMpmZGKcpJK/EgO
	e3bgzICeyDbhHXFezpYkMQoA/42oRfIfIOwrXo2xd9Rrk2/zceteXasOv/xDGTM3xCM8Gnd/l59
	8V2vt8mvOSXKIDJMdEDbURmrtggOypTtH8h5wf0VNV/oLhYzbmh+9DKFrSOeN0hgR247Anhsygw
	vuN7k/tBW5NmMUqLhdhqmzu/kXQmQ+QTsq/nLdP3QSvse6digvO3eyzgAGoQ+ETvnX1KX7vRMTG
	P6vpa1mMe9NNu3nVMkl8iJiOvx37lCSdrpH9J3qJgGLg=
X-Received: by 2002:a05:6830:2b11:b0:862:a48e:24e1 with SMTP id
 46e09a7af769-863159e0b2emr31696005a34.17.1796021814725; Sun, 29 Nov 2026
 22:56:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130022929.71748-1-cuiyunhui@bytedance.com> <0c2c448b-0726-4ea5-b772-70646d8b51c9@huawei.com>
In-Reply-To: <0c2c448b-0726-4ea5-b772-70646d8b51c9@huawei.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 30 Nov 2026 14:56:43 +0800
X-Gm-Features: Aa3M54obQp_U2UsdgYDIe_2iEx-tI5qYZVCcRNBwfWVIIYS16lsNHrBr34E85OI
Message-ID: <CAEEQ3wkhVy1Zo5pW_JMi7tC+CJ0dzwe+v_DscZNVToyybE+rRA@mail.gmail.com>
Subject: Re: [External] Re: [RFC PATCH 00/13] resctrl: Introduce a framework
 for logical control IDs
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: tony.luck@intel.com, reinette.chatre@intel.com, ben.horgan@arm.com, 
	Dave.Martin@arm.com, james.morse@arm.com, babu.moger@amd.com, 
	fustini@kernel.org, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, 
	dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com, 
	shuah@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, x86@kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kselftest@vger.kernel.org, kunit-dev@googlegroups.com, 
	linux-doc@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_225657_414961_C912A692 
X-CRM114-Status: GOOD (  31.59  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSmluamllLAoKT24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMjoxNeKAr1BNIEppbmppZSBSdWFu
IDxydWFuamluamllQGh1YXdlaS5jb20+IHdyb3RlOgo+Cj4KPgo+IOWcqCAyMDI2LzExLzMwIDEw
OjI5LCBZdW5odWkgQ3VpIOWGmemBkzoKPiA+IFNvbWUgcmVzb3VyY2UgY29udHJvbGxlcnMgY2Fu
IGFjY2VwdCBhIHdpZGVyIHJlcXVlc3QtSUQgbmFtZXNwYWNlIHRoYW4KPiA+IHRoZSBudW1iZXIg
b2YgY29uZmlndXJhdGlvbiBlbnRyaWVzIHRoZXkgcHJvdmlkZS4gQXJtIE1QQU0gUEFSVElECj4g
PiBuYXJyb3dpbmcgaXMgb25lIGV4YW1wbGU6IHJlcXVlc3RzIGNhcnJ5IGEgUEFSVElELCB3aGls
ZSBhbiBNU0MgbWFwcyBpdAo+ID4gdG8gYSBzbWFsbGVyIGludGVybmFsIFBBUlRJRCB0YWJsZS4g
QSBmdXR1cmUgUklTQy1WIENCUVJJIGJhY2tlbmQgaXMKPgo+IFdlIGhhdmUgYmVlbiB3b3JraW5n
IG9uIG5hcnJvdyBwYXJ0aWQgIGZvciBhIGxvbmcgdGltZS4gQ291bGQgeW91IHBsZWFzZQo+IGRy
b3AgdGhlIHBhdGNoZXMgcmVsYXRlZCB0byBNUEFNIG5hcnJvdyBwYXJ0aWQ/Cj4KPiBMaW5rOgo+
IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MTAyMDEzNDIzOS4zOTIxMzc3LTEtcnVh
bmppbmppZUBodWF3ZWkuY29tLwoKVGhhbmtzIGZvciBwb2ludGluZyBtZSB0byB0aGUgdjEwIHNl
cmllcy4KClRoaXMgUkZDIGZvY3VzZXMgb24gdGhlIGdlbmVyaWMgcmVzY3RybCBsb2dpY2FsLWNv
bnRyb2wtSUQgZnJhbWV3b3JrLgpJdCBpcyBub3QgaW50ZW5kZWQgdG8gbW9kaWZ5IG9yIGV4dGVu
ZCBNUEFNJ3MgTmFycm93LVBBUlRJRApmdW5jdGlvbmFsaXR5IGl0c2VsZi4KClRoZSBpZGVhIGlz
IGZvciBnZW5lcmljIHJlc2N0cmwgdG8gcHJvdmlkZSBhIGNvbW1vbiBsaWZlY3ljbGUsIHdpdGgK
ZWFjaCBhcmNoaXRlY3R1cmUgYmFja2VuZCBpbnRlZ3JhdGluZyBhY2NvcmRpbmcgdG8gaXRzIGhh
cmR3YXJlIG1vZGVsOgp4ODYgcmV0YWlucyBpdHMgZGlyZWN0LWluZGV4IGJlaGF2aW9yLCBNUEFN
IGltcGxlbWVudHMgdGhlCm1hcHBlZC1jb250cm9sbGVyIGludGVyZmFjZXMsIGFuZCBhIGZ1dHVy
ZSBSSVNDLVYgQ0JRUkkgYmFja2VuZCBjYW4KdXNlIHRoZSBzYW1lIGZyYW1ld29yay4KClRoZSBj
dXJyZW50IHNlcmllcyBpcyBiYXNlZCBvbiBuZXh0LTIwMjYxMTI3LCB3aGljaCBkb2VzIG5vdCBp
bmNsdWRlCnRoZSB2MTAgcGF0Y2hlcywgc28gdGhlIE1QQU0gYmFja2VuZCBjaGFuZ2VzIGFyZSBp
bXBsZW1lbnRlZCBhZ2FpbnN0CnRoZSBjdXJyZW50IGNvZGUuIEluIGEgc3Vic2VxdWVudCByZXZp
c2lvbiwgZXZlbiBpZiB2MTAgaGFzIG5vdCBiZWVuCm1lcmdlZCwgSSBjYW4gdXNlIGl0IGFzIHRo
ZSBiYXNlIGZvciB0aGUgTVBBTSBwYXJ0IGFuZCByZWJhc2UgdGhpcwpzZXJpZXMgb24gdG9wIG9m
IGl0LgoKVGhhbmtzLApZdW5odWkKCj4KPgo+ID4gZXhwZWN0ZWQgdG8gbmVlZCBhIHNpbWlsYXIg
bWFwcGluZyBmcm9tIHJlcXVlc3QgUkNJRHMgdG8gY29udHJvbGxlci1sb2NhbAo+ID4gZW50cmll
cy4gUmVzY3RybCBjdXJyZW50bHkgdXNlcyBvbmUgSUQgYm90aCB0byBpZGVudGlmeSBhIGNvbnRy
b2wgZ3JvdXAKPiA+IGFuZCB0byBzZWxlY3QgaXRzIGhhcmR3YXJlIGVudHJ5LCBzbyB0aGUgc21h
bGxlc3QgdGFibGUgbGltaXRzIHRoZSBudW1iZXIKPiA+IG9mIGdyb3VwcyBleHBvc2VkIHRvIHVz
ZXIgc3BhY2UuCj4gPgo+ID4gVGhlIGZyYW1ld29yayB1c2VzIGEgbG9naWNhbCBjb250cm9sIElE
IGluIGdlbmVyaWMgcmVzY3RybCB3aGlsZSBlYWNoCj4gPiBhcmNoaXRlY3R1cmUgc2VsZWN0cyBh
IGhhcmR3YXJlIGVudHJ5IGFjY29yZGluZyB0byBpdHMgb3duIG1vZGVsOgo+ID4KPiA+ICAgICAg
ICAgICAgICAgICAgICAgICAgICBnZW5lcmljIHJlc2N0cmwKPiA+ICAgICAgICAgICAgICAgICAg
ICAgICAgIGxvZ2ljYWwgY29udHJvbCBJRAo+ID4gICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICB8Cj4gPiAgICAgICAgICAgICAgKy0tLS0tLS0tLS0tLS0tLS0tLSstLS0tLS0tLS0tLS0t
LS0tLS0rCj4gPiAgICAgICAgICAgICAgfCAgICAgICAgICAgICAgICAgIHwgICAgICAgICAgICAg
ICAgICB8Cj4gPiAgICAgICAgICAgICB4ODYgICAgICAgICAgICAgYXJtNjQgTVBBTSAgICAgICBS
SVNDLVYgQ0JRUkkKPiA+ICAgICAgICAgZGlyZWN0IGluZGV4ICAgICAgICBNU0MgbWFwcGluZyAg
ICAgbWFwcGluZyAocHJvcG9zZWQpCj4gPiAgICAgICAgICAgICAgfCAgICAgICAgICAgICAgICAg
IHwgICAgICAgICAgICAgICAgICB8Cj4gPiAgICAgICAgaGFyZHdhcmUgZW50cnkgICAgIGludGVy
bmFsIFBBUlRJRCAgICBjb250cm9sbGVyIGVudHJ5Cj4gPgo+ID4gV2l0aG91dCBjb250cm9sbGVy
LWxvY2FsIHJlcXVlc3QtSUQgbWFwcGluZywgdGhlIHNhbWUgcmVxdWVzdCBJRCBkaXJlY3RseQo+
ID4gaW5kZXhlcyBldmVyeSBjb250cm9sbGVyLiBJZiBnMSBjb25maWd1cmVzIG9ubHkgQSBhbmQg
ZzIgb25seSBCLCBnMQo+ID4gY2Fubm90IHNlbGVjdCBpdHMgcHJpdmF0ZSBlbnRyeSBpbiBBIGFu
ZCBCJ3Mgcm9vdCBlbnRyeSB3aGlsZSBnMiBtYWtlcwo+ID4gdGhlIG9wcG9zaXRlIHNlbGVjdGlv
bi4gRWFjaCBncm91cCB0aGVyZWZvcmUgY29uc3VtZXMgYW4gZW50cnkgaW4gYm90aAo+ID4gY29u
dHJvbGxlcnMuIENvbnRyb2xsZXItbG9jYWwgbWFwcGluZyBtYWtlcyB0aGVzZSBzZWxlY3Rpb25z
IGluZGVwZW5kZW50LAo+ID4gc28gQSBuZWVkcyBlbnRyaWVzIG9ubHkgZm9yIHRoZSByb290IGdy
b3VwIGFuZCBnMSB3aGlsZSBCIG5lZWRzIG9ubHkgdGhlCj4gPiByb290IGdyb3VwIGFuZCBnMi4K
PiA+Cj4gPiBUaGlzIHNlcmllcyBnaXZlcyBjb250cm9sIGdyb3VwcyBsb2dpY2FsIElEcy4gQSBu
ZXcgZ3JvdXAgaW5pdGlhbGx5Cj4gPiBzZWxlY3RzIHRoZSByb290IHBvbGljeSBhbmQgY29uc3Vt
ZXMgbm8gcHJpdmF0ZSBlbnRyeSBvbiBhIG5hcnJvd2luZwo+ID4gY29udHJvbGxlci4gSXRzIGZp
cnN0IGV4cGxpY2l0IHBvbGljeSB3cml0ZSBhbGxvY2F0ZXMgYW5kIHByb2dyYW1zIGFuCj4gPiBl
bnRyeSBvbmx5IG9uIHRoZSBhZmZlY3RlZCBjb250cm9sbGVycywgdGhlbiBwdWJsaXNoZXMgdGhl
Cj4gPiByZXF1ZXN0LXRvLWludGVybmFsIElEIG1hcHBpbmcuIENvbnRyb2xsZXJzIHRoYXQgaGF2
ZSBub3QgYmVlbiBjb25maWd1cmVkCj4gPiBjb250aW51ZSB0byBmb2xsb3cgdGhlIHJvb3QgcG9s
aWN5LiBBIHNhbWUtdmFsdWUgd3JpdGUgc3RpbGwgY3JlYXRlcyBhCj4gPiBwcml2YXRlIHBvbGlj
eSwgc28gYSBsYXRlciByb290IHVwZGF0ZSBkb2VzIG5vdCBjaGFuZ2UgaXQuCj4gPgo+ID4gRW50
cnkgcmVzZXJ2YXRpb24gaXMgY29tcGxldGVkIGJlZm9yZSBhIG11bHRpLWNvbnRyb2xsZXIgcG9s
aWN5IHVwZGF0ZQo+ID4gYW5kIG1hcHBpbmcgY2hhbmdlcyBhcmUgcHVibGlzaGVkIG9ubHkgYWZ0
ZXIgdGhlIGVudHJpZXMgYXJlIHByb2dyYW1tZWQuCj4gPiBHcm91cCByZW1vdmFsIG1hcHMgcmVx
dWVzdHMgYmFjayB0byB0aGUgcm9vdCBlbnRyeSBiZWZvcmUgYW4gaW50ZXJuYWwKPiA+IGVudHJ5
IG9yIGxvZ2ljYWwgSUQgY2FuIGJlIHJldXNlZC4gQ0RQIGtlZXBzIHNlcGFyYXRlIGRhdGEgYW5k
IGNvZGUgcm9vdAo+ID4gZW50cmllcyBzbyB0aGUgZGVmYXVsdCBwb2xpY2llcyByZW1haW4gZGlz
dGluY3QuCj4gPgo+ID4gSWRlbnRpdHktbWFwcGVkIGFyY2hpdGVjdHVyZXMgcmV0YWluIHRoZWly
IGN1cnJlbnQgYmVoYXZpb3IsIGFuZCBJL08KPiA+IGFsbG9jYXRpb24gY29udGludWVzIHRvIGFk
ZHJlc3MgYSBoYXJkd2FyZSBlbnRyeSBkaXJlY3RseS4gVGhlIGdlbmVyaWMKPiA+IGZyYW1ld29y
ayBzdXBwb3J0cyBib3RoIGRpcmVjdC1pbmRleCBhbmQgbWFwcGVkIGNvbnRyb2xsZXJzLiBUaGUg
UklTQy1WCj4gPiBiYWNrZW5kIGl0c2VsZiBpcyBvdXRzaWRlIHRoaXMgc2VyaWVzLgo+ID4KPiA+
IEJhc2U6IG5leHQtMjAyNjExMjcKPiA+Cj4gPiBZdW5odWkgQ3VpICgxMyk6Cj4gPiAgIHJlc2N0
cmw6IEludHJvZHVjZSBpbnRlcmZhY2VzIGZvciBsb2dpY2FsIGNvbnRyb2wgSURzCj4gPiAgIHJl
c2N0cmw6IEFkZCBwcmVwYXJlLCBjb21taXQgYW5kIGFib3J0IGhvb2tzIGZvciBjb250cm9sIHVw
ZGF0ZXMKPiA+ICAgcmVzY3RybDogQWRkIGEgcmVsZWFzZSBob29rIGJlZm9yZSBsb2dpY2FsIGNv
bnRyb2wgSUQgcmV1c2UKPiA+ICAgYXJtX21wYW06IFJlY29yZCBQQVJUSUQgbmFycm93aW5nIGNh
cGFjaXR5IHBlciBNU0MKPiA+ICAgYXJtX21wYW06IFNlbGVjdCBQQVJUSUQgbmFycm93aW5nIHBl
ciBjb21wb25lbnQKPiA+ICAgYXJtX21wYW06IEFkZCBhbiBpbnRlcm5hbCBQQVJUSUQgYWxsb2Nh
dG9yCj4gPiAgIGFybV9tcGFtOiBBZGQgcmVxdWVzdC10by1pbnRlcm5hbCBQQVJUSUQgbWFwcGlu
Zwo+ID4gICBhcm1fbXBhbTogQXBwbHkgUEFSVElEIG5hcnJvd2luZyB0byByZXNjdHJsIGNvbnRy
b2wgZ3JvdXBzCj4gPiAgIGFybV9tcGFtOiBTZXBhcmF0ZSByZXF1ZXN0IGFuZCBpbnRlcm5hbCBQ
QVJUSUQgbGltaXRzCj4gPiAgIGFybV9tcGFtOiBNYXAgQ0RQIGRhdGEgYW5kIGNvZGUgZGVmYXVs
dHMgc2VwYXJhdGVseQo+ID4gICBhcm1fbXBhbTogQWRkIGt1bml0IHRlc3RzIGZvciBQQVJUSUQg
bmFycm93aW5nCj4gPiAgIHNlbGZ0ZXN0cy9yZXNjdHJsOiBBZGQgYSB0ZXN0IGZvciBjb250cm9s
IElEIGFsbG9jYXRpb24gYW5kIHJldXNlCj4gPiAgIGRvY3MvcmVzY3RybDogRG9jdW1lbnQgbG9n
aWNhbCBjb250cm9sIElEcyBhbmQgaGFyZHdhcmUgZW50cmllcwo+ID4KPiA+ICBEb2N1bWVudGF0
aW9uL2ZpbGVzeXN0ZW1zL3Jlc2N0cmwucnN0ICAgICAgICAgfCAgODggKysKPiA+ICBhcmNoL3g4
Ni9rZXJuZWwvY3B1L3Jlc2N0cmwvY3RybG1vbmRhdGEuYyAgICAgfCAgMzggKy0KPiA+ICBkcml2
ZXJzL3Jlc2N0cmwvbXBhbV9kZXZpY2VzLmMgICAgICAgICAgICAgICAgfCA4NTcgKysrKysrKysr
KysrKysrKystCj4gPiAgZHJpdmVycy9yZXNjdHJsL21wYW1faW50ZXJuYWwuaCAgICAgICAgICAg
ICAgIHwgIDI1ICstCj4gPiAgZHJpdmVycy9yZXNjdHJsL21wYW1fcmVzY3RybC5jICAgICAgICAg
ICAgICAgIHwgMjg4ICsrKysrLQo+ID4gIGRyaXZlcnMvcmVzY3RybC90ZXN0X21wYW1fZGV2aWNl
cy5jICAgICAgICAgICB8IDYxOSArKysrKysrKysrKystCj4gPiAgZHJpdmVycy9yZXNjdHJsL3Rl
c3RfbXBhbV9yZXNjdHJsLmMgICAgICAgICAgIHwgMTcyICsrKysKPiA+ICBmcy9yZXNjdHJsL2N0
cmxtb25kYXRhLmMgICAgICAgICAgICAgICAgICAgICAgfCAgMjggKy0KPiA+ICBmcy9yZXNjdHJs
L3JkdGdyb3VwLmMgICAgICAgICAgICAgICAgICAgICAgICAgfCAgMTggKy0KPiA+ICBpbmNsdWRl
L2xpbnV4L3Jlc2N0cmwuaCAgICAgICAgICAgICAgICAgICAgICAgfCAgMTcgKy0KPiA+ICAuLi4v
dGVzdGluZy9zZWxmdGVzdHMvcmVzY3RybC9jdHJsX2lkX3Rlc3QuYyAgfCAzODAgKysrKysrKysK
PiA+ICB0b29scy90ZXN0aW5nL3NlbGZ0ZXN0cy9yZXNjdHJsL3Jlc2N0cmwuaCAgICAgfCAgIDEg
Kwo+ID4gIC4uLi90ZXN0aW5nL3NlbGZ0ZXN0cy9yZXNjdHJsL3Jlc2N0cmxfdGVzdHMuYyB8ICAg
MSArCj4gPiAgMTMgZmlsZXMgY2hhbmdlZCwgMjQ3MCBpbnNlcnRpb25zKCspLCA2MiBkZWxldGlv
bnMoLSkKPiA+ICBjcmVhdGUgbW9kZSAxMDA2NDQgdG9vbHMvdGVzdGluZy9zZWxmdGVzdHMvcmVz
Y3RybC9jdHJsX2lkX3Rlc3QuYwo+ID4KPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1yaXNjdgo=
