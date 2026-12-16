Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDD8606A320
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 13:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D9kmoTSU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=NY5XDQ8r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EEtik2kZiN7UW+NAE7HkSvX2AligDNnqMbgGeTDEpGE=; b=D9kmoTSUpynM48K65PulpJBZWQ
	Vx28JAlYKdgBdcH6n1Fk9Vljb1lg9UbdT3lAPfg/F1kFvW+SmK9j0O8WNO025JetqKxl4B6h6mc6Q
	IOrxXRQKsLgAHgzt9zJyg3aS31DF/3kt8L8pnIBY9leOe4kK6gV3GeaNl+12yvB7iEuz+ZaesTsS+
	/L1ZqKxvYB8u3xLf5MR4MPK8Agu/SrV1u2ebv4RRy+Pojhu1e6BvpmICvpaHdimnTt7epVJ1OOZ5H
	zLHsQ3fSE4ylxOXI125arCYEKFg8MDYbUoPHJCsAwgUYgg/nqtmfcxqVJydrHxFmRwMGLLgdn9IkF
	NZg3yHJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpKi-0000000DuR4-3Zrb;
	Wed, 16 Dec 2026 13:46:16 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpKg-0000000DuQN-2nxV
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 13:46:15 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4a32576da88so1315729f8f.3
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 05:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797428772; x=1798033572; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lqsawrcCs1l9rUqU7qDI8D7vHVgrvLUcDMJbySAwZCU=;
        b=NY5XDQ8rMFiEnUDSxq32uV/VAu9i48ApJGbiCM5H0jgniypSxTS0UrgslZbaRzyOPe
         8jBGvjRW5t4p7uvmcAWHIu6322W9HNLsE+uOZwy29TpLm/geN5gZ+mUEMCIJOB4pkpQ+
         4hc0hf8mWjYIvyecPvKJrIdIx/qUZ5KtmcA7J+0uzppSZxm6+KKqJDJEsPDqKKj2cPvI
         k6Bu34zglHt0KUEAi0IkN7k4ZD8KGApys+qNfYxn2+SHAxjMS7ZbKap7V/NE9EDgWWJA
         4YeHHY9GoTBi1fJahmyUMIgl4sPSKdoQuRjn3D9za28N2t1zeILirO4vLB8IbGZFXsiI
         KnkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428772; x=1798033572;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lqsawrcCs1l9rUqU7qDI8D7vHVgrvLUcDMJbySAwZCU=;
        b=LWIroQcj2IANC70Hl5QhJFgjvJA4Y0Jj5AXRlE74fscgIvzEaMegMCPbgtNXlglIGY
         3KfINByUoXgS1Pfdf82zUZI/bfKLAcBSnXSM3NUXAf9ncK20xgw+BEnhy1T1WLkvJFXQ
         xlZCb2yzafjUhxP0hUjkz2y9L93AnAL4XD64f+wuv5yag5nk9bzV8VjDT1uiplN8bzul
         6Cf3EPEk2wQN2n5NXFl9VKodTtLRODj5B+jXXvOXX2gsgzEhQ5WePIi+NimNDO5UXSey
         S+8jE+7vKEvIiCnL/Pkbz3obRS726emNuAcrn2+mPi4d6gZmKH0iEeMth7BcCGWkFHmd
         qamg==
X-Forwarded-Encrypted: i=1; AL+hErF1ycZ9s0ug2BFkZQweMZMeWvVBOggQ2qo4S2LpCR5XkTAZkWVG0hZflnrJnu3aghEiJomanjYR/ev2DA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEGWEG9z/MPMeZKIJ6rFRbluMij+yhO7j3BwMppbxkMOR1+O0Ju
	heXy6mO1Fra1o9PU60q+qK1Cr+7PpcYrm10MD3f2i7n1dQbcHXFk4eGvQ/ELnkqMk/GYxWE/b+y
	nwuvrblg=
X-Gm-Gg: AZFdTZe9tAkT7aknGega09HQNhkTTlLPXtF3tCTNUE0a8Ox5BTSrh55R1KcDXy0pdlu
	v5R1nzJNWFABjwLU5Dj/dSE8rMwphQlMPeByW7E6CLsYA1qzU7VPldic7kWEQZWQVYRLRpZvD/J
	xa/CK3mDxhEsYdxfNhEHX7XDn2/ZklLJHBiYcSUiIGSrcvQ67jcifV47SyqHd7PmZ1iZyM+abjH
	zjcSSItXmMxAalY42TjcurNDmsNMni+fuWlelMfE9P5kQ9WT2cCbKicgnesA6C+VCoXVP67QQbJ
	E9kTscQp9NheddbLCjRPklD9tsn6zZ9ABwfkAg+x21K3kvuqhmBZBcyb/aQ0cv5bd6o1114gR2a
	spP2kRUQUGHSoHFYgP9R/GirRhIGaIUISXAyKeN/gOvAcP2jYgBbyxg7oVs6pKg70ad9IoHIiaU
	IKEOO5G72DDcfo7+zodRItAgis3fbDRts23dnFMXRrQx7fHco5xYwwHXmfJ2xN5zP7uLoxxexW3
	8TtqtzF+rehELBIU9J7PsUNsaKMWJqnzkRmAJABUsKkBNrOV/fNwxAfmfdXC7b8rlS6YGbBrgTl
	XYexhnHLkEFJX86zbdeXIn4gyHv84gep+sThhPZlXzEU3aHuSwb9hgQzK1YqGC2OVZ8vWKKMZJL
	INuLPzfO4t7P7jLmwusRoOYk/86XhvF410gvHONp+EhAIQYiqNYyIeE+iMuCvwx4SrSzdCugKAA
	rrXygZkU7P3WP4AsF/T5bcHg12/ASmWcV0dJ8=
X-Received: by 2002:a05:6000:3101:b0:4eb:65e7:b4d7 with SMTP id ffacd0b85a97d-4eb65e7b683mr795565f8f.2.1797428771859;
        Wed, 16 Dec 2026 05:46:11 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm728631f8f.25.2026.12.16.05.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:46:11 -0800 (PST)
Date: Wed, 16 Dec 2026 13:46:09 +0000
From: Daniel Thompson <daniel@riscstar.com>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Xionggui Chen <evers_chen@163.com>, jason.wessel@windriver.com,
	danielt@kernel.org, jirislaby@kernel.org, dianders@chromium.org,
	kgdb-bugreport@lists.sourceforge.net, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	chenxionggui@lanxincomputing.com
Subject: Re: [BUG] kgdboc: Intermittent GDB connection failures with
 nokgdbroundup
Message-ID: <ayKWIW18A2bZ9zjz@aspen.lan>
References: <20261216120825.1396323-1-evers_chen@163.com>
 <2026121620-gallery-stoppage-0cf0@gregkh>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <2026121620-gallery-stoppage-0cf0@gregkh>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_054614_881687_400272FD 
X-CRM114-Status: GOOD (  12.63  )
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 01:49:12PM +0100, Greg KH wrote:
> On Wed, Dec 16, 2026 at 08:08:25PM +0800, Xionggui Chen wrote:
> > Hi KGDB and serial maintainers,
> >
> > I see intermittent GDB connection failures on unmodified Linux
> > 7.4-rc1 (6628e7d4c6b2) when ttyS0 is shared by the console and
> > kgdboc. With nokgdbroundup, the outcome appears to depend on which
> > CPU handles the UART interrupt relative to the CPU entering KGDB.
>
> Has this ever worked?  Sharing a tty is generally never a good idea, and
> usually never works.

Agreed.

In the roundup case then the console and kgdb can often coexist
(assuming the specific UART driver is designed to let them) because,
once all the CPUs are halted, then kgdb is the only component
interacting with the FIFOs until we resume execution.

Whenever that changes (and with nokgdbroundup it will) then you will
need a dedicated serial port for kgdb.


Daniel.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
