Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272BE606A320
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 17:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bm73LOUD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEBuw4Ik
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gN4io1Vm4OB6ugx4ck+zy5a4IMql7TPD5bHcubnkYsw=; b=Bm73LOUDB2PzK0/BkzpjzsER8q
	EKfotuffMgwO2xbAXK3MWMU4QNUx46Q/nChjaQksc+1kIkaNmEf39NdtBuasUMZmgAgrHilFUn4Ng
	Xt/CVIByDib9iMpHtN3joNToP30lUGz43RqsGeyhFEXCKcvjLEaO3CR3dpKyIaa4Z53fmd+tVpW4I
	U38iEqIPLxnIu99RU5BV5AsE3ZZvJyG0iL2bsmsxX7iRc5Z2wPfQ2uEvN3lfbIjKVVt9XoSfLHpqz
	7kUunNXPBTy+xAsxyc6gsCRuL+d6oQFNFQUfkNcOGgt0TVK2T8Olim+Enz9wI9ASI3fbnskwfzxaK
	Pbb54hcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsNr-0000000EXUf-3hTq;
	Wed, 16 Dec 2026 17:01:43 +0000
Received: from mail-pf1-f170.google.com ([209.85.210.170])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsNo-0000000EXRE-0tjG
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 17:01:42 +0000
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b271e573adso1214589b3a.2
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 09:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440499; x=1798045299; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TeZAIAo3nx1oOLfDmyEhpvVVddDhP53lljBbPUBqtgc=;
        b=lEBuw4IkjjId1uZ9XWBsWACAL+FfgNO5M30FMOxeRbum/ZqtN+oAOhSgHDGDp6Gu8Q
         hKwYNgNcg745jDdKhJukBaO9Qu63I5xrjPQZ3DBfRLKvGQrSsS+ECyz5anqBTpmEqcrE
         JTsuxgn/M5JJRH9jVmIhyexrzQAheZ3FXaVUFKgfVL2779YxOJ/+UNsJcMyECjyzsWHK
         E9qJk3o3cELqZqEQly7n1UmHIQWPipEJ3xRHOgokjrfx5IHkrvcPemrBr4qhPlMAa5Xq
         MpgHfJkftb7+JjTbCZB8c/cRv7piH1dJqzNJRQ4b4nXBGoAoU2OaBXTms4Yc3tBa6yyV
         CjOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440499; x=1798045299;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TeZAIAo3nx1oOLfDmyEhpvVVddDhP53lljBbPUBqtgc=;
        b=q3fndrY4PRlJT7dDaklW63xu8YK8Fmej2ZnUuG/JZRQRvcw/sudHGOwenJuWwMk5SG
         MIADVKdd02qZi5Vl3VbHXMTcnZTTJHFjaW4cpl1VBa6/CxmXAIjwQeaRlcrz39AMcMQl
         +IU99iE46vATn0NWsrnJ6H/17sRs7tYlCjMZE+fEvlQAklny6DU1rzNCCvgwMSGhuHFy
         2WkiY9Ot/pirZXOA+bRos5OhKgVNtL7VA0cHSgNAnRDtNlEJQbweYq3fbCPHWhzHSNB7
         cQgS2x9dEwMmTbG1FoXNkixFImgDfrjLU8sdpHt+/NXwlLKyPrYGZI2mjnYI+qp+8VPh
         qG3A==
X-Forwarded-Encrypted: i=1; AL+hErH4ALu5wkPDBANMxMbcpJoX/n71Xiahk6/VqNOsoJ31bVcP7N10aDENlJrqlBJZyCEta8V+4mHsG/EC4g==@lists.infradead.org
X-Gm-Message-State: AB4q+uGPfC+EdWF/hY+e9Y9pIERN9yqmLL8NZMR1nrzDv+oXBDAwz/eD
	1ECR0RapKEfyrZOv0iNzXy6fgr4dBhr2L/MgXNWm8o1WdKxmo6FRShKG
X-Gm-Gg: AZFdTZeUIXyR5cDiW5VnL9F9OonJd8TrwnrUxkYcn4VzMoy0MkfF8FFJHM9h1xhMoOg
	+/QFa7L/0AM5E0uyq4oBmkdDn5tir7K7oiDoFZpI0sEm7w3wkzga4Y823BNwnxuZ2/zM47Hq7mL
	1BdCRvFX/WuAE512Dq1i+FmaW0nbA2fc8hN/zxoefHfDScbagPlIYn5LSmA2BsU+ZtvYByrVY4v
	B1xTzaIdw8f3hmZZBWl0v1QJj9VDMItzXVns/63K9SkXUIWJNoStNNjfDo/G8zzI0Xy2pnU8vIM
	uYmEr0h2AJ3KQ0m5yAyPs29w0aevhru4hfVLzE6v3haVwAGuyrBnQgc0ffRDKYNvkxlSg4kR+Gq
	8aX/3QOYuqOH0vM+q6tI64d65C4mCBUXby8XC43cGUfuo3bh+mc1ewtdSOv5lBf9fUyaQvcJGKZ
	Jrn5gc/UiEPr8IIqplhklvt65UWS6ZnSlugUj8ElGjtJoSeWfrcAzFpfJyNOKV1F5jLQicfCnvU
	U6MwLJWM8NS7eGugy2TrMeFhh02NFpBuu6XEL9N9i0bO5mNC8cCPNWN0Bs2jrmunKeTKd0Gpl9k
	ifx5gYgNjnt62uwN37rZzkwGIFpZ1ZOCOuu6jpv7gSXSwgU=
X-Received: by 2002:a17:90b:2252:b0:3b0:d35d:bb86 with SMTP id 98e67ed59e1d1-3b94c958c4cmr2430184a91.15.1797440497489;
        Wed, 16 Dec 2026 09:01:37 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc445sm11263364a91.14.2026.12.16.09.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:01:37 -0800 (PST)
Date: Thu, 17 Dec 2026 01:01:17 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, me@ziyao.cc, 
	linux-riscv@lists.infradead.org, robh@kernel.org, alex@ghiti.fr, lukasz.luba@arm.com, 
	dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, 
	conor+dt@kernel.org, aou@eecs.berkeley.edu, srini@kernel.org, 
	linux-pm@vger.kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, 
	linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, 
	troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, pjw@kernel.org, aurelien@aurel32.net
Subject: Re: [RFC PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3
 temperature sensor
Message-ID: <7ingpfz6ervv3feiyuegkvnnsshkc6ralcmsnhll26nxgxvutn@cjirstucn4re>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-2-duge1256@gmail.com>
 <03623d72-1f56-4d32-b97b-23d0c8d2e2a5@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <03623d72-1f56-4d32-b97b-23d0c8d2e2a5@redhat.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_090140_289237_FD6172AC 
X-CRM114-Status: GOOD (  16.31  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Iker,

On Sun, Dec 13, 2026 at 06:50:08PM +0100, Iker Pedrosa wrote:
> On 4/12/26 15:23, Jiayu Du wrote:
> > +required:
> > +  - compatible
> > +  - reg
> > +  - clocks
> > +  - clock-names
> > +  - interrupts
> > +  - resets
> > +  - nvmem-cells
> > +  - nvmem-cell-names
> > +  - "#thermal-sensor-cells"
> 
> There is a bit of a mismatch across the series regarding interrupt
> handling: the binding marks "interrupts" as required and the dtsi wires
> up IRQ 61, yet the driver never requests an IRQ and the Kconfig help
> text explicitly notes that threshold interrupts are not supported.
> 
> Could you clarify the intended approach here? If hardware threshold
> interrupts are only planned for the future (or not going to be used),
> "interrupts" should probably be dropped from the required list or left
> as an optional property if the hardware line is genuinely present and
> you want to describe the hardware completely in the DT.

This series uses polling only, so the driver doesn't request an IRQ.
The DT binding guidelines recommend describing the interrupt even
in that case [1].

Since TSEN is wired to APLIC input 61 on K3 [2], I'd prefer to keep
"interrupts" required for this compatible.

[1] https://docs.kernel.org/devicetree/bindings/writing-bindings.html#overall-design
[2] https://github.com/spacemit-com/docs-chip/blob/3ea42a6af47f2595428e2870122829dc5e8fc856/en/key_stone/k3/k3_docs/k3_usermanual/07_interrupts.md#L82

Best regards,
Jiayu Du

> 
> -- 
> Best regards,
> Iker Pedrosa

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
