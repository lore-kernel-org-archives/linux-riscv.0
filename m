Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC835606A31A
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 13:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CLR6EbC6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f/RwiRh8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lhyPk/5XqGReghkRXuvv6qX76DpTefGZo0CO512TveQ=; b=CLR6EbC6/OrJxlByLva2NiKjRz
	FnL9mDEWb53BRTEdhvIi6hKsCSCBPHxOx9o1pV9oOPWJOYtIqf10qn8Er8U2AfoIUMH+U+LY4GfPW
	Ye441BStjP2ezo3yrqRLXgLmgOx+LEY0Fq1YmOcTdIAAtN3uuizIRsw9aWE5iR8xPk67x9qxOlVQd
	bkWi/ZCWZzXF4/n4+yCF1dKo1lveYV+aiMqSDDtFOGB0tCQRMLmz7ttOGWvi6Z26MchYSC59sjsuS
	ykck4rR4xdwFBPHMBZuCzNeKcHwGIhh1xlaNho3IwCE71upHofEKSgXLwyqip/Pc9v5A2qFCD1uQY
	JwGOlaDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdPh-000000087PJ-2fBr;
	Mon, 21 Dec 2026 13:26:53 +0000
Received: from mail-lf1-x132.google.com ([2a00:1450:4864:20::132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdPe-000000087Ob-2jGJ
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 13:26:51 +0000
Received: by mail-lf1-x132.google.com with SMTP id 2adb3069b0e04-5c56dc85115so129511e87.0
        for <linux-riscv@lists.infradead.org>; Mon, 21 Dec 2026 05:26:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797859608; cv=none;
        d=google.com; s=arc-20260327;
        b=RIT4iT0DwwQxhKzKkR5FsCPWH3If8ZIhf4KMI8k1xKjmkyNNrU2AD4CY/+5qkQEfU1
         //S5fXrb+RR4d75Db0ZrYNxvzXcZCETJIlf8vq3AYbYVOM9vufJbsFK++LA60gWszNuy
         LIt+EOE18AusX1Uuxb2jwTjingiGOV3QpyMoHlvhBtyH9VMjCsW07EIz/FIFgHaGOsxM
         M7UCAeVL/ro7b+yqPVszccqGU6IgDoCDFsgglhVE+ZwHpLaxKNX31fcw/4Y7BC+cjicT
         9XNGf5W5M4BaxkMM6ImDuihLDpMm9A+QpWPbR5FzTzSSm9TG1jQK/s8ISlT3De3M60Y3
         BxkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v8ZhdUxSNbj2ye8rLXC0il7S3YVjBHRQoVwHw0g+IKA=;
        fh=/0Mu/A7hVvrBZP1CsYaJEVtR96xAm7yohc72z4vFivA=;
        b=btKiTF64yidUwZ3ElQCdvgrOd+/ctHpXyqfr1zEs2C5oWES/C5KmjVv9JMtTT+Yehp
         iwSutU39ss8dTTr6E5X9UXboeXP+xKPA+HE/1zhFuxznm3xquXzYZJspr07CE4y3M4uV
         68AVWwqDhHr/HpNgTbeI2yxuVDHlPwIoGDznA5nF78KYEyFuqUDA0WgfyT78m8OluOl3
         4EKbySogiW+CdnIElY7CBI9vQTZxhhcby7PbmazzUTVAI/amTMSck9BCZ/Z5/BGaX0VF
         jeLAOohy/VYSsLSPNCPSkNUlf3DfT00Ijc5nDjJIAXATO5gsa+36xn+F5lBUHnFLlwzt
         7GVw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797859608; x=1798464408; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v8ZhdUxSNbj2ye8rLXC0il7S3YVjBHRQoVwHw0g+IKA=;
        b=f/RwiRh8UjJ9e2hek7LNkLHJovHPOztEpwXWBX5+dlkyRnNklFg9b/36mLX9OJx66u
         FBIFYZyh+97BMKnMTN/NcauOB4CSnXOuViv+8vfOeeO1vg8yMLox/HyGwNXvdLyRoBma
         uWtkfCKZX9VH7GZCM8hMh7xDnH6RjDlWBxiBK1x8GkS+ABFYKf2VQM8WqZCWQsP0D5it
         SaGaifcc+Z/7bxI00UNwAd4hKgmtWIU7qW2XZhoIet7MnzPkxaEzeH0eD+W5fGdSOAPQ
         wvuFGA/L9m6kMUjGUUn3EX83+1J0IniJHzy7RBlXrvBuakAG9N/ozNlxYopKdA1IjFED
         LjvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859608; x=1798464408;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8ZhdUxSNbj2ye8rLXC0il7S3YVjBHRQoVwHw0g+IKA=;
        b=Vy8pVF67Yr7SMY/v+nYg0sokuXv7rhXXFcvdpgA1Bi/icyzNEtEw4za2C0ROm4qpAm
         tns0wsDNlc7JRHIC3Y0YIL5rlXR76X8mrYoNYe3OsOioGQosw+XxytfmI5YRmyNwEh8q
         wYnsDzqvxlqFdRbhKFS+FURVB0UV4/YDhPTIZ/QYDOTuFNJm9tx6MlyowhbY0R0qBGfO
         6h5eRrDlR5Onk+4vzvNJtS6Jp6QwoJmkWXrtfL3KQl3IOUPaDynkB51S9TkKFrcATb9j
         8dbwD47hB9gOpOqqC61HA2GnFuxq0YTMJhkI4jt70iSOYvT4R3MXmjj3G8THxI86adPb
         SDOA==
X-Forwarded-Encrypted: i=1; AL+hErH0niQkgVuEdIdTniTD29QaHTkBA2kYf59TqcQ1mWpORjcahwaqvMwWRwIWTpaqUGcFe52TkN9MbP5/IQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEFAKHncxv+cjE6BD33RCs5Sa/OTnNl+zyPh7CNrRY9BiGsiXnS
	CDcWejQLhrW+erlqBx4oUT+vnriz31/ulCseGb7gyQb9hN3NXePwP4luz1fauQGh41s/Ykk2Brs
	2XI8TuJmQFZ0Tqt2Cwgtr2dSrXrxFeks=
X-Gm-Gg: AZFdTZdcbqeetm9hyA1ts03p2yfKSvH0XSmry0wJaxHCrYnHbhPVnwofsDu9WwjaGIf
	ya/svg8e7cAHBAsHyW2CbeKsGNmg9hGI+Ts5mLQSBgzKpPCHdq0IQrV1xlDWVuRpSFGPg2A4bF3
	hnviM01zOlJFG96aEJW8gYV+9LkO0FfwGLhaHv7cDEPlxt+uSSFHq/1E1mGEqeEv1kdYNupArx0
	AE1WB8Hl6Yjkqwh1Y8hxvl2l6CAgV5JMVTWXM/ti5GEfTy2qkqminXWRBZ9AF7sX+dAKRNUSstS
	MMqFAb3bH0sbNayY7AOAsT141zNR6CcajJ/PHUtaKV6em6ZSe+IM11W41OErWP752nLyG6e4+Hk
	UPUAX6h4KgPcXCK4gOMqP0/9NOh52w+0dNxZ+VLX7icUmdJxCL9hgwlhiIkgrVp5akb/TRPRs9m
	sMA5b8Gh40FEmuPM+M
X-Received: by 2002:a05:6512:2306:b0:5c5:827c:5e4d with SMTP id
 2adb3069b0e04-5c5827c6061mr1160285e87.38.1797859608078; Mon, 21 Dec 2026
 05:26:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
 <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com> <20261221105315-GKA342804@kernel.org>
In-Reply-To: <20261221105315-GKA342804@kernel.org>
From: shun peng <pengshun2007@gmail.com>
Date: Mon, 21 Dec 2026 21:26:10 +0800
X-Gm-Features: Aa3M54pWs9VJw4FbRvSHHT-xlWBq1oTzS68R1u3duhi6McTdrcZ1Eb-L_Dcxm5k
Message-ID: <CAAYdFTckfJZfJuduRduNd+iZ9qB9ePZc+XvSVQDFKFiJkGe-AQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP CAN controllers
To: Yixun Lan <dlan@kernel.org>
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_052650_764968_D3D33FD6 
X-CRM114-Status: GOOD (  23.95  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgWWl4dW4sCgo+IENvdWxkIHlvdSBjbGFyaWZ5IHRoZSBhY3R1YWwgcmVhc29uIGJlaGluZCB0
byBjaG9vc2UgY2xvY2sgc291cmNlIDAsCj4gb3Igd2hhdCB0aGUgcmVnaXN0ZXIgYml0IEZMRVhD
QU5fQ1RSTF9DTEtfU1JDIG1lYW5zIGZvciBTcGFjZW1pVCBJUD8KCkkgZGlkIHNvbWUgZXhwZXJp
bWVudHMgb24gQ0FOMCB0byBjaGVjayB0aGlzOgoKSSBzd2l0Y2hlZCB0aGUgZnVuY3Rpb25hbCBj
bG9jayBiZXR3ZWVuIDIwLCA0MCBhbmQgODAgTUh6IGFuZCB0ZXN0ZWQKYm90aCBDTEtTUkMgc2V0
dGluZ3MsIGtlZXBpbmcgdGhlIHNhbWUgbnVtYmVyIG9mIGNsb2NrIGN5Y2xlcyBwZXIKbm9taW5h
bCBiaXQuIEkgYWxzbyB2ZXJpZmllZCB0aGUgQ0xLU1JDIGJpdCBieSByZWFkaW5nIGJhY2sgQ1RS
TDEuCgpUaGUgRmxleENBTiBUSU1FUiBjb3VudGVkIGF0IGFwcHJveGltYXRlbHkgMjUwIGtIeiwg
NTAwIGtIeiBhbmQKMSBNSHogcmVzcGVjdGl2ZWx5IHdpdGggZWl0aGVyIHNldHRpbmcuCgpJIGFs
c28gcmVtb3ZlZCBmc2wsY2xrLXNvdXJjZSBmcm9tIHRoZSBsaXZlIERUIGFuZCB2ZXJpZmllZCB0
aGF0CkNsYXNzaWNhbCBDQU4sIENBTiBGRCBhbmQgQ0FOIEZEIHdpdGggQlJTIGFsbCBwYXNzZWQg
aW50ZXJuYWwKbG9vcGJhY2sgd2l0aCB0aGUgZHJpdmVyJ3MgZGVmYXVsdCBjbG9jayBzb3VyY2Uu
CgpJIGhhdmVuJ3QgY29uZmlybWVkIGhvdyB0aGUgdHdvIGlucHV0cyBhcmUgd2lyZWQgaW50ZXJu
YWxseSwgYnV0CkkgY291bGRuJ3QgZmluZCBhIHJlYXNvbiB0byBvdmVycmlkZSB0aGUgZGVmYXVs
dC4gSSdsbCBkcm9wCmZzbCxjbGstc291cmNlIGluIHYzLgoKPiBObyBuZWVkIHRvIHJlcGVhdCBh
Ym92ZSwgSSB0aGluayBpdCdzIGEgZGVmYXVsdCBwb2xpY3kgdGhhdCB0byBoYXZlCj4gZGV2aWNl
IHN0YXR1cyBzZXQgYXMgZGlzYWJsZWQsIHRoZW4gZW5hYmxlIGF0IGJvYXJkIERUIGxldmVsLgoK
U3VyZSwgSSdsbCBkcm9wIHRoYXQgcGFyYWdyYXBoIHRvby4KClRoYW5rcywKUGVuZyBTaHVuCgpP
biBNb24sIERlYyAyMSwgMjAyNiBhdCA2OjUz4oCvUE0gWWl4dW4gTGFuIDxkbGFuQGtlcm5lbC5v
cmc+IHdyb3RlOgo+Cj4gSGkgUGVuZywKPgo+IE9uIDE2OjM1IE1vbiAyMSBEZWMgICAgICwgUGVu
ZyBTaHVuIHZpYSBCNCBSZWxheSB3cm90ZToKPiA+IEZyb206IFBlbmcgU2h1biA8cGVuZ3NodW4y
MDA3QGdtYWlsLmNvbT4KPiA+Cj4gPiBBZGQgdGhlIGZpdmUgRmxleENBTiBjb250cm9sbGVycyBp
biB0aGUgYXBwbGljYXRpb24gcHJvY2Vzc29yCj4gPiBkb21haW4uIEVhY2ggaGFzIGEgMTYgS2lC
IHJlZ2lzdGVyIHdpbmRvdywgYW4gQVBCIGJ1cyBjbG9jaywgYQo+ID4gZnVuY3Rpb25hbCBjbG9j
ayBhbmQgYW4gQVBCQyByZXNldC4KPiA+Cj4gLi4KPiA+IFNlbGVjdCBwcm90b2NvbCBjbG9jayBz
b3VyY2UgMCBhcyBpbiB0aGUgdmVuZG9yIGRldmljZSB0cmVlLiBUaGUKPiA+IGRyaXZlciBkZWZh
dWx0cyB0byBzb3VyY2UgMSBpZiB0aGUgcHJvcGVydHkgaXMgYWJzZW50LiBMZWF2ZSB0aGUKPiA+
IGZ1bmN0aW9uYWwgY2xvY2sgcmF0ZSB1bmNoYW5nZWQgYW5kIHVzZSB0aGUgSU5UMCBpbnRlcnJ1
cHQgZm9yCj4gPiBlYWNoIGNvbnRyb2xsZXIsIG1hdGNoaW5nIHRoZSB2ZW5kb3IgY29uZmlndXJh
dGlvbi4KPiA+Cj4gQ291bGQgeW91IGNsYXJpZnkgdGhlIGFjdHVhbCByZWFzb24gYmVoaW5kIHRv
IGNob29zZSBjbG9jayBzb3VyY2UgMCwKPiBvciB3aGF0IHRoZSByZWdpc3RlciBiaXQgRkxFWENB
Tl9DVFJMX0NMS19TUkMgbWVhbnMgZm9yIFNwYWNlbWlUIElQPwo+IE5vdCB3ZSBkbyBsaWtlIHRo
aXMgYnV0IGNvcHkgZnJvbSB2ZW5kb3IuCj4KPiA+IEtlZXAgdGhlIG5vZGVzIGRpc2FibGVkIHNv
IGJvYXJkcyBjYW4gZW5hYmxlIHRoZSBjb250cm9sbGVycyB0aGV5Cj4gPiByb3V0ZSB0byBhIHRy
YW5zY2VpdmVyLgo+ID4KPiBObyBuZWVkIHRvIHJlcGVhdCBhYm92ZSwgSSB0aGluayBpdCdzIGEg
ZGVmYXVsdCBwb2xpY3kgdGhhdCB0byBoYXZlCj4gZGV2aWNlIHN0YXR1cyBzZXQgYXMgZGlzYWJs
ZWQsIHRoZW4gZW5hYmxlIGF0IGJvYXJkIERUIGxldmVsLgo+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBQ
ZW5nIFNodW4gPHBlbmdzaHVuMjAwN0BnbWFpbC5jb20+Cj4gPiAtLS0KPiA+ICBhcmNoL3Jpc2N2
L2Jvb3QvZHRzL3NwYWNlbWl0L2szLmR0c2kgfCA2MCArKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysKPiA+ICAxIGZpbGUgY2hhbmdlZCwgNjAgaW5zZXJ0aW9ucygrKQo+ID4KPiA+
IGRpZmYgLS1naXQgYS9hcmNoL3Jpc2N2L2Jvb3QvZHRzL3NwYWNlbWl0L2szLmR0c2kgYi9hcmNo
L3Jpc2N2L2Jvb3QvZHRzL3NwYWNlbWl0L2szLmR0c2kKPiA+IGluZGV4IGU4OWQyY2M1Y2E4Yy4u
NzE2Yzc1MTVkNzc3IDEwMDY0NAo+ID4gLS0tIGEvYXJjaC9yaXNjdi9ib290L2R0cy9zcGFjZW1p
dC9rMy5kdHNpCj4gPiArKysgYi9hcmNoL3Jpc2N2L2Jvb3QvZHRzL3NwYWNlbWl0L2szLmR0c2kK
PiA+IEBAIC0xMjc2LDYgKzEyNzYsNjYgQEAKPiA+ICAgICAgICAgICAgICAgICAgICAgICBzdGF0
dXMgPSAiZGlzYWJsZWQiOwo+ID4gICAgICAgICAgICAgICB9Owo+ID4KPiA+ICsgICAgICAgICAg
ICAgY2FuMDogY2FuQGQ0MDI4MDAwIHsKPiA+ICsgICAgICAgICAgICAgICAgICAgICBjb21wYXRp
YmxlID0gInNwYWNlbWl0LGszLWZsZXhjYW4iLCAic3BhY2VtaXQsazEtZmxleGNhbiI7Cj4gPiAr
ICAgICAgICAgICAgICAgICAgICAgcmVnID0gPDB4MCAweGQ0MDI4MDAwIDB4MCAweDQwMDA+Owo+
ID4gKyAgICAgICAgICAgICAgICAgICAgIGNsb2NrcyA9IDwmc3lzY29uX2FwYmMgQ0xLX0FQQkNf
Q0FOMF9CVVM+LAo+ID4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIDwmc3lzY29uX2Fw
YmMgQ0xLX0FQQkNfQ0FOMD47Cj4gPiArICAgICAgICAgICAgICAgICAgICAgY2xvY2stbmFtZXMg
PSAiaXBnIiwgInBlciI7Cj4gPiArICAgICAgICAgICAgICAgICAgICAgcmVzZXRzID0gPCZzeXNj
b25fYXBiYyBSRVNFVF9BUEJDX0NBTjA+Owo+ID4gKyAgICAgICAgICAgICAgICAgICAgIGludGVy
cnVwdHMgPSA8MTYxIElSUV9UWVBFX0xFVkVMX0hJR0g+Owo+ID4gKyAgICAgICAgICAgICAgICAg
ICAgIGZzbCxjbGstc291cmNlID0gL2JpdHMvIDggPDA+Owo+ID4gKyAgICAgICAgICAgICAgICAg
ICAgIHN0YXR1cyA9ICJkaXNhYmxlZCI7Cj4gPiArICAgICAgICAgICAgIH07Cj4gPiArCj4gPiAr
ICAgICAgICAgICAgIGNhbjE6IGNhbkBkNDAyYzAwMCB7Cj4gPiArICAgICAgICAgICAgICAgICAg
ICAgY29tcGF0aWJsZSA9ICJzcGFjZW1pdCxrMy1mbGV4Y2FuIiwgInNwYWNlbWl0LGsxLWZsZXhj
YW4iOwo+ID4gKyAgICAgICAgICAgICAgICAgICAgIHJlZyA9IDwweDAgMHhkNDAyYzAwMCAweDAg
MHg0MDAwPjsKPiA+ICsgICAgICAgICAgICAgICAgICAgICBjbG9ja3MgPSA8JnN5c2Nvbl9hcGJj
IENMS19BUEJDX0NBTjFfQlVTPiwKPiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICA8
JnN5c2Nvbl9hcGJjIENMS19BUEJDX0NBTjE+Owo+ID4gKyAgICAgICAgICAgICAgICAgICAgIGNs
b2NrLW5hbWVzID0gImlwZyIsICJwZXIiOwo+ID4gKyAgICAgICAgICAgICAgICAgICAgIHJlc2V0
cyA9IDwmc3lzY29uX2FwYmMgUkVTRVRfQVBCQ19DQU4xPjsKPiA+ICsgICAgICAgICAgICAgICAg
ICAgICBpbnRlcnJ1cHRzID0gPDE2MyBJUlFfVFlQRV9MRVZFTF9ISUdIPjsKPiA+ICsgICAgICAg
ICAgICAgICAgICAgICBmc2wsY2xrLXNvdXJjZSA9IC9iaXRzLyA4IDwwPjsKPiA+ICsgICAgICAg
ICAgICAgICAgICAgICBzdGF0dXMgPSAiZGlzYWJsZWQiOwo+ID4gKyAgICAgICAgICAgICB9Owo+
ID4gKwo+ID4gKyAgICAgICAgICAgICBjYW4yOiBjYW5AZDQwMzQwMDAgewo+ID4gKyAgICAgICAg
ICAgICAgICAgICAgIGNvbXBhdGlibGUgPSAic3BhY2VtaXQsazMtZmxleGNhbiIsICJzcGFjZW1p
dCxrMS1mbGV4Y2FuIjsKPiA+ICsgICAgICAgICAgICAgICAgICAgICByZWcgPSA8MHgwIDB4ZDQw
MzQwMDAgMHgwIDB4NDAwMD47Cj4gPiArICAgICAgICAgICAgICAgICAgICAgY2xvY2tzID0gPCZz
eXNjb25fYXBiYyBDTEtfQVBCQ19DQU4yX0JVUz4sCj4gPiArICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgPCZzeXNjb25fYXBiYyBDTEtfQVBCQ19DQU4yPjsKPiA+ICsgICAgICAgICAgICAg
ICAgICAgICBjbG9jay1uYW1lcyA9ICJpcGciLCAicGVyIjsKPiA+ICsgICAgICAgICAgICAgICAg
ICAgICByZXNldHMgPSA8JnN5c2Nvbl9hcGJjIFJFU0VUX0FQQkNfQ0FOMj47Cj4gPiArICAgICAg
ICAgICAgICAgICAgICAgaW50ZXJydXB0cyA9IDwxNjUgSVJRX1RZUEVfTEVWRUxfSElHSD47Cj4g
PiArICAgICAgICAgICAgICAgICAgICAgZnNsLGNsay1zb3VyY2UgPSAvYml0cy8gOCA8MD47Cj4g
PiArICAgICAgICAgICAgICAgICAgICAgc3RhdHVzID0gImRpc2FibGVkIjsKPiA+ICsgICAgICAg
ICAgICAgfTsKPiA+ICsKPiA+ICsgICAgICAgICAgICAgY2FuMzogY2FuQGQ0MDM4MDAwIHsKPiA+
ICsgICAgICAgICAgICAgICAgICAgICBjb21wYXRpYmxlID0gInNwYWNlbWl0LGszLWZsZXhjYW4i
LCAic3BhY2VtaXQsazEtZmxleGNhbiI7Cj4gPiArICAgICAgICAgICAgICAgICAgICAgcmVnID0g
PDB4MCAweGQ0MDM4MDAwIDB4MCAweDQwMDA+Owo+ID4gKyAgICAgICAgICAgICAgICAgICAgIGNs
b2NrcyA9IDwmc3lzY29uX2FwYmMgQ0xLX0FQQkNfQ0FOM19CVVM+LAo+ID4gKyAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIDwmc3lzY29uX2FwYmMgQ0xLX0FQQkNfQ0FOMz47Cj4gPiArICAg
ICAgICAgICAgICAgICAgICAgY2xvY2stbmFtZXMgPSAiaXBnIiwgInBlciI7Cj4gPiArICAgICAg
ICAgICAgICAgICAgICAgcmVzZXRzID0gPCZzeXNjb25fYXBiYyBSRVNFVF9BUEJDX0NBTjM+Owo+
ID4gKyAgICAgICAgICAgICAgICAgICAgIGludGVycnVwdHMgPSA8MTY3IElSUV9UWVBFX0xFVkVM
X0hJR0g+Owo+ID4gKyAgICAgICAgICAgICAgICAgICAgIGZzbCxjbGstc291cmNlID0gL2JpdHMv
IDggPDA+Owo+ID4gKyAgICAgICAgICAgICAgICAgICAgIHN0YXR1cyA9ICJkaXNhYmxlZCI7Cj4g
PiArICAgICAgICAgICAgIH07Cj4gPiArCj4gPiArICAgICAgICAgICAgIGNhbjQ6IGNhbkBkNDAz
YzAwMCB7Cj4gPiArICAgICAgICAgICAgICAgICAgICAgY29tcGF0aWJsZSA9ICJzcGFjZW1pdCxr
My1mbGV4Y2FuIiwgInNwYWNlbWl0LGsxLWZsZXhjYW4iOwo+ID4gKyAgICAgICAgICAgICAgICAg
ICAgIHJlZyA9IDwweDAgMHhkNDAzYzAwMCAweDAgMHg0MDAwPjsKPiA+ICsgICAgICAgICAgICAg
ICAgICAgICBjbG9ja3MgPSA8JnN5c2Nvbl9hcGJjIENMS19BUEJDX0NBTjRfQlVTPiwKPiA+ICsg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICA8JnN5c2Nvbl9hcGJjIENMS19BUEJDX0NBTjQ+
Owo+ID4gKyAgICAgICAgICAgICAgICAgICAgIGNsb2NrLW5hbWVzID0gImlwZyIsICJwZXIiOwo+
ID4gKyAgICAgICAgICAgICAgICAgICAgIHJlc2V0cyA9IDwmc3lzY29uX2FwYmMgUkVTRVRfQVBC
Q19DQU40PjsKPiA+ICsgICAgICAgICAgICAgICAgICAgICBpbnRlcnJ1cHRzID0gPDE2OSBJUlFf
VFlQRV9MRVZFTF9ISUdIPjsKPiA+ICsgICAgICAgICAgICAgICAgICAgICBmc2wsY2xrLXNvdXJj
ZSA9IC9iaXRzLyA4IDwwPjsKPiA+ICsgICAgICAgICAgICAgICAgICAgICBzdGF0dXMgPSAiZGlz
YWJsZWQiOwo+ID4gKyAgICAgICAgICAgICB9Owo+ID4gKwo+ID4gICAgICAgICAgICAgICBzcGkw
OiBzcGlAZDQwNDAwMDAgewo+ID4gICAgICAgICAgICAgICAgICAgICAgIGNvbXBhdGlibGUgPSAi
c3BhY2VtaXQsazMtc3BpIiwgInNwYWNlbWl0LGsxLXNwaSI7Cj4gPiAgICAgICAgICAgICAgICAg
ICAgICAgcmVnID0gPDB4MCAweGQ0MDQwMDAwIDB4MCAweDMwPjsKPiA+Cj4gPiAtLQo+ID4gMi41
Ni4xCj4gPgo+ID4KPgo+IC0tCj4gWWl4dW4gTGFuIChkbGFuKQoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0Cmxp
bnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
