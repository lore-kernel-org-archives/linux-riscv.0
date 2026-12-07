Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1EB0606A31C
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 21:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FY1yf+ho;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yPb0QCWv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XryHMUMyP59ABx8RgQ+F11PDnSbuKYAPcCalpkUBYWU=; b=FY1yf+hotehyBRKCMaRyZMwV2c
	JB6p9VNtmoi829zSVGSUXajCkQTcTjkIBi1eL9m0Q/NJOLGSKV9BEiLTxUXfr0wq3r5JFRIPVhg/G
	bs55iKQxyzSWRn/gA9uoftyvYtUNZakNixhMGr8ARcOvpRYHyyumwQnvZ22tiSN3V1EuKiUdLz/Gj
	cwQa/OCTfCBBsVN+3ImNdZ3HzVeVmQ+MgVs0E/KReyADL/1Tz/tqlKVrB+ZWol1ml3X/n6InbygA/
	NLAccd4CaE8JvTu7iorENBjE4r7+Ev1RhEn47jgDkfOz6tXuaYlmmBmz260405/qvabAd+1IVglGd
	03b5ggFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafuW-00000007KMa-3FBP;
	Mon, 07 Dec 2026 21:06:12 +0000
Received: from mail-qv1-xf2a.google.com ([2607:f8b0:4864:20::f2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafu2-00000007KFN-33gp
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 21:05:56 +0000
Received: by mail-qv1-xf2a.google.com with SMTP id 6a1803df08f44-9213f004a14so54704116d6.3
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 13:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677541; x=1797282341; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CBHgVM20BfkaPCQasJvxwIHa/yBgne5DdUrARICXR3c=;
        b=yPb0QCWvYrNHMQtj5Bsp5TPDVpIpN5Hds1EaYyrSn/emVY6lI5N9kfjQ8r2MNUkBXX
         T1c6vRWCTEJkciaWH0L90A2vDScXRgxSxLqHyOfF0lLxIfk1pg/cFRUBVSIhhXBUxwYc
         JRF2F0wJV7i89BDpRnVKRqkAF7TXSC4BpGYVkMnGKP8huFzroFu3uNnEkvILErknLJoy
         9AW96EkUoGc1Wae6Oc/PUwMvBxv4cx199tBQ70sY3+zbr8IBfM81tww6fbe7LxsAI/l4
         o2S5RBNVQJXnYuxoy4hG9feWCTUQ/+IP8RFTakmvYiv597yaxJb38lHQAGUl2hod7aWd
         ODmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677541; x=1797282341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CBHgVM20BfkaPCQasJvxwIHa/yBgne5DdUrARICXR3c=;
        b=klIxnw9s99S61F659wJT78XK79nG1L28FMCSeuEXZvNUcvOek5+r2Ie9bdFqC6X6Iv
         FFya4RUOYIiSP22h19SkP8wo4bn1RFZseyKqbFm/wp9GeiHwttQDGJqh9XPF1OcyQYJ0
         Y3eZe31IfoCLxdeow4JPdtIf0Ci2XWpys45x/kWXQdvIJ6XzoPpq28neP1BqbKwqs2bd
         9yy+vZO2h76HO1IyebMVQ/twNjfs2NxAb2UmRDp7Hhuz9NKCBOQ3wHGpNpr6sxrRowXS
         XLFWdFfUlvln6j5mYVnNRU9kZT1LHEWR3f/xhet3JQXqKNGOKT36lUf0FFY+COqwyQkk
         95QA==
X-Forwarded-Encrypted: i=1; AL+hErHt/EzTFsedQaGjGiIP5V4DKfGACZ0yjgJRWwUprVWZVlxxfqpE1PkDbPIQ5KEHC5R85MKFW4YPmfqnjg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFLik0pmgMvB+ObvcvRQE3LZr76ebVtEylMsiICwvdMtDRT5cgw
	hbQCXy6/ugpWKydjeX0JXvZwZnyQRAEcSwbJr68TADeFqhe2WIMRKsnZ
X-Gm-Gg: AZFdTZf9RbyajbFE1UBOhGVPlg1xHBSIDFCXnkisZSS8pUyoD/YPfRZ33DGkhJJP6lE
	c/HhQ27IoptcNyUW7WxaTNcz7/8byopzZZTT9clJZTt4ME2VkWbKjq73Wi9RLigwnLV+cp8n2HX
	15BDZ9o48jSY0JT07h2eRn67Nua/1pf9hR2bYivq8kVLjxDplKLB2qUPIq1FvNsRCUW9yBFeiiB
	mXcwV6Eh8u9wouA3/gENcQy0EH1zLRBReUBbd1chGR2YWBK8+ze3B/+kpMjmlgkvIUNUJ9Bd6Z+
	+8gwZfJpkSASmxm7/6bS01XNQcLSDyY0SLgzEBbFb8sEjqmmsNIBmsrRrPGVCvhE0X8WuIwXOzV
	iVERJoZHwGKL4148b9/MI5opD2uBsQeJD9qUka7ALtOBfOkHww2AR8+ORFWkQ4qFzD/lLpvrfGe
	4eYD5s0BgKHnfy889nZgIaXuHfTnqY80cqKE2nd3JxSE6hRW4da5VnrFYCIpyOKYWzgKaa/pdwN
	nBtMolSdBcFF9I4/7TftWnZQbe7ta/ftcKstUPvRatm7ahzT2ctHZLDvhKSlfubAfrPmkvbFzxv
	CgBHykId7EvH60yKCeLJlWu0Yufbvlva8Gd7ruV/epHuGlovwGyhscUSnNMP1tHt5ew3+TTnuR2
	cJKaHC6Z7OtVYtRF788pAjTmGGDh0Y+6hYBzIZQ==
X-Received: by 2002:a0c:f08d:0:b0:921:efac:ba70 with SMTP id 6a1803df08f44-921efacd8a7mr122434796d6.25.1796677541047;
        Mon, 07 Dec 2026 13:05:41 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e2de8sm99716846d6.3.2026.12.07.13.05.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 13:05:40 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v2 1/3] llist: add __llist_add_ordered()
Date: Mon,  7 Dec 2026 13:05:32 -0800
Message-Id: <20261207210534.47295-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261207195038.15302-1-evanfengff@gmail.com>
References: <20261207195038.15302-1-evanfengff@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_130554_797774_BD2171F8 
X-CRM114-Status: GOOD (  11.52  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__llist_add() adds an entry with two plain stores, which the compiler
may reorder.  That is fine as long as nothing else looks at the list
meanwhile, but not when an interrupt or NMI handler on the same CPU
walks it: the handler could reach the new entry before its next pointer
is set.

Add __llist_add_ordered(), which sets the next pointer of the new entry
and only then makes the head point to it, with WRITE_ONCE() and a
barrier() in between.

rethook_hook() will use it for current->rethooks, which the stack
unwinders walk from interrupt and NMI context.

Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 include/linux/llist.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/linux/llist.h b/include/linux/llist.h
index 413249764f7b..129f38ee6acf 100644
--- a/include/linux/llist.h
+++ b/include/linux/llist.h
@@ -270,6 +270,14 @@ static inline bool __llist_add(struct llist_node *new, struct llist_head *head)
 	return __llist_add_batch(new, new, head);
 }
 
+static inline void __llist_add_ordered(struct llist_node *new,
+				       struct llist_head *head)
+{
+	WRITE_ONCE(new->next, head->first);
+	barrier();
+	WRITE_ONCE(head->first, new);
+}
+
 /**
  * llist_del_all - delete all entries from lock-less list
  * @head:	the head of lock-less list to delete all entries
-- 
2.39.3 (Apple Git-146)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
