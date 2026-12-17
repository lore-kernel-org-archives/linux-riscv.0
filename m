Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10646606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 18:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PXh9EsbO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=boK52bU3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HrCZ22oifLkbNKRqVNsjcaQsui6MaONonhUrAmmXLGU=; b=PXh9EsbOxyBGyGfZart3RT+TA1
	WIqlSUv/Re3rqv6k4w5xnPbA++TeYQNwzjC+fcbhoFypTrK72W9WLx31oZXEe7hHj7p+cCjvHUIYy
	n9m9d1J9Lgd/0TswgIcHEagXWfW0pWX4i7kRZBMBL8dSWztwCluqDz6db9hlIZQGvxzd2hv07qoHo
	O3Vd3zbuEu2WrXOUndBF5rB6oK+qvgOryy7iLskQ7XeORxuAym6+jauSRkEWzPQc7HZ20WgOGp3Cp
	c0pqi1NirPDkJauquOH/Y+S5CrsFbZD4t4rSGPk10RU1+VEBWefxFujji4vssWs20kYJUf7znqTgu
	CZ7eo9aQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGCx-0000000070H-2UpV;
	Thu, 17 Dec 2026 18:28:03 +0000
Received: from smtprelay0010.hostedemail.com ([216.40.44.10] helo=relay.hostedemail.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGCs-000000006zP-1FNk;
	Thu, 17 Dec 2026 18:28:01 +0000
Received: from omf03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B60E04038B;
	Thu, 17 Dec 2026 18:27:51 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf03.hostedemail.com (Postfix) with ESMTPA id BF6176000D;
	Thu, 17 Dec 2026 18:27:40 +0000 (UTC)
Date: Thu, 17 Dec 2026 13:27:39 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Mark Rutland <mark.rutland@arm.com>, Ian Rogers <irogers@google.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 jremus@linux.ibm.com, jpoimboe@kernel.org, peterz@infradead.org,
 mingo@redhat.com, tglx@kernel.org, dave.hansen@linux.intel.com,
 x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org,
 linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org,
 hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com,
 borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org,
 luis.augenstein@tngtech.com, maximilian.huber@tngtech.com,
 gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org,
 shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org,
 namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com,
 dylanbhatch@google.com
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space
 unwinding
Message-ID: <20261217132739.1f01d599@robin>
In-Reply-To: <20261217172403.GAayQas_WzDvCvkfjs@fat_crate.local>
References: <20261217054630.1711222-1-irogers@google.com>
	<20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
	<CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
	<ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
	<20261217085607.24ae69f8@gandalf.local.home>
	<20261217105937.13df4392@gandalf.local.home>
	<20261217172403.GAayQas_WzDvCvkfjs@fat_crate.local>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: xknrcs4bs6xiajdmspz45s4514so5w6a
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: BF6176000D
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18JKpvjpNCHiv8/752sfuWYzbzJP7/DC/s=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=UxBV2kq7qR5+hiIVPqypXQGnNS0OGiYPIourg8hTOHg=; b=boK52bU3DkfidkTWNmwtt62vv7rVrdBQqIj4Wb6yN2UTta7OSj+p9YNULbekACF++jWKI4FT6qaoRdZqK+UlQNxB1+iJDgSrERkJRjo4vTv6JwmuUHuOiENcHuIe21hN/Kn8DgANtDpnKJrpJH9RzHGtxM6wE9Z7DfEjcmhRheI=
X-HE-Tag: 1797532060-188240
X-HE-Meta: U2FsdGVkX18d4YIvQk9HBvk/yu8pSw+ubbhC3QGjx9HB65O3ej2YCswHwsve2RqGXj63D0JhZuzYcGD0FaAJXnbRXVljRR0372Dk1K5FLPSM8nWiJzNgA5V3mAfgoVGG/d10tlzkvm4VeRHpw44ShiGx4G7fo3ZGKCcP5U17aYqNtqzH7LD1QsPlvUusz85YWmb/CyPk4AcNymm2mFXfeL0dJXVKIn1BJb1eSUBq18S028ht83TMY5DUmWgrDMYtudwo3jM1makAHbVGvzuuGGKJt6yFn5i20IR5ohMqDkt/123Gl76W8hXZzz6VzfZ+aiw0er1dNdrX1JhiDuh6qanKlmPOwQo9Md3WUxFwnQMbaTR34C5mQL7qZ3DklzQ1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_102759_694819_59E63933 
X-CRM114-Status: UNSURE (   5.03  )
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
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 09:24:03 -0800
Borislav Petkov <bp@alien8.de> wrote:

> You can sell that new contraption to me next time we meet over beers. :-P
>  

New? I've been using kernel.org patchwork since October 2022 and my own
personal one since 2019.

Are you going to FOSDEM? I'll be there and we can discuss it then. ;-)

-- Steve

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
