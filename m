Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D934606A31D
	for <linux-riscv@archiver.kernel.org>; Sun, 13 Dec 2026 17:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=urnrBYfX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XvPjZo/l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gxl3Yh0k0q3UnxEiV1HjB0t/P89FJ8DLfb1iIgd/S0E=; b=urnrBYfXTHFEGu+IojHy2GKZFT
	j2hs0LRl9dfQ/3fdY8vDWCifk5XGaTZrpZIhvmztHU2SvYFIDncM9tSlTqkwKB9+WM+FMhs2HeyzF
	U5gNr9DvOsWboolfBsU/h/gAsPKGhgTSO5sFoVQDRrjgBZ9bgfobXGUrSliGpqHdTLgQe+eV077Zu
	7Dy6KaS1RdbI4e0RuKlLTx2J2Cs+xlTHFUO1f3K9bvNyDQScRa/On4iFe2jFKKjTsQkun3MkUJJOe
	8k4C6Yj2KmqW/DPIWEAsOyNzL0/CrjLDcB4kpw+EG2CMLMG0ox3eHgduwIMO9TZ5m1OsdIGpuV6Is
	gVbqMoFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcniD-00000005TJ2-3xHF;
	Sun, 13 Dec 2026 17:50:18 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcniC-00000005TIZ-0sf7
	for linux-riscv@lists.infradead.org;
	Sun, 13 Dec 2026 17:50:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797184215;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lpb2qvD9/fZ8l2ry7DENXwv3H8iRa4Tkbjl0cxff68w=;
	b=XvPjZo/lllWMe27VU177tjej3YpOFA2CCDBO32kNiD2QxRVOP9ayTAT/S/ZHDfPscXGqKQ
	BPcjMY727qqdwjjvghEqoswtzfWt1+2TwVrvb9YkCrIkHgpCzQ6lOXx7C4wNhBpSZO87Eb
	O1hRN7Tf3DojvmaJHtmEkvuscMvrBo8=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-650-yGEwcpfcPAamfNQrBxDkUA-1; Sun, 13 Dec 2026 17:50:13 +0000
X-MC-Unique: yGEwcpfcPAamfNQrBxDkUA-1
X-Mimecast-MFC-AGG-ID: yGEwcpfcPAamfNQrBxDkUA_1797184212
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bd82aa052aso980015e9.3
        for <linux-riscv@lists.infradead.org>; Sun, 13 Dec 2026 09:50:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797184212; x=1797789012;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lpb2qvD9/fZ8l2ry7DENXwv3H8iRa4Tkbjl0cxff68w=;
        b=1irLHO8eyMKHCF5P3XYP5fk+wDKRqGEowM6u4xLIK9LrEsjOpeB0qW/xznOz3vyh2f
         MojQOwru9tQKpmgrYB6e9/uW6oOjatsbtaPXUsTEoQqjjbANA7qO1fFTImq5PWh6F7Fv
         859C90wDZo36z09EltsMPZobudgtolW3jhdKoIsufrTgXzyKUgDCWkhx3bLGoEBv/zHQ
         QRdqqXpuG8leuPkXwKbLF+C0jCFZYjECf4qqC1XXTeU7+3vW+p0mL+iHTLf+SqoHEPAn
         C9refPCWobrHCPN7le9iHgmZrlcqy97ZI/6RsN/LV1MxH5ikqShFKgUfsvxHyELVpkqj
         NTqA==
X-Forwarded-Encrypted: i=1; AL+hErHLUR87vDHspsj4nUQD0CxR2xETbiKwqfBPuwgMfRR+AXw/jHqaZexcApBbPZuRKw6tyfdo2guB7UOSlw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8FSCr5A0ITqgzlbuKJRq259ZI9FiN21Vz9U5sLfno0Nsgkn6uO
	AqXJ0PPf66CqKwQgLjCHZ6+UusRsupFxvkxum9ELk4ETpGd6PpEu9mmedDch+J+htp3IAhZ76zb
	b5k2YQETPsEcvY6rhcPhOLe4qtyq98RmHv8mfISh8x7099jRsJmERKbkmeEkQvyMAg9vyuQ==
X-Gm-Gg: AZFdTZe1nEm6ResjdrXpSX+nn6QCBOaT59Uiz0DuVeQRF2wi1Gta3oEkrhEi3MrAWCP
	PDkAkmZcoQMmuxE49S7C8V1bGQbAltzFZy3/t4feuy3RmxJQh7vNc90urGIHXf1SBh5oThwlJqw
	cUY9qPsxzX9Re2e9srARFzxhXalkoR2MEFGzPyq78oGkUjPZJMMnmw2ADMrfGwN8vTFuIhloE/T
	nVfv3c3laLr67M/2bfxcBshL7i+LfUKPv7v6qk5xsgzQYZ8M6OK8nBCAvENXJDuwEqBaYrHZsRb
	DxCKhORJUBif54bC/Fe8uk/nGEpLGLUML5U0U+bybScqme/rpSVdjXmxLeHP0z8eSxIAsK/tXpy
	KQmeQA2VAD3C+SSgQYXMvK7Jdsfz0tvtqSRZR/F3dsAARc8r15JpOOnZGFwBeg80cx0yawO9sRr
	E8PR956r1crqr4g68MzG1SMMPnBcMXXakTikpr29Ka0EU3U/BRB/xJ1o6YIigGJRvF/ZaXe4RTq
	eV3n473uDS40c4Cn5zlymNI+PJAWhwN1K87e1iFo1Z1rXrqadgH6IHn
X-Received: by 2002:a05:600c:4f83:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bc3686d25emr67643965e9.11.1797184212271;
        Sun, 13 Dec 2026 09:50:12 -0800 (PST)
X-Received: by 2002:a05:600c:4f83:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bc3686d25emr67643765e9.11.1797184211948;
        Sun, 13 Dec 2026 09:50:11 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a496beesm209612775e9.9.2026.12.13.09.50.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:50:11 -0800 (PST)
Message-ID: <03623d72-1f56-4d32-b97b-23d0c8d2e2a5@redhat.com>
Date: Sun, 13 Dec 2026 18:50:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3 temperature
 sensor
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
Cc: me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org,
 alex@ghiti.fr, lukasz.luba@arm.com, dlan@kernel.org, rui.zhang@intel.com,
 devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu,
 srini@kernel.org, linux-pm@vger.kernel.org, spacemit@lists.linux.dev,
 krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org,
 palmer@dabbelt.com, troy.mitchell@linux.spacemit.com,
 p.zabel@pengutronix.de, pjw@kernel.org, aurelien@aurel32.net
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-2-duge1256@gmail.com>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261204142313.137015-2-duge1256@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: eDWsEnGPkC5Iwbofsm6LX1WLpZ4rUN9ifUKLmmxLCkQ_1797184212
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_095016_357233_2AE0D563 
X-CRM114-Status: UNSURE (   7.19  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 4/12/26 15:23, Jiayu Du wrote:
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - interrupts
> +  - resets
> +  - nvmem-cells
> +  - nvmem-cell-names
> +  - "#thermal-sensor-cells"

There is a bit of a mismatch across the series regarding interrupt
handling: the binding marks "interrupts" as required and the dtsi wires
up IRQ 61, yet the driver never requests an IRQ and the Kconfig help
text explicitly notes that threshold interrupts are not supported.

Could you clarify the intended approach here? If hardware threshold
interrupts are only planned for the future (or not going to be used),
"interrupts" should probably be dropped from the required list or left
as an optional property if the hardware line is genuinely present and
you want to describe the hardware completely in the DT.

-- 
Best regards,
Iker Pedrosa

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
