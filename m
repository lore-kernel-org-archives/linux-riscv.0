Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7E1606A31F
	for <linux-riscv@archiver.kernel.org>; Sun,  6 Dec 2026 10:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eZjvpd9t;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovnHOdiE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gmfFLlrJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6hoR2wfOvA6eacXyOxRS5t9lYz9rdfcX2hqcKL3g/14=; b=eZjvpd9tJqMLCzBmNuuX+kV66P
	s7BeV4be7XvC1HGVM59gfKJA3dmg243pI4nnZgNdyObqY0E67Uo35hNiB7jL3Z8xql4KcE/671K2l
	aU63s+xi0P3URwxEyv6I3XtJQEZex1YSVlH1Jpn07r0cveRzHDEsoOroLXagD6tolg/dxXq1YuCfW
	KtkEPkMe2Mxqu2HRtU2TQCOvCSw2/+iFHG6AfnX0xr8xkGpSUglVqjr/g/TaVmNTN+c1/DbvV6SFM
	Ow45cvElWDZZm/EMVvJezDYqeq1exhVI2pTaeTJ1IUqMWPuwilN01f8Gg1pA4bxwgl5Rx4ggVKMKP
	GXJxpt3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa98P-00000003Sa1-0CK9;
	Sun, 06 Dec 2026 10:06:21 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa98M-00000003SZ7-16YD
	for linux-riscv@lists.infradead.org;
	Sun, 06 Dec 2026 10:06:19 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66aTsf1476396
	for <linux-riscv@lists.infradead.org>; Sun, 6 Dec 2026 10:06:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i1pKtxYqK1Dal0/90roV5iSRY8arBpg9746/AaPA2Ew=; b=ovnHOdiEL7K/iuYv
	gz+skRRf00dFLnYtRtZAZ5Xe+/ywa0Im+jLfBu043WsCRh7i1mMKea8S8hRKWI4M
	fxPqHuChw6W6WBtNCl8SDHP9z8aO9KcpLjcrfGomg2PtWoUuosbu/3b3UZGTVxWI
	ONYKfdMdRTIJfu71LtuGIUznp2lwZ8Y7ZRVCrH+Iw66hmzVJ0OjpFNMpi9NBZ7Py
	n/i42zXmQFaNaqeapY/REEUPAsEfIm8xzv3Hn4iBHtRq4H/Zy1duO6bBzQZU0d5V
	IVvPEse/8X39ApRe7Mq64DOnd3suivCLKSGaOV+Ux47zxw2pnExiPqnuA6pcQcoL
	++uXtQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr37j4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 10:06:17 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so5171449eec.1
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 02:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551576; x=1797156376; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1pKtxYqK1Dal0/90roV5iSRY8arBpg9746/AaPA2Ew=;
        b=gmfFLlrJC1G3foDVYrrTOU3HpBSeurWd7Mx5y5GhvN5DVr2i/g6yYNAQ5r4jgYzY/j
         YwNXGFRy5DgZLLbTPGIrMNTbfiPUWtD7jfq9fBcTqaY7GT9gp+HAXvx5zx/sGGFvxyne
         IfCkhTtw5Lj49vvQjz8IRRxcl+O6xNpBIxGasn7bmHWK/j0kGaAK6dlEaZEs6U8vipGJ
         wT1g3j59y2x1DMfYC6OHSrDdgAb+kO7GGrjBSK6w+K5hfBZpxrbPEPjVZffjoJiGghmO
         E4iRCRq308p+WJkX054nSbfEtzX/2Hxg9XERSJmC4AIc/Suvg+wCRENl1xUSJjhdU2t+
         pjDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551576; x=1797156376;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i1pKtxYqK1Dal0/90roV5iSRY8arBpg9746/AaPA2Ew=;
        b=qvs6qHQT5gXMzsX+kWCdvZA2qT1m4ZVCNM8j0719QnY9ogdOpNgwlMnJpeUrcdMdV+
         LQ2TEMRREs7y6vPb9yEr3SmTTKyG5B5jLP5j+BTudJr/ihdKacTtybynxLg3MEgVTHij
         MBT/pwvP42Tnhm880sosbx8CgUswQTiIq+LHScP2mF3/we2PKSnuBLhkJzFPVEaMqoNK
         iqDl7MkZLoyWsP63cRTiCEwy43olTNm+7zscjNYHP6fDg2Qo9E9YVWT8RYM+RCv8iAO3
         WV/ZQM4SUwHa9t8l3p9FZg2cj7bamA0g/9C9B1oFYzAyjkGpJR7Y5Effit4nPkxyLqSm
         xGmw==
X-Forwarded-Encrypted: i=1; AL+hErGxUyp/CQH33TSxumteybnb966tt9wyptOn9Ikg425SKERoq6lCLG/oLmLC2E75AK5tKnepkl0CtzXxLw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHi6BbDDZsiHbhF42dcCBnHtygrh4pEdzHlGDODSryQ8SeQgPfG
	+LpDjWMjSPsMKuyX/kGDeplx+HRSl5uMIJtKgu7Sa87ZystAdLpoYmxgJ47zffiJoQWoHrkxJqe
	SCwj5SG/RdDktiGsm4noflTRI4b0u4KOxq2q+qdRvyeimR2K569VOOpSiVnCGQ6YiQulSAlg=
X-Gm-Gg: AZFdTZe01DxKUVRoz0dYeTSSD3HfL/4n4M2Dhddt3rz5tE6YGx2L1S2tovK2jkrbSOD
	2wIgHXMJA50pkQEouzOYfBHvKFbXEB3Fk6oUyXnK1vQbQHxRJDca16SuqyCnhdP5t74mNPMLkbe
	y+NgWqjaLKv+mPlKQmzFeUt3LZeDuuiP3Xc60BykC9oDZj+/sFjWI3ZRa9E6PjXOHz/AXdg+B/m
	JzGRNJSPrlPRe9ofyQhg/5060RnrLEt1zBev4fKSPO9pcNXSEYGtyvG+how/24hRTogP1uYnCZ5
	G5T1MntfjsZC56KQBkgosRY7kOomVKQD86jfp/luT9yhMkj3qJAq6jmAJ6QJ/2xww0LGPD0d25A
	sCI0gVf09R5H8pjzum5jdK+dbup81VQum6jz09p9PidFT30xi/GjgFh86nCFWcg==
X-Received: by 2002:a05:693c:881b:10b0:381:6ac8:ef2e with SMTP id 5a478bee46e88-3875219ff2fmr7440367eec.25.1796551575700;
        Sun, 06 Dec 2026 02:06:15 -0800 (PST)
X-Received: by 2002:a05:693c:881b:10b0:381:6ac8:ef2e with SMTP id 5a478bee46e88-3875219ff2fmr7440342eec.25.1796551575085;
        Sun, 06 Dec 2026 02:06:15 -0800 (PST)
Received: from [192.168.19.100] ([38.129.139.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm31929807eec.19.2026.12.06.02.06.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:06:14 -0800 (PST)
From: Ze Huang <ze.huang@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 18:05:46 +0800
Subject: [PATCH 2/3] selftests: riscv: Check inactive vector SETREGSET
 returns ENODATA
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-wip-riscv-v-ptrace-expansion-v1-2-51d0c099d4ac@oss.qualcomm.com>
References: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
In-Reply-To: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
To: Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Sergey Matyukevich <geomatsi@gmail.com>
Cc: linux-kselftest@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-kernel@vger.kernel.org, Ze Huang <ze.huang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796551560; l=1030;
 i=ze.huang@oss.qualcomm.com; s=20260704; h=from:subject:message-id;
 bh=LbwlFtbfEzoLiD77mRFpRrCdc8hVlFEPAMXuCPylP94=;
 b=QJuvRzf/IEHMy59HHD/h1um1r0tXbYBp3ksQsV0YawWdZo+tTvFkvnKXBSHQNrwUgSYgAZxWQ
 mz24Y9CqHXMAcsw5pVCup/mxicDYe8/XLf7zROyt3UVhmm2on+3qRp8
X-Developer-Key: i=ze.huang@oss.qualcomm.com; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-Proofpoint-ORIG-GUID: amPUhaVOH-Yi2gbc4ZOuEyKDmwCq_b11
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b153399 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=dv2lm53mTTgya1ymT83kTg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=XF-lnnt9HBft7IcWizcA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX+2HOiFrAW4ns
 qh3qD6kCzkKi/dqY7UTk2upR03tDRu7mozrtduKm+u81/jpTfDK6r6CNO1JpuvG/yqi2J4Ol9TP
 hz1pH38jpqTnPgi0BDIbT4zZGoGAmchTnPLykHs2YvnPLrx5PPBJOiyTRORkkdht2Pv6UUk2gES
 +dyGtA36N3scsKZ8o7Cr2ZoJk+rHeMptGDDDhaASiG3okVYbI3ZIVOdTpW32++fpHJVb1mo9mOd
 91r4NPRUvHiGPeUjHfEHE8n2JoZFUepLUYCBkjdgdwiFEBkstIxYsMcLevZ0tpVplwsSqwcdGQT
 KuBlVeOhiGBzOI8oOB0H9F0ooJ5ULTV3Wx8bBu+zFQrS876sgkziqFrcwyiTqweKALCZW/Gl2HB
 9ngpvuCoCpKHG4hieazU7ignYjlfYHRIqYZQQImkOzp6i1CJEVZVtLUAi4V8uS3Wy6NkFQ+xLGx
 M0MwHr/RgF2iRwmBmoA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX80MU0cZqL1c9
 2FhTpkVl3l5mWUiFsZx+kRps4ECuexy4rYiJdraAbO0qEp7/LZ8y5lLMaWtZrIVHZO27iTcRTyf
 1IUwp3HGXT4TLUntQXX91F2FQpqJ7rc=
X-Proofpoint-GUID: amPUhaVOH-Yi2gbc4ZOuEyKDmwCq_b11
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_020618_427404_CD9C67D7 
X-CRM114-Status: GOOD (  10.00  )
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

The inactive vector test checks only PTRACE_GETREGSET. Add check for
PTRACE_SETREGSET when the tracee has not activated vector context.

Signed-off-by: Ze Huang <ze.huang@oss.qualcomm.com>
---
 tools/testing/selftests/riscv/vector/validate_v_ptrace.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/testing/selftests/riscv/vector/validate_v_ptrace.c b/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
index 101c84143213..b1703094ff78 100644
--- a/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
+++ b/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
@@ -74,6 +74,13 @@ TEST(ptrace_v_not_enabled)
 		ASSERT_EQ(ENODATA, errno);
 		ASSERT_EQ(-1, ret);
 
+		/* V extension is not yet enabled; PTRACE_SETREGSET must also fail with ENODATA */
+
+		errno = 0;
+		ret = ptrace(PTRACE_SETREGSET, pid, NT_RISCV_VECTOR, &iov);
+		ASSERT_EQ(ENODATA, errno);
+		ASSERT_EQ(-1, ret);
+
 		/* cleanup */
 		free(regset_data);
 		ASSERT_EQ(0, kill(pid, SIGKILL));

-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
