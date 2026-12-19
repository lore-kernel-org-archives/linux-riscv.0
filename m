Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C038606A32F
	for <linux-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 10:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qn+4uMwm;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6sW/xEt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oRB7Gyqe0fqPSnGTzjA84CryTt/1rICzteIVdTcZFw0=; b=qn+4uMwmQL4LS4zO7V647PXqwf
	sKQUF5u9u2DwAgvljYlaVeoazH+oJwPRbrjlGkcW+FNEELf8+cEKm70WpibuBkJB2P2xLdcExmjBm
	QFX6CVBmyZPX4itlS2bpW7qEy60Xcp9NcdvxCTNf6QBqS7nJmwWg/nvsN/OOC73mIEnoALgzjt9FK
	Ylc4ehpEBn2z4xU2EFpuMmm84jvNcBB5ureHWLR4xEZ216YW0O2Lf7Wt6wnqFrk/ZawtBWA1eGXTV
	Zzp+jsutB/s8oL5aPK9eSEbN4qnmP1+rA00iwDlRAFgIQ9WnN0QZf/Zd+PnzPITDwHmYgmvgoVIND
	Z1i00HUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xerJw-00000004ZIr-3ite;
	Sat, 19 Dec 2026 10:05:45 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xerJu-00000004ZIQ-2gA5
	for linux-riscv@lists.infradead.org;
	Sat, 19 Dec 2026 10:05:43 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so22563295e9.3
        for <linux-riscv@lists.infradead.org>; Sat, 19 Dec 2026 02:05:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797674740; x=1798279540; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h9la69Befkp1hzFxrDxWeab1b27A6ys0feUnlFAde6s=;
        b=F6sW/xEtycHbOPIUV32aRMBg3nxnImfQTArRo4oeCLFspBhS7kj/62Qxp7HXJGA2SB
         26xJMSRvIjdVkCrEsqXtT9oVrDRuCsMzqW6xrbRpgE9wkX6FwNjApciEDYpxvrWVEDOx
         owik1ZEFuBBeu5Z/oDEX00ZlxrvDN9zYYW1weTrbTDJZx0E0qTEm0Ls/O8JUQugcDbtj
         NY8Dxjy/oCihJdex+vy1ezaaY0XV8cLc4oteAotTSCNbMnPOvjV7dUI1XkdR8udC/QxG
         7WRPlGnZv+tMDix6GT6DHAMjMIH35mSKukh3m0Rksns+FUfcs848l1+1OH9I7ThMPUO3
         ASAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797674740; x=1798279540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h9la69Befkp1hzFxrDxWeab1b27A6ys0feUnlFAde6s=;
        b=BNBKbdxVTc5SAobrsGtSlz/6TGerK8wKPKjMJbIuFuAlFHZ9EvAgj17FYo3lsNnJA6
         mqZ0pcVYkFHMYbknXRhW/+u754zVnsZs1x5+RWUIfTYki/w0GZj/Yg8GnaNxqSw9vq/E
         rwNiqEghek30durwSZVRivxipZ9pUeEPfnsYu4bY801G3UC7MoPV85a2mGxpFOm8drQx
         +FFjIZAu+R8KmUnXSF5GiMZKqbzSePQwc1oDIz0cRmVtZOmvQ+nCdalJfe2PB7Rf/n0k
         dr8YOztqPs4RCR/jkKfbcZXOXQHCzJAE6tFVnc6G7EVyeBtz0nxy+mBX3vr124FC5dd9
         l5CA==
X-Forwarded-Encrypted: i=1; AL+hErEfVUSc6YXczyY3Zm8wEekvIkDp4/Mtedn6DLBkU1rO51pdpArdZHmRlZHhRlvJnBFjS4z7/2IEAMZ5nw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEAqzqm1C3G1f8+qazgs7Ulz6R02V4Zn84Vlp5RhTSfF1RIscjG
	HoyKZ5axITviHEXh/d+V1dmlFYRo5/x9MkEMycvE7KYeXZnkhz7AtAqg
X-Gm-Gg: AZFdTZeDm+M9dzIjsZD5g8wUidWsmwbG+VGHWA06F/UpF3nf4OZOc5By/MPKwu+DBBN
	uEbr60T/J8n/LxQLCpv+5NMZBihnwGwLjs0TPok0raF7NR42dqU3luDc11P7abbbC+DlCiBy9/5
	zpYX50C62ERyt1nMHUGMV+WHs9hLmSkYnHvmNgO2BcRtDD1JSDOrtECZnmOKZIs9f25y4ai8dVn
	kY6LfJdg4NdIzCnhXW8KUcKVl1zUQa2bLrgGsqkco3HZNB53wkwjcAS+bluGaOyDMhqWkDJXSTw
	HIcPTorun7N7aaPFP+NzlpQuboM12m0LlSehrxXFFCCqvO/6x6YThPz+yNLDULx6T6DnI/YhI5s
	WI09h0pBacOJ6sY8JI2xiL22l77bo7S2dwKsEPVRFHtGgA8fXvahofkR6HZuFm93AeMI5tfTewM
	H1FJMwnhUiky7aOHYZSVmp44cLISxNFs0uB3yXS5kHOfXPZTdLejhIZ/9a0OK6gc+/2ekHBbUdr
	4H53yJFqvvZVHyjYpInux7q7ajF2EcZ2QTsQsIlSLJOi+Zk++PIsUEBSZzrRNC/Cvd7dzDjQgsF
	leNJDPZk3BJ51fmDP+/pj6u8N2iSf+vg3fXukyB1S50eMF/UBqHj/kp9Uo+72Cd96+ee6Gd/4p8
	czK8TfXo77ghwyrJYZg4PcP+v1c2dpM8RqRvDhhpYLXzvSzWtx/ZFsmImj7xTP3kGfoGSG5GaPr
	jWNPLX1qYhxZgydMKrMH/P+xcutSUt1eYTtQ==
X-Received: by 2002:a05:600c:4e54:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bdb254090cmr18677245e9.11.1797674740102;
        Sat, 19 Dec 2026 02:05:40 -0800 (PST)
Received: from localhost.localdomain ([2a0d:6fc2:4f8b:e900:ad2e:69e7:ce:7738])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm55847625e9.15.2026.12.19.02.05.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:05:39 -0800 (PST)
From: Rani Hod <rani.hod@gmail.com>
To: Andy Chiu <tchiu@tenstorrent.com>
Cc: Rani Hod <rani.hod@gmail.com>,
	Jisheng Zhang <jszhang@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Samuel Holland <samuel.holland@sifive.com>,
	linux-riscv@lists.infradead.org,
	andybnac@gmail.com,
	dfustini@oss.tenstorrent.com,
	greentime.hu@sifive.com
Subject: Re: [PATCH v1] riscv: kconfig: enable -mtune built kernel
Date: Sat, 19 Dec 2026 12:04:46 +0200
Message-ID: <20261219100456.951891-1-rani.hod@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CAP14cnKsQBqLJyamnmZQVxVRCSJzyhv3WgShm8d=B-2PjW47rA@mail.gmail.com>
References: <20261110200800.1073859-1-tchiu@tenstorrent.com>
 <avSGMnFGCw-oKdsP@xhacker> <avdBp6PzfgEAUJs0@Tao-Chiu's-Mac>
 <avfUJs0wNYzbISai@xhacker>
 <CAP14cnKsQBqLJyamnmZQVxVRCSJzyhv3WgShm8d=B-2PjW47rA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_020542_739769_2A539D07 
X-CRM114-Status: GOOD (  11.73  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 12:58:42PM -0600, Andy Chiu wrote:
> This way we can leave custom -mtune for future discussions and make
> our build system more descriptive of a modern ecosystem.

A data point for the custom part, from the other end of the range: an
in-order core, and no unaligned access or NONPORTABLE question at all.

On a Siflower SF21H8898 (XuanTie C908 cores), with GCC 15 and kernel
6.18, -mtune=thead-c906 (GCC 15 has no C908 entry) against no -mtune
made software crypto in tcrypt at 1 KiB faster by 19% for AES, 16% for
MD5, 5% for SHA-512, 4% for SHA-1 and 1% for SHA-256. The ISA is
unchanged, so the same kernel still runs on other cores.

The OpenWrt port for this SoC now carries a local patch for that: one
"custom" entry in the existing "CPU Tuning" choice, next to
TUNE_GENERIC, with a string passed through cc-option, much like your
RISCV_MTUNE_CUSTOM and RISCV_MTUNE. A single free-form entry avoids the
per-CPU list Jisheng is worried about: nothing is added per core, and
names the compiler does not know are simply dropped.

On KCFLAGS: it works, but it lives outside the .config, so a saved
config no longer describes how the kernel was built, and every build
system has to carry the flag separately. PowerPC (TUNE_CPU) and 32-bit
ARM already take their -mtune from Kconfig.

So if the custom entry is split out of this series, I would be glad to
see it kept, and can test any version on the SF21.

Thanks,
R.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
