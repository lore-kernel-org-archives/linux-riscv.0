Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65AD4606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 14:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=phSlZmak;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=h4VOPSIe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=chDqQSpWPstv9WpCxcWUxF4OvE83qPt6Rnr72KSWaxY=; b=phSlZmakDSAjdq0EVyqeB35YcD
	2HAiLv4CIT7MgEHBK5rPsWgpKMEAG2VXPCNJX3ddb+deAD/mxN6nOocwiY3/SdNSbSI9KvMIZIIcY
	l3LPg/1Nuk2VhWRn0TLLipQTswCMQX/lRFz9aSGTU2up+Ze6l3Tbrc7PitDjkJVSzONdZm/DVLKPa
	V219AQmKNBuJMhACX9Ccu4Nmt9r8qKzrvs8wCM96c4z6xjHsS4bH//uFUzlVpY3t/3q1xCLe7fID1
	hudaIDoiMnc3JE5C9TWnfJKr0AYg7RBnWc+GmABktMuOBtMW2ABCh3pZb/CsKwYuulCcp6C0zX/eh
	cpLCpQMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7O1-0000000ErF6-2NHo;
	Thu, 03 Dec 2026 14:02:15 +0000
Received: from mail-oo1-xc2e.google.com ([2607:f8b0:4864:20::c2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7Nx-0000000ErDk-2nvt
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 14:02:11 +0000
Received: by mail-oo1-xc2e.google.com with SMTP id 006d021491bc7-702fd86d674so9857489eaf.2
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 06:02:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796306528; cv=none;
        d=google.com; s=arc-20260327;
        b=KKtTDykG/n1EjSBSXtebmI8WjnLVZlLDtUxWc/PrHNb1EXmCZTk+K2XbvZtjzicUz8
         I6dIlUJAzmsVy6Evua49ewlvBUz627Rz4lr/lN6vW1oVswCKslxFsU4OJav2gM3mRF1v
         t5WDdVlRx0Ee2CbeCPEoOu1N46GIOM2IcwE1RmD0q7FrOPz2YJOqHstGBw+Fo6SlftRB
         9D94LbBfTnUA5/6JgWjNHuHkjiS1IX+YO8+EMGouIGI6Y/CVWSKHml2ANfbPa8a+JW41
         J9DmYBY44cgdzOR0taVvD9lIfW5QpVgZ3iRRiQh5y6PY9wgWrxqJJSb8vGsP6eAgvEya
         c9jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rThg5+plYnlofF2L9/fRN3Le81p7CX5a7hIQrxZxdmI=;
        fh=SWN5FEg57JtKLZaIch9OnaWHICEN5egbluAXQYuNaNE=;
        b=YHf96zIlVcGhvUHTtU9/X7amAR2IActUY7RA2ScgZi77vE83cO0YrkVY1cdjIYc7hY
         iiAN4vJV6Ui7JFTNa/HlP0MIKZJwbRJsmhe6OWrdm9B7d5pQ2w1BTjzzM7HD0vr0f2sz
         1AG+qXLG4Vtcy26IIYSR2F6X+jM3NuSfVyKaiokWzZHlCE1ZHrSGhxrtwiLvEU1TIXR2
         lQ9Br2Li6xW4X9M3Mm7BfRMT4gp4bZA/by96Bj1Q2NCmUSmVJunhe3lVsYo4w7luEjK+
         spREzkwFxdrPIyf72zDVXaq3l/d87mPcMd8akDjVf8eS+GZAH8LZfNEcjEGEOBTYvAzf
         fdCA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306528; x=1796911328; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rThg5+plYnlofF2L9/fRN3Le81p7CX5a7hIQrxZxdmI=;
        b=h4VOPSIe/JI6tfdAu+huT0rH/J97cRXTaME/oEUldM6+mWike11YggizWAwxkhW27y
         8jN/GraQLGvYC8uX0QzQUrSQTGaMYFYNQmGKjX2imIAwmZvBz7hGfwiWtx0rdbsa53pf
         tFrC8j6YtDtMIlmCBPgSDls1ra3pJKY8bxBTu0urYWnINXGJzaTObAl7MAhv3Xp4t7ur
         UpjW/DPMtmqLz/oMvNkO2g5J6X3mdSjCaoerfrdPO/lKg1moHoIfYqzYpOUHfxfor6ph
         /6Lt87m/UikMnQyud6OnavwFwFIp89STPKM4bIjltZwqPSi71Kc/nbrktXpF0E7UyjgP
         a65w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306528; x=1796911328;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rThg5+plYnlofF2L9/fRN3Le81p7CX5a7hIQrxZxdmI=;
        b=LbC2LITUwL499dCvT1j0keS+7o39065SDje/qJhEaaiX3onWrL15n0pDqWYT3yxRLB
         DXgz+eGY0V6CRXB1O2vdtl7HJQx0KImTzl+P8FJg2+EV3Y4/FJwjGlgiVqspFzXcV3kT
         9ppsWcXCbYCoQDLCnQo2nGvISRDXDugvHKRv+MmkRmOa5Plfs8rQXdgLZGlPjr5Akh8/
         CteEJA+4vNBrB5MzR9n5Mk2p4TlX5kTCXC2bduRqrfifEywbI2uJdYGB+GKJFJqLLGDa
         OzWe/puDItjar6Oq3W6ewhtkEyWr+TEu1jMcmCseyoDe9P4RHnxokScxxNLRIxhKQnSl
         Hadg==
X-Forwarded-Encrypted: i=1; AL+hErEkvMH4j9/leD5LMQ092zTryNF6TNDyjZ2qWgFU83nRhzCkKZZtkrNZiK3A1JFtJJZpH3W8OQZgj9lbLA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9kF05HMKOWkw8YUWKuwZHDyMcJctVzWMbYu0t8ePyrxzibOVLe
	YIYsIv3eYm3Z0I3HZLd70F7gHWG+hmBJzASs/BQuZ9/vfr11aXF87gIEMvc7BCfCcPzI1yUj3CS
	mf0zDYlClsPNyX9fJWCVX4bNQXg75g0I0jkpMvmcH7g==
X-Gm-Gg: AZFdTZfYSgBFlY/zolKpxFR5StFId7Rrsp+h3MAQA0MrwWIX5Y+beqxgxAWwMssFg/1
	6Drof4Q9L0QDyUd2oOec+wmiDU1A+Sgf/mwch7UK87O7DUOFps7THciFSvvXDdptdrjNO6RK8Kn
	zLe7fClIWe6apANKPuU4BgNNyxxtZSwZgQDoFBGkX31FHVhaeLf3aFZDdrkwqunwPAXU9czt8ul
	2PKT82hPbYigIy+j3o+2JF2IkBsBjq9304KjFjlyh4g9uRi3H9JBHHkVjQVRLEi/30k8IEeFTu3
	aiEvEdROEYHrLDF73bLmDlOLl9t9ggOmnPtAlnMjqdqtp5fv7gIdliZxV49Pefe+RDUdChh5WsB
	ZkxJDDPE/4h1nILwGVedm1yjIJufD6w3Yj2wv6k+2mX0=
X-Received: by 2002:a05:6820:1342:b0:71b:78a4:3892 with SMTP id
 006d021491bc7-71b78a43e5emr25854487eaf.85.1796306527954; Thu, 03 Dec 2026
 06:02:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112104149.38589-1-cuiyunhui@bytedance.com> <avWsuYF7R5Qiowp_@xhacker>
In-Reply-To: <avWsuYF7R5Qiowp_@xhacker>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 3 Dec 2026 22:01:55 +0800
X-Gm-Features: Aa3M54qxhVHGfg4bHy1f6JJ2CKy7ltyfY6POCa28KLdEsYM5ixF2iuahTwEB4yo
Message-ID: <CAEEQ3wkEo4CRZ-V1DLK=b38YdMQJH2W22KGtTMYQVAN0N4UzMA@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v10 0/9] riscv: optimize percpu access
To: Jisheng Zhang <jszhang@kernel.org>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	david.laight.linux@gmail.com, tglx@kernel.org, conor.dooley@microchip.com, 
	thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, 
	rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, 
	debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, 
	menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, 
	atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, 
	nathan@kernel.org, nick.desaulniers+lkml@gmail.com, morbo@google.com, 
	justinstitt@google.com, qingfang.deng@siflower.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org, 
	llvm@lists.linux.dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_060209_940707_263FB57A 
X-CRM114-Status: GOOD (  32.54  )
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

SGkgSmlzaGVuZywKCk9uIFRodSwgTm92IDEyLCAyMDI2IGF0IDg6MzHigK9QTSBKaXNoZW5nIFpo
YW5nIDxqc3poYW5nQGtlcm5lbC5vcmc+IHdyb3RlOgo+Cj4gT24gVGh1LCBOb3YgMTIsIDIwMjYg
YXQgMDY6NDE6NDBQTSArMDgwMCwgWXVuaHVpIEN1aSB3cm90ZToKPiA+IFJJU0MtViBoYXMgbm8g
YXNtL3BlcmNwdS5oLCBzbyB0aGlzX2NwdV8qKCkgcmVhZC1tb2RpZnktd3JpdGUKPiA+IG9wZXJh
dGlvbnMgdXNlIGdlbmVyaWMgZmFsbGJhY2tzIHRoYXQgZGlzYWJsZSBsb2NhbCBpbnRlcnJ1cHRz
LiBQZXItQ1BVCj4gPiBhZGRyZXNzaW5nIGFsc28gZGVyaXZlcyB0aGUgY3VycmVudCBvZmZzZXQg
ZnJvbSB0aGUgQ1BVIG51bWJlciBhbmQKPiA+IF9fcGVyX2NwdV9vZmZzZXRbXS4KPiA+Cj4gPiBD
YWNoZSB0aGUgcGVyLUNQVSBvZmZzZXQgaW4gdGhyZWFkX2luZm8gYW5kIGltcGxlbWVudCBwcmVl
bXB0aWJsZSB0aGlzX2NwdQo+ID4gb3BlcmF0aW9ucyB1c2luZyByZWNvdmVyYWJsZSBHUFIgY3Jp
dGljYWwgc2VjdGlvbnMuIEVhY2ggb3BlcmF0aW9uIHJlY29yZHMKPiA+IHRoZSByZWdpc3RlcnMg
dXNlZCB0byBmb3JtIGl0cyBwZXItQ1BVIGFkZHJlc3Mgc28gZXhjZXB0aW9uIHJldHVybiBjYW4K
PiA+IHJlcGFpciB0aGVtIGlmIHRoZSB0YXNrIHJlc3VtZXMgb24gYSBkaWZmZXJlbnQgQ1BVLiBV
c2UgQU1PcyBmb3IKPiA+IG5hdGl2ZS13aWR0aCBvcGVyYXRpb25zLiBVc2UgWmFiaGEgZm9yIDgt
Yml0IGFuZCAxNi1iaXQgb3BlcmF0aW9ucyB3aGVuCj4gPiBhdmFpbGFibGUsIG9yIGEgMzItYml0
IExSL1NDIGZhbGxiYWNrIG90aGVyd2lzZS4gRmluYWxseSwgc2VsZWN0Cj4gPiBIQVZFX0NNUFhD
SEdfTE9DQUwgc28gY29tbW9uIHBlci1DUFUgY291bnRlciB1c2VycyBjYW4gdXNlCj4gPiB0aGlz
X2NwdV90cnlfY21weGNoZygpLgo+ID4KPiA+IFRoZSByZWNvdmVyYWJsZS1HUFIgc2NoZW1lIGZv
bGxvd3MgdGhlIGFybTY0IGRlc2lnbi4gT25seSB0aGUgcHJvdG9jb2wgaXMKPiA+IGNvbW1vbiwg
aG93ZXZlcjogUklTQy1WIHVzZXMgYSBjYWNoZWQgb2Zmc2V0IGluIHRocmVhZF9pbmZvLCBpdHMg
b3duIEdQUgo+ID4gZW5jb2RpbmcgYW5kIGV4Y2VwdGlvbiBlbnRyeSBjb2RlLCBhbmQgQU1PL0xS
L1NDIG9wZXJhdGlvbiBzZXF1ZW5jZXMuCj4gPiBGYWN0b3JpbmcgdGhlc2UgcGllY2VzIGludG8g
Z2VuZXJpYyBjb2RlIHdvdWxkIHNoYXJlIGxpdHRsZSBiZXlvbmQgdGhlCj4gPiBmaWVsZCBsYXlv
dXQgd2hpbGUgY291cGxpbmcgYXJjaGl0ZWN0dXJlIGVudHJ5IHBhdGhzLCBzbyBrZWVwIHRoZQo+
ID4gaW1wbGVtZW50YXRpb24gdW5kZXIgYXJjaC9yaXNjdi4KPiA+Cj4gPiBBcyB3aXRoIGFybTY0
J3MgU0RFSSBwYXRoLCBpbmRlcGVuZGVudCBOTUktbGlrZSBlbnRyeSBwYXRocyBtdXN0Cj4gPiBw
YXJ0aWNpcGF0ZSBpbiB0aGUgZW50cnktc3RhdGUgcHJvdG9jb2wgZGlyZWN0bHkuIEtlZXAgdGhl
IHNhdmUsIGNsZWFyIGFuZAo+ID4gcmVzdG9yZSBvcGVyYXRpb25zIGluIGNvbW1vbiBSSVNDLVYg
YXNzZW1ibHkgbWFjcm9zIHNvIFNCSSBTdXBlcnZpc29yCj4gPiBTb2Z0d2FyZSBFdmVudHMgKFNT
RSkgY2FuIHByZXNlcnZlIGFuIGludGVycnVwdGVkIHBlci1DUFUgb3BlcmF0aW9uLiBTQkkKPiA+
IFNTRSBzdXBwb3J0IGlzIGRldmVsb3BlZCBzZXBhcmF0ZWx5IGFuZCBpcyBub3QgYSBkZXBlbmRl
bmN5IG9mIHRoaXMKPiA+IHNlcmllcy4KPiA+Cj4gPiBXaXRoIENPTkZJR19QUkVFTVBUX0xBWlk9
eSwgR0NDIDE1LCB0aGUgc2FtZSBsaW51eC1uZXh0IGJhc2UgYW5kCj4gPiBjb25maWd1cmF0aW9u
LCBhbiBpbi1rZXJuZWwgbWljcm9iZW5jaG1hcmsgcGlubmVkIHRvIG9uZSBDUFUgcmFuIGVhY2gK
PiA+IG9wZXJhdGlvbiAyLDAwMCwwMDAgdGltZXMgZm9yIDE1IHJvdW5kcy4gVGhlIHRhYmxlIHJl
cG9ydHMgdGhlIG1lZGlhbgo+ID4gZW1wdHktbG9vcC1hZGp1c3RlZCB0aW1lOyBsb3dlciBpcyBi
ZXR0ZXIuCj4gPgo+ID4gICBvcGVyYXRpb24gICAgICAgICAgICAgICAgIHY5IChucy9vcCkgICB2
MTAgKG5zL29wKSAgIGNoYW5nZQo+ID4gICB0aGlzX2NwdV9yZWFkKHU2NCkgICAgICAgICAgICA1
LjY2OCAgICAgICAgIDAuMzMzICAgICAtOTQuMSUKPiA+ICAgdGhpc19jcHVfd3JpdGUodTY0KSAg
ICAgICAgICAgNS42NjggICAgICAgICAwLjM5NSAgICAgLTkzLjAlCj4gPiAgIHRoaXNfY3B1X2Fk
ZCh1NjQpICAgICAgICAgICAgIDguMDAyICAgICAgICAgOC4wMDQgICAgICArMC4wJQo+ID4gICB0
aGlzX2NwdV9hZGRfcmV0dXJuKHU2NCkgICAgICA4LjMzNSAgICAgICAgIDguMDA0ICAgICAgLTQu
MCUKPiA+ICAgdGhpc19jcHVfeGNoZyh1NjQpICAgICAgICAgICAgOC4yNzggICAgICAgICA4LjAw
NCAgICAgIC0zLjMlCj4gPiAgIHRoaXNfY3B1X2NtcHhjaGcodTY0KSAgICAgICAgMTguNzEzICAg
ICAgICAxNi4xMzMgICAgIC0xMy44JQo+Cj4gSGkgWXVuaHVpLAo+Cj4gVGhhbmtzIGZvciB0aGlz
IHNlcmllcy4gQ291bGQgeW91IHBseiBydW4gc29tZSBiZW5jaG1hcmsgdG8gY29tcGFyZSB0aGUK
PiBwZXJmb3JtYW5jZSBiZXR3ZWVuIHY5IGFuZCB2MTA/IFdlIGNhbiB1c2Ugc29tZSBiZW5jaG1h
cmtzIHVzZWQgaW4gYXJtNjQKPiB2ZXJzaW9uOgo+IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xp
bnV4LWFybS1rZXJuZWwvMjg5Nzg0OTgtMzQ4ZS00Y2ZkLWFmNzItMTE0NmExMDZlOTZiQGFybS5j
b20vCgpUaGUgdjkgdnMuIHYxMCBiZW5jaG1hcmsgcmVzdWx0cyBhcmUgaW4gdGhlIHYxMSBjb3Zl
ciBsZXR0ZXI6Cmh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MTIwMzEzNTMyOC4zMjk5
MC0xLWN1aXl1bmh1aUBieXRlZGFuY2UuY29tLwoKVGhhbmtzLApZdW5odWkKCj4KPiBTb21ldGhp
bmcgaW4gbXkgbWluZDogaGFja2JlbmNoLCBrZXJuYmVuY2gsIHN5c2JlbmNoLWNwdSwgc3lzYmVu
Y2gtbXV0ZXgsCj4gc3lzYmVuY2gtdGhyZWFkLCBwZXJmL2Z1dGV4ICwgcGVyZi9zY2hlZCBhbmQg
cGVyZi9zeXNjYWxsLgo+Cj4gSSB3aWxsIHJlYWQgdGhlIGNvZGUgZHVyaW5nIHRoaXMgd2Vla2Vu
ZC4KPgo+IFRoYW5rcwo+Cj4gPgo+ID4gV2l0aCB0aGUgc2FtZSBjb25maWd1cmF0aW9uLCB2bWxp
bnV4IC50ZXh0IGRlY3JlYXNlZCBmcm9tIDE0LDM2OSw2MTggdG8KPiA+IDE0LDIxMiw4ODIgYnl0
ZXMgKC0xNTYsNzM2IGJ5dGVzLCAtMS4wOSUpLiBwZXJjcHVfY291bnRlcl9hZGRfYmF0Y2goKQo+
ID4gZGVjcmVhc2VkIGZyb20gMzMwIHRvIDIyOCBieXRlcy4KPiA+Cj4gPiBDaGFuZ2VzIHNpbmNl
IHY5Ogo+ID4KPiA+IC0gUmV3b3JrIHRoZSB0aGlzX2NwdSBvcGVyYXRpb25zIHRvIHJlbWFpbiBw
cmVlbXB0aWJsZSB1c2luZyByZWNvdmVyYWJsZQo+ID4gICBHUFIgY3JpdGljYWwgc2VjdGlvbnMs
IGFzIHN1Z2dlc3RlZCBieSBEYXZpZCBMYWlnaHQgYW5kIEppc2hlbmcgWmhhbmcuCj4gPiAtIFB1
dCB0aGUgY2FjaGVkIHBlci1DUFUgb2Zmc2V0IGZpcnN0LCB0aGVuIHNwbGl0IHRoZSBleGNlcHRp
b24vZml4dXAKPiA+ICAgaW5mcmFzdHJ1Y3R1cmUgYW5kIG9wZXJhdGlvbiBjbGFzc2VzIGludG8g
aW5kZXBlbmRlbnRseSByZXZpZXdhYmxlCj4gPiAgIHBhdGNoZXMuCj4gPiAtIEtlZXAgR1BSLXN0
YXRlIHNhdmUgYW5kIHJlc3RvcmUgaW4gcmV1c2FibGUgYXNzZW1ibHkgbWFjcm9zIGZvciBOTUkt
bGlrZQo+ID4gICBlbnRyeSBwYXRocyBzdWNoIGFzIFNCSSBTU0UuCj4gPiAtIEtlZXAgbWFza2Vk
IExSL1NDIGNtcHhjaGcgb3BlcmFuZHMgWExFTi13aWRlIHNvIFJWNjQgaGlnaC1ieXRlIGFuZAo+
ID4gICBoaWdoLWhhbGZ3b3JkIGNvbXBhcmlzb25zIGFyZSBub3QgYWZmZWN0ZWQgYnkgTFIuVyBz
aWduIGV4dGVuc2lvbi4KPiA+IC0gRm9yY2UgYm90aCBoYWx2ZXMgb2YgdGhlIEFNT0NBUy5RIG5l
dyB2YWx1ZSBpbnRvIGZpeGVkIHJlZ2lzdGVycyBzbyB0aGUKPiA+ICAgaW1wbGljaXQgcmVnaXN0
ZXIgcGFpciByZW1haW5zIHZhbGlkIHdoZW4gZWl0aGVyIGhhbGYgaXMgemVyby4KPiA+IC0gVXNl
IFRZUEVPRl9VTlFVQUwoKSBpbiB3cmFwcGVycyBhbmQgZnVsbHkgcGFyZW50aGVzaXplIHRoaXNf
Y3B1X3dyaXRlKCkKPiA+ICAgdmFsdWVzLgo+ID4KPiA+IENoYW5nZXMgc2luY2Ugdjg6Cj4gPgo+
ID4gLSBEcm9wIHRoZSBQSU8gaGVscGVyIHBhdGNoLCB3aGljaCBoYXMgYWxyZWFkeSBiZWVuIG1l
cmdlZC4KPiA+IC0gUmVuYW1lIHRoZSBmaXJzdCBwYXRjaCBhbmQgdXBkYXRlIGl0cyBjaGFuZ2Vs
b2cgYXMgc3VnZ2VzdGVkIGJ5Cj4gPiAgIERhdmlkbG9ociBCdWVzby4KPiA+IC0gVXNlIHZhbHVl
LXJldHVybmluZyBBTU9zIGluc3RlYWQgb2YgcmQ9eDAgZm9yIENQVS1sb2NhbCBvcGVyYXRpb25z
Lgo+ID4gLSBSZW1vdmUgdW5uZWNlc3NhcnkgbWVtb3J5IGNsb2JiZXJzIGZyb20gdGhlIG5ldyBy
ZWxheGVkIEFNTyBhbmQgTFIvU0MKPiA+ICAgY29kZS4KPiA+IC0gVXNlIC5vcHRpb24gYXJjaCwr
emFiaGEgZm9yIHRoZSBaYWJoYSBpbmxpbmUgYXNtLCBtYXRjaGluZyB0aGUKPiA+ICAgZXhpc3Rp
bmcgUklTQy1WIGNtcHhjaGcgaW1wbGVtZW50YXRpb24uCj4gPiAtIElzb2xhdGUgYXJjaF9jbXB4
Y2hnX3JlbGF4ZWQoKSBiZWhpbmQgdHlwZWQgYWx3YXlzLWlubGluZSBoZWxwZXJzIHRvCj4gPiAg
IGF2b2lkIG1hY3JvIHZhcmlhYmxlIGNhcHR1cmUgd2hpbGUgcHJlc2VydmluZyBhdG9taWMgaW5z
dHJ1bWVudGF0aW9uLgo+ID4gLSBNYWtlIHRoZSBjbXB4Y2hnMTI4IGZhbGxiYWNrIHVzZSB0aGUg
YWxyZWFkeSByZXNvbHZlZCBwZXItQ1BVIHBvaW50ZXIsCj4gPiAgIGF2b2lkaW5nIHRoZSBzYW1l
IG1hY3JvIHZhcmlhYmxlIGNhcHR1cmUuCj4gPiAtIENvcHkgdGhlIGNhY2hlZCBwZXItQ1BVIG9m
ZnNldCBmcm9tIHByZXYgdG8gbmV4dCBkdXJpbmcgY29udGV4dCBzd2l0Y2gsCj4gPiAgIGFzIHN1
Z2dlc3RlZCBieSBUaG9tYXMgR2xlaXhuZXIuCj4gPiAtIEluaXRpYWxpemUgc2Vjb25kYXJ5IGlk
bGUgdGFza3MgaW4gdGhlIGNvbW1vbiBzdGFydHVwIHBhdGgsIGNvdmVyaW5nCj4gPiAgIHBhcmFs
bGVsIGJyaW5ndXAgYW5kIENQVSBob3RwbHVnLCBhbmQgcmVtb3ZlIHRoZSBkdXBsaWNhdGUgaW5p
dGlhbGl6YXRpb24KPiA+ICAgZnJvbSBzbXBfY2FsbGluKCksIGFzIHJlcG9ydGVkIGJ5IFNhc2hp
a28uCj4gPiAtIFNlbGVjdCBIQVZFX0NNUFhDSEdfTE9DQUwgaW4gYSBzZXBhcmF0ZSBwYXRjaC4K
PiA+Cj4gPiBZdW5odWkgQ3VpICg5KToKPiA+ICAgcmlzY3Y6IHN0b3JlIHBlcmNwdSBvZmZzZXQg
aW50byB0aHJlYWRfaW5mbwo+ID4gICByaXNjdjogYWRkIGluZnJhc3RydWN0dXJlIGZvciBwcmVl
bXB0aWJsZSB0aGlzX2NwdSBvcGVyYXRpb25zCj4gPiAgIHJpc2N2OiBpbXBsZW1lbnQgcHJlZW1w
dGlibGUgdGhpc19jcHUgcmVhZCBhbmQgd3JpdGUgb3BlcmF0aW9ucwo+ID4gICByaXNjdjogaW1w
bGVtZW50IHByZWVtcHRpYmxlIHRoaXNfY3B1IHZvaWQgUk1XIG9wZXJhdGlvbnMKPiA+ICAgcmlz
Y3Y6IGltcGxlbWVudCBwcmVlbXB0aWJsZSB0aGlzX2NwdSBhZGRfcmV0dXJuIG9wZXJhdGlvbnMK
PiA+ICAgcmlzY3Y6IGltcGxlbWVudCBwcmVlbXB0aWJsZSB0aGlzX2NwdSB4Y2hnIG9wZXJhdGlv
bnMKPiA+ICAgcmlzY3Y6IGltcGxlbWVudCBwcmVlbXB0aWJsZSB0aGlzX2NwdSBjbXB4Y2hnIG9w
ZXJhdGlvbnMKPiA+ICAgcmlzY3Y6IGltcGxlbWVudCBwcmVlbXB0aWJsZSB0aGlzX2NwdSBjbXB4
Y2hnMTI4Cj4gPiAgIHJpc2N2OiBzZWxlY3QgSEFWRV9DTVBYQ0hHX0xPQ0FMCj4gPgo+ID4gIGFy
Y2gvcmlzY3YvS2NvbmZpZyAgICAgICAgICAgICAgICAgICB8ICAgMSArCj4gPiAgYXJjaC9yaXNj
di9pbmNsdWRlL2FzbS9hc20uaCAgICAgICAgIHwgIDI1ICstCj4gPiAgYXJjaC9yaXNjdi9pbmNs
dWRlL2FzbS9wZXJjcHUuaCAgICAgIHwgNzAxICsrKysrKysrKysrKysrKysrKysrKysrKysrKwo+
ID4gIGFyY2gvcmlzY3YvaW5jbHVkZS9hc20vcHRyYWNlLmggICAgICB8ICAxNSArCj4gPiAgYXJj
aC9yaXNjdi9pbmNsdWRlL2FzbS9zd2l0Y2hfdG8uaCAgIHwgICA5ICsKPiA+ICBhcmNoL3Jpc2N2
L2luY2x1ZGUvYXNtL3RocmVhZF9pbmZvLmggfCAgIDQgKy0KPiA+ICBhcmNoL3Jpc2N2L2tlcm5l
bC9NYWtlZmlsZSAgICAgICAgICAgfCAgIDEgKwo+ID4gIGFyY2gvcmlzY3Yva2VybmVsL2FzbS1v
ZmZzZXRzLmMgICAgICB8ICAgNCArLQo+ID4gIGFyY2gvcmlzY3Yva2VybmVsL2VudHJ5LWNvbW1v
bi5jICAgICB8ICAzMiArKwo+ID4gIGFyY2gvcmlzY3Yva2VybmVsL2VudHJ5LlMgICAgICAgICAg
ICB8ICAxMCArCj4gPiAgYXJjaC9yaXNjdi9rZXJuZWwvc21wYm9vdC5jICAgICAgICAgIHwgIDEw
ICstCj4gPiAgYXJjaC9yaXNjdi9uZXQvYnBmX2ppdF9jb21wNjQuYyAgICAgIHwgICA5ICstCj4g
PiAgMTIgZmlsZXMgY2hhbmdlZCwgODA1IGluc2VydGlvbnMoKyksIDE2IGRlbGV0aW9ucygtKQo+
ID4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBhcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL3BlcmNwdS5oCj4g
PiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGFyY2gvcmlzY3Yva2VybmVsL2VudHJ5LWNvbW1vbi5jCj4g
Pgo+ID4KPiA+IGJhc2UtY29tbWl0OiBkZGZlNTFiMGEwZjVkYzllNDE1Y2MyYzhhZDhkYjE3NTMy
ZGQ0MjZiCj4gPiAtLQo+ID4gMi4zOS41Cj4gPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1yaXNjdgo=
