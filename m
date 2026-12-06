Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D02A606A321
	for <linux-riscv@archiver.kernel.org>; Sun,  6 Dec 2026 10:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vr6Mt1bi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J9tqtmK6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PlmGsbPR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0+1zhpLm/wKcodaPrtbPMOb7HYo8OMbl2kAQur6eHr4=; b=Vr6Mt1biukaW3FzuVk3TG45vlo
	u0zG3z/2mmICXr0jcxwRnYJpu36zjTqG9VneQ5RXpXQqo94fDKVff4DnM8BuvgiiQeubPsov9g6uJ
	wnUVLruleZZoRG5QOGbnwSoyRP1pAXmnj3h4uGSNRlxbGPVIHZRIveT8ge9//ySfkJf3KKUOyw2Cb
	005Jnlkoz6GX3ulP9EehbrXyihULCnB8r4eoSvblU6DYavBSSvp2PqTKkGyBX9RH6+Jy/mUoEMjPa
	4/S4b8RMvQEvmYHc7l1ZQmKqeiJVksbnAZ7rQmEbWCcNKZOiDDKt5Xp5pom0Wjgjw3m0GMr9oQ1CE
	QRc/+R0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa98I-00000003SYI-2zJ6;
	Sun, 06 Dec 2026 10:06:14 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa98G-00000003SXm-0vPm
	for linux-riscv@lists.infradead.org;
	Sun, 06 Dec 2026 10:06:13 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66bF3V1477381
	for <linux-riscv@lists.infradead.org>; Sun, 6 Dec 2026 10:06:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=qRT3UqBkD3Q5r13n8ozEiC
	h+SbIN5hNA57MIGdso4mI=; b=J9tqtmK6/eA/kjn20W3BN8l1crGHz2mUQ6bm5e
	kQrnZ5tofKaLLSqFPJPDTvKtlDJRoNOYfGlcyOkJxBdHXZGqpqORQvDWbiXj/tWh
	vFMIvTAiLqlOYNPhBZGsDQfTksQYPmvg/WJQ+/17m14uecKHiDpE9/YKmCOLaNvT
	f9YWvyIvXDMtBNSF0cjgbpGAaG6XZAZiZPjLd530t6K3WidzsHpYPJKC8vgh3nB4
	T5tMgHTkYRtK6f3FCHXLcnR7gyD9/BItEjC+KgkOlM6iBA0BRCPg2VMNy+MqDy57
	o3juwWomC7H3xwEG6fv5JG9/dYzAEpojN+52mrKreXBohJEg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr37hf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 10:06:10 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38531c1a566so7219694eec.1
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 02:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551569; x=1797156369; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qRT3UqBkD3Q5r13n8ozEiCh+SbIN5hNA57MIGdso4mI=;
        b=PlmGsbPRQgPryitu0xJfcZ7ByoNaSF9nuDH4twK4y179ypQ0eqbZVBM/utdu2wzTiA
         16rd4EzMbyiaCWptY4rAQbaehbxslOsrCPvBTfQS2fTctd/tRyGO1wq9Q7Ar2uq5786/
         2sChHmX/pqy+zQurgcxrXxTB0jKIXVLZ3i8XuLS62yNyC7Nw4vzpjbt/XpEgCN611xHd
         s2b2ZRSOk6XcWe396bVDg3LMrF5OAH2kq2cRPz0HS2obCIUD9CJyg+kND5ZybK6unE9s
         pXaCRE0QDU/NclWEeGu/vmTpqcCIt4dkLvG1bA5W9OUhOb56NY+0+K2nu0YnEX5XPhtq
         rNAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551569; x=1797156369;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qRT3UqBkD3Q5r13n8ozEiCh+SbIN5hNA57MIGdso4mI=;
        b=kh3zLR4pRMwAUWe1fXzSxpZuyyU5RQUVpAKyu0zarb3mkMFk2HBNkzmAALpVuhrfxG
         FiPF+fYyRQVlNQgkbt2jdQ95XuKZ6yI/BMA45j6ai+T+DN8v8lt15hp+RONJn14xjfbI
         4HTEo61ycONqVZGMKV1S/QmPySojpXsZmjRCaM3tjTO997Je7LLIb53MYLvIn2M0an2N
         s18LdShm3n+yy4rxjD9qC4JOa3uUCpmOlFcyTaUiNSnGZVhZLX+q9VzOqGyQEj6rxKlo
         8HI5UTYSPh0lLXIHkAvCESSMj/JK9BtrHm0ewRsG84WFLoTYobaQrleG0Y4NLqWP6JD7
         2bXQ==
X-Forwarded-Encrypted: i=1; AL+hErEUHSSPzSYlCSa8p5/kvU3iSPcOtPfePzxesvUmvPO83ZphPtjb99grQ3JL15tom0sFv0ksNCEFvs5USQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uH9mdjVAOKhIhvRU1v4MUHSkVWPMezzK8vohrXDEeQ3jSSafNmv
	KnQLymzXosml8m/mFs4A8bWgGH7SOuXqYZsGtS0JdWH2Jx32UjEeoufIozw9kKb6Vz6FBGsPrsT
	F6LvxVV5OLSUigjxO2zfjOZL6nX3mYQrw/H0fYTYpTylwOtoklwJut5Xs5+KQhfmAv6ZpIEc=
X-Gm-Gg: AZFdTZe34Bcs10GzpuLjUO+HMTkrlsrj9gMoZLZl8YuRaprvhzW/03ZO3NyxBCwm0Xk
	HmzuDNlDS3f9Lu2A7PuUIU3YDXA8x/X+AuZLS7UQbN6Y4Ydnk9hFsIjrNbbanC0Ru4S7fRFz68D
	4BE18ZSlemYnet+6KKXyS2Bs6L4ulh+00O0kuzabdaDcCvrpTD8Q+Mh7bWhmXo83ybWdaUxTHB0
	BfIkNLzybwmBeWKaxI+HZreu0sF0s0GrhxFGM+ej5QK00fMp5AYbdsrPrpp2BZDM4cOQguiBtnv
	UWAwE58423RgSEuEuRFMw5htQKf0n2KXpULF70WIltG65Z1MmABzfnM9hySGiotKjNvTALrwbZk
	aBWbbPszY2VwXkAnPI6fGh1lBXAPbHXlVPz1pmsjgaIUEkxyU8/H+NQawmUWT2g==
X-Received: by 2002:a05:693c:63cf:b0:387:4332:d3d1 with SMTP id 5a478bee46e88-387521a1addmr7462834eec.41.1796551568931;
        Sun, 06 Dec 2026 02:06:08 -0800 (PST)
X-Received: by 2002:a05:693c:63cf:b0:387:4332:d3d1 with SMTP id 5a478bee46e88-387521a1addmr7462814eec.41.1796551568231;
        Sun, 06 Dec 2026 02:06:08 -0800 (PST)
Received: from [192.168.19.100] ([38.129.139.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm31929807eec.19.2026.12.06.02.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:06:07 -0800 (PST)
From: Ze Huang <ze.huang@oss.qualcomm.com>
Subject: [PATCH 0/3] selftests: riscv: expand vector ptrace coverage
Date: Sun, 06 Dec 2026 18:05:44 +0800
Message-Id: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NwQ6CMBBEf4Xs2TXQGFB+xXAo66JrAtRtKSSEf
 7eIxzeZebOCZxX2UGcrKEfxMg4JilMG9LLDk1EeicHkpixMXuIsDlU8RYzoglpi5MXZYR9iRV1
 bpqi7XQ0khVPuZPnp783BfmrfTGF3/hvKnyn9hqMGrfWMNPa9hDqL1fmCSgaabfsC97PvYKwAA
 AA=
X-Change-ID: 20261206-wip-riscv-v-ptrace-expansion-7cfb6acef982
To: Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Sergey Matyukevich <geomatsi@gmail.com>
Cc: linux-kselftest@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-kernel@vger.kernel.org, Ze Huang <ze.huang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796551560; l=1221;
 i=ze.huang@oss.qualcomm.com; s=20260704; h=from:subject:message-id;
 bh=uXkIrLkr5pNd/hIiwffu+Ku6xD58x8OoCEP0F2Mymj4=;
 b=8KtI8RTvjiuCHC9ZEAsrCju0UjMdquoEhiVR7u50VAQioYIQUefFo1JcU16XrJVUjtjx5a0tA
 A6k/Psnx4/MDXCn7TFIVmDxxOfk32Y6xm4RPQoxjJGepunjtmnnVtUG
X-Developer-Key: i=ze.huang@oss.qualcomm.com; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-Proofpoint-ORIG-GUID: e2o5-4t8XVFTWC-E0U1LYRuUVt9mpYcg
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b153392 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=dv2lm53mTTgya1ymT83kTg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=ZlvNzxXQ60koJzHj1eMA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX6tn7UvuX1OJL
 SfddQWHAt4BvgoQSCBRLB/UcIKONgeS5moububAK9aGqsEPF5QPc5IAbXFMTP7DKEjOct/aPTpA
 y0UPXzTdIyWUpj4zaPZnut9xwa999GBY0q4RoLaLd1IJdU46iq6q9NhT6pb+FxCheovYpqgIUFg
 +qPZ0X5e/7U09DFXsloQrfb8fBicexWBf0AN+uv7Qf8C9YtPiHMt50s28jSBq2VXOd9A5uo4vJ7
 liWdBRvkfpWWXAhpK6ciFAR9nXw43Ex5+LTZaPpi54onMqi7bVNUmbOyeuKIH8PSz543PWY71hg
 4+Z3wuzlfVpFcaHY4ymIa6G8jOxBsX+oAMGCrZOKj19ZDYYVyr++RlH2IAG2dPr43NKT4phODx6
 F3ur/wnoU1D1WKQj1Fq22nho7n3dp9RkzAzVPKySnjTSSR3lW6n6E6hH1YnFvhn69SJn2kSJ+og
 30q63pApSlR1wcVM1pQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX5AxWiZhXwQHU
 dyNvWbY7S7oqT/YVbzkrg2FlThiMbWzWRpeReHI58EUCwmovg6woR0puStSKxPPkt00COoBK638
 u+PHAFHEZ5gi8jSBHzNElsrAjvXnTeQ=
X-Proofpoint-GUID: e2o5-4t8XVFTWC-E0U1LYRuUVt9mpYcg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_020612_414876_91FFEDB6 
X-CRM114-Status: UNSURE (   8.99  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix a false pass in the vector CSR selftest. On hardware that does not
support e32,mf4, the test can mistake a SIGILL stop for a breakpoint.
Use e8,mf4, which Zve32x guarantees, and require SIGTRAP at each
expected breakpoint.

Check that SETREGSET returns ENODATA when the tracee has not enabled
vector state.

The existing vstate_ptrace test checks only the first 32-bit element
of v31. Add a test to write and read back all 32 vector registers and
verify that a header-only SETREGSET updates vl without changing the
register contents.

Based on v7.4-rc2. Tested on SpacemiT K1, K3 and qemu.

Signed-off-by: Ze Huang <ze.huang@oss.qualcomm.com>
---
Ze Huang (3):
      selftests: riscv: Fix false passes in vector ptrace CSR tests
      selftests: riscv: Check inactive vector SETREGSET returns ENODATA
      selftests: riscv: Check vector ptrace payload and header-only writes

 .../selftests/riscv/vector/validate_v_ptrace.c     | 175 +++++++++++++++++----
 1 file changed, 147 insertions(+), 28 deletions(-)
---
base-commit: fd9230005e85472b81c1c7c16afe93dd878996b1
change-id: 20261206-wip-riscv-v-ptrace-expansion-7cfb6acef982

Best regards,
--  
Ze Huang <ze.huang@oss.qualcomm.com>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
