Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BEC8606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 19:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O31+GBIE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OKcMmLMZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XRqiy4soB8zyznvt+tD8jeybCogT5piVHxYe/31z4As=; b=O31+GBIES1A+8PEgrRceINBVqG
	h73ih2g7imSH2goMREQwCrK3bpMVacQiGigbA5ExSGBBpI2e9jh2RVorIrgyu/87V8K8UKKQc9C1u
	aOzTI+feeI52bLDmqNu48x9HWkmSR95IMkX8UQc55nI85v7cf1AMvSwU6jMzFn1Ei5H1790/nlsaR
	Cq046827LutBjgUmRQqj0/74Zb0DNknPvYBHaMtpzA2+l1PEoWdQsf84SjZC6OfMcOW+tjs9CFiAN
	JJOiyXcBLC+gDnqKAO6u/l4RqIWiYNP8gbfK07CAbjAN7k8GZ63/8L0BKs3CMI98uV9KAbEXr3KJi
	d3pBRo7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGrr-00000000Dy4-48wG;
	Thu, 17 Dec 2026 19:10:19 +0000
Received: from mail-ua1-x92c.google.com ([2607:f8b0:4864:20::92c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGrp-00000000DwJ-0vr1
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 19:10:18 +0000
Received: by mail-ua1-x92c.google.com with SMTP id a1e0cc1a2514c-99e1b352df9so307193241.1
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 11:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534616; cv=none;
        d=google.com; s=arc-20260327;
        b=cUIpozR8E40AGd7r6CvUUsXxGk0V+R1iHVcJkpnkIdwVBi2Ex5TK39A6OrtzFqp6/K
         UCPeLoD7SNNMUWcXTLJ26gogBGha8/WMiMX9RPfSjKt04uuUwremik02uH5xg3Ti28EK
         B/7tya0EC8fbGKlnw2i9310Xz1U9PoASm25q22Rm1ERwMWjndm1DpSmxvFaS/RU/9Hab
         4EvzPoIFD0IkjohWAccDT2Lyo5f13AGeI+5E7+hJt8gYkWOhlJmS1a5ScPGMjEsCO6zm
         lMaVYKxIVqcV96hpTsJKKXxonqN+51YnaGMqjm7DxX+WkDivv49W0vxf4aYeD1OXrivP
         4HtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
        fh=iciTVi6WtjGvKl6vDCh6YZ4UNHgjte6AJ29V+woL5Vk=;
        b=UlEMJEHmH+2eMJ5j8XJpwIaRQBWzDBmc7ElbBu0QAD1yyhRHADunhsafZD0TKAkjHJ
         zl3hZ3F6bfZDZxkvo0FaeiWys+iKe4xUW0MkDeZ428lU/iSR9WnvmKdb1a20LbZccHaH
         iHOkxvU82QBBLwSa3B88eWdhHB0hpvKSDivcl11t4SvQx7+B5507tTNu8H8nVO6Mrglz
         hehDxRfFR99Ugi1k8cCBxMjfJIcOyai2LfZKJKbl33A3ZEEEu61lICPXmgHgpkDIlxwP
         VqlJq7rRJeMd8u6/38WOQpIspvKdP0/GEx8iuT0onhsz+9Zsrg5cZTm87cceWmizP8+r
         mZ2Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534616; x=1798139416; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
        b=OKcMmLMZswsQA/Yk7mZGZ4tYWWH8EsFKBYCB1k5X/ljH6YwAoLI2GV/vwqFnmV5Kiy
         Zjfq+934kfi++M7np9PGLcHNJSwrOOOgc6N/LjdbnKsPz465OkBu9ZhilIrBDUKDy8tN
         Gej6x2mHtrNXiABdbunds1be0w8bF5pMw1+F2b6iGr0BM8naNJz6aiSwkOhtXiB5HgV5
         W/ZdkmBk+CfAbBbQlsjEiwRVCr+6MQm3k8uhbjMD9a1QBYvzDvLThHXqsMn6z0hMuXoS
         qSUSa3sfWRMEo3NqX6a5tsDKZ4kiOBpg34Qaxyu4ZZ6cW7228jnm4wZkcsJX6So7xYXt
         StTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534616; x=1798139416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
        b=TLUaemwhGjkXyFx9/epV8Zbxx/zSq710EI5GLv8DWz3dboRdhCC7Q13tYheJZJkR4/
         WepXxnF7JK6fIuPk2VA7N+mBH0wfB5DswmWcjj3dLG7UY9imLkhP9QWvWxUPEnl9KZfZ
         6r9y/84CChstJN2DDy8r0aJFxHdlbuCi1rnlG/LFgjrfrmO184qkkfFa/qkHKlBtgRQz
         BzA3qqG+Lpw1t7yfy9PQKNMvBsiU91amaqNCSTtEUbTljDD3ONcRZPpIcHTCpLbjoz1s
         I8sMy0NBuHJaGr5FD6/Mxg1IgDfsNl9ldf9LmRIqpZqHjojLsEGZeTPgKD691QI4Ql/H
         pVdQ==
X-Forwarded-Encrypted: i=1; AL+hErFVH2aZZsrd+B63yuhMtustvdwSY+Tg34uZfErfYyG03Da4HA01xrv1YI4nF4vJx99vN4rjlBhM0NkotQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFp6rjez+xIRYLst2OjcOaw7DaBY64Te3QAdpQ9hGv1sFl/Pywi
	cSgazOx9V5Rld93CoIKFOH0kuxP8RzJd55NDFaoZDqxwjggvY+/8OO6jMGKKrtDe77560NzBM+C
	v0xo38+B2XuNscJE4SATjIPbcc0bITlc=
X-Gm-Gg: AZFdTZfQgteSapxKHtMuIu3b4CJmloE8TPuQ43NqsygZI0K6wB5RGs1yFhjicq0UJt7
	DcL3WYmx2vH6Un13eC98yUCFC100VB0PNsHFF0bK3Qjo9ctcKsTV0XZQWICXmSLLitCKcVqSH6E
	Yk+HCG1Fjc6yAT2+vebDMZo67+TpVBKxKNHbsEclGjkxhUQhSX9NQGe5m9OM5ycoWo8kMG8wdip
	/vDweXItQeOc51AozLD3fs4lWhLJsBZTLgcRVGidoFb/txBuWgE+hTr5FbRbyPYhTsjTwUx51jo
	OfJnJjdd/PwbLbeVw0MEdKbAarXxLXD2ciZEW2kkjCBtQSwRvQ2kEsx5lQA4ymwcK3qdP6cVmop
	ymbCDtFRSJX1PMiocPbTw+BXN2ypcgQCTcXLeQxEPujYKWG0Q8Zlb5qUS+tkFvVqyc5q9eid3Af
	W4Vm9WSCXS4Xr7qaNylEcCJb5kxBRYY9g3GUGvxvJkQllnQhxosPccZ+jSeRHl3Lj3D2RCfId7L
	UdhyUe+GYt02A8q0wsM+49pnaJJgpp8sz51GekgK8Q2H8EZDvqY
X-Received: by 2002:a05:6122:8f0d:b0:5f1:a88d:c159 with SMTP id
 71dfb90a1353d-5f1bfb63fa5mr1845027e0c.5.1797534616012; Thu, 17 Dec 2026
 11:10:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
 <20261217084023.1714215-4-angelo.compagnucci@gmail.com> <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
 <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
In-Reply-To: <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 12:10:04 -0700
X-Gm-Features: Aa3M54okbulSmajx1LcVjzePrdfM7c7IFXmDtkngKLIJaWsc4r13rAh_PtEDgS4
Message-ID: <CADvTj4pswFZkdpbJdU4gzZdMo_tXAfR5WLuWcgaxYKNb+VDprw@mail.gmail.com>
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_111017_275856_D1A13D66 
X-CRM114-Status: GOOD (  11.89  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMTcsIDIwMjYgYXQgMjoyNeKAr0FNIEFuZ2VsbyBDb21wYWdudWNjaQo8YW5n
ZWxvLmNvbXBhZ251Y2NpQGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiBPbiBUaHUsIERlYyAxNywgMjAy
NiBhdCAxMDowMyBBTSBKYW1lcyBIaWxsaWFyZAo+IDxqYW1lcy5oaWxsaWFyZDFAZ21haWwuY29t
PiB3cm90ZToKPiA+IFRoaXMgc2VlbXMgbGlrZSBpdCBtaWdodCBvdmVybGFwIHdpdGggd2hhdCB0
aGlzIHNlcmllcyBvZiBtaW5lIGRvZXM/Ogo+ID4gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxs
LzIwMjYxMjE1LXN1Ym1pdC1oNjE2LXVhcnQtZmlmby12MS12MTQtMTAtNTIzNmIyMTVjZmRiQGdt
YWlsLmNvbS9ULwo+Cj4gWWVzLCBpdCBkb2VzLiBQYXRjaCAyIGdpdmVzIHRoZSBEMSBhIGZpeGVk
IGNvbmZpZ3VyYXRpb24sIGxpa2UgeW91cgo+IEg2MTYgcGF0Y2gsIGJ1dCB3aXRob3V0IHRoZSBS
WCB0cmlnZ2VyIHdvcmsuCj4KPiBUaGUgRDEvVDExMyBVQVJUcyBhbHNvIGhhdmUgdGhlIEZDQyBy
ZWdpc3RlciBhdCAweGYwLiBPbiBhIFQxMTMtUzMgaXQKPiByZWFkcyA2NCBvbiBVQVJUMCBhbmQg
MjU2IG9uIFVBUlQxIHRvIFVBUlQ1LCBzbyB0aGUgRDEgY291bGQgdXNlIHlvdXIKPiBBNTIzIHNl
dHVwIGFzIGl0IGlzLCB3aXRoIG9ubHkgYSBuZXcgY29tcGF0aWJsZS4KPgo+IFdvdWxkIHlvdSBs
aWtlIHRvIGFkZCB0aGUgRDEgdG8geW91ciBzZXJpZXMsIG9yIHNob3VsZCBJIHNlbmQgaXQgb24g
dG9wCj4gb2YgeW91ciBzZXJpZXM/CgpBZGRlZCBEMSBzdXBwb3J0IHRvIG15IHNlcmllc1swXS4K
ClswXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMjAyNjEyMTctc3VibWl0LWg2MTYtdWFy
dC1maWZvLXYxLXYxNS0wLTYxOTAzYzk0ZGI0YUBnbWFpbC5jb20vVC8KCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlz
dApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
