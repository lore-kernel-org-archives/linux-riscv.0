Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E43D1606A31F
	for <linux-riscv@archiver.kernel.org>; Sun,  6 Dec 2026 01:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j8Bm/igs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sz9utbmd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dy6q+72U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:Cc:To:From:Message-ID:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fuMdvoA0ZezMr9rjchv0KnSkcoY5djARDD8WhkyjgZA=; b=j8Bm/igshIB0QEJIGeWuodHasA
	5n4kKvlQ8ORfObvmpkPDV5zx9TbeGOZKZ4JAWAL8VZh21Ul9Ev4Q6Hod40jaUvmY9pQtvsXcJ2PSX
	OUHew8NXXZSq7bOCSMmdu/fJujpkhQ5Rh8rZ4Ch4f81ptDh5jsFuWGwmRiEYks5dPlkW6S78Q8Spq
	9rrCv18sjq1rfMAh3LviKqqzyIRpWTGg2ghROm4aWkOC0/1WhAG77jO0hAGzfsssXVwP6jPWteRQM
	qHGLTk+qq1QxolcwBziphSjO/0+Lo4XkqqsPXQWjn9vbahQlyd1l5SaAL/SFO6izFRk+T+LX01fGy
	dBA5KQJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa10Y-000000035hl-3hW4;
	Sun, 06 Dec 2026 01:25:42 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa10V-000000035gg-0WeU
	for linux-riscv@lists.infradead.org;
	Sun, 06 Dec 2026 01:25:41 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5Na6Xi2670171
	for <linux-riscv@lists.infradead.org>; Sun, 6 Dec 2026 01:25:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c/FBfxmUGUAm7Oe+uh+VwsZFohLUgY2EeOSJmmugLbU=; b=Sz9utbmd1KdYMSrq
	RxW3/2Jk0m87tmAuWpU+54d1kTI0lGcE+rsHVvWRy2oKG522U3Sfpt1M2mueqPLh
	+9pqUrxj8i86//CKytRI74z4kHxS9BKGMa+RypSwRi3zngHQ8at0flrbFV4Q5obO
	cSfX0X2wi6Pfi2v0gGR9eH9w/1fAEhN1y99OQbdIfkNG9dYR8lrpKieGWcxS2NYM
	dL/uPbxduCxSIwWPUBq/9jjubh0jLptk2HGK/1qX0LYalIFBjNC8JCpxnAnXWRLN
	zxu5hIWWt/ESCDK+NNd/QG6fgFCLOIAzKPMdSsdCIZSd+gJ7zst6UQvlaygggO/h
	S0pC/Q==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj2ggm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 01:25:38 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67be24704b9so3551841d50.1
        for <linux-riscv@lists.infradead.org>; Sat, 05 Dec 2026 17:25:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796520337; x=1797125137; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c/FBfxmUGUAm7Oe+uh+VwsZFohLUgY2EeOSJmmugLbU=;
        b=dy6q+72Uze4DNqsHwLO+IofhinpShaoEGf00fzsaDkHGputrqJ6SYbUiQ9fyN6OCBp
         zw8ecYoq38ZwM4HaBZFQInYYtCGSSkzMuL0vy02ToJx6BnnboXIdfEvC35FLMVPXiqpJ
         +F+yxGXiQAJK9S2Y6+aY0nWG7RhroW9wRAf685F1zhp9N/0N8HWrnaMA91S24ymXDBqd
         UofHijJi0HOP4WTE6lQ1Hl0e1klcxoFbD9max7pBMO3Q5kyzljCkqVyNwf8nuGChtDRh
         t0f13CefXw9Gia1fJEzrEI53JSVc0Fo6ExpvXJnPS/UGt/xrxPryx8HdO2PYHmq3a26D
         LMEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796520337; x=1797125137;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c/FBfxmUGUAm7Oe+uh+VwsZFohLUgY2EeOSJmmugLbU=;
        b=E7Q5EknoZryUFUIwKs5YWyGG562k7DhTRaZOy9EGUXWyO9+m1y/0hprz8o4p3toQ1q
         mFC6BXqwD5Mox/rr9qbr4gLW7MiAu6bBRIMSrc2oPOvUIiKCKQOKeOOGkZSs2nSzVrr2
         uW/8UFv6HU8K3FdtI6JEnuY+8eArQNum+cM7G8lHa3/L4tFJkH7dB9t/BvGAV4cEmOpU
         VX7mAC5I7g00qTEaZI+DUy8laqtJu8FgPXjafQx9SRE7zd4V1WgumpBYpKo9zaV6eK8a
         jMLDN2Hn4/Hx7xe/RRLqmfpnzVQBvb34XyKxWW/fr1bmFQ+s3RIIMUMlUO5Qsd881kre
         Ovvw==
X-Gm-Message-State: AB4q+uFezMKSbi+XdikSqTLK1ui9OzD4vpr5ESL2sQkFrihKf4CzguqJ
	xYoGwZa3nwuU5LxcAUvRQ6dn80ekB3oDqH8ZbzPng+CfH7PJ2UP6p5UH9ulRJF39EdI59ERSFEm
	tdaGqEU31eHMg1+mTGIdZ4XXC6Mtvqo+N3Mof1iFqIMY2E5S/gOI2IvVy/mOQG8/k1+KKkKY=
X-Gm-Gg: AZFdTZccpJ6goVFccZZSHlb/hxUVI6YmAd8gho1w6Ck69t0Bhakb3VU0C/fHJ9AYAwN
	5p9kkwaB6fNLZvv5xnC7fapTDRy6aPYO8cuSkylhnP/gIgnOF0Ae9HF7/BlxWLi+JbK7X+3Thyv
	qo66KNdR9a+U16hUon/qaiutq7hsGT66qj79/bXT+Lp9ZzJMYYYykjKRoAsUCd552CPLZvdWGpv
	t+8wmSY8RBycOQ6iK9qrBpyUa6fG/nU1iWMkvjtSQdq1HWf+Ga9yg5AQlCn1FcJnirRaj8kQK3Z
	BT7FmMtQnfzrAifYQ04bXssenTEltcAoV0PzOJH/OKCFFPe8EqSNjoTpu0Jhk1Qaf2/gCm6AxfE
	WOvAV3PhIUTBJ1Q0OruYTMcCQdha3Sp/3IGdA3+meS8j2334Ii45+A6rjQUOTwi0TsADmy2uace
	HhB0NP2Co59w==
X-Received: by 2002:a05:690e:140b:b0:67d:c165:7f0c with SMTP id 956f58d0204a3-67f6f54751bmr2975435d50.54.1796520337343;
        Sat, 05 Dec 2026 17:25:37 -0800 (PST)
X-Received: by 2002:a05:690e:140b:b0:67d:c165:7f0c with SMTP id 956f58d0204a3-67f6f54751bmr2975425d50.54.1796520336774;
        Sat, 05 Dec 2026 17:25:36 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2c6fcsm2935663d50.22.2026.12.05.17.25.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:25:35 -0800 (PST)
Date: Sat, 05 Dec 2026 20:25:31 -0500
Message-ID: <5358d85eafa2046cb09bcbfbb36f8a1a.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Radim =?utf-8?b?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Samuel Holland <samuel.holland@sifive.com>,
        Andy Chiu <andybnac@gmail.com>, Zong Li <zong.li@sifive.com>,
        Charlie Jenkins <thecharlesjenkins@gmail.com>
Subject: Re: [PATCH v2 4/6] riscv: hwprobe: Report Supm only when available
In-Reply-To: <20261110175048.82208-5-radim.krcmar@oss.qualcomm.com>
References: <20261110175048.82208-1-radim.krcmar@oss.qualcomm.com>
 <20261110175048.82208-5-radim.krcmar@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAwNSBTYWx0ZWRfXxCeNh0jLJVcn
 VjknH3V3GKmE+64N8yhsWXtJXkPecS3gC+1bpWgmJC+Bq3UXh7JRWpcS0VE3rM8hUjKyyETG6kC
 do64/+w70kviOSjGdD2CQ8COoT6Fzo4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAwNSBTYWx0ZWRfXwUCPN5DpCj4x
 9SFSh+Z8XRClVZvoyuPO8yFjyqPFHQbajTVLRuyWBjGgU4cxXq21WTXLylocGeVoafHPjJPjurj
 pSAZaw3/2tfLyPhUk4s1HGqk3XrCMS9XpFwlD+z68EcbC7l0BX2mrknSOrLI2UTD4Ul4F6U72HA
 qiK+ttZTtILLhDJ0ulpoHwmfN2ii2/fWN9mKLgCYeZVcgu10yHloj8BmMhqe64tpAhHTg7vjW7O
 Hz/3lKLAALVvWa3ywUIqKaj36v80duZUoTLk4lUe3SUvbSnDAJPwgPqaihLNsiSgknA97e0spvQ
 v54GKG6Y1OPv567OKiZs1TVoQ3d8Y8AAdZp0h3wBdUooiP8A3banYJojcmXIpHzdxKBUKPNqz/c
 mhjCHFZEtTrKD3C58hlv0n4Ii6ZmV2sAhsIHFE2uw2YiA21xfyAChAmlu+DHBn/4VDJQMhNvW4/
 Sm2zSiOnQ7lrUmxV1uQ==
X-Proofpoint-ORIG-GUID: XSs_QEIm8UxfigWlIt-AL85SAi06kwQs
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b14b992 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=zFM2u76Et1tys7xqPTwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-GUID: XSs_QEIm8UxfigWlIt-AL85SAi06kwQs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060005
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_172539_277879_01816A88 
X-CRM114-Status: UNSURE (   9.85  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.5 (-)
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUmFkaW0sCgpPbiBUdWUsIDEwIE5vdiAyMDI2IDE4OjUwOjQ2ICswMTAwLCBSYWRpbSBLcsSN
bcOhxZkgd3JvdGU6Cj4gT3VyIGZhY2lsaXR5LCBQUl97U0VULEdFVH1fVEFHR0VEX0FERFJfQ1RS
TCwgYWx3YXlzIHJldHVybnMgLUVJTlZBTAo+IHVubGVzcyBDT05GSUdfUklTQ1ZfSVNBX1NVUE0g
aXMgZW5hYmxlZCwgU3VwbSBpcyBwcmVzZW50IG9uIGFsbCBoYXJ0cywKPiBhbmQgdGhlIHVzZXIt
bW9kZSBpcyBydW5uaW5nIGluIDY0LWJpdCBtb2RlLgo+IFsgLi4uIF0KPiAgCWlmIChpc191c2Vy
X2xwYWRfZW5hYmxlZCgpKQo+ICAJCXBhaXItPnZhbHVlIHw9IFJJU0NWX0hXUFJPQkVfRVhUX1pJ
Q0ZJTFA7Cj4KPiArCWlmIChyaXNjdl9oYXZlX3VzZXJfcG1sZW4oNykgfHwgcmlzY3ZfaGF2ZV91
c2VyX3BtbGVuKDE2KSkKPiArCQlwYWlyLT52YWx1ZSB8PSBSSVNDVl9IV1BST0JFX0VYVF9TVVBN
Owo+IFsgLi4uIF0KPiAtCQlpZiAoSVNfRU5BQkxFRChDT05GSUdfUklTQ1ZfSVNBX1NVUE0pKQo+
IC0JCQlFWFRfS0VZKGlzYWluZm8tPmlzYSwgU1VQTSwgcGFpci0+dmFsdWUsIG1pc3NpbmcpOwoK
UmV2aWV3ZWQtYnk6IEd1b2RvbmcgWHUgPGd1b2RvbmcueHVAb3NzLnF1YWxjb21tLmNvbT4KCkd1
b2RvbmcKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxp
bnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
