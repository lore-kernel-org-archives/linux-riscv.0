Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB1B4606A31D
	for <linux-riscv@archiver.kernel.org>; Sun, 13 Dec 2026 17:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZSy2mcmV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eRLdISnD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6JtRDRkMU6LcdGZmc973Uxxa7oJ0LPCuJjmaezG9ULY=; b=ZSy2mcmVPkSkLfLQWMTUOy5lRU
	nilDnHcHwtUCM+fo4EKEmOi1w04aplX9S0mYIoJp3pSHAmeelw6InkNSuDpy1RZQIeZYnZP+yHbiY
	fbUeEk5hTARYSYrMQ2jafysYVkHnul364oOyeYkdrROwlfvLfeJSy3t/2R72dtNnd3SR1Tk1v74IK
	Wzg1ou8Cjnpj4xx430W5QIemPohnh8OsUpTXdpltqb9VtedgcMXRSK1p8CxvMkccwy0IhX4roF8w6
	kIfIIxoh/0QzQ8nqKzysNeI6nTWciNRc8lDIbJu1zUdzK7bxzpspSUt6AIKmy4R6OjEhH8aH1/lG7
	owU0hWjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnng-00000005UcY-3544;
	Sun, 13 Dec 2026 17:55:57 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnne-00000005UcD-11II
	for linux-riscv@lists.infradead.org;
	Sun, 13 Dec 2026 17:55:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797184553;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jC112n4FmOT88SIZCEqs305KA0Vpzzcq+4aa3Xnesc4=;
	b=eRLdISnDzN49Flb2kSzL9YQpGDZZEqUZ0LjTMgKKFE81GIUP9NNTmiGoG7nJ43DMMFpFG6
	pMjrWyBDpoCgO8NXByueQ/e0ziuqiu5nlk6ERQEQe9YQQhUmy8RDsDXFA8wHw09IiwYsgs
	mpBQgJvobTtQpCkydOoqvcBfTwjOuG0=
X-MC-Rep: binary re single
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-500-bIV2A3bYMS2PwcAS_pHhrA-1; Sun, 13 Dec 2026 17:55:49 +0000
X-MC-Unique: bIV2A3bYMS2PwcAS_pHhrA-1
X-Mimecast-MFC-AGG-ID: bIV2A3bYMS2PwcAS_pHhrA_1797184548
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc3915415dso6526805e9.2
        for <linux-riscv@lists.infradead.org>; Sun, 13 Dec 2026 09:55:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797184548; x=1797789348;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jC112n4FmOT88SIZCEqs305KA0Vpzzcq+4aa3Xnesc4=;
        b=JiKRozVtUi8lMlNCS+sm9zUqm1g2WlPshQvgUWrc3bTPI7eJV3xvHm1g1OE7eH2t8y
         3/EOASTMLg3DFylE5XrgFgcDNlBI6DkorLVGqv63LNzGsAk9bQb3fg077tc8Pl1gKbhf
         lhjzl6ltY9+ugH8LE3RA71A0S2YylFAZK7WSD803bKixuumsBW4ZU7michZ5+28T19th
         AP55hdzb3yxowkmMu77MFkuxZmJFoOfyRSv+ToI0x984vMlXJuzLnlW7UcgflErWZPnt
         xPkNTdiOLkcUmPLTTHAatcfTBFlRj88yow2SSfl/yRSzUmGfxnv9+lKTPBGMczuZlKY8
         bqkw==
X-Forwarded-Encrypted: i=1; AL+hErGC7gzNqWnKjCH8e6lRQ1BAVU/dmjcyWR+yagEzyaFiNTBZebgyIEi3rLyMMtIn9EGYvAzdesGlazrnFw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/JgaA+F1IEyRPkhxJiXJnwYrj/7CQXeVIfpE64tRu1Ir+DzSzo
	wWHEFDwxxjF30RY2o6DcPVfbmTcS0xGdOXNvRhg050r3zUFyu+qnHwCy5cvW+byY3/UbEbvkFql
	1hAgL39vUJiLf8ZqcxW2mA1yaydJ1W6juvVe1+EXUmV9ppo81/6Z0my+oVdOnTWZlxnB8Eg==
X-Gm-Gg: AZFdTZeIFBxH0XshRKc/lc/kxExRcfEe9WqWegV0w2kTm15t22hU9BZcUE3scq+ZfOn
	SK44KSxXy8FI/kXGjYicGt0D8jWfjcUhtj9gO+OW0I4YbD8ed9zuzCxk61IrWxZ0zBdL8GaYBLb
	UbMNYDFDgW3UNdNTadIStUxghHbZTp0L75/QCbXA3FQJARpSMS5NZdp2j5X3MrKnXcsAit4o2iV
	uRqByxecfxgUvYEai5gA8UYxID3kbNID0DBl4O+BmYXPg9xCNagG80kdcUySwe0UVuBDMk5yThb
	fN5vpNWJZoSvVgjo0mOC9YV6ChlIiid2UQEwgoaSVIQ9gP+LsPOPNCdapwEFvVDHuMaz4vJY/NL
	7Ss9QIhIqnT9lD7fTrQWzTiJAmEKb7IkPkY7oGDTrLa4/6fHL2CZQrdIfw2Wf08zOLIRbfWuCbs
	uWDMSESc4w5v7KaJm/VX6Ch3spn9z9vrTLDnQFYSYAEKui+Rvx7P2CjXFOQTD+gzuKJBxPRTdTy
	uT7cxwKLyse4GWOm8Kb235RN81+cu+1dFojeKLtlVJ1WuKHcQ44tzs=
X-Received: by 2002:a05:600c:6383:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bc368cc017mr74978395e9.35.1797184548314;
        Sun, 13 Dec 2026 09:55:48 -0800 (PST)
X-Received: by 2002:a05:600c:6383:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bc368cc017mr74978255e9.35.1797184548035;
        Sun, 13 Dec 2026 09:55:48 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm214723255e9.1.2026.12.13.09.55.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:55:47 -0800 (PST)
Message-ID: <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>
Date: Sun, 13 Dec 2026 18:55:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 2/3] thermal/drivers/spacemit/k3: Add temperature
 sensor support
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-3-duge1256@gmail.com>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261204142313.137015-3-duge1256@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: w-mp3l3JUTKFZqwr8ELHsrw645MeI086mS5NCzeQZH4_1797184548
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_095554_401858_0F0D004B 
X-CRM114-Status: UNSURE (   6.00  )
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
Cc: me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org, alex@ghiti.fr, lukasz.luba@arm.com, dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu, p.zabel@pengutronix.de, linux-pm@vger.kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, troy.mitchell@linux.spacemit.com, srini@kernel.org, pjw@kernel.org, aurelien@aurel32.net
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
> +static void k3_tsensor_init(struct k3_tsensor *ts, u8 trim)
> +{
> +	u32 val;
> +
> +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_EN_REG);
> +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_CLR_REG);

Writing all-ones to K3_TSENSOR_INT_EN_REG looks a bit ambiguous at first
glance, as it reads like enabling all 32 interrupt sources rather than
masking them.

Could you clarify the intended behaviour of this register, or perhaps
add a brief comment explaining its polarity? If the hardware behaviour
is not fully confirmed yet, it might also be worth checking alongside
CFG bits 25/26 with SpacemiT.

-- 
Best regards,
Iker Pedrosa

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
