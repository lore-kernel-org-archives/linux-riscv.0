Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EEA6606A329
	for <linux-riscv@archiver.kernel.org>; Sun, 13 Dec 2026 17:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D+MZmAvE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f44ZLS8F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PMuJXe2tqQ2xpIlOXAW4GLFHH+PLc01IaNdg+4nl5jM=; b=D+MZmAvE7ju0Hwn+YgQQAjinMr
	W3uN1D4flZQnhnocJylTzBkz0aUIVqFp7xbQ00AZZE4j3JCnzKAWjEpABpFpW14DUyOHphdcoomyB
	aJOY6fyTLWmotsoYIEgXfnwU6MxyXo+KkpQQkDgWMhuulkJJQefk6LOMemIp5Y47hfGOTY/xeJFIg
	6JXie1hUAS6XFotKQAFFad5YtEJs7PwBoWZ0fxRSGi+MlkAyqTAR0/5xYo97diy7uwfbDbvQtOY93
	pFVKYTi1fgB7LK/GdlSrDK4PbLcN+HZjySkFKuuGsrW12vUjHsw2JLbXaGXJkVvz2YrBNMb3V8ZEX
	E/GcSOlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnqv-00000005V1I-3OHf;
	Sun, 13 Dec 2026 17:59:17 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnqt-00000005V0t-3kfy
	for linux-riscv@lists.infradead.org;
	Sun, 13 Dec 2026 17:59:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797184754;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=11Hb/NyL4rcdX/VPfG50QwM8BlyNrjHaUHmO/Ft7mPg=;
	b=f44ZLS8F+KHBfitN5+x42srkwecKctkfG0w5qLffxFz90BIEPUiFcKBaayN6b+g8bjN2mq
	8ZUqxcjq8rTqpsyXSAMfF1PqLEhUSVScgJD5wtnA8er+opZIxj6kFJa1MqSS5llhLZnjyz
	QF9aw1OtJhXRCNHKwNM6IiMpKi8WG9E=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-145-wh1aejHaMSCpGFFdhbmaEA-1; Sun, 13 Dec 2026 17:59:13 +0000
X-MC-Unique: wh1aejHaMSCpGFFdhbmaEA-1
X-Mimecast-MFC-AGG-ID: wh1aejHaMSCpGFFdhbmaEA_1797184752
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48fbcf023dcso1318621f8f.2
        for <linux-riscv@lists.infradead.org>; Sun, 13 Dec 2026 09:59:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797184752; x=1797789552;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=11Hb/NyL4rcdX/VPfG50QwM8BlyNrjHaUHmO/Ft7mPg=;
        b=YIDrKGojo8qthTS7lcuYdorsF38+uvmdFcxj9tCZutv9CzP+o5SP6yyKAMP2/DNGO8
         JmwibtZ+4Sh6jFoYmixFYgeJLvg3Q0v8ko2JyTOfsmPiThPyFJr2wOFCKBPL9pZ9hUx3
         47+lcKpAnbMyspworbMg9APuCpxhWgOiA7jCEdUCyySFD+zNo5sEJIuIYqkY1LjR+ifE
         NFY9HQo1RhQsSttSEGH42b/LeE14TTQ3eFPmdU605zw/H5kjmnRDYWhjawkdfFx0bYxg
         wyYncqNWJukfQL0YU+DuWsvxwidqxtYgaBBvhvdeKA8Xhh2dWx8bLrIm7p2ZCx5/q6Rc
         0sSA==
X-Forwarded-Encrypted: i=1; AL+hErGa9XjSh+JK54RWK8CZ4XGncW28h+k3WMBz1a2UBi7/8il5bbS5zAIHjMGMNm1jkDOo0+IuDM3/p1QKJA==@lists.infradead.org
X-Gm-Message-State: AB4q+uF8DhIoY9orR47fDZt4ucvQnsok+5lBOOtD0He+Qvh/uPVYRD+X
	/jqP/dOn5oYqDqJelqySL5IJJQ0sWY45FYsTC+ukccnkxtDRDRN2BZxxgF0tLSqcUbZ9MdIxLRP
	DHxjoc8DmvzWzSEntPhXxwll7JxQyHr2mETte2+1yJ3schXbEgNfrF9alNhUlkppxMltbdA==
X-Gm-Gg: AZFdTZfwEXdwGZZY9EFk69X2nbzCkrBLma+tApO26P1a6Razcy/A7WN27VbpgkMKNuI
	spRVurk02IaJ8GHAkNbe+Xv6YjQq5cQqtR8y8vDZlLbsaYh7XlRLYCKCsZhU4jz4Efe9CgbNZ0V
	UWOwpkJNB+60ks4Uxv8ssoV0v7C0mWmND21IdvUnWOlYECD7PZh/yMpYLmYzLcvnQHnc8S46FGn
	d2rnHprOfWZMdP1Ntv/axdMPcxkhgOmw3aPIxBAhwnHeZcUvpsIbOL6TJzfFsHmZaZ4sHoKzGvg
	VAB2+kQPHZy+w57+oQgez+3qWasbhity+rOcYC21R8+CTSMmkG1gige257UI3pkmQXzVt34v3aT
	haheZ4IymzQJLpJCzt2nHqmFieYNr16vsl/aQ4UAK2xMRkEefJ8la7Z4h3LOe/DSRCe/rsM0DJn
	irP81OAYRHxbAms5oNRaEqLUI680tQejQ2Kj+elDKuarVlauVB3CHq1pUlXhTbH+pu9UVWU95IW
	dRbGcy0C4nr6EYNnWpkUvp1rMpNgOeX3pK8M2UZH5cjwFkygnnvi7qc
X-Received: by 2002:a05:6000:2dc9:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4e5587fc6d6mr6274860f8f.37.1797184752237;
        Sun, 13 Dec 2026 09:59:12 -0800 (PST)
X-Received: by 2002:a05:6000:2dc9:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4e5587fc6d6mr6274841f8f.37.1797184751888;
        Sun, 13 Dec 2026 09:59:11 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15279csm3916838f8f.7.2026.12.13.09.59.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:59:11 -0800 (PST)
Message-ID: <01e113f5-0746-4818-bd43-733d6f1486b5@redhat.com>
Date: Sun, 13 Dec 2026 18:59:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature
 monitoring
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-4-duge1256@gmail.com>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261204142313.137015-4-duge1256@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5WwWvqAU3e8kxQWoyKt5vZi9EHjrCznF0mph6daGXn4_1797184752
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_095916_014780_2D01BF4A 
X-CRM114-Status: UNSURE (   4.11  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.8 (---)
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
> +		thermal: thermal@d4018000 {
> +			compatible = "spacemit,k3-tsensor";
> +			reg = <0x0 0xd4018000 0x0 0x100>;
> +			interrupt-parent = <&saplic>;
> +			interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks = <&syscon_apbc CLK_APBC_TSEN>,
> +				 <&syscon_apbc CLK_APBC_TSEN_BUS>;
> +			clock-names = "core", "bus";

Cosmetic: the binding lists "interrupts" after the clocks, whereas the
dtsi places it before them. Aligning the property order would make
review easier.

-- 
Best regards,
Iker Pedrosa

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
