Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5325D606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 18:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Knb8WP0a;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=jGGu0U6J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3Acr+bxncclXPjjXBsqcd8bkHtD4V9h6W9KvieDqoOc=; b=Knb8WP0aY80zgqmKmtJ3sBh1GX
	TIzDopAcCNnPLzfjO1e+e7/3xQMJMDxqeMs/6t5Sa+33dL9rR/DIjpaFozg1IA4MJcVwG97ggcadS
	AaC/oYayLUMaVFPn+BBG9F7EQKHkaPRBn2q0nD86BSAwjtSOHgRFrxk/sV7GDIxSpWfpdySCCaKoU
	E6/KJe61u892YL/O97LCSM8eitOICk00ESSxVWcvS2zGOJnQE3lfQN34kSzJ84C8wg8Aum6BYpBAt
	PKjXlj29gsirhNYzjE5r8nBQJSXb7H2DEkNfxkhOGW2rEicAQazoxzUartVFLa4qP6apTTUVkbJWw
	eS7WRukA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiyhD-00000006EzF-21uy;
	Wed, 30 Dec 2026 18:46:47 +0000
Received: from smtprelay0015.hostedemail.com ([216.40.44.15] helo=relay.hostedemail.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiyh9-00000006Exy-2afw;
	Wed, 30 Dec 2026 18:46:46 +0000
Received: from omf17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DC1961A0B29;
	Wed, 30 Dec 2026 18:46:36 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf17.hostedemail.com (Postfix) with ESMTPA id B52F218;
	Wed, 30 Dec 2026 18:46:27 +0000 (UTC)
Date: Wed, 30 Dec 2026 13:46:26 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Ian Rogers <irogers@google.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 jremus@linux.ibm.com, jpoimboe@kernel.org, peterz@infradead.org,
 mingo@redhat.com, tglx@kernel.org, bp@alien8.de,
 dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
 linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org,
 hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com,
 borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org,
 luis.augenstein@tngtech.com, maximilian.huber@tngtech.com,
 gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org,
 shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org,
 namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com,
 dylanbhatch@google.com
Subject: Re: [RFC PATCH v5 01/16] unwind: Add Minimal DWARF CFI bytecode
 interpreter
Message-ID: <20261230134626.02271a9f@gandalf.local.home>
In-Reply-To: <20261230134448.5ebeb40a@gandalf.local.home>
References: <20261216053228.145757-1-irogers@google.com>
	<20261216053228.145757-2-irogers@google.com>
	<20261230134448.5ebeb40a@gandalf.local.home>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: 9dse54tu65si8hqs73rwqo6z7q5fp98c
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: B52F218
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/OOF83CtEaQlpPh9KShlOyAxmPzKLlUDg=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=ohcki+DT1Og3VDV3y+TFP8EiVH59Obg8Vv18Wlqc7AA=; b=jGGu0U6JgcmrrDNmo+trfEDgdtKMd9L08vfQemzmRJOUZXRRnvSpwRgD9VQFbvkYaY+p0E8sSPdpEEN4w2W8O2nFBB4hrbkI6rh0PkmNGgOOVUa98bum6NhSmyMJFrTyW1ymhcLwro3+HNuGWu9IJcSgzH7xolg2xsTvyryz0Hk=
X-HE-Tag: 1798656387-42498
X-HE-Meta: U2FsdGVkX18soajUR/8Hujqf0x/hSOYycLw7Z/lGqIGNuoQj3zkYEo+11Shav2+Ab72GMmrOts1//DSfZXJbiHMCKSos4mTvrFCZEB2yXL/lXTybinKEOaFJKPM71VAKyr/j307ezYM7O/CtD7J7uF1y0uhTYSDi2uihDU6FbadbkIlX6Bf6PgW0G0XrH+T+dz+vi2cCIpfvxwEJn4Avu9LB9tEpKzU4ZvPS/mSEMByOOMVlCB4lbI/vSjspJWmtRxeyL1OP0iTLd3Ra9WF9YMV+UrUDoBgoWAjNebstjXVmPLiv6y2ZvHEobKIPrDwI+Diebw9kdyqfuJPxVYKwY1EycORp+hvPLwN94Yyw6wNC2Br0bmh1JhBQ6+6X+3IkGTTyow/9o+mp505PEa93vy9fis5r7FzJFiimVrzuovM2gwSag3RopA==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_104643_726698_4CDCDEBD 
X-CRM114-Status: GOOD (  11.52  )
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
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 13:44:48 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Tue, 15 Dec 2026 21:32:13 -0800
> Ian Rogers <irogers@google.com> wrote:
> 
> > Add a strictly bounded DWARF Call Frame Information (.eh_frame /
> > .eh_frame_hdr) interpreter (CONFIG_UNWIND_DWARF_CFI) matching SFrame's
> > stack-unwinding state model and security properties, without requiring
> > new toolchain sections or duplicating user-space unwind metadata.
> > 
> > Instead of implementing a general DWARF expression virtual machine or
> > tracking arbitrary architectural register arrays, struct dwarf_cfi_row
> > tracks only:  
> 
> Was AI used to create this because the below looks very much like something
> AI would write, as it's pretty unreadable. It has run-on equations that no
> human would use.


I just realized I replied to v5. Yeah, you have too many patches :-p

Anyway, I'm sure it is still relevant to v6.

-- Steve

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
