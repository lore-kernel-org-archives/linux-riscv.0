Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FD5606A690
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 22:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RIqREUKu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gs3bOlyI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sWne4KYlOYVOmSapU+lsoJ1dcjzfthLPnvOf1cDM+4o=; b=RIqREUKuPQ41DK45NlzXNVO76E
	o6rYxln21VtDq1EPQ3OU7t7igJCZxz5Us4w3cdaoc4b65jSKNfeAz5HxqGEjnVsafaICACFWifL31
	kTQGBlxLqWzGoqfcF0exT74eBm8+w7XLdk4iJx6rqqKuSKOB3BbH9VnVsbAQxrtT7CpDn/XWJHdnC
	4iHqIiESGyGJwApvziaMpW0LDOb3QYJz4BHZBWSahQRy428NVBhKkv1Guv/q3xpjm5zh9Y5ldtN5V
	o3IPdpC8Z0NKpD8ieR9QdbuLJlUXCkZQPfLJwODP6I3sQTn/hMmEw7OtJ8QooegaCsa/OTXs+hkgC
	d/4QNCFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xah6R-00000007dJT-1TEE;
	Mon, 07 Dec 2026 22:22:35 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xah6P-00000007dIX-2K9L
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 22:22:34 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4c84abcb549so3254171f8f.1
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 14:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796682150; x=1797286950; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vqSvHJr9VxUkTlvZKWl4mILz3hlRxVcXYYPL3RSU9sE=;
        b=gs3bOlyICVUUZKHyYAVcLlD2xvh7eLHBGdABjSGWobqjJlI2c+/BLnViFZE1+NZyZf
         9taSj2uB5VGMyWGjsLSNoPDvvLM4rsjyi42vKEV0xxNH3OcFIdMAP/If/y4tLK92W0NP
         7d/VH+pDFNLzzIsM9vGhzbQLxAvcb3tHBr+OgHqczIcEksA5t0KJYNKY39SLYuvvPu5+
         jmEYtneKan6/TlFb5uLhhiWNOCUSd/3FAQEK4t/hO2kN/taOtAYPav6msk4EG2FSxBq2
         t0qjvP1qUBcxdNpOf5ULdQS/FuRiOw1iuKyo9FTnQK+1tKlc6M4CSwHcl7vyO76z2g9u
         xHUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682150; x=1797286950;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vqSvHJr9VxUkTlvZKWl4mILz3hlRxVcXYYPL3RSU9sE=;
        b=kfK4xMuJksQVvMSv5hH8bbIN1YYu5q1kNNBLjsFB4ivT6B7ilep7k0dMy6bh0k993+
         CPyX0kjUdB9yHo0BcLqDIAIHydes2O+RpWYFzm2A/Qc5Xh66PZ4nnwXVoWLKXd0ym39e
         wdIb6c5jYHWlqda7qyTBLLG/WSfwRJPYpJmNpq9vpMD8PpOgmEeURpIHzN4yis31X67I
         R1ldx2yuflvlfzPWtSaOfALH9Niq43B5q0OepF99c9r/VJo1Db+ruPhchNtkcGMDON/u
         cETxbwPZheP1XqzexClGlukrGy8IhP24CjjP7+FvhLumWG37AR/IupoavfSUPqdWtEYn
         rq+A==
X-Forwarded-Encrypted: i=1; AL+hErH1nf2iF9gGBlDjmsp/U1ZglxXyFr9LFrdLN0Zk8nGPYltbp6lw7bAQXPZ3HlCJXgiqww/vl+C0+xkcsw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHGTo1VNnPk+GiJVMszPlUz0TQM3NrpHw8IoM4kxYCMZwb4xa56
	3ILdleW+1Ox3NSZeh2ihAITr0vf91y1Dsybb23UcLY95rO6KuMlQ+qI9
X-Gm-Gg: AZFdTZf0JymFAysJLMY/KHr8ynY8eZ9aawt50Uoi3TBRL7RE9QxbIgCKFi1EpWkjEwF
	Ru+dgdkHEutoEytO+GC/l+lYGU2nanUOfH7uC8+grmqrQfNQjkAHAF0kUIdKEefPXILb35KGEZ6
	FbYaYfwscMZK0QIHkPIAdtca5TMi4yb3I8dBGG+KjCSa8O5cN3iLj4/UO1W+RlN9BnFLmwinoXQ
	Kk2ZtGDsEpQd3eNzQ+7LvoJU2iITJhc8WhvCgOoLS7zpnYf2sAjib+U8O+6pF7s3w80YQ58Ejfu
	lDzHrc9NzrCFxeg5rlJ5cvQb4NaH1q8F8E06uNSHx1tQiR7I8bhIUA3HMnkmReIRtZ7A82e9QIC
	CIU80qi/mvrOplw0x1OIcJ7XkTw1a8pGsAVOyiAjPfa3oMlAZblZ4g5SE87DbOudTsixsCSDp4m
	4enoe31OhyRXCChqqkZWB3eQ26ipTzCDZZJYl8POaesJU4wUeKYOKiMUuDQMgpSRbL9onjqmVJs
	0BYhZGvGvRx0Sb7e1qgXaRAHmJjbt1bbL2tsBQ0TIlJ4pNvYvSlSSSakpERrSuzIG3DAQRydfq4
	bN5tLd4LnUAxZzSlgFd3lleqYpKPacU0NliiSJ0CFYvzmeTi/se2i5x3QJ9wxskL
X-Received: by 2002:a5d:6f18:0:b0:490:88e5:92d6 with SMTP id ffacd0b85a97d-4d1ec63441amr22736891f8f.49.1796682150328;
        Mon, 07 Dec 2026 14:22:30 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ac3sm25251606f8f.13.2026.12.07.14.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:22:29 -0800 (PST)
Date: Mon, 7 Dec 2026 22:22:27 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>, "Christophe Leroy (CS GROUP)"
 <chleroy@kernel.org>, linux-mm@kvack.org, Adrian =?UTF-8?B?QmFybmHFmw==?=
 <abarnas@google.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Andrew
 Morton <akpm@linux-foundation.org>, Andy Lutomirski <luto@kernel.org>, Arnd
 Bergmann <arnd@arndb.de>, Borislav Petkov <bp@alien8.de>, Brendan Jackman
 <brendan.jackman@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, David Hildenbrand
 <david@kernel.org>, Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Huacai
 Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>, Kevin Brodsky
 <kevin.brodsky@arm.com>, "Liam R. Howlett" <liam@infradead.org>, Lorenzo
 Stoakes <ljs@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michal
 Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley
 <pjw@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Russell King
 <linux@armlinux.org.uk>, Suren Baghdasaryan <surenb@google.com>, Thomas
 Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>, Vlastimil
 Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
 linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
Message-ID: <20261207222227.0c03ae0a@pumpkin>
In-Reply-To: <axbcpoFlFd0Rrliv@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
	<20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
	<20261203104925.77590A0b-hca@linux.ibm.com>
	<axF9BESVLl_aMnLm@kernel.org>
	<3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
	<axasUJOknSdOWZfc@kernel.org>
	<20261207154905.27838Ecc-hca@linux.ibm.com>
	<axbcpoFlFd0Rrliv@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_142233_627690_4AB3687E 
X-CRM114-Status: GOOD (  16.30  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-1.6 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 18:19:50 +0200
Mike Rapoport <rppt@kernel.org> wrote:

> On Mon, Dec 07, 2026 at 04:49:05PM +0100, Heiko Carstens wrote:
> > On Mon, Dec 07, 2026 at 02:53:36PM +0200, Mike Rapoport wrote:  
> > > On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:  
> > > > RISCV names it set_memory_rw_nx() not set_memory_rwnx().  
> > > 
> > > True, but the essence is the same :)
> > > And I like RISCV name better.  
> > 
> > s390 would have named it also set_memory_rw_nx() iff set_memory_rox()
> > would have been named set_memory_ro_x().  
> 
> > But maybe it is only me who sees some inconsisteny here :)  
> 
> It's inconsistent indeed, but unlike rwnx, rox can be pronounced as a
> single syllable :) 

sphynx is a single syllable, rwnx isn't that different.
It also depends on your native language. Never mind Eastern European
languages, Welsh has crwth.

> 
> Do we want to vote? :)

Pink with yellow stripes?

David

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
