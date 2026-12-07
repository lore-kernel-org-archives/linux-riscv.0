Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C424A606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 20:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=14BTVN/L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfPqJNP/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oR4VW8rDciwaWKZoQ/FtCwYkfRZvxQmlFcWGFUs6KO8=; b=14BTVN/L4yjSyWP5wb3KDijG62
	FheEIH1S/0a4BEaRH5oXsZZuoASHfLqbbBovSqAxjaG+eFVy23VF1Cx7ppCWURXkn+Nlrc+1dGJJF
	qas0P86dm6OS1sW0tWX4SGxQwOuWxngcrmriAR1fcdW/yaZS5XqY1JmD5k6pABPfucOflqkKR5GdB
	p7P5vXYmM6WcQ2a6DT8R21bWAWylBUosacwDDwWZ+itZzltCOsw1TPZTWLT0e/omNzi+OEpa6Jv0O
	kb0yKspACzUfbQlvKOhRZo4IoHqPbScdL9LZoITfLqWGVOcT5Hf8JSUOAFTy9xkCNbq+wQfYHYOHh
	jTrC1msg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf3i-00000007Aql-1qdP;
	Mon, 07 Dec 2026 20:11:38 +0000
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf3Z-00000007AmQ-0Bol
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 20:11:37 +0000
Received: by mail-pl1-x62b.google.com with SMTP id d9443c01a7336-2f052ae3c86so23352295ad.1
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 12:11:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796674287; cv=none;
        d=google.com; s=arc-20260327;
        b=ME5R7RY7uUL8sqfq5+7yLYwPrw5fECtZBtODA7WIwgjNfRmhfszhvpTLPLMO3lB4OP
         tKN0cG5jcZ5A6swdwlyEo7VRLaLbhFXJNgtNFNFVbg7w1Yw1e4Prvq05dHm05C7yg3f5
         kCT9vWv9iS5vuL+d7vrcMgKX94jHjiON42MKJtVNhCwFtgQFQ58u2uH+uk1dbUjtvr2H
         YV0eE49NJfqSotwImegj1oXYUGzUccTi0DhDcH4Fy5/j2VeIQ2xV+ZTN55xRJt/2Lt9Q
         wJvbLnEs8T43oDzWqyPPuXhY9GORPbuhtst+I50e/23G/pBgu/8bc6te1B+oYZrYTGO5
         SfVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lx8uM5uHNeiO1XiSARs4JVSQxeM1iwOvQ5C/LZRWP/M=;
        fh=/wcvbAHmMYF/71gcllLXl7CWTF3HkJ0OCb9AsI7zG/c=;
        b=D08cmerT4miFWI+Jq9MCvTM4rZbJdrpD0EVNQLpzV5cfkhtLQdaOTXVcYydp/2lsd/
         /16d+6Khvs+GHVT/qiF3slT/GnEBKCz8kyho5pgU1zLi6/52Kp+H4/mvMiI98NfwIMJw
         inhA0wdvPbdNk/Pey6f+Ie1jOmXjbkHUu02UelpXhJOCD6VZtbHvPuMjufn6fUTY9kwy
         xgN6RxBaXC1AuRaq+qH+slSuPy6TDrFhukRJEGED1616GUqnF9qYZzpOzmuMq7Pg5CWp
         WYgBFmfvl2Xxb6DgZ4dogPHwzsahaUN4uwJ1UrPcN08PPWIsf7K0vKfgIM0FtuXevkPI
         a5qg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796674287; x=1797279087; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lx8uM5uHNeiO1XiSARs4JVSQxeM1iwOvQ5C/LZRWP/M=;
        b=AfPqJNP/rH9VdbK22A5DxpAI3ZvIIo77peHUKyvpsEb+q4QBolUC4d5y02BUPh5KEf
         brFTN5ZEEu8IxYTD1Aisb4n9aSqZQwsSXlOnC5mHVAAJNCj8x9QMlUnMI44hexUU8041
         HR042IkRHsrusuWaRz8RmjyYhRl3rlC6QQDoB1PYeW+sRaqWMaTk6a1Emtaa4JvoR5ck
         jrAmOdugbTdi9q8f78GrrumCpM1SBA84Qw7mjTHMlGWEaZSyVRUWhppKg/w6wiEtUy9E
         UgJgrIk1gerbPKrwuXSdvqgtZZxrmguv1Idb71dWjgZvbZXOdPlONzli5meGWDGSYmT5
         e4VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674287; x=1797279087;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lx8uM5uHNeiO1XiSARs4JVSQxeM1iwOvQ5C/LZRWP/M=;
        b=e390JvkW7zSw1ogcyyR7HcLY4ynYpVxQdfKRRBL5DzpHD+YXQ7Xz+NaFjIreaYV8uq
         vXcDyIY2VuLGNXDaWz2NqNfuLH8i5kh3gRL9a0LX3t8mSeHWT5qq9Ydnmfx+voDR9dk8
         OGN3vP6o/9QPtexN5wCuCt0btg/Ir80LSnZzgaK4dsDqH5cnHv194iocJuIj1LUD3G+f
         5KvUJDAXFs927P4u+8O8cTSY0DLVUpur7qB4mEqkXguRHXI6TUTLKIC/yeReHn4yevTG
         mpdwRDBY8AXU8wQCs4EcVtkCK+R3yuBof03kwceBtlnb9CryzDf9UiVU4FTs5T5DgkDF
         PKBA==
X-Forwarded-Encrypted: i=1; AL+hErGt4IZ57q/Zsdr/siAYxYUzbRfkp7YMTOE1K3TfdjEa3QdbTkpQNJMpyoP7KipVAKIxHxMZQqlyjEl6tA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEAW/0Zc2UAvbptVPfCvdJZwTwIEepgTQ52X/Bl1wOQ4lDp51et
	7omtL99p6N422EvjFGD4FSt8wbA/kU7bB7cBE9IHr1khBudMl7dUYG1NvNpIdizckHt0a/UlrlB
	MfieMdm/KsayY03DRDFnu0mW3E+4J6DI=
X-Gm-Gg: AZFdTZcRYSu528HHOnr0xcL23xhb3mFHJCM89omtC6LRsUSv88QT1CWkG5iCX8s9Irb
	gcqsFLToPzLbgaipepB2Of/Sbuh5j127vtXG2E6Vyjxrm4d0kNvOb/Ul2q+3phZYZGU3JmL0nz1
	ELPTHMvM7qkzgYpU7AaafYEcxyuZk+00b5tJ9Zb5Sy7b0YAs9k/Ft0zG7MjygP4dLOH+RsqGwle
	hsu87iWyBo0rTJ1w0xgqjCnnYuAOWcM7bXUaAYdG9oQkLt5PZoKZWDzoqd2l3nri7JWQjwN+MWP
	SajvqqVJFOn3tY35Iclb2S9E8PicSlawNaRoXta47du30MH9n31qSs37emunI4vQAhHoSm/Kfhd
	9nYOmr8tgQbSxkubzW2kfcsmJTE8u8hxHPkdRaQ==
X-Received: by 2002:a17:903:2391:b0:2e6:1828:59fa with SMTP id
 d9443c01a7336-2f1ba13d27emr119371315ad.18.1796674286806; Mon, 07 Dec 2026
 12:11:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118-orangepi-gpu-v2-1-f68676f844eb@gmail.com> <d148927af0eecb9cbe564f53fbccfd9b0980daea.camel@imgtec.com>
In-Reply-To: <d148927af0eecb9cbe564f53fbccfd9b0980daea.camel@imgtec.com>
From: Iker Pedrosa <ikerpedrosam@gmail.com>
Date: Mon, 7 Dec 2026 21:10:00 +0100
X-Gm-Features: Aa3M54pHgiTKtxZ0j9TSYYUetKOSFmSCrDK3KWZGz_lnsHiaUR_Y9RvVBnQNllA
Message-ID: <CABdCQ=Mr+omm9wbGOAibk-U3Ceo=cjzn=dm-H09bMjCo0Rot2Q@mail.gmail.com>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k1: add PowerVR GPU device node
To: Alessio Belle <Alessio.Belle@imgtec.com>
Cc: "alex@ghiti.fr" <alex@ghiti.fr>, Luigi Santivetti <Luigi.Santivetti@imgtec.com>, 
	"robh@kernel.org" <robh@kernel.org>, "tzimmermann@suse.de" <tzimmermann@suse.de>, 
	"simona@ffwll.ch" <simona@ffwll.ch>, 
	"imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>, 
	"mripard@kernel.org" <mripard@kernel.org>, "pjw@kernel.org" <pjw@kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, 
	"maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>, 
	"troy.mitchell@linux.spacemit.com" <troy.mitchell@linux.spacemit.com>, 
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, "palmer@dabbelt.com" <palmer@dabbelt.com>, 
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "spacemit@lists.linux.dev" <spacemit@lists.linux.dev>, 
	"dlan@kernel.org" <dlan@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>, 
	"airlied@gmail.com" <airlied@gmail.com>, 
	"linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>, 
	"aou@eecs.berkeley.edu" <aou@eecs.berkeley.edu>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_121129_164235_72870BC5 
X-CRM114-Status: GOOD (  11.29  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpFbCBqdWUsIDMgZGljIDIwMjYgYSBsYXMgMTg6MTUsIEFsZXNzaW8gQmVsbGUKKDxBbGVz
c2lvLkJlbGxlQGltZ3RlYy5jb20+KSBlc2NyaWJpw7M6Cj4gSXMgdGhpcyBNZXNhIHZlcnNpb24g
PCAyNS4zLjAgYW5kIGlmIHNvLCBhbnkgcGFydGljdWxhciByZWFzb24gZm9yIHVzaW5nIHRoYXQK
PiB2ZXJzaW9uIChvbmUgdGhhdCBzdGlsbCBoYXMgdGhlIC1leHBlcmltZW50YWwgdGFnKT8KCkhv
bmVzdGx5LCBJIGRvbid0IHJlY2FsbCB0aGUgZXhhY3QgTWVzYSB2ZXJzaW9uIEkgaGFkIG9uIG15
IGluaXRpYWwgdGVzdApzZXR1cCBhbmQgSSBoYXZlIHNpbmNlIHJlaW5zdGFsbGVkIHRoZSBzeXN0
ZW0sIHNvIEkgY2FuJ3QgY2hlY2sgaXQgYW55bW9yZS4KSSBsaWtlbHkganVzdCB3cm90ZSBgaW1h
Z2luYXRpb24tZXhwZXJpbWVudGFsYCBvdXQgb2YgaGFiaXQuIEhvd2V2ZXIsIHlvdXIKZW1haWwg
Z290IG1lIGxvb2tpbmcgaW50byB0aGlzIGFuZCBJIGVuZGVkIHVwIGVuYWJsaW5nIHRoZSBgaW1h
Z2luYXRpb25gCmRyaXZlciBvbiBNZXNhIDI2LjIuOCAobW9zdCBsaWtlbHkgaXQgd2Fzbid0IGVu
YWJsZWQgaW4gbXkgcHJldmlvdXMgc2V0dXAKZWl0aGVyKS4KCj4gRGlkIHlvdSBvbmx5IGRvIGxv
d2VyIGxldmVsIHRlc3RpbmcgbGlrZSBhYm92ZSwgb3IgYWxzbyB0cmllZCBydW5uaW5nIGNvbXBs
ZXgKPiBhcHBsaWNhdGlvbnMgYW5kIHBvc3NpYmx5IFZ1bGthbiBDVFM/Cj4gRG8geW91IGhhdmUg
YSB2dWxrYW5pbmZvIC0tc3VtbWFyeSB0byBzaGFyZT8KCkluaXRpYWxseSBJIGhhZCBvbmx5IHRl
c3RlZCB0aGUgbG93LWxldmVsIGtlcm5lbCBicmluZy11cCBwYXRoLiBBZnRlcgplbmFibGluZyBg
LUR2dWxrYW4tZHJpdmVycz1pbWFnaW5hdGlvbmAgb24gTWVzYSAyNi4yLjggZm9yIHJpc2N2NjQs
IEkgcmFuCnVzZXJzcGFjZSB0ZXN0cyBvbiB0aGUgYm9hcmQgKHdpdGggYHBvd2VydnIuZXhwX2h3
X3N1cHBvcnQ9MWAgb24gdGhlIGtlcm5lbApzaWRlIGFuZCBgUFZSX0lfV0FOVF9BX0JST0tFTl9W
VUxLQU5fRFJJVkVSPTFgIGluIHVzZXJzcGFjZSkuCgpJIGhhdmVuJ3QgcnVuIFZ1bGthbiBDVFMg
YW5kIFdheWxhbmQgV1NJIHN3YXBjaGFpbiBjcmVhdGlvbiBjdXJyZW50bHkgaGl0cwphIG51bGwt
cG9pbnRlciBkZXJlZmVyZW5jZSBpbiBNZXNhLCBzbyBJIHRlc3RlZCByZW5kZXJpbmcgdXNpbmcg
dGhlCmhlYWRsZXNzIHN1cmZhY2UKZXh0ZW5zaW9uLiBBbGwgYmVuY2htYXJrIHNjZW5lcyAodmVy
dGV4LCB0ZXh0dXJlLCBzaGFkaW5nLCBlZmZlY3QyZCwKZGVza3RvcCwgY3ViZSwKY2xlYXIpIGNv
bXBsZXRlZCBjbGVhbmx5IHdpdGhvdXQgR1BVIGhhbmdzOgoKYHZ1bGthbmluZm8gLS1zdW1tYXJ5
YCBkZXZpY2Ugb3V0cHV0OgoKICBEZXZpY2VzOgogID09PT09PT09CiAgR1BVMDoKICBhcGlWZXJz
aW9uICAgICAgICAgPSAxLjIuMzU0CiAgZHJpdmVyVmVyc2lvbiAgICAgID0gMjYuMi44CiAgdmVu
ZG9ySUQgICAgICAgICAgID0gMHgxMDEwCiAgZGV2aWNlSUQgICAgICAgICAgID0gMHgzNjA1MjE4
MgogIGRldmljZVR5cGUgICAgICAgICA9IFBIWVNJQ0FMX0RFVklDRV9UWVBFX0lOVEVHUkFURURf
R1BVCiAgZGV2aWNlTmFtZSAgICAgICAgID0gUG93ZXJWUiBCLVNlcmllcyBCWEUtMi0zMiBNQzEK
ICBkcml2ZXJJRCAgICAgICAgICAgPSBEUklWRVJfSURfSU1BR0lOQVRJT05fT1BFTl9TT1VSQ0Vf
TUVTQQogIGRyaXZlck5hbWUgICAgICAgICA9IEltYWdpbmF0aW9uIG9wZW4tc291cmNlIE1lc2Eg
ZHJpdmVyCiAgZHJpdmVySW5mbyAgICAgICAgID0gTWVzYSAyNi4yLjgKICBjb25mb3JtYW5jZVZl
cnNpb24gPSAxLjQuMy4zCgpgdmttYXJrIC0td2luc3lzIGhlYWRsZXNzIC0tcHJlc2VudC1tb2Rl
IGZpZm9gIHJlc3VsdHM6CgogIFt2ZXJ0ZXhdIGRldmljZS1sb2NhbD10cnVlOiBGUFM6IDE2MiBG
cmFtZVRpbWU6IDYuMTczIG1zCiAgW3ZlcnRleF0gZGV2aWNlLWxvY2FsPWZhbHNlOiBGUFM6IDE2
MyBGcmFtZVRpbWU6IDYuMTM1IG1zCiAgW3RleHR1cmVdIGFuaXNvdHJvcHk9MDogRlBTOiAxNjQg
RnJhbWVUaW1lOiA2LjA5OCBtcwogIFt0ZXh0dXJlXSBhbmlzb3Ryb3B5PTE2OiBGUFM6IDE2MyBG
cmFtZVRpbWU6IDYuMTM1IG1zCiAgW3NoYWRpbmddIHNoYWRpbmc9Z291cmF1ZDogRlBTOiAxMDMg
RnJhbWVUaW1lOiA5LjcwOSBtcwogIFtzaGFkaW5nXSBzaGFkaW5nPWJsaW5uLXBob25nLWluZjog
RlBTOiA3NyBGcmFtZVRpbWU6IDEyLjk4NyBtcwogIFtzaGFkaW5nXSBzaGFkaW5nPXBob25nOiBG
UFM6IDU1IEZyYW1lVGltZTogMTguMTgyIG1zCiAgW3NoYWRpbmddIHNoYWRpbmc9Y2VsOiBGUFM6
IDU1IEZyYW1lVGltZTogMTguMTgyIG1zCiAgW2VmZmVjdDJkXSBrZXJuZWw9ZWRnZTogRlBTOiA1
NSBGcmFtZVRpbWU6IDE4LjE4MiBtcwogIFtlZmZlY3QyZF0ga2VybmVsPWJsdXI6IEZQUzogMjkg
RnJhbWVUaW1lOiAzNC40ODMgbXMKICBbZGVza3RvcF0gPGRlZmF1bHQ+OiBGUFM6IDU2IEZyYW1l
VGltZTogMTcuODU3IG1zCiAgW2N1YmVdIDxkZWZhdWx0PjogRlBTOiAzNDQgRnJhbWVUaW1lOiAy
LjkwNyBtcwogIFtjbGVhcl0gPGRlZmF1bHQ+OiBGUFM6IDg0OCBGcmFtZVRpbWU6IDEuMTc5IG1z
CiAgdmttYXJrIFNjb3JlOiAxNzQKCk9uIGEgcmVsYXRlZCBub3RlOiB3b3VsZCB5b3UgYmUgb3Bl
biB0byBhIGtlcm5lbCBwYXRjaCBhZGRpbmcgdGhlClNwYWNlbWlUIEsxIEdQVSAoQlZOQyAzNi4y
OS41Mi4xODIpIHRvIGBQVlJfR1BVX0VYUEVSSU1FTlRBTGAgaW4gdGhlClBvd2VyVlIgRFJNIGRy
aXZlcj8KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxp
bnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
