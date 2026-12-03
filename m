Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A2E606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 14:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=el2Am/Cb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X2c5Qbet;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D3gsOkbd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GghcFt4JX/q6AKgvlCT1SMa3hYX3PP112woueKp1e+g=; b=el2Am/CbV9tuUeH4d6LMDRxNBt
	dVM+JTOXHV2NR2fxwp7W+IcxisDswGxZB59admi5Gluf+ZLS12EM2kSiyMZLTPVJheHyil6021lkK
	VoeDsgTev7PMs8t7PUniqWbq+Eb9KJJ8YT7HvxECJlW+FslQM4RdheKtK+ixMsRraHkTOMTpwAurC
	yBPgqteHZqbrOUWORlKqVI5LkcSW1u3s9ULU7yu5R6jezBxc28BQnhhpoJSMFav80T5z6ElnyqX7n
	rNdHlS2hAJNiLxXS4zRnrIsD/1yfe/W2CAb7PrnWO8+B2uMvIxztVmFFYo6TMqTdUtjSMYElsWtvx
	/THAGYXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7rV-0000000Exf7-1t37;
	Thu, 03 Dec 2026 14:32:41 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7rO-0000000ExcV-3pas
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 14:32:39 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EBMCT1619908
	for <linux-riscv@lists.infradead.org>; Thu, 3 Dec 2026 14:32:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N2qLumf12mWL+C2dfGN48cJ4QCb039ZLf8ku4AoGvHs=; b=X2c5Qbet6Hvzl/Mp
	kN3kdOCkVfvauAlTnAnoCvgCNhFvE9raaNKHdOGiPxZ5kuNw52NWTCDlyQncuCLi
	TUM7GwGsIlAhUBLETAKOvj+OO/P964fFojsZ3GSE9Iyi2npymiGQjkJXYqcYjHHj
	cU5m19EfjOXPdMiyCVe2iRdIfbsoiv4CYT5UGpzY1SrFt8H/dMwCi9DoRhnTFA6e
	zQGjtYMhlgr3Ako9AMm0NxKNW2E5kXdcbmbLOmwrnh+cnSJ5/D7ckdNntFkiBQzP
	wQ8BAPXPtb+DI4tHxGqvU1RvtzP4iLsddKNUci58AZxXemN54IKKHJyK29cGw/YX
	dW0RFQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdu056-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 14:32:32 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55c16eb248eso242438551cf.2
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 06:32:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796308351; cv=none;
        d=google.com; s=arc-20260327;
        b=cmdv7WuCye8BokC6MDe38KvwExi7YkmQ1h1mvBM8nIs3vDgllUIR3HZi1eXIodgL7G
         3K71RDgqseLBtMDQhbNHc8zyCGDzf5BFm6p61ovsrQRqupk8zE9Fc7H9EQQ4M5KyByA5
         lXoQrAtn4xnejl3BmLvFw/Tb/oIgPJcJFRB463j6rw1q6cy7MgCTbMnes43kgf74TzPQ
         mXUV61NoW5rr5LRWGeJo9T5FAMHXa2xsGeUtSOgcrMoZOXrAnE7nCiXtupB77tTcqrQK
         tJUuTZGv8SrqlCX75n6oueuwLRvVfvblmcnuDiffhCYBLzRwrqzUn2AHqhYgmjupc6Mh
         PBXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=N2qLumf12mWL+C2dfGN48cJ4QCb039ZLf8ku4AoGvHs=;
        fh=Prxishg1F3rlq6e3faGMGbi2fx8JuQ6sBZBzuVLuMQ4=;
        b=sn87oAsrjyBpoRPVG+wqoL9Kt1n2vfStTCKXpkVav/m+HlfubIILJ83gDguizU5Jqt
         7JI89SMIzpzuwKTfQ6mCTUg5dKNou0nDtK+0DFY4IH2CFB3MyGEgzIBKTJfHoy2LhyST
         MXeHrvaEtjr3NN5sGrW5PwddgfGc6+MCQsS4wH8TvJHz5RMh7gCJiq+7axv6AHGeDnR+
         yliUWLMHxHLeFoWs/HnSb6WFLcNawJtnF2sc+Hp6o0+10JZH5kEdy0Szdlf2oIi5BVHK
         fRKC8gfcDYomB42DA7550ohQE17Ct5NODfwRwM2+RtPqt9oUSPDAgJqO38FYNVyzZp3g
         kXjA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796308351; x=1796913151; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N2qLumf12mWL+C2dfGN48cJ4QCb039ZLf8ku4AoGvHs=;
        b=D3gsOkbd0yaAPndZSPeJBh327Zf/zgTDVL/ebi4tvdfQ11kNpxfCMMj3F79tJ4Wbky
         2L+6kv85jIcHH4ceD1T/PdZaP3tuZTNzYSf2R4E+xLSdZsy1kWs2xeyBc3ZOndDsjKu0
         WU82d11bS+4Joex+JNMN3Iy+GSuEBzIraapPV7f80qzHyq8lCCbWr5TKxLLEgV+nfJ8c
         rae0RdR+dqTgBH7F/tdhGc4ERO3uWS/0bLUIEPcMcWeZrcXs8SbRb02CRLKTUMCCMWIf
         TXc9MwLwPxx2gz1OTuFbM8exim8unXsgn34DBFAXEwITeqwCyHbY/mqvMwMKZMhjenoE
         2Asg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308351; x=1796913151;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2qLumf12mWL+C2dfGN48cJ4QCb039ZLf8ku4AoGvHs=;
        b=pGh8PA5Et9qfE96bdzyPVu69r+MvYnA80gyVQULeSslxRNmDz/2aEIjyrklIc45zzV
         3uPqbaAXG0nFf8hq8IwwNU3yeU/k3QsayKB9guRlx5x5G3raTkbpSxAQJZO6uIMdAsou
         uI/LhZUeTOAPD1e3EOa+UQzCRU1N6/4SErgH7UVhFZgW4ETYPeiJa/XttFDHXMosEBw6
         UAAXxS9DYGoyiGdcjdn3cj9nizc0V6ClOMCQZtIbqxZn0QVR3b2kwMmz4DHYoIkxvP8U
         IEVYyusJqM4pTH/NgD4Dz5rmPmO50m9RY8TES47zfLCEjVQd7eU7ituYzmWtmsXjn4V2
         JluQ==
X-Forwarded-Encrypted: i=1; AL+hErGE/+FOHmyJn84vgK33pq/dcLPyLGpLa0vDPQIePfj7oa/mLiEinjDdyfFle4JxH0w8jYCWqJvnPqi6Lw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8bursZ2LqtRySpIii7cnNpZZGf1StGvgqGhJ6/oE1zFcf9zikB
	C4/roxjed+vWzSaCWS7vcAAheXcpqQdgohMYqnr2A09ooaIk1lz7d489FlbH3mXREDwD/yhUt5B
	2Vxh6N8MXLcehk4l6/ZtpV8ZPk54W9fdLQSVVqadSJcpa3ADPXHLLme+ZlTJhsn7obDmuNSUlHF
	9BF4FPDYP8xkGG5d+78R/9Y1TwTV5Ajy272RL6HIlU7si7ATonSuan29mG
X-Gm-Gg: AZFdTZcaiyo5vZ+HkfHGTao08oSOZPuoQq+E5HJvyZApbWXGF7dpcbAC2fLQdQ9qbs3
	M1lkl6wTDY1kK+GAJwR3ovSLoFpcUEwpDMWBaACJvRS5p4TIqNdGAseyCLiowaDZ+YczTLYDFV4
	PKsPUVKp90uqUWMsZeYyWt6JQYa7julfLgSXqZr+BW1tbhX19rACa30OjhH84h7WCtWJPLWk5ZG
	xVDGO5OFrQ0v3ckXA==
X-Received: by 2002:a05:622a:58b:b0:533:3192:7a8e with SMTP id d75a77b69052e-55d76a76454mr828706051cf.43.1796308351129;
        Thu, 03 Dec 2026 06:32:31 -0800 (PST)
X-Received: by 2002:a05:622a:58b:b0:533:3192:7a8e with SMTP id
 d75a77b69052e-55d76a76454mr828705341cf.43.1796308350553; Thu, 03 Dec 2026
 06:32:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1796286447.git.lee@kernel.org> <bea0760c0ba24a64096797f8dd377738ce21ec11.1796286447.git.lee@kernel.org>
In-Reply-To: <bea0760c0ba24a64096797f8dd377738ce21ec11.1796286447.git.lee@kernel.org>
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 20:02:19 +0530
X-Gm-Features: Aa3M54pg-9JLNSKaVtZaDjitbAAFKLVYK21MJoRpc7gCIWlqpW04S7EnJXodVh8
Message-ID: <CAFR3w37A48LJkACSMnbmmMwdJR1d_GWwhe4bt+0VBZaEnXFwEA@mail.gmail.com>
Subject: Re: [PATCH 03/10] mailbox: riscv-sbi-mpxy: Protect per-CPU shmem
 access with irqsave
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Anup Patel <apatel@ventanamicro.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, linux-riscv@lists.infradead.org,
        Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Rahul Pathak <rahul@summations.net>
X-Proofpoint-ORIG-GUID: BzQ0ZXPLZrVG41EvAv1eFO-8YPeYy2kn
X-Proofpoint-GUID: BzQ0ZXPLZrVG41EvAv1eFO-8YPeYy2kn
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b117d80 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=c92rfblmAAAA:8 a=JfrnYn6hAAAA:8 a=VwQbUJbxAAAA:8
 a=wiiQepDmbUWUMcuP6bEA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=GvGzcOZaWPEFPQC_NcjD:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX1AJQ9AVbCNqe
 BER4N9ycmk2FUMjlCsKtX6+IwqMXsqvNWThzL5yokbq6h1NuYeuPcojIIYy4bkzg+GgcdCzU4xM
 Z1JuJVO4JlshvyyCqz5GD1nqSoQowvs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX9mgr9uAM7kCo
 aoUShUwkA+IAFW/yZEkUbHZWRvx6j6D1UjfS2zgT28zQbZfMkPIvOaWnQFcf4FhS+8oY0H/q9QW
 L+GKen+PtWKtSaBtzHV5rLQCtU+1Yt6sMofV4Y6aiw+mkRsL6yJ0TSwDNZd7Jsu8OzsM0yq0YRN
 /Iet8uIAeOEwvRAfxLawECvhLIsJjhXyOP0fVJQ773tnjb9NUUOZXExCfZ1Sq6kVY62/NdRn8rP
 LXguVRZjb/YoXz5dJMrbLprD7RPyGn8SOI3FX0sh4RZy6gJ1wH5I3nQlzUEbG5vLJjVJpJDaTNi
 C414xeQWclFfUuO3/lSkIK3xV8hJYXdmfHFll1ca8pjvDqWvacFZeSDOCMss3y2q8jp7Lrk6J0h
 eNPMT/HpUsA//GQdSSyw1UA+t7sigOOYbPzNY6ysp2B245D/K6dvIOVLjk9258IIPaAsubkNzM7
 69gnIrVtbwmyNLaz82A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030057
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_063235_067147_02ED463C 
X-CRM114-Status: GOOD (  13.78  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMywgMjAyNiBhdCAxOjU54oCvUE0gTGVlIEpvbmVzIDxsZWVAa2VybmVsLm9y
Zz4gd3JvdGU6Cj4KPiBUaGUgU0JJIE1QWFkgaGVscGVycyBldmFsdWF0ZSB0aGlzX2NwdV9wdHIo
Jm1weHlfbG9jYWwpIGJlZm9yZSBjYWxsaW5nCj4gZ2V0X2NwdSgpLCBhbGxvd2luZyBDUFUgbWln
cmF0aW9uIGJldHdlZW4gY29tcHV0aW5nIHRoZSBwZXItQ1BVIHBvaW50ZXIKPiBhbmQgZGlzYWJs
aW5nIHByZWVtcHRpb24uICBUaGV5IGFsc28gbGVhdmUgbG9jYWwgaW50ZXJydXB0cyBlbmFibGVk
Cj4gd2hpbGUgdXNpbmcgdGhlIHBlci1DUFUgc2hhcmVkIG1lbW9yeSBidWZmZXIsIGFsbG93aW5n
IGEgaGFyZGlycSBjYWxsZXIKPiAoc3VjaCBhcyBtYm94X3NlbmRfbWVzc2FnZSgpIG9yIG1weHlf
bWJveF9tc2lfd3JpdGUoKSkgdG8gY2xvYmJlciB0aGUKPiBzaGFyZWQgbWVtb3J5IGJ1ZmZlciBt
aWQtb3BlcmF0aW9uLgo+Cj4gVXNlIGd1YXJkKGlycXNhdmUpKCkgYWNyb3NzIGFsbCBwZXItQ1BV
IHNoYXJlZCBtZW1vcnkgaGVscGVycyBhbmQgZmV0Y2gKPiB0aGlzX2NwdV9wdHIoJm1weHlfbG9j
YWwpIGluc2lkZSB0aGUgSVJRLWRpc2FibGVkIHNlY3Rpb24uCj4KPiBGaXhlczogYmYzMDIyYTRl
YjExICgibWFpbGJveDogQWRkIFJJU0MtViBTQkkgbWVzc2FnZSBwcm94eSAoTVBYWSkgYmFzZWQg
bWFpbGJveCBkcml2ZXIiKQo+IENsb3NlczogaHR0cHM6Ly9zYXNoaWtvLmRldi8jL2J1Zy9saW51
eC1kMmMxZWVmZS00Nzc3LTRhZDYtOTRjNS01MDRlMzQ3ZjNhZGQKPiBDYzogc3RhYmxlQHZnZXIu
a2VybmVsLm9yZwo+IFNpZ25lZC1vZmYtYnk6IExlZSBKb25lcyA8bGVlQGtlcm5lbC5vcmc+Cj4g
LS0tCj4KClRoaXMgcGF0Y2ggaXMgbm90IG5lZWRlZCBhcyBpdHMgYmVpbmcKYWxyZWFkeSB0YWtl
biBjYXJlIGJ5IGVhcmxpZXIgcGF0Y2ggc2VudApidXQgbm90IHlldCBtZXJnZWQgLQpodHRwczov
L2xpc3RzLmluZnJhZGVhZC5vcmcvcGlwZXJtYWlsL2xpbnV4LXJpc2N2LzIwMjYtTm92ZW1iZXIv
MTA0MDM0Lmh0bWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlz
Y3YK
