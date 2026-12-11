Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E2B606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 19:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kfBZmGzu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KEeG03RX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i04fPNjuuPVIQsg5C04iVUY3kPA3C/dPiWgPfXyAg/c=; b=kfBZmGzutam0wibbpUPb+Ggh9Y
	2xCW8chrP24WE7PGBQk/aOHVlsH8DvIKvI7DPirUVXudm1p+2yS7dBRoTjhaofNRo7b1GzOTMhc+p
	5vYjn/HU3zkNUrtmwuGboxJN+AeajFJ3EOXZhjyfJ7c1401othPm02lMKUckNjepjFGW1sz0S7haD
	oG6q0JnBNVol0PFLbVCth5zzUmoZQO9iZaAT9ZNNH8cs+r/WHIuzKtGe+mTj1/cHNcqJCV3hkrUfI
	gi9o4+kHlPDKfT/JKHfG/INMnKZ33oOL7uBbvuCmlOhDxe1QMYnAii4a8zCeqDWWdOA18XzLwcLKl
	CiErM5MA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc69Q-00000001mcW-2nll;
	Fri, 11 Dec 2026 19:19:28 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc69N-00000001mcB-3w9I
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 19:19:27 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so1279148a91.1
        for <linux-riscv@lists.infradead.org>; Fri, 11 Dec 2026 11:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797016765; x=1797621565; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FczKBnqTd3dM22koIANEEYm+CEcfNk2R4mOnVGGH0AQ=;
        b=KEeG03RXlEjQfQvN2gNzaced0tBhfLj3/XmNqaObv/tPqNSGqsJHC11iBYD9Di+t/v
         bZtR0IZST2l/4TdDpUHpqr993Bd9D0tiQhd1UbrA0dKzTWora9KZc5VEmFJuLumSnT66
         AMw7G5/4WNtEVKxOTjgZcAFYhmD1MqNXt5Ml7OI015EXWtu5Q6u7SAX3c1GBrk/+0pTb
         VeDk/CXy6N42r3wEGgKv72DYk6GAPCpdbmcoNttIQVpl3dlWHgWE0e/E0sGLbTU5XMma
         iy2nNCo8LE4wUqpuaWxGYhF0YAVgsjGEsiVEDC6RqGAJoDmfVT58uxAAvZ6Wc/qaoBq+
         GCAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016765; x=1797621565;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FczKBnqTd3dM22koIANEEYm+CEcfNk2R4mOnVGGH0AQ=;
        b=r3zO7eQ+966uwSVBFIPX5dsHcdtmeR7HIImK+l6+hQ1aSm1h+yz5vhNS/L9PQVp/ru
         OcXFvqnOwoBJPxcLNglKpEKSqt+/teMODU2Np2SFB9JgUNQWUjZDD8B/N7y4CtleE4QQ
         ARsm1v6VniwsAYJO9tA37wwp/Xi8kO2d5NoOd2k2y0IFvgNogpCLzNpTip+qotUZVOlo
         0quj7kLp4i++KvTOtIIIZyaQK4j1CMiDJBpPe8P4R4hJhsD5kA+hIczwkRRGsVsIcxge
         UF/v+PymCyrlQDS+FPknCTgqg+Qhb6IqhZSgfSPHe6LlNDvedv3FLiC0foMmrFCEK5Gz
         bpUQ==
X-Forwarded-Encrypted: i=1; AL+hErH39XAqN2K5ANbtSev/Y0JRyFYQhT6c2iIW4Zf0DY9B8TPREhELzEXkjDGblDDoBVUpt8XBw26TY+mvJg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEXcHKGE6UKa69gQfW82Tz7uu/DSycY0FTr7fJg7m6MOQXhmIJX
	FYiHh60IvmLqGOrofB+/bNYu6gaG649P56oISIUZmO99eYAsWL+8/VTdw4Ppwk/IlsM=
X-Gm-Gg: AZFdTZduvul8KLPXS2ObJI7it0ZILvmxbC/DyR0CB8zmj3xKBA1ZRRchIPt830iZN0e
	CnEtEao1gV0FnOFhGxA8s23pAmtlc4xsZ+YogBird60iwF9X5ZzzoPKEYEm1fWGnPWBBwY3f5tf
	hpvSX5q4DG1y4KDRXIsJClrFlNTifc07eMyBjNlDbOMvUw2FDEZc/yFnYez0O5uHem8KO0I1y30
	h2OS6+339yueWcQIH05pfxbZ2u5GpoXVAFObsBMTb+tgBninufpDQuv+XmC5zbfHs28j1fGm2iF
	GdfPTaZ6EXCYhDqSgIp05hQcXMyAXF3JTvKFwnQcJyJvc0l4otNLZla18cC06XVWn9R2dJ4R9fR
	dy32LUgPSDru4bmCDHp98oFHIeponaQx52bqnQ71Tb1stM8mP2jrmVvJhmyRcTcWS9mX0Mm0KAY
	dcYyOmI63Bt1YgbSNjMCe9VJ3g0a/c7tgUp6F81hSL6BP8AWhmJWvo4FQI7UJQj7tDMa7xB991k
	Ue7H+5tt1bS130Q6EqqIiXwmoFXnF2IHX563HMs7vBNRnGa/wDJ4ZIULelhGhpORaIEFo01sIdq
	fnowp4rRH1IjDVW9Qco78xL6N+Mw+qrwEAiKgFiLsrstb0tHKQ8EwFxaB8etr04BQJW5
X-Received: by 2002:a17:90b:1f8e:b0:3b8:84a7:d71a with SMTP id 98e67ed59e1d1-3b8c2f2749dmr1536755a91.15.1797016764914;
        Fri, 11 Dec 2026 11:19:24 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bf05b3edsm4931293a91.7.2026.12.11.11.19.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:19:24 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Peixin Xie <peixin.xie@linux.spacemit.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Palmer Dabbelt <palmer@rivosinc.com>,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	Palmer Dabbelt <palmerdabbelt@google.com>,
	Peixin Xie <peixin.xie@linux.spacemit.com>,
	Troy Mitchell <troy@kernel.org>
Subject: Re: [PATCH 0/2] riscv: fix virt_addr_valid() linear mapping check
In-Reply-To: <20261202-riscv-linearmapping-fix-v1-0-630be6b70a46@linux.spacemit.com>
References: <20261202-riscv-linearmapping-fix-v1-0-630be6b70a46@linux.spacemit.com>
X-Rvlab-Draft: True
Date: Fri, 11 Dec 2026 11:19:24 -0800
Message-ID: <7h5wwzmxqb.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_111926_000175_C256D943 
X-CRM114-Status: UNSURE (   5.25  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026, Peixin Xie <peixin.xie@linux.spacemit.com> wrote:
> virt_addr_valid() on RISC-V currently only checks `_addr >= PAGE_OFFSET`,
> missing the upper bound of the linear mapping on 64-bit kernels.
>
> Switch virt_addr_valid() to use is_linear_mapping(), and first fix an
> overflow in is_linear_mapping() when CONFIG_MMU is disabled.

Tested on top of riscv for-next (v7.4-rc4-26-gcdd490c34b76),
built with LLVM 22 (defconfig), booting to a
Yocto (meta-riscv) initramfs on:

  - StarFive VisionFive 2 v1.2A
  - SpacemiT MusePi Pro
  - SpacemiT K3 Pico-ITX
  - SiFive HiFive Unleashed A00

Tested-by: Kevin Hilman <khilman@baylibre.com>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
