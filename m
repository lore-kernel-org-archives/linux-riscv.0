Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAE9606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 11:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ai7vH0Ti;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=P+UgCFGF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3zycipk53N/xdIEsovoJsPWDUBxO93n5rDM2UoQLs+8=; b=ai7vH0TielRDzeQFQsqrYXafvK
	bWwJVs0f8tDhkvjEdpmGczOEhNMTNb6p4e5LGuMWoIdDfK+QQYv8qopuQUG4jTYPFI/yQjWL5t1NL
	IysALJQzibU66O6uPsKTr0u46ZB9ssIThdJXooBeDE0QIABbRdgDD8Pr+ii+ARYJxvyottvGI3KkL
	HxxB2hMeZnoBHjd7oWIaNbPfi+NrAI/iD7nCC81KPuKnqx4AUJURFSCtQnoceQ16F87yuwSYroGYL
	9X4LM+yTh1X2BzvyiYlkRt5aj4ehGa+OrWH974YRbrQICXFUZocxCvuyCvkKW1QdMpCtNGo6GY3D9
	yDK0inow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGIW-0000000BvZ1-2Upu;
	Wed, 09 Dec 2026 11:57:24 +0000
Received: from mail-oo1-xc2e.google.com ([2607:f8b0:4864:20::c2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGIS-0000000BvYD-2qph
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 11:57:22 +0000
Received: by mail-oo1-xc2e.google.com with SMTP id 006d021491bc7-71ad5f20016so481823eaf.1
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 03:57:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817439; cv=none;
        d=google.com; s=arc-20260327;
        b=tDYHteNjBvadP12p7ykMEDjqz6PsoU6Pm8TipjoeInQcNVFD20Tt5acicSPrB/VbGk
         nIcp0dmJ6o1T55LLRkiUAQFqPWoTqHBXVYh/0wFuBKoJrkCpETYmQx2KhcdO8kxUXPI+
         JyQE0TijDE62GWYHHbgdUvL6Q8cRsV+k9HTBhsVW4lRf4goV3O8GHC8n99NcFNnoM1a6
         AD3osEZVnwmizi/vC+NWRLmmoM76MraxKEleo7dj6JOzTmGsGsfxCiRS36P0Zg1FBYty
         XMp0kqi3CPdaTmli7Fun0BExHm9Kik6LNSSh0uA/7RLSzCANNGJSO+TuUzeV0tAze68G
         E+rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vIF2lwIwghGbzuFX5TUgN70pXuev5Fg4j74Z3iBccKM=;
        fh=x15es4ZfzIZgttCNFKmTOVCKuTmNnfs342tQl92y0ww=;
        b=R7OpfN832wEyFEHcaRPTw+l6u59+cTOS6znMZ8SwHA4Bditphjb3zjcVsHVJz/dIie
         6RDmd9qZAoU+tF1tshZc9AGwpDeYrtRqPeuebPQZ76luxbMtEvjX3YL4y4ZhE9niEVZA
         NIXtiK/sEGxm49glOaJPE/XxaksvWKUrQYCtylGZk25HQ+X8/5mOeFvIFPMjOk/EnGBH
         7KfCnNsotsfWnVFQPDffFx0KBygj8q8LolC67xR8EwY/Sr/GKLB41ZfKFijgFu9BUf9L
         WFhmG8KxL6nI23581SQVh1Ogqp0wh+AVLGGaxYer45iIni/1lVYsxqimvW8/islK7e7Y
         TxGg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796817439; x=1797422239; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vIF2lwIwghGbzuFX5TUgN70pXuev5Fg4j74Z3iBccKM=;
        b=P+UgCFGFDsDs4arFC4oe0/10iDyOwimuodblUrQgrRglhFm/cCHWedt7uz0YuCFtHY
         5oKncxY/8ep/uGQkslKwYZlcAtOSK0lAJa/RpnvvsS6mgYlDg6j/5ZFr+zUHGjv83xC9
         CgpP9CfTdfmmjBTh18x/f6GNC46txHDQAdG72YaxJ6LHBUrHAkUrMQ0nHB8motB7Kpem
         I7vaM7805oc17xQbiXMjX8BLySw2BfX3f38VVghvdw/aPtBs40LQHG6ttzj98MouSzqb
         UZgpY12ZdqzjLoeMvCU+iMXqa63XC8k0qixH4umdQvUoYBt78jvVOkB+0A/+duO5KYdc
         uvCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817439; x=1797422239;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vIF2lwIwghGbzuFX5TUgN70pXuev5Fg4j74Z3iBccKM=;
        b=grbpaU/P87sRLiFpDZ4NSi3GQUbvAgam3gMM9LUUzGrUD1Va6AX4lsFMyjeScri3Ei
         gYaX+Gf4wwL60c7+OzkiHlf+/NrEhkiRRZnUqmy0Fj5jdGdIOOjqBxekonKEqgdKqHXz
         39NH6FpUQofoGgbHQYIBDojWH+DAYxBL9Ks9koej7eMQLiopBerX9LWgyesCF3NyGPDr
         sMESvgvOHMelGsRX0HfMrY5ABXR6dyQEZjPdj17Ewl/RoSbAJjgjE03jyOsIvmfpBhbZ
         QzTqqW+cvkMok/8e5tRio7zVpAlRwlbK8M3HuekBZ2ziSm2VWKGMa9ShtuS/Md7asrhu
         Dvnw==
X-Forwarded-Encrypted: i=1; AL+hErH5hPEwPnEFSK4Zxep2GhlJuJji4p7YGilzWQJzC7/+uM+nlQ46hMuCb4ycGV5VHRRMhIWI8+J8VZNjBA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9QlrWNIjis7Wtre4x/6Yx451E4NH04yV1BMkM90o5lEB6EX+0m
	Z/rM6STCfidJZrppLI7J4CtskxTLKo4w/Py3i0scWgDXmvkPaNcpeRpOCcQeudgG8udMEmMsihw
	OwFcw/ENXTNZVg8t9p9aD47i5rM6blShJ+kp63AgBSw==
X-Gm-Gg: AZFdTZft0b1xr/cpzLoz6XIfpsK/2sYHe9qyr/9Pn6HF1sH0nzIILpcdoUa06wsURp7
	9dQehX5qFtj5X5Pu7cLqYkcuF/CabJH+N+TvGOPOV69XdJigIQ2rnZHT+EPiutQJv/gSc4NOJN+
	B0Eq3AWvIh72AkADv5HOaGvRtFFEVym8FLxvtna9SUmBGSpObooO3I3RrOSJp4BLuY6QgE0C6xX
	4B+uKoDJBTgOUbhhSu0DGAZqYkFj3FThL3pgwe8rwsiAjubH/AK6d2Qu0e9KSSYKKVgFOGQySJy
	2FJtC2eP9yQ3st1Qa2qMPutxVZlzdbS2AIbxE6HbR1dvCr1ZfBfd6BQJGLzrsEWEf8TRcoc6koA
	yqirQc2T2ANuI8Rv/NuEzw4oqvWTn6ehNo226YYfaPvjUFw2uFDUhedBpC85m
X-Received: by 2002:a05:6820:61e:b0:71a:f900:5348 with SMTP id
 006d021491bc7-71c299e08c8mr1724891eaf.32.1796817439250; Wed, 09 Dec 2026
 03:57:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
 <20260807-counter_delegation-v9-14-58658104e487@meta.com> <af832d45-c73f-8ccc-45a5-d9e2633ef7da@kernel.org>
In-Reply-To: <af832d45-c73f-8ccc-45a5-d9e2633ef7da@kernel.org>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Wed, 9 Dec 2026 19:57:07 +0800
X-Gm-Features: Aa3M54ql2QF5YK8pEuQSQgGpE-MHkRCmDJbsMaX-RCltfi2gVtSn3wbr5PFkGMs
Message-ID: <CAEEQ3wm7LxfJMXkeGfuLc5u1Ni5a__2wOUV4kJZxCAJ2JGCxHA@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v9 14/20] RISC-V: perf: Implement
 supervisor counter delegation support
To: Paul Walmsley <pjw@kernel.org>
Cc: Atish Patra <atish.patra@linux.dev>, Will Deacon <will@kernel.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Anup Patel <anup@brainfault.org>, Ian Rogers <irogers@google.com>, 
	Rob Herring <robh@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, James Clark <james.clark@linaro.org>, 
	Namhyung Kim <namhyung@kernel.org>, linux-riscv@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, Conor Dooley <conor@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	devicetree@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_035721_710174_A8F2B36D 
X-CRM114-Status: GOOD (  25.74  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUGF1bCwKCk9uIFdlZCwgRGVjIDksIDIwMjYgYXQgNDoxOeKAr1BNIFBhdWwgV2FsbXNsZXkg
PHBqd0BrZXJuZWwub3JnPiB3cm90ZToKPgo+IE9uIEZyaSwgNyBBdWcgMjAyNiwgQXRpc2ggUGF0
cmEgd3JvdGU6Cj4KPiA+IEZyb206IEF0aXNoIFBhdHJhIDxhdGlzaHBAcml2b3NpbmMuY29tPgo+
ID4KPiA+IFRoZXJlIGFyZSBmZXcgbmV3IFJJU0MtViBJU0EgZXhlbnNpb25zIChzc2NjZmcsIHNz
Y3NyaW5kLCBzbWNudHJwbWYpIHdoaWNoCj4gPiBhbGxvd3MgdGhlIGhwbWNvdW50ZXIvaHBtZXZl
bnRzIHRvIGJlIHByb2dyYW1tZWQgZGlyZWN0bHkgZnJvbSBTLW1vZGUuIFRoZQo+ID4gaW1wbGVt
ZW50YXRpb24gZGV0ZWN0cyB0aGUgSVNBIGV4dGVuc2lvbiBhdCBydW50aW1lIGFuZCB1c2VzIHRo
ZW0gaWYKPiA+IGF2YWlsYWJsZSBpbnN0ZWFkIG9mIFNCSSBQTVUgZXh0ZW5zaW9uLiBTQkkgUE1V
IGV4dGVuc2lvbiB3aWxsIHN0aWxsIGJlCj4gPiB1c2VkIGZvciBmaXJtd2FyZSBjb3VudGVycyBp
ZiB0aGUgdXNlciByZXF1ZXN0cyBpdC4KPiA+Cj4gPiBUaGUgY3VycmVudCBsaW51eCBkcml2ZXIg
cmVsaWVzIG9uIGV2ZW50IGVuY29kaW5nIGRlZmluZWQgYnkgU0JJIFBNVQo+ID4gc3BlY2lmaWNh
dGlvbiBmb3Igc3RhbmRhcmQgcGVyZiBldmVudHMuIEhvd2V2ZXIsIHRoZXJlIGFyZSBubyBzdGFu
ZGFyZAo+ID4gZXZlbnQgZW5jb2RpbmcgYXZhaWxhYmxlIGluIHRoZSBJU0EuIEluIHRoZSBmdXR1
cmUsIHdlIG1heSB3YW50IHRvCj4gPiBkZWNvdXBsZSB0aGUgY291bnRlciBkZWxlZ2F0aW9uIGFu
ZCBTQkkgUE1VIGNvbXBsZXRlbHkuIEluIHRoYXQgY2FzZSwKPiA+IGNvdW50ZXIgZGVsZWdhdGlv
biBzdXBwb3J0ZWQgcGxhdGZvcm1zIG11c3QgcmVseSBvbiB0aGUgZXZlbnQgZW5jb2RpbmcKPiA+
IGRlZmluZWQgaW4gdGhlIHBlcmYganNvbiBmaWxlIG9yIGluIHRoZSBwbXUgZHJpdmVyLgo+ID4K
PiA+IEZvciBmaXJtd2FyZSBldmVudHMsIGl0IHdpbGwgY29udGludWUgdG8gdXNlIHRoZSBTQkkg
UE1VIGVuY29kaW5nIGFzCj4gPiBvbmUgY2FuIG5vdCBzdXBwb3J0IGZpcm13YXJlIGV2ZW50IHdp
dGhvdXQgU0JJIFBNVS4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBBdGlzaCBQYXRyYSA8YXRpc2hw
QHJpdm9zaW5jLmNvbT4KPiA+IFJldmlld2VkLWJ5OiBDaGFybGllIEplbmtpbnMgPHRoZWNoYXJs
ZXNqZW5raW5zQGdtYWlsLmNvbT4KPiA+IFRlc3RlZC1ieTogQ2hhcmxpZSBKZW5raW5zIDx0aGVj
aGFybGVzamVua2luc0BnbWFpbC5jb20+Cj4KPiBUaGFua3MsIHF1ZXVlZCBmb3IgdjcuNS4gIEFz
IHdpdGggc29tZSBvZiB0aGUgcHJldmlvdXMgcGF0Y2hlcywgSSBoYWQgdG8KPiBtYWtlIHNvbWUg
Y2hhbmdlcyBpbiBvcmRlciB0byBhcHBseSBpdCwgc28gSSdkIGFwcHJlY2lhdGUgaXQgaWYgeW91
IGNvdWxkCj4gdGFrZSBhIGxvb2sgYXQgd2hhdCB3YXMgYXBwbGllZC4KCkluIHRoZSBhcHBsaWVk
IGQwMzA1OWQyNjgsIGNpbmZvIGlzIGEgbG9jYWwgdW5pb24gdGhhdCBpcyBuZXZlcgppbml0aWFs
aXplZCwgeWV0IGNpbmZvLnR5cGUgaXMgcmVhZCBkaXJlY3RseToKCnVuaW9uIHNiaV9wbXVfY3Ry
X2luZm8gY2luZm87Ci4uLgppZiAocmV0LmVycm9yKQogICAgICAgIGNvbnRpbnVlOwoKaWYgKGNp
bmZvLnR5cGUgPT0gU0JJX1BNVV9DVFJfVFlQRV9GVykgewoKVGhlIHY5IHBhdGNoIGhhZCAiY2lu
Zm8udmFsdWUgPSByZXQudmFsdWU7IiBiZWZvcmUgdGhlIHR5cGUgY2hlY2s7IGl0CndhcyBkcm9w
cGVkIHdoZW4gdGhlIG1hc2tzIHdlcmUgc3dpdGNoZWQgdG8gREVDTEFSRV9CSVRNQVAuIFRoZQpz
dXJyb3VuZGluZyBjb2RlIHN0aWxsIHJlYWRzIGNpbmZvLCBzbyB0aGUgYXBwbGllZCB2ZXJzaW9u
IHVzZXMgYW4KdW5pbml0aWFsaXplZCBsb2NhbC4KClRoYW5rcywKWXVuaHVpCgo+Cj4KPiAtIFBh
dWwKPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGlu
dXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
