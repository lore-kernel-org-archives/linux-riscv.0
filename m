Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C45606A32F
	for <linux-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 18:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g/LxfkRw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=gIQiauRo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4Frv48DEx7WAwWYhrwOM+Z64dsDS8YWa/YR31/74WRc=; b=g/LxfkRwym6eddZ4dKksqRiZ8V
	4Co0PRTdRoMjttlnuxZI+tNjsbTIEjxwHsoRzoUzxVjKmLOaAzo8p+qF3/JLolUCrpVdyj2/1FxyB
	kqiM4lbdm/e+92LXWRM6IbRzaYJaU7G1+ad5Ir3nTJ5Cd3UEpabV21jCRQk+jSq1v6r1Gy44ftYSn
	w4f1qHE90lBtTNW7nJZ/+Ygp+1tYKIluPN67KWHLg0G6kwo096TmEa1UOMWT22k4S/laNePsQFYoG
	QAiBpCHSQxEW4k0C2YDmzeV03MLm+v2lMNGIWnyriW/rRrf32V3Yh/XGs4ivloK/O35HtA1/+B2Jo
	y2gxy9Iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xezWM-00000005Fky-3iZ9;
	Sat, 19 Dec 2026 18:51:06 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xezWK-00000005FkX-0TDg
	for linux-riscv@lists.infradead.org;
	Sat, 19 Dec 2026 18:51:05 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4e8cea62795so835414f8f.0
        for <linux-riscv@lists.infradead.org>; Sat, 19 Dec 2026 10:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797706262; x=1798311062; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=avJiIwoq9BOYfZqIXpFjCYmSRQ4e1InZMHEKvpSMXfc=;
        b=gIQiauRo131VYvEmQfDbPvjRCfcMsIZ/qauowIWx7uUANupOa99aVJxcO/TuXLRgQN
         4CaRpkt8tLPmg+My1hWX1s+SlsCIWZaNh9WMyidsY+T7M/haSr33mWkU408kMheYr4/f
         g/15vmIUQaqazPLLusu+8bG66RMPcuuw6XYa9XZgfMIfEJjej1JqaHdJNsktJm1xNT49
         NCAuq+iDFRmSMH91rIQWRSxde2vd98+tdCgAkEAZBUuMjrREc9fo5cFUEBI32EMjgREy
         wCzRtp5Y7sY+NlqEyiZaY0ZnpmtbEWkhdTGfEa/K+M946e4ieIye19LUuZZuspoh8Uql
         nKCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706262; x=1798311062;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=avJiIwoq9BOYfZqIXpFjCYmSRQ4e1InZMHEKvpSMXfc=;
        b=0p563ZCe8AVsrvmfnfmnUhwcxgf0rA/rlA8n9psJpNUpdz7U9EPSn9yTwm18VfnYbX
         L/Yx1Q7CvtPnzrDToZ/7VD0Gk8BqU0KjCBYHAgxTlokcR2BWwB1oiCT1g37jB04cUy42
         09ejFFEG+5Ppd4UTORKB9mhoFOusMog/YqdxqP/MEv+OrAhfp7kToD92SS6xyC8tuB0e
         A2n0ApcJdqr4Azx9jL7RCfVeAF03Fu9ad9gCoZSCrAK5qFD4ynm0MuVZrLnbozxUcAim
         uTh9uWvkYBjo3pCK/kq5iz4jL1zONVhWUadeyXWtgZcBVWPP1aHzz44df58kNB2eV6KG
         eyJQ==
X-Forwarded-Encrypted: i=1; AL+hErHrg0apVPBKC0SGBJe66TH4eAA0gn9qsvQ0RmtDmWcq4KXL7ygeEv7F3CZGs6aiV8dplJ1zRk5W+trzUA==@lists.infradead.org
X-Gm-Message-State: AB4q+uE8bmtleV+R8MX4RjgAF42pTBoS4aV0K3GLTtL2oJE0TkG2F48A
	/gBcIkjiHVDZe893aUswKFojfbVM8bVP7aU8XhnHzSbLU1kwPuQpu9hAJ3FD9crf+4E=
X-Gm-Gg: AZFdTZeDzwxpHcwghZEuuo3/54KZ61cV2Ar8YxaHNfsMZOaKvSqees7IrxvzCHJU9Wd
	TLWuJ1GkBI0bUxgAasEp1jz+q3s6gwjm+xkty3O3j0+tWUrjIArBehFRYOCVh6As/4JUMtvoYEa
	ouZcAOwO1uOoXxGVIbIlKWecDtU2+SGZcQKe9KxXYjc8Ep03ilnZGWFA4HIziZ8oSKNWEfvezmX
	J/nErrY8J4W2ZhC7nA4mXf/JMXvlJL9JidtmOLvBb+v1qYzYvS1Bc2Vu213p52AFYRiqvvB+Drf
	HhNQNFxd/x663rRTl9Xu8cFu+2ipo8sjA0c77UcpQhYg3V0/4SozWaz1aGMXzxdX2a38oGu73Qu
	LLVlfa7FxyigknV+lh5boQBgifI7BR/fjqzliFt5ua+8MPN62iyl8gwZSgVpQ7yzxs/+/URbQXw
	6sSWGeQtkBatmaZk5KMjEaVMMGHTZ13xc4GUNjDKXDhVrVQ+KTh9jlWzqNaHvF3aQjZZXSqKgOV
	CHTtVzRWc98bhtvcQPaU3cDs3rqkE5Ch3l+xKFRCE67zrSspTK0C0tiG6cCddmSDPamgKAN9ie2
	pZuU5iSXmS71J5lND+6cjqyb2SqgU6u78WesuRGUYSY0NHEuGOZELBnCFwVp5NmBo3TYjWr1+6u
	6nFbvgvPRW3LCM3So53hO8Us8kZIak9A1UC+rXmIIgPSO4ghh8RQ=
X-Received: by 2002:a05:6000:616:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4ee50514436mr8106506f8f.1.1797706260788;
        Sat, 19 Dec 2026 10:51:00 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a452sm5745413f8f.32.2026.12.19.10.50.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 10:51:00 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Shuwei Wu <shuwei.wu@mailbox.org>
Cc: Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Andre Heider <a.heider@gmail.com>,
	Vincent Legoll <vincent.legoll@gmail.com>,
	=?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Natanael Copa <ncopa@alpinelinux.org>,
	spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: Re: [BUG] SpacemiT K1 (Orange Pi RV2): crashes and hangs with cpufreq-dt DVFS, stable with a single OPP
Date: Sat, 19 Dec 2026 19:50:54 +0100
Message-ID: <20261219185054.96141-1-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215222341.64978-1-varadi@v-m.hu>
References: <20261215222341.64978-1-varadi@v-m.hu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_105104_198694_427FEF8C 
X-CRM114-Status: GOOD (  11.56  )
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgU2h1d2VpLAoKUmVzdWx0cyBmcm9tIG15IGJvYXJkIChPcmFuZ2UgUGkgUlYyLCA0IEdCKSB3
aXRoIHlvdXIgc2VyaWVzLCBhcwpwcm9taXNlZC4gQWxsIHJ1bnMgYXJlIG9uIG15IDcuMy41LWJh
c2VkIHRyZWUuCgoxLiBZb3VyIHNlcmllcywgc3RvY2sgT1BQIHRhYmxlLCBzY2hlZHV0aWwKCiAg
IC0gWW91ciByZXByb2R1Y2VyOiBubyBmYXVsdC4KICAgLSBCb290IHNlcmllczogMTIvMTIgY2xl
YW4gYm9vdHMgKDYvMTMgd2l0aG91dCB0aGUgc2VyaWVzKS4gU28gdGhlCiAgICAgc2VyaWVzIGZp
eGVzIHRoZSBib290LXRpbWUgZmF1bHRzIGZvciBtZS4KICAgLSBDaHVybiBsb2FkICh0aGUgdHdv
IGRkIGxvb3BzIGZyb20gbXkgbGFzdCBtYWlsKTogc2lsZW50IGhhbmcgYWZ0ZXIKICAgICAxOC44
IGguIFNhbWUgc2lnbmF0dXJlIGFzIGJlZm9yZTogbm8gT29wcyBvciBwYW5pYyBpbiByYW1vb3Bz
LAogICAgIG5ldGNvbnNvbGUgc3RvcHMgYXQgdGhlIHNhbWUgcG9pbnQsIHRoZW4gdGhlIGhhcmR3
YXJlIHdhdGNoZG9nCiAgICAgcmVzZXRzIHRoZSBib2FyZC4gRm9yIGNvbXBhcmlzb24sIHRoZSBz
dG9jayB0YWJsZSB3aXRob3V0IHRoZQogICAgIHNlcmllcyBodW5nIGFmdGVyIDE0LjYgaC4gT25l
IHJ1biBlYWNoLCBzbyBJIHdvdWxkIG5vdCByZWFkCiAgICAgYW55dGhpbmcgaW50byB0aGUgZGlm
ZmVyZW5jZS4KCiAgIER1cmluZyB0aGF0IHJ1biBJIHJlY29yZGVkIGNwdWZyZXEgYW5kIHJlZ3Vs
YXRvciB0cmFjZSBldmVudHMgZm9yCiAgIDIwIHMgZXZlcnkgaG91ciAoMTkgc2FtcGxlcywgYWJv
dXQgMC41JSBvZiB0aGUgcnVuLCByb3VnaGx5IDIwMDAKICAgc3dpdGNoZXMgdG8gMS42IEdIeiBw
ZXIgc2FtcGxlKS4gSSBuZXZlciBjYXVnaHQgYSBjbHVzdGVyIGF0IDEuNiBHSHoKICAgd2hpbGUg
QlVDSzEgd2FzIGJlbG93IDEuMDUgVi4gVGhlIGNvdmVyYWdlIGlzIHRvbyB0aGluIHRvIHJ1bGUg
dGhhdAogICBvdXQsIGJ1dCBpdCBmaXRzIHRoZSBhbGwtT1BQcy1hdC0xLjA1IFYgaGFuZyBmcm9t
IG15IGxhc3QgbWFpbC4KCjIuIFNpbmdsZSBPUFAgYXQgMTIyOC44IE1IeiwgMS4wNSBWLCBib3Ro
IGNsdXN0ZXJzCgogICBTYW1lIGtlcm5lbCB3aXRob3V0IHlvdXIgc2VyaWVzLCBEVEIgd2l0aCBv
bmUgT1BQIHBlciBjbHVzdGVyCiAgICgxMjI4LjggTUh6LCBDUFUgY2xvY2sgZnJvbSBwbGwxX2Qy
XzEyMjhwOCwgMS4wNSBWKSwgc28gbm8gZnJlcXVlbmN5CiAgIG9yIHZvbHRhZ2UgdHJhbnNpdGlv
bnMuIENodXJuIGxvYWQgZm9yIDQ4IGg6IG5vIGZhdWx0LiBUaGUgYm9hcmQgd2FzCiAgIHN0aWxs
IHVwIHdpdGggdGhlIGxvYWQgcnVubmluZyBhdCA3MSBoLCB3aGVuIEkgc3RvcHBlZCBpdC4KClNv
IGZhciwgdGhlbjoKCiAgZml4ZWQgMS42IEdIeiwgMS4wNSBWICAgICAgICAgICAgICAgICAgICAg
ICA0OCBoLCBjbGVhbgogIGZpeGVkIDEyMjguOCBNSHosIDEuMDUgViAgICAgICAgICAgICAgICAg
ICAgNDggaCwgY2xlYW4gKDcxIGggdXApCiAgc3RvY2sgdGFibGUgKyBzY2hlZHV0aWwgICAgICAg
ICAgICAgICAgICAgICBoYW5nIGF0IDE0LjYgaAogIHN0b2NrIHRhYmxlICsgc2NoZWR1dGlsICsg
eW91ciBzZXJpZXMgICAgICAgaGFuZyBhdCAxOC44IGgKICBhbGwgT1BQcyBhdCAxLjA1IFYgKyBz
Y2hlZHV0aWwgICAgICAgICAgICAgIGhhbmcgYXQgMzcgbWluCgpCb3RoIGZpeGVkIGZyZXF1ZW5j
aWVzIGFyZSBzdGFibGUgYW5kIG5laXRoZXIgdGhlIHZvbHRhZ2Ugbm9yIHRoZQoxMjI4LjggTUh6
IGNsb2NrIHNldHVwIGFsb25lIHRyaWdnZXJzIGl0LiBUaGUgaGFuZyBuZWVkcyBmcmVxdWVuY3kK
dHJhbnNpdGlvbnMsIGFuZCB5b3VyIHNlcmllcyBkb2VzIG5vdCByZW1vdmUgaXQgb24gbXkgYm9h
cmQuIFdpdGgKRnLDqWTDqXJpYydzIGNsZWFuIDEyIGggQlBJLUYzIHJ1biBpbiBtaW5kLCB0aGlz
IG1heSBzdGlsbCBiZSBzcGVjaWZpYyB0bwpteSBib2FyZCBvciB0cmVlLgoKSSBhbSBrZWVwaW5n
IHRoZSBib2FyZCBvbiB0aGUgc2luZ2xlIDEuNiBHSHogT1BQIGluIHByb2R1Y3Rpb24uIElmIHlv
dQpoYXZlIGEgZGVidWcgcGF0Y2ggb3IgYSB0cmFjZXBvaW50IHNldCB5b3Ugd291bGQgbGlrZSBt
ZSB0byBydW4sIEkgY2FuCmRvIGFub3RoZXIgNDggaCBjaHVybiBydW4gd2l0aCBpdC4KClRoaXMg
cmVwbHkgd2FzIGRyYWZ0ZWQgd2l0aCB0aGUgaGVscCBvZiBhbiBBSSBjb2RpbmcgYXNzaXN0YW50
IChDbGF1ZGUsCkFudGhyb3BpYyk7IEkgaGF2ZSByZXZpZXdlZCB0aGUgY29udGVudC4KClRoYW5r
cywKSW1yZQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
bGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcK
aHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
