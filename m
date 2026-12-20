Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E366606A31A
	for <linux-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 09:07:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=npYhSUoj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wSHbgybs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IecGeFbbBH4xJlW3iZumZ0/BLMm2ZyC0FsNy/ZTzrXc=; b=npYhSUojwJHhTLEOyKRAlNxC63
	JF3o9CkjV3sOoifJexK5CScQr73c7IICAR+EPn2b8tH6dcjxaePF5lKCGCN8dGYzsiqeVHoBojJtw
	K95Eqdi9ai8ulruUdBxefitxqxpLt7g+HoCLugLMKFMowF+U0InrRVZCAotwbI9Ge6e880Sgmaa8e
	OuMuNcND801JSnXxHoQnUoIBLzU083V+hjn05J6Z5o9XmG1he7ef1o0+wT4SsUMH9IwkBHNXnx7oV
	OXsgC0+uwKwfA027ENrg6BXzUOAwlI7r1ibAQln/qXtZWk3jLI65eRhu8qr732JT0sVBEaygOsFcC
	iy7XDnGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCst-00000005u96-06Dg;
	Sun, 20 Dec 2026 09:07:15 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCsp-00000005u8a-2ytW
	for linux-riscv@lists.infradead.org;
	Sun, 20 Dec 2026 09:07:13 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-38aa699ce1cso1190498eec.1
        for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 01:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757631; x=1798362431; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8xjmAp1emmQg7tB8iwy5afEHmjEJtsvFDFIJqPygSiI=;
        b=wSHbgybs22jmZrqVYoFuPg9xhrsYxfFmVR7DgBtN6RmlazaEdFG/K8UmpoRARlzXB5
         uTmgE64vnRI+izz7WyIQJ4zqHsA1zp5DeEHIdSUr/uM1gTGV+Bgou2/nIuZzcGtFawh9
         2r7ppOIvjc/jAFlrG5gRyt5IQ9KzeES48dF6DN5H4T/ScWVkPzXeU7ecYJhyLr/RTGDO
         edci+Nmnz4CUOMd3zg3/XVPewXoBagJudSX+rFJZv/gWCjldLNAb9XtyAPEx5S/uuVrL
         Tnoa9kUL3Nd5anAQTa6CHjeC9oJLua8eos959LanojMT/4yaHbFW0KSWmnZdddadGR33
         fNHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757631; x=1798362431;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8xjmAp1emmQg7tB8iwy5afEHmjEJtsvFDFIJqPygSiI=;
        b=mcCMSw5zPS4m3MkKQEX9DmfFsQIAK4U/s0ZVFYLqJPBVwgawXuXpcmKNgGMLveYgiE
         awMHe37t+MasgRLPu0qXOXpwF5kIlgOnGrq/tgNeY6SLukeODJXUa3Wxl7Kcbrvf/G3N
         C7XY6OY1s5ti/NuX5xCfdT8Ld9QZp3reQLNudu4ISUa3sGUA0tu4/cA3Mc3+Ut8m2O0d
         rI4s4qaZdbSstFeoeOnwTfFyeBtqulRd3GPj2sBCYOr7Orr45MCokUveK1QpFe6Moe66
         HQfmm40r2FZz8CIxCzJi3HLygFfg3IQ3oAWzsLNAj6qDb/BYp0zu6w0Am2L5uttO1M8y
         ES5w==
X-Forwarded-Encrypted: i=1; AL+hErEJ3L4Fc0feWkQjXuQjfo3Hk3lCBOl/58Ts5RDWUZMYnE9jVHD5/WcLQ7fXfaIMcRDwJGKleSPzIZlflQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEOyx2SMXeXCpznvsVc3EfZtay7LKTuVxl5wNbbhnteIiXdPdx4
	nTICh1j5gl6ojNT6mdIueYhi2qBeFJ8d8h0IdLH3ob6KnNFCcy+PkZ8n
X-Gm-Gg: AZFdTZfuW07xNWss5kxIzgRhvNCMxtUA6TaJqMilbb4+I7fhTGAsxCY7wxdRwW+6OcP
	9erA8V/EscZXRiCuKDDHPkXSDgZri9tlh1LOmkpOCgm2GedPkAk6ET5ju7RljQzJL8I87z0oFd4
	rEngU71GG5xx0wrLhaI10GglgEBbnYgYGYyxRzBN7ZBCeWxQYnB/sK3PGx5MTDR77PLcVicPiux
	5jig2QAO736yMQx3eIZUXqgHnX0uRRa8mVQcqgCaLditSSiquOIjz15sR6Am2TBoOtq06hovdCV
	6bddX/g0RcXTjMiZirK3opmbMtYsiqLrz0zf2EMEtQ/YpolwBXt138YoDeD37C1D9k2y/CssdWV
	YUJfCQvfIdQdcz2sqxlXO5vE/+YLJIj7p7tdEZmaUq+8sCu8Na+QVlldNoq3hX8nVm4ToZCZezZ
	Fz4raSbBBBhZCSWJpas9KukZmKWZRu+FVhx4B0nBZ+Q7E1Az+7ufr9YmqfaqZVZMuplFCYnPjFC
	Vf3zpUWqLfMtJSzqEhJk6ywn/vzGnZ54KtxxCqp6GOjTd3VWJMZWvIw47CmkBhSQi6jnhmDN4AT
	Whi7ZL20a7nyMgD9xe5/5BrncEwF0qsjMqMISM+2ybPDOGk=
X-Received: by 2002:a05:7300:a14c:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38a9a0d4ac4mr6498757eec.9.1797757630485;
        Sun, 20 Dec 2026 01:07:10 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99cd3e62sm12987779eec.0.2026.12.20.01.07.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:07:10 -0800 (PST)
Date: Sun, 20 Dec 2026 17:06:58 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
Message-ID: <veoeubzircyuzsoccr6xmophe2buaoggmmqmrzbfmin2tjswg5@pviyyqsg3ffv>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
 <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
 <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_010711_764287_88EC38DB 
X-CRM114-Status: GOOD (  16.81  )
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
Cc: rafael@kernel.org, me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org, alex@ghiti.fr, dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu, srini@kernel.org, linux-pm@vger.kernel.org, aurelien@aurel32.net, daniel.lezcano@kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, pjw@kernel.org, lukasz.luba@arm.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Iker,

Thanks for offering to rerun the load test!

On Fri, Dec 18, 2026 at 10:03:03AM +0100, Iker Pedrosa wrote:
> Hi Jiayu,
> 
> On 16/12/26 17:59, Jiayu Du wrote:
> > SpacemiT confirmed that setting CFG bit 25 enables auto-zero
> > calibration. With bit 26 clear, TSEN reports temperature. Setting
> > bit 26 selects an internal voltage for debugging.
> > 
> > On my COM260, bit 25 was already set and bit 26 was clear at probe.
> > For v1, I've set bit 25 and cleared bit 26 explicitly before enabling
> > TSEN. There's no need to toggle them afterwards.
> > 
> > Would you mind repeating the load test when I post v1?
> 
> Happy to repeat the load test on the Pico-ITX once v1 is posted.
> 
> One question for v1 or for the SpacemiT thread: does auto-zero need a
> settling time after being enabled before the first DATA read is valid?
> Is the 1-2 ms channel-settle window enough to cover a full
> calibration cycle?

The 1-2 ms delay in get_temp() is for channel settling. The driver
waits at least 1 ms after each write to SELECT, including the first
one after enabling TSEN. I couldn't find an auto-zero settling time
in the K3 manual, so I'm not sure whether that delay covers both.

The downstream K3 driver[1] sets CFG bit 25 and then clears it without
an explicit delay. In v1, I set bit 25 before enabling TSEN and leave
it set to keep auto-zero enabled.

Troy, is the 1 ms wait after selecting the first channel enough for
auto-zero to settle? If not, how long after enabling TSEN should we
wait before the first valid DATA read?

[1]: https://github.com/spacemit-com/linux-6.18/blob/7d17e358c660f1046eb1f27f26eea33955813afd/drivers/thermal/k3-thermal.c

Best regards,
Jiayu Du


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
