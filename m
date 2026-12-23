Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0A2606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 06:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mS2qe+FD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=dqv5ZjBi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bPr1KJCb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:To:
	From:Subject:Cc:Message-Id:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MHgfJj08ZxWtGCYcEbHhRRJlqELtB4hJ222WJFdoFio=; b=mS2qe+FD3kOIKC0Mtl8Hsl3fbd
	7B1H00KPWkGOX8GJSlS+tM95c+7ku2fQQ7n/XOTGTzRVYSypY5Q9JbZFQKpQEbvpb4vVK3S3VoIis
	Q3ZqoLR5ayZ77IiSnfk0xbA2Zdh2aBJq6POkD0iC0+HlTLkGpPvPlIkbJPdFqgcuNnj7hp21b04J3
	X9/AztfcT0x5Zr+qGurIcQ61U/JcZnDKR4kBNgtCPijmdYpIsFgYiWSmM41PskQ3VYSBp+GYwCKzK
	9Ylxn1A47ox4CxsM5FuIQv6VzrN+0+csxVpnPKbwKE+bPPjAbwOATgqIccX00yzv19a/qQHS/T/+Z
	fYS/DVfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFQO-0000000CWUI-2VRq;
	Wed, 23 Dec 2026 06:02:08 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFQN-0000000CWTK-2Mi7
	for linux-riscv@bombadil.infradead.org;
	Wed, 23 Dec 2026 06:02:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=MIME-Version:Content-Transfer-Encoding
	:References:In-Reply-To:To:From:Subject:Cc:Message-Id:Date:Content-Type:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=qEREo8LxLOuf6YyWPmTzDB+IZElXYROnyMs57bKkKZI=; b=dqv5ZjBifK1QXB32Wb61Rz1TJu
	AmvUjtONd0advfeKsVxLWGFwbz97qETaIg8NGGcG85BVZixOeOvmbsVK9YFjwQ2GQmfgHvJJZj2Ca
	kLBoYtCtuXuh4UoOo1eye5RGCSTG3y4a6Eb1HddcRsvmmeAUuEw09Pi12yRWh2xpPNK6ZpDfplSzT
	MTnYz4JyBatfrEVqLGXZj33wSWnSDa0FqQfpVimC5qrv7JbF3kXM3qVhqn4vRbEuvp9o6B48RgGUK
	4UsU3GSgdQkz8SE8vr0hf4zghAHq/3mDKoc9uzhSdE9slj0RQXfI743SOfseyFMEo85UI1Prukbgz
	qGl22AfQ==;
Received: from mail-vk1-xa2f.google.com ([2607:f8b0:4864:20::a2f])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFQB-0000000Bwsb-3DJl
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 06:02:02 +0000
Received: by mail-vk1-xa2f.google.com with SMTP id 71dfb90a1353d-5f1cecbcc5dso520543e0c.0
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 22:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005712; x=1798610512; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qEREo8LxLOuf6YyWPmTzDB+IZElXYROnyMs57bKkKZI=;
        b=bPr1KJCbC3EqvH/m1ITkJptgnc691t8HOz43Z/jFOaqCuafrGdBAGXmzFoyKdR+6Y8
         mlWuomQ9KIPMYj6CfIA1hTkJBH2MdLaz3aAcIItoolfi9q9bokv41FFZBfZmtsR1/qft
         J3+CXAfsL+j5DqsshOJR+mskr33U55y0URu5lKRhKOJIR+oiAsczPsdNp1hsZFhL+rO/
         T5+SvmRJeW9XkV8ETmihMlb7hLu8AgOPa/SAnMLD0k8AgpwLNCCCIlOcIQfUEdeDRCmZ
         JNhEgoruWsVAkYPb4zco71Su97gmzJjjrVpUUPT1UG4SzET9/W4b+5XYe6MpU+7yTQ/Q
         SNpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005712; x=1798610512;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qEREo8LxLOuf6YyWPmTzDB+IZElXYROnyMs57bKkKZI=;
        b=It2yCb3LmwKxUB+A1Lfz1wnY4n3fMQQgMK0DEwhwctEyuaVU1rzP6W0hACSpnQ6tsN
         oUxGJrfANa1LNljz3GnqmPrl1KMAmbbLiVimkiONQ33mhFdJVDQu5ooBmCJFNGSRgsOd
         izyONvkj9j+hDsQ6lWL8JaJUGm+kzD/mKWoXNasbulOPW3QL71cjPn/I5z8OgvhGcogb
         QuSjaKQ4tgFBsYlDPKR6pVjQI7j1/pHtrljrLwQlFWItqQnbdNNWwKEWNYGM0D4+4gT2
         lfIO9SY78khQRIKKA1uw7eWlRbKTEWEK59GIrrwHYY1E5zgVRUt310vfW/ptPESrKcEz
         fSvA==
X-Forwarded-Encrypted: i=1; AL+hErGOe+7rvb4IkIWn1i+wBl7wJEcc6OLGao2Mzt99yrbHlY4Y+Ay2uZ62yGnKt2ZiKUuYaLGrlPXJZM43sw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHOGpc40m19bnNCipwv/A2v7NYTsG7KPD//qa+Kl3AIXIWms7pm
	hpakSAb91tYzfuH4V2uaiLeY6sOOl/Y/czK6m7g4mmwbrraPbOZkTsc/
X-Gm-Gg: AZFdTZc81uXC6p+7ThZyHpbgklkaEA+VVRhHQgFdgtFUtPaB4LDzIU5MQEN9mxeh6TN
	RoMqRC3PkZqEPQY5pTLpMvKYdStg+61OaUOoI+abLwPUyJqhnF3sFmqcTEo40jma8l0n+n27dt3
	eNoz7EZvLvY+IoPss6ydVfOZe+knAhzEFdJTj/5m01EjJZtENBYFWzpJ9tzGqUx/QQk8B9fhrsd
	wO211BhOhpSpm/D5IlXgiwU80caj6WlWJenCjTcKnp7TOeVCDxoZC5s+ug43KH7exLfihYGXngt
	d/8ea+eoO66z2W0ahAO+awDUTGiaHt3en22gZphth429q4H0YQqzqpgZYESlRcrVk4wLkXoA0pD
	Cbl4xTVXFc7Hv6B+RQ5Iq+7KdAp+uWWkdfxbEAMyU6Dk+XoRRtHOnhoZiWSbluXxOG8kcgnJ1Io
	I+L6y0j3XokpTeDgTpWEQSCLzencDqXdhT6yl8UzjNPRmbFb5T6h+lStpQdctBuvbeUDEzj7v3S
	vTIgN9OWRum+Zu7t/gEbquzvTl+m2OMVLovgXLeyvpzRKG9xbE6lSubHMOo4i9PFqJSknkW7c3X
	6aiJwsyKxa9cgCToeYmptMb7NR7mgTg8kDXGXUy+Q9AhdWY/tzpBZy6XskzGBKJdxjtTeyHXqRi
	yCECmfUTYtyTPGjahzMa5VMSGXOfGzNgd7LFwipNHuM767lLYwaxZKe7WYKkjVNbsMLgPaSe15X
	7KefFXmTTuoDiXHhyiaOY=
X-Received: by 2002:a05:6122:469c:b0:5f0:4e65:6b14 with SMTP id 71dfb90a1353d-5f1f4bc2385mr1423097e0c.5.1798005711763;
        Tue, 22 Dec 2026 22:01:51 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d902913esm3675358e0c.10.2026.12.22.22.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:01:50 -0800 (PST)
Date: Tue, 22 Dec 2026 22:01:48 -0800
Message-Id: <DNRVTVJ1Y4WB.1ZPSVPHBDI7Y4@gmail.com>
Cc: "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Puranjay Mohan"
 <puranjay@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt"
 <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, "Hengqi Chen" <hengqi.chen@gmail.com>, "WANG
 Xuerui" <kernel@xen0n.name>, "Shuah Khan" <shuah@kernel.org>,
 <bpf@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <loongarch@lists.linux.dev>, <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf v2 0/3] bpf: Fix bpf_strrchr() char handling and
 RV64/LoongArch64 narrow unsigned kfunc args
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Li Ruijian" <li.richking@gmail.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>, "Pu Lehui"
 <pulehui@huawei.com>, "Tiezhu Yang" <yangtiezhu@loongson.cn>, "Huacai Chen"
 <chenhuacai@kernel.org>
In-Reply-To: <20261223054712.3047320-1-li.richking@gmail.com>
References: <20261223054712.3047320-1-li.richking@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_060159_862947_A517ABD1 
X-CRM114-Status: GOOD (  11.08  )
X-Spam-Score: -0.2 (/)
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 09:47 PM Li Ruijian <li.richking@gmail.com> wrote:
> Fix the RV64 and LoongArch64 BPF JITs first (patches 1 and 2) so narrow
> unsigned kfunc arguments are properly zero-extended, then switch
> bpf_strrchr() to char and enable the high-bit selftest (patch 3).

No need to change the JITs for this.
llvm already zero-extends u8 and u16 args in the prog.
The problem is plain char. It's signed in the prog and unsigned
in the kernel. A kfunc shouldn't take it by value.

strchr(), strnchr(), strchrnul() and strrchr() in lib/string.c
take int and compare with (char)c. Do the same in the kfuncs.
Drop patches 1 and 2. Keep the selftest.


diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index b35b37ca09f0..c0efe1cf3e0d 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -4142,7 +4142,7 @@ __bpf_kfunc int bpf_strncasecmp(const char *s1__ign, const char *s2__ign, size_t
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strnchr(const char *s__ign, size_t count, char c)
+__bpf_kfunc int bpf_strnchr(const char *s__ign, size_t count, int c)
 {
 	char sc;
 	int i;
@@ -4153,7 +4153,7 @@ __bpf_kfunc int bpf_strnchr(const char *s__ign, size_t count, char c)
 	guard(pagefault)();
 	for (i = 0; i < count && i < XATTR_SIZE_MAX; i++) {
 		__get_kernel_nofault(&sc, s__ign, char, err_out);
-		if (sc == c)
+		if (sc == (char)c)
 			return i;
 		if (sc == '\0')
 			return -ENOENT;
@@ -4179,7 +4179,7 @@ err_out:
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strchr(const char *s__ign, char c)
+__bpf_kfunc int bpf_strchr(const char *s__ign, int c)
 {
 	return bpf_strnchr(s__ign, XATTR_SIZE_MAX, c);
 }
@@ -4196,7 +4196,7 @@ __bpf_kfunc int bpf_strchr(const char *s__ign, char c)
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strchrnul(const char *s__ign, char c)
+__bpf_kfunc int bpf_strchrnul(const char *s__ign, int c)
 {
 	char sc;
 	int i;
@@ -4207,7 +4207,7 @@ __bpf_kfunc int bpf_strchrnul(const char *s__ign, char c)
 	guard(pagefault)();
 	for (i = 0; i < XATTR_SIZE_MAX; i++) {
 		__get_kernel_nofault(&sc, s__ign, char, err_out);
-		if (sc == '\0' || sc == c)
+		if (sc == '\0' || sc == (char)c)
 			return i;
 		s__ign++;
 	}
@@ -4239,7 +4239,7 @@ __bpf_kfunc int bpf_strrchr(const char *s__ign, int c)
 	guard(pagefault)();
 	for (i = 0; i < XATTR_SIZE_MAX; i++) {
 		__get_kernel_nofault(&sc, s__ign, char, err_out);
-		if (sc == c)
+		if (sc == (char)c)
 			last = i;
 		if (sc == '\0')
 			return last;

pw-bot: cr

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
