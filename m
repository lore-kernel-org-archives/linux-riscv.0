Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D94606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 10:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XtBvxn6j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=jIHELFtm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IEQ+GkPm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GZWRnlEsUKEQLfbfRy87f5EnsRcYpdkfn3pm3rn4hUw=; b=XtBvxn6jdW566rs7GWTB2IBAi9
	Y36LdwgRZPA4I4sI78G0Ek5sfEKXfd+0BnQnKnY+aVcznDklHtAD+tCDN6fVEwscYeJSRQQWq2A3I
	rE6vTGBbsBHNTiiqlSTw3Fe9yQlZvY9ztgnHo30JiFhSaETEKEGRGL+ZxQuUnjnG/mDDWIXXujfzl
	phSdd4NdgCIjnVK9Al4pHcBW9BSCw7w4OkFpmLcMvtvnaNh3vdnS1mgrLWh2ULm7vTsruJqDoUKTz
	Oe4v1h6jG7S38/sARdTLEcI/+KasawuNGayHz/Zh+1ySImla7F4zMkkrz8DBTJpLNicNDOSjedMAh
	TGrex0EA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4OK-0000000EI3Q-386q;
	Thu, 03 Dec 2026 10:50:20 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4OF-0000000EHvw-3EHU;
	Thu, 03 Dec 2026 10:50:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=hU8CtQwEfWKgo9IfSBaWw+UEyApSMp9ikj7djOihGEk=; b=jIHELFtmgvH34uKl1EGFfdSx3c
	tqKjtnffPZ2ko94IvOsrhSoWlU5AjXx4tuSmDtTxafObWkWEbnXOmd6obWl+5fZrwCZyXT741a41z
	0mm4IFjpYCcu8527d3BuvWhFKTboBCnl9AvmN0OwMYncZGWvtGrrUhPpvOuu3PfpHUlKyBh3E/iEt
	yHD0gHdAgId1of2uGS2LTRLnyRc1b3qOwftbxjaotIa9/LFXN9QY4z4vxuo15galDYWqux9b4qkMg
	W24l0wfaWqS1StxVMqif5t8hryf69rb0c/V/J+n/OiQ2ndTfzcDrntdMwbOm5y6/RnCgm3vR16LNi
	68wx6khg==;
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4OC-00000004pHf-2ib2;
	Thu, 03 Dec 2026 10:50:14 +0000
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AYTPe3167680;
	Thu, 3 Dec 2026 10:49:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=hU8CtQwEfWKgo9IfSBaWw+UEyApSMp
	9ikj7djOihGEk=; b=IEQ+GkPmWQjFjEgTpJzfVaa6TCN6D9tDUMJzIGiUni9/cx
	uwjyPBBW5TDTjJ3ENcQ7bKN679uGkGyd5/6a9JgpoA814tiUtreinJArUa5ZrWTq
	UdxJDDaCsOPyPjjOtAXzvaoAtxpZlU7FCuRJ7oFb0QNOrWHdjW1bQ1fqKuuD5Ifo
	AuJTZE8QyY53ULwIjvNIQycpzgQq4nOefwcnOkq4gxNNtq2fql0bnzdZeH5VzUrs
	QzmHwMcToNU7gliuQ+9vov+sfl93dw59GG6nKbob6vxn/9J3yDGOZBJqaqmAz3zz
	k91zHEwYLfqkHSQIKrTQNBti7fB8CHkixHD8wqHg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp66fnk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:49:33 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJMTS1784747;
	Thu, 3 Dec 2026 10:49:32 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa0wba-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:49:32 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3AnS2f49480068
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 10:49:28 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 758D72004D;
	Thu,  3 Dec 2026 10:49:28 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0C2D620043;
	Thu,  3 Dec 2026 10:49:28 +0000 (GMT)
Received: from osiris (unknown [9.68.31.201])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Thu,  3 Dec 2026 10:49:27 +0000 (GMT)
Date: Thu, 3 Dec 2026 11:49:25 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: linux-mm@kvack.org, Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Borislav Petkov <bp@alien8.de>,
        Brendan Jackman <brendan.jackman@linux.dev>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Dave Hansen <dave.hansen@linux.intel.com>,
        David Hildenbrand <david@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
        Kevin Brodsky <kevin.brodsky@arm.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Lorenzo Stoakes <ljs@kernel.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michal Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>,
        Paul Walmsley <pjw@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
        Russell King <linux@armlinux.org.uk>,
        Suren Baghdasaryan <surenb@google.com>,
        Thomas Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
        Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
        linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
Message-ID: <20261203104925.77590A0b-hca@linux.ibm.com>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: vt1KbqcP_-wWRcRbmHSaQPwmSCeOhlht
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX10QVg05Jce2n
 v8Q89xdeslW8LRxw8BcREEijpiL11QbNUq/B9gMOcigVdOSOSCkLmodRuMjS8yvduA3C3TJ3vCw
 I89tAQhrx17qUHozmyqS/cYepkOm448=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX38rlyWE5i+/d
 vQuNWgnvAvLFsmMZfvE8MleT3cyVFLC4sQfvK9SVmdJbb9bWXxxVxhEaqvzq78ufPN2FXBsjwKU
 bFnviAMwZ5c/W18iBn5A8YiQq5xxP0dP2GIjNAXLnYxE3LbmwzG8JsOwXrikHwapBjydZc1GHqA
 1pvckxorxLu3RSPqkOKl7E6q2mnqZGukz+yfG/908YV7E5voJmXUz6XsWCNnSB3anmLq4ESaos1
 rs7HFhEtvPbaSwBLGT4LNhALI+VVxnCGNT4JKZoFfSbDUbHJWgjCjP0WUSqOfjD9qfTwiGDvEmq
 evqtUD0DSe5eZoiaFwmhhAbX49EHgW9YRa7Pl+9sJPZHpFyiQaIeTeBuyEb6RKQrL9z3jQ3C2Y+
 7OEtoijUKV7qw3inCQGQZfPj6yLJfmfvUuGStH1I8ElnRGwm0X84v3MEVFkxDXorAYhU6ARdAxK
 9QLGTUvG5BPnq2BmZog==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b11493e cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=J2XX09t26SrUNmF2IVYA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: DjOG5fNf1JHKpWnyPRBCUhqIJ_T83M0P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_105013_042498_1CD3A018 
X-CRM114-Status: GOOD (  25.24  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 01:14:59PM +0200, Mike Rapoport (Microsoft) wrote:
> set_memory_rwnx() has no users since commit 33bd8d153c33 ("s390: Keep
> inittext section writable").
> 
> Remove it.
> 
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> ---
>  arch/s390/include/asm/set_memory.h | 1 -
>  1 file changed, 1 deletion(-)

I'd rather keep it, since it would be useful for execmem_force_rw(), which
is doing set_memory_nx() + set_memory_rw(), which could be replaced with
set_memory_rwnx().

set_memory*() calls are quite expensive on s390 (I guess that's true for all
architectures). Collapsing calls doesn't seem to be the worst idea.

Something like the below maybe?

diff --git a/arch/s390/include/asm/set_memory.h b/arch/s390/include/asm/set_memory.h
index b453dd2d6a8e..580d81324e82 100644
--- a/arch/s390/include/asm/set_memory.h
+++ b/arch/s390/include/asm/set_memory.h
@@ -23,6 +23,7 @@ enum {
 int __set_memory(unsigned long addr, unsigned long numpages, unsigned long flags);
 
 #define set_memory_rox set_memory_rox
+#define set_memory_rwnx set_memory_rwnx
 
 /*
  * Generate two variants of each set_memory() function:
diff --git a/include/linux/set_memory.h b/include/linux/set_memory.h
index 27c32fbabfec..0bbdb63a406d 100644
--- a/include/linux/set_memory.h
+++ b/include/linux/set_memory.h
@@ -100,6 +100,30 @@ static inline int set_memory_rox(unsigned long addr, int numpages)
 }
 #endif
 
+#ifndef set_memory_rwnx
+/**
+ * set_memory_rwnx - make a kernel mapping writable and non-executable
+ * @addr: page aligned start of the kernel virtual address range
+ * @numpages: number of pages in the range
+ *
+ * The mapping is made non-executable before it is made writable so that it is
+ * never writable and executable at the same time. A failure may leave the range
+ * non-executable but not writable.
+ *
+ * Flushes the TLB for the range.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+static inline int set_memory_rwnx(unsigned long addr, int numpages)
+{
+	int ret = set_memory_nx(addr, numpages);
+
+	if (ret)
+		return ret;
+	return set_memory_rw(addr, numpages);
+}
+#endif
+
 #ifndef CONFIG_ARCH_HAS_SET_DIRECT_MAP
 /**
  * set_direct_map_invalid_noflush - remove pages from the direct map
diff --git a/mm/execmem.c b/mm/execmem.c
index 349cadd87486..16d795097878 100644
--- a/mm/execmem.c
+++ b/mm/execmem.c
@@ -118,13 +118,8 @@ static int execmem_force_rw(void *ptr, size_t size)
 {
 	unsigned int nr = PAGE_ALIGN(size) >> PAGE_SHIFT;
 	unsigned long addr = (unsigned long)ptr;
-	int ret;
 
-	ret = set_memory_nx(addr, nr);
-	if (ret)
-		return ret;
-
-	return set_memory_rw(addr, nr);
+	return set_memory_rwnx(addr, nr);
 }
 
 int execmem_restore_rox(void *ptr, size_t size)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
