Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95036606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 25 Dec 2026 04:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sHQJJSoL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rABmPYOU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=n2CY2oMejsYfd2tzEixr/kyr7c+YPtN7AKZDolg3In8=; b=sHQJJSoLomkCqv/zomWBrJ5AkL
	GsbCOq18p/R+W5I/r7Pdrbp6sF3S5sAdM5ejp6GsSDeukmqPWfnana4kUd1kABKiaKokvcyyifp3s
	9cDcrLYCn/5dfqjAalKlpN+V47dcjP/JwkyNvEyxsQwqG9fXil1BBGKKei9XQQAO9eFPxxvvhyfzZ
	vZs8Zn/3kq18qjkUUrMB07xtzAKGZuopnGvYtAqkEROtZBcfnv2F+PgMCC1omw+Y4+InhatyrQfng
	Xt1MFqDjgjEUNhHS3uSznq9W2T7CZQpiffotE+l+Hy2ofK6GYcX46a9ntbjmZW2y9ONVK0YbVWAaP
	zB1VUFvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgxOd-0000000G1vS-1ueE;
	Fri, 25 Dec 2026 04:59:16 +0000
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgxOb-0000000G1uw-01cA
	for linux-riscv@lists.infradead.org;
	Fri, 25 Dec 2026 04:59:14 +0000
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso3077580c88.0
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 20:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798174752; x=1798779552; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5glhOqg6K2iB/O5o8VbYCLDVPRKUaVMJUwWHnfM/89A=;
        b=rABmPYOUZdyxUPGn/eywWN6Up2UWYTZYAYeZCGOuLgkZYkNnJEL+NcIGGPb9RmK5+l
         Pf75qEk3SpkkNktEffbyapkcaA+2hoX1lz8a02bKN8YaswqugFxJlpROmjgBl6SNEPEf
         0TJ/eN6Jwp7M5yX9seoQdkTZLcCynfl2+6IQIzQdp0spD7PtT6mnmIVf1fdIkkyT2e4a
         7OihCMYeVX+akzWH6STuICz6LjVmKDcxlw9Fwv5uPK1G9Vp+e/VsVHaEXXrgqHZa9u1b
         KWoLc+Fd7huCza1D/QJNI076WnBhimlrBtWZ9wTK1ukC1hLtyVXtUb3Foveqb5RDVzQL
         kZzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798174752; x=1798779552;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5glhOqg6K2iB/O5o8VbYCLDVPRKUaVMJUwWHnfM/89A=;
        b=KciAp6jVigtOeAVK0huxCtmyRmUYD2AlclxrPR0NqLQydZBNFaLApw0w+WjnstwTVd
         85pVXcXwQTQnpylY8JjJs8AkjsjypFU9PZlH0UzSu4TrKA9vIrt7WDnkd31oFGgm/OB9
         if8q3Z7bv0SZkOKffqdfpcn8j9b0MdNpMQO/ix5j1NZcGArYxvGJ/oJuQiY8jbaZlwVy
         bb70h1rt6YNa8apx1A41zf25srbWEAJ9tjr//pi0Szmc5fq2LVy9zQZKC1TP+260Cf01
         p6xDREyTzHu1tWumglJ0KA748y9Y1PWC8VwVEreig8yIFl0UE8EZYBm7/JMjUvgfKqTe
         NiOQ==
X-Forwarded-Encrypted: i=1; AL+hErGidG0+hum+YaXwSnSoO6521DFUvIWoNcRtFi2/6fFAoh30ROiBEV4pDm8aJtGm7Ys+MxisvKzcxdor1g==@lists.infradead.org
X-Gm-Message-State: AB4q+uFZ5Dyf1UwEHaQp2qrAolta7LNGWtSHmJCI3YmcrVZNo7VkD/Al
	e5Z2GHjrC24Ze1SIeVyL+Ide5TW6y8KbDa2J7QpywiQboeh8jW0GkXuM
X-Gm-Gg: AZFdTZdYESCHwns+mkZvaaS7EXQkPEU4lDKS++VwHjAqqfCjhtJHDAfKbKNmaWbP0A3
	7Xhxz9DU2LycVgZ8mSk9p/WAqnyxzbn2x5MsqdcrRJApPt96cIbR1BJNra/ztYaPRM0jwiXqgWh
	FLG/T1h07Hrj/21KGAmr2XSjzmbRnflXop+BQUrGyzdnkfVkViWqB+nrCiX20D4QEcDBZX3kBlg
	YBtqJutZMavNmICHxmBPvxb7zhNvKxp84XVoHvAzCaAEcZw+KNnpA0zf17F6ZWW2tSWpXkSrXCS
	UJ3UhUQBgCVkdgyMJum3et7CbCz3KTH6cTo+keJ1Ln968q2ey+khrPNKx8Z2TMnbj4/4CBaGGHT
	SzPsYYeQmR/yC4u4fCv+nRRwnoj+FW7Ph35v65FpopQopGkaxoK7VOZnP5X0rGNzm0gnP1fEH/4
	OPdVURXwuLj/ppOg1Xa7mxoZtK9NYGBzqdIdPOoIiXjmaakE6w1DhgTwbMITJ2/QyZzeKH8ez10
	8lkfqOtxPk3lDcnk9vjUL4DK8GAMpIs2Z/0MqocyEqy3E3eFEn8QPji5vvXNMoYdgwqiHsWb+4b
	9k3bAFWAKY7Hv7vRgZXQD9PXdF1seW9kisP/30VvTphMRkU=
X-Received: by 2002:a05:701a:6949:20b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1c9b76faceamr9956281c88.9.1798174751771;
        Thu, 24 Dec 2026 20:59:11 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm53458229c88.9.2026.12.24.20.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:59:11 -0800 (PST)
Date: Fri, 25 Dec 2026 12:58:48 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
Message-ID: <c2vjogifvaetctng2zdoshorvqha3gkcb6lydme32gm3xtnxxf@asnbtmien6kb>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
 <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
 <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_205913_043959_F2D5EDC1 
X-CRM114-Status: GOOD (  15.93  )
X-Spam-Score: -0.5 (/)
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Iker,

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

I heard back from SpacemiT. The temperature reading is updated
approximately every 100 us in the worst case. After switching
channels, a delay of at least 100 us is required, regardless of
whether auto-zero is enabled. They recommend keeping the 1 ms delay
to account for parasitic effects on the chip.

They also confirmed that disabling auto-zero can introduce a
temperature error of 3-5 degrees Celsius.

I'll keep auto-zero enabled and retain the existing 1-2 ms delay
in get_temp() for v1.

Best regards,
Jiayu Du


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
