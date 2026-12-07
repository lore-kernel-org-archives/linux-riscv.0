Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B462C606A334
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 21:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4KZUi9LS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=4ZZFRpNS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nFMiw+VkJJ7QDOT0jQzzX8kmQElBArdUKe1LCzZxRsg=; b=4KZUi9LSkQHh+R2J4n8Y+g9W9O
	O4ls+dX4p4iqbrb2KJx05iOfA8Im6ptAyiHy/w1I9dfdcIsNfy9aT6E3E0Lgq7VMFDz+aKhudts3y
	KKmjHJgle9XY2OgVV2e7eYb7nkKshsLlqEdp9tFVEk5hqWGP1pyEqiRApmjT53Dytrw9+x20B8y/b
	5TIdfYDBrVs7u3li9JJou8mF6HDgf7kx2ohITat2WXREINfM1sjsX4y8auxV7gBeklwCIlUAfeRDx
	2QIM/ujpLxaJZMvgvNfyRzK0YZWDFtiwqEMJ+3VZKDOjXxBRfWTrdfwCKw4vx/9Tp4ISV+frlwA8p
	cFtIBZaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagR3-00000007Ujl-1gmS;
	Mon, 07 Dec 2026 21:39:49 +0000
Received: from smtprelay0010.hostedemail.com ([216.40.44.10] helo=relay.hostedemail.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagQz-00000007Ui4-3QYx
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 21:39:47 +0000
Received: from omf15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AF8A5C0A1C;
	Mon,  7 Dec 2026 21:39:41 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf15.hostedemail.com (Postfix) with ESMTPA id 6D4C218;
	Mon,  7 Dec 2026 21:39:37 +0000 (UTC)
Date: Mon, 7 Dec 2026 16:39:35 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, x86@kernel.org, Madhavan Srinivasan
 <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik
 <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Huacai
 Chen <chenhuacai@kernel.org>, linux-trace-kernel@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
 linux-s390@vger.kernel.org, loongarch@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] llist: add __llist_add_ordered()
Message-ID: <20261207163935.4b062d87@gandalf.local.home>
In-Reply-To: <20261207210534.47295-1-evanfengff@gmail.com>
References: <20261207195038.15302-1-evanfengff@gmail.com>
	<20261207210534.47295-1-evanfengff@gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: 6D4C218
X-Stat-Signature: fygwwhers8zdz4nkpi6ig5ef1qyxfq9q
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+3eA1Cn5Lyu3T2SPSRvohs6CJWzxbgq2o=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=rhSdicwfJU/Pc4Q+NDP157mb75h6ZWql/yp3hRDQ5zY=; b=4ZZFRpNSUpPhQOCB1rOtwuvIw8a2t/kZspH5wpePx/PiU0ZPBlGqOAIHgU898Y7t9BCUlWKWyaMoCNePGL7+bopYDm3on+TnDrf3sBJEgVpXtB3aiIJo+Shn9eGbqiNBb/PAZNwve+Fuy/clatJU6vuIPoxsc/Tx6a1dCrqRDvY=
X-HE-Tag: 1796679577-760866
X-HE-Meta: U2FsdGVkX18KQRa8ObG2i1au9/x0joHw0nzHirFzdKEWTUtVenF3oS/aj8G3iroYHLfygDpW1CwF6QjUMugTTnlmQVB12WJL6q+Bpm1swQxQSrkiPbpYU9q8R+yfauGwu2YzxBXkfE088Dr01t+O2rcnAxzHjN+/QFI8oBcxYb8J0Jogaf1xEyMXjJj94n1GYeSNR9OG/zHdA47tfBQCd3OjP1KHgfnouNBEudombMXA2TWmG3QqK+SD+Cyvxq+HZ9V+MXWnqGdmTRsEgC7nMhZYrNd+ZhLW/FxyF2Z9vS7zIAGy3xiCqRL5R5pDRqCafdLSmZKfvxcmZqLxQrTdMY0+RkYCy9SaDag/5pf0QQ4AZNl697d+Dw==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_133946_043730_FF461C93 
X-CRM114-Status: GOOD (  20.60  )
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

On Mon,  7 Dec 2026 13:05:32 -0800
Yifan Feng <evanfengff@gmail.com> wrote:

> __llist_add() adds an entry with two plain stores, which the compiler
> may reorder.  That is fine as long as nothing else looks at the list
> meanwhile, but not when an interrupt or NMI handler on the same CPU
> walks it: the handler could reach the new entry before its next pointer
> is set.
> 
> Add __llist_add_ordered(), which sets the next pointer of the new entry
> and only then makes the head point to it, with WRITE_ONCE() and a
> barrier() in between.
> 
> rethook_hook() will use it for current->rethooks, which the stack
> unwinders walk from interrupt and NMI context.
> 
> Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
> ---
>  include/linux/llist.h | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/include/linux/llist.h b/include/linux/llist.h
> index 413249764f7b..129f38ee6acf 100644
> --- a/include/linux/llist.h
> +++ b/include/linux/llist.h
> @@ -270,6 +270,14 @@ static inline bool __llist_add(struct llist_node *new, struct llist_head *head)
>  	return __llist_add_batch(new, new, head);
>  }
>  

Please add kernel doc to why this is special.

-- Steve

> +static inline void __llist_add_ordered(struct llist_node *new,
> +				       struct llist_head *head)
> +{
> +	WRITE_ONCE(new->next, head->first);
> +	barrier();
> +	WRITE_ONCE(head->first, new);
> +}
> +
>  /**
>   * llist_del_all - delete all entries from lock-less list
>   * @head:	the head of lock-less list to delete all entries


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
