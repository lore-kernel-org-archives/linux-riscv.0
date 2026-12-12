Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67CD7606A31A
	for <linux-riscv@archiver.kernel.org>; Sat, 12 Dec 2026 12:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wX4YHLhf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmXH9hoo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6mBfFY9dE90mLQiqDiTP/QkXeDYTJUDxrJvV1+6LkAE=; b=wX4YHLhfl8Oe7GAnsQyaDn4oUb
	mD3aSLpQcjJOdfWW008Pt/YNE894JSmhQU8zMwXqVa2JDEEjfG/io09heqs0iRWC10zLiQYwzDp5k
	aakMOjV2ssPEWbXNZqBChig6yCgUTWwpWLRmSX5pdF8iShoOSfWxiwwKs5URhFUBkHsqZExV9M11p
	QLJzYQolEKSjTq6Hm6eU23Pfmtqj/1waO/tsTg5zpZG/3wk4zX7h0pS/k06CqbjLmsW+5HHL8488l
	r6YjXhbm4oZdIHSdT7GoUI6S3u8RHNk0WTj/2UxmhmYywPNpzceDDj2p6tr1TkLDPcmZ4Ba8KXnIn
	uxFGW+vA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMBa-000000032Im-3oYK;
	Sat, 12 Dec 2026 12:26:46 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMBV-000000032I2-0Tq1
	for linux-riscv@lists.infradead.org;
	Sat, 12 Dec 2026 12:26:44 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1170678a91.1
        for <linux-riscv@lists.infradead.org>; Sat, 12 Dec 2026 04:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797078400; x=1797683200; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rctG4Ke3me+Pwuka+mMrO9oxYiqDoVdbW4dqI1rxTJI=;
        b=YmXH9hoonTcGILBeaTpZPQETMcgmTWTlomXfbkeJL9010cYun51MLjMrzio4oMVvQR
         u5c/S1vU0bbwlSH4bobeeUNTJoj+D578cnO+EdmHM8wyyHeX5XEpbKd70bfcdbaOl0Mo
         vA+ieqvUeQp7fDWBK7RXK7r991Ve/lTGY5IJhGZ+RuaZMGCM5HppYSHDGQ3kZQZBt9GQ
         6KLNEEN+2obdpEu71gqvrMIaWLEBn+6itkC4iVHUM8Oe62hIL/9BsRMtNhx1ddbpdnZv
         EJJ/9gpQy2T57MhvdF30j3bi4+JJmpJyTGXKEBDU4vDeUVYhHhwT+ZUSClO5wq8jCMam
         gziA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797078400; x=1797683200;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rctG4Ke3me+Pwuka+mMrO9oxYiqDoVdbW4dqI1rxTJI=;
        b=Gf7JH08r9kM+bP0scLwa9GBv1QcuH8FTLlWFzYV5CeJtQeV8Yi2cSlGtvYN8ZPEE7y
         8z0oKJUV8Uq6s/ED5k8KpfHQNE7eG2Iph6XimRXd3MhUvnAAn4D9rC+0lBaGSa1TYN61
         gtWk5u05DbpwhKlFhQk88X/81E/L3vL0rfSVqzjRaas3QgQZcmVHZ/Wb+9DUOYZiWSut
         yxrFmAtbKY4JDkGU/JorhyrwjuM+2iElAgto0wDPv+DhOFBJtp+l5zbiBLc9CnD6ROZC
         GPN6vQRjT7CHCWseNYdpKyxBlQQ4WQGulJOkEy4fJYQdUjWZ5xGx7f7TS87On7opMasu
         Gwng==
X-Forwarded-Encrypted: i=1; AL+hErGCtdzrBl5FWRa4Ho1fRbTtkfKKZgjPtABcynFNPxb3/NxshrSqg5ZdwjYWIHIsUOBRVoLhll3rKRem7g==@lists.infradead.org
X-Gm-Message-State: AB4q+uGUejeGkUOZMUWYW627vZEu6FWS3Mnq0N12ZgScwl6RU2VIQP5N
	YTiCKtPyb8/nq8J75NRG+a/lEp7TNdCwi8NKty7WXuc1vqIlS1eSNllH
X-Gm-Gg: AZFdTZc+acSF12NCBNB/EPL0otjOT6CIVPbUUvhvJ1SF/hCe4xzIaogME55H/xjmYmh
	AQ7duKi4nHVz3h3dAc+oYxCCWGhbwYN/Lpk72bCzNPjKUYyU8wb607sKhDTyPxWtBd46QClyAb9
	+4P+zKbH9pVKbZJX58d6wX+0cXL13TQowkMahntUhU9BTsI/UNw0PqGO3zBeL4n08Z92bnBUPz/
	lQo2wynTzCpgOg5x+vvJxZiKtvX5hXxDDrSlBPgN7L9CgWjN3oxrI+LK/P/99O/cdTMkJ+bQG0a
	DmKthoYmOhVcoIY98T9sASJE2Upk3koAZEM3d57JBbcRaGycaNqz+oWOsF7RHOoaFn+HKZQv22s
	CWeD94vnbmXgPDL0YGPxg6QZEoILtGSHydi3LNakCyL0Sfd0CDbaYtVtvkG1c8A3yqv/KBdf04T
	7lq41avLEpTKv0kLgtQoZAbFiK4NU1IcUp1yUZaeaGwCkXqjm4xVuWh9zCg0VqLQ8ksLjKVFY3P
	ebDa5WKgOPFNqCXMHlAmRSna0APgGs5opCADWx6B5fJ6HcqcPPxGiBzx0fBaIBZg0tPCSPRDGAn
	ywSyQuk1o8CbV/GvLbCLWC8bRwI9nC7xxApUoQVpQf4uK+oY
X-Received: by 2002:a17:90b:2f4e:b0:3b3:b704:118c with SMTP id 98e67ed59e1d1-3b8ea03201amr455897a91.65.1797078400134;
        Sat, 12 Dec 2026 04:26:40 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b927fbd8sm5351647a91.1.2026.12.12.04.26.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:26:39 -0800 (PST)
Date: Sat, 12 Dec 2026 20:26:23 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, 
	"GUO Ren (XuanTie)" <guoren@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>, Han Gao <gaohan@iscas.ac.cn>, 
	Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Arnd Bergmann <arnd@arndb.de>, Chen Wang <chen.wang@linux.dev>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, linux-arch@vger.kernel.org, 
	sophgo@lists.linux.dev, Alexandre Ghiti <alexghiti@rivosinc.com>, 
	Leonardo Bras <leobras@redhat.com>, Yao Zi <me@ziyao.cc>, Chen Wang <unicorn_wang@outlook.com>, 
	Xiaoguang Xing <xiaoguang.xing@sophgo.com>
Subject: Re: [PATCH v8] riscv: errata: Add C-SKY ERRATA WRITE_ONCE fixup
Message-ID: <ax080dxTYlvCgB95@inochi.infowork>
References: <20261130-write_once-v8-1-3e98413e2d4c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130-write_once-v8-1-3e98413e2d4c@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_042641_226324_F3749F81 
X-CRM114-Status: GOOD (  17.51  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 01:58:35AM +0000, GUO Ren (XuanTie) wrote:
> The early version of C-SKY C910 core has a store merge buffer
> delay problem. The store merge buffer could improve the store queue
> performance by merging multi-store requests, but when there are not
> continued store requests, the prior single store request would be
> waiting in the store queue for a long time. That would cause
> significant problems for communication between multi-cores. This
> problem was found on sg2042 platform with the qspinlock lock torture
> test.
> 
> So appending a fence w.o could immediately flush the store merge
> buffer and let other cores see the write result.
> 
> This will apply the WRITE_ONCE errata to handle the non-standard
> behavior via appending a fence w.o instruction for WRITE_ONCE().
> 
> This problem is only observed on the sg2042 hardware platform: it
> takes hours of locktorture stress testing to trigger the livelock
> once, and an interrupt can break the livelock. No user space
> application has been observed to hit this problem, so there is no
> need to modify user space WRITE_ONCE(). The vDSO code runs in user
> space context as well, so its WRITE_ONCE() does not need the errata
> fence either.
> 
> Acked-by: Arnd Bergmann <arnd@arndb.de>
> Reviewed-by: Alexandre Ghiti <alexghiti@rivosinc.com>
> Reviewed-by: Leonardo Bras <leobras@redhat.com>
> Reviewed-by: Inochi Amaoto <inochiama@gmail.com>
> Tested-by: Han Gao <gaohan@iscas.ac.cn>
> Tested-by: Yao Zi <me@ziyao.cc>
> Cc: Chen Wang <unicorn_wang@outlook.com>
> Cc: Xiaoguang Xing <xiaoguang.xing@sophgo.com>
> Cc: Paul Walmsley <pjw@kernel.org>
> Cc: Drew Fustini <fustini@kernel.org>
> Co-developed-by: Han Gao <gaohan@iscas.ac.cn>
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> Reviewed-by: Drew Fustini <fustini@kernel.org>
> Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>

Hi Paul,

Gentle ping, is this patch OK for the next rc?

Regards
Inochi

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
