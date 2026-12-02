Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29471606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 17:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qnhluBH5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a1Um+q2H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Subject:
	Cc:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Hft5L+hVDV9O2TZrvfE35j3Am1gc3N2io+qFKTyLRuY=; b=qnhluBH5nJjAOXHo2OeA3HHVoo
	7DGU3KxVr6uQ4ZYvPbyscv2mtwUH7UDwk4N0a6qw0M0/4kbOiba8JaAXfzZvkP/GFPIQ6sWKVYqjo
	if68j+INgTcLrGh9hyaINgfO+UyyV/YFljtlRRrbLeBE/Nhe7dUOiFcuuZ6uucJKm4SbLthVA0P3L
	SVtRc6OHcpKEde2IKsb9QfQlX4f68/SGDUATnoQcGx9l9bcbloWZ1h9ctSWYCq//971oGUd2RdGgw
	KbO7C7QNMBBzoudl0i2OrAVqJ2+e1DPG8AHmzuS2619M+355WiQaY4U9ntLEeB7YJ2rizCiAbdtqf
	Kh3bOaiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYo22-0000000CLfD-0jr9;
	Wed, 02 Dec 2026 17:22:14 +0000
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYo1x-0000000CLcu-40bB
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 17:22:13 +0000
Received: by mail-pg1-x532.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso20514a12.1
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 09:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796232128; x=1796836928; darn=lists.infradead.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aN6SW/LpkVOqBI9Qac3D9HOxLsdQftX6fzw3oyIc8z0=;
        b=a1Um+q2HaOSD4kTEZcxZJzjhQ4Kr3XCnGo6wtwnX+jiCkndYxEZAV/a0W9BeSTfrla
         WfxBFiD6HggzmnnHd7pS1WvZYR5P5LdmQKt8z9DTn/h3nPgIxZhC7hOkvtXu26KIiCCX
         LdlRvr8ffKsfhFYF/kPOmrPJPDRX9b3SeGSgdGhogLIbluwWu3n+Jm5W/fOFrgFaGP+3
         LP+0YEWnclSJM41WDa7lW7sKB8yCj62D9Yhnt2Zk15/5HIKSj9EjLphEbp5shBv7152u
         zWv6HJCuIWhD8yuNv7cmVFok5ZvXxvbz5j55thYWr/vrodqviCwIuQlzDx8Ndih4wuzF
         cDRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232128; x=1796836928;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aN6SW/LpkVOqBI9Qac3D9HOxLsdQftX6fzw3oyIc8z0=;
        b=pPf9BSSzVeGFnnkpsQUfX571gKrayyOCWScFcVj2pkR+R2i4WN5IvFyjgmlD3AWe37
         SSQCRCcP52M7dUCIUwBKJyQomZfDWVyh0SxDzkTNyh8xmrO4Tun5jKbOAk6Wdp/EsEPk
         fQrJ5sVC6ZvIOD3XpuPgY/lhdgLMNSNrDKLWKSdLOK0bDT9PLPKeEtttiitYyTOzmrV0
         aJfTNdlPtSFLnQxUsb64jn+v6Fg4w+4Zt5nHlxfI0/5nSDNpo8tOXpBTlwi+QolU+SZw
         QXz4wj0Djnh9dVCW2kpiKLVWSJN3C5Lsac4b3FElznI2fUpIabKploxFL3LGNRVgJUXo
         vcdA==
X-Forwarded-Encrypted: i=1; AL+hErEbddhDOE+oJZ7LJE1ZHT+feIrkDtkBPZnjSEbrXcvwxVuvNWCO2BH/wqX9ZVPatjkHA8VQzp5o2dScRg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+XcLCORiNw5xduRgHBohyZFtjZW3JG3mLkjxeKiKQaIqgs7spi
	HeZmIm7tPVbLBN1Pve1NEOALUk6fG2tFKRk3cocvQpNTz7/MMzzM1akZ81m3Le/w3A==
X-Gm-Gg: AZFdTZfvp1Cz2YprQmj2DuMCT3/3WM5WYxA9JehI1sHdlrgRjggEGAwJEMmQjgzWwbw
	sNkTUwfTL6em5PXdHFfJL5gaTKkM2vlpTAlYdC73JWKH5PjDjeDt8KKW3+aaLJ9gzBKVlY55mGJ
	Lr0DqlorNH7AoeCvm1lugvCjVlYFdx2iVUxZ81lScBCDOsi41bjQBdZlidUkjg2rPn6iRV+UbLb
	p51x9+XWUEp8B4UJD4E/6gND3nK/Zz4n7TRD4M3r/DK+e6YHSQet1w1PFrmWPMlMdqJCZzhnS1Y
	1Opa+209GxCr3VswtQDOiVU1e7Ply+Z4NnxBBtb4OiRkR1lbmmGkgxQsjzeAHtzDMbdhPl9RTMe
	3/aSo7ULAwKuFAvdPd0ioGnrnV+UaCGLFFKcTYwU5euGTYgvKFOvyBm2m2qkPdpw8l2/h70RHaF
	NBXYnkO4i6VvVISyFmKK6z6ffZYZ+kUqQ7D6ZccuOO/FhkJv91BINzuAfw71WJK3FQB+Xf3SA8R
	HVnLNDR0j/BUQPYmU2e9LjJ5t/paNNgVmQKWINaqkMzniiGvjoOTZ7OSE2+NxEDAWKQJY9jvwB9
	bXlek1RCg7V//3/MWAGJss96a0NvUjjwcQ60+ZMHLwXHihouKbOBXaYvdjul8Tts
X-Received: by 2002:a17:90a:e54a:b0:3b0:9310:b255 with SMTP id 98e67ed59e1d1-3b41c961506mr20050078a91.36.1796232127225;
        Wed, 02 Dec 2026 09:22:07 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7649f12sm115916a91.2.2026.12.02.09.22.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 09:22:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Wed, 02 Dec 2026 09:22:05 -0800
Message-Id: <DNAF5ARP5PDX.U9IPGTUI5XB0@google.com>
Cc: <kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-pci@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Alexandre Ghiti" <alex@ghiti.fr>, "Alex Williamson" <alex@shazbot.org>,
 "Bjorn Helgaas" <bhelgaas@google.com>, "Jacob Pan"
 <jacob.pan@linux.microsoft.com>, "Jason Gunthorpe" <jgg@nvidia.com>, "Josh
 Hilke" <jrhilke@google.com>, "Lukas Wunner" <lukas@wunner.de>, "Mike
 Rapoport" <rppt@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Parav
 Pandit" <parav@nvidia.com>, "Pasha Tatashin" <pasha.tatashin@soleen.com>,
 "Paul Walmsley" <pjw@kernel.org>, "Pranjal Shrivastava" <praan@google.com>,
 "Pratyush Yadav" <pratyush@kernel.org>, "Samiullah Khawaja"
 <skhawaja@google.com>, "Shuah Khan" <shuah@kernel.org>, "Vipin Sharma"
 <vipinsh@google.com>, "kexec" <kexec-bounces@lists.infradead.org>
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
From: "David Matlack" <dmatlack@google.com>
To: "Christoph Hellwig" <hch@infradead.org>, "David Matlack"
 <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-2-dmatlack@google.com>
 <aw_GRSQ9qoLhShG4@infradead.org>
In-Reply-To: <aw_GRSQ9qoLhShG4@infradead.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_092210_034640_3249E8ED 
X-CRM114-Status: GOOD (  13.09  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 1, 2026 at 11:18 PM PST, Christoph Hellwig wrote:
> On Wed, Dec 02, 2026 at 12:39:38AM +0000, David Matlack wrote:
>> From: Vipin Sharma <vipinsh@google.com>
>> 
>> Export liveupdate_register_file_handler() and
>> liveupdate_unregister_file_handler() so that drivers built as modules
>> can register Live Update file handlers.
>
> I don't see any such driver in this series.  And the diea of allowing
> reandom drivers to register this information feels wrong.

The user in this series is the test driver added in patch 10
(tools/testing/selftests/liveupdate/modules/luo_pci_test_driver.c),
which the selftests build as a module and load in the kernel. The other
user will be vfio-pci, from the VFIO Live Update series, which is where
this patch comes from:

  https://lore.kernel.org/kvm/20260714151505.3466855-1-vipinsh@google.com/

To address the concern about random drivers, I see two options:

 A. Restrict these exports to the modules that need them, i.e.
    EXPORT_SYMBOL_FOR_MODULES(..., "vfio-pci,luo_pci_test_driver").

 B. Make the test driver built-in, behind a Kconfig option like the
    existing CONFIG_LIVEUPDATE_TEST, and drop this patch from this
    series. vfio-pci would still need exports though.

Can you say more about what your concern is? Is it mainly about which
modules can call these functions, or about drivers registering Live
Update file handlers at all? If it's the latter, I'd like to understand
it, since that's how drivers like vfio-pci are expected to preserve
their devices across a Live Update.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
