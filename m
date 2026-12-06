Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DFF5606A31F
	for <linux-riscv@archiver.kernel.org>; Sun,  6 Dec 2026 01:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=09lXBRJC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=URlIYmY9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVxglnN/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:Cc:To:From:Message-ID:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KC823/HfH4BIk8m22yMWNBwYBquFZNhJNfMi5MBvM9o=; b=09lXBRJC2Ac/Qg2cEgs5ca8mYU
	IEOXOqDbH4cYuAcX1jmno4b3u+wQY4+3sZj2PEiTYBvC+sZTTMfN6LAa6Jjt07sePrOh1qAHmNnzD
	Nz1Je1fRZCjVhkG5LgUepEbmyNn0rQyF7F6bWwp7H5VI1R631VnKfVrPqcBWTYp6dzH5+9lV3vHZL
	sbOfQSxuH0fKDLgwgWxNzPz8R3V1L3BxudE5VJnMqCgkM36QJWDu0lxIRlqZwPJeeR3nq3P12pPlL
	7Dj2DReBrGC2D2ps2Ik2vSfGenNQSpp0UDkKrlluKIiRN9YXCsii8awXSXec4XKq3CQe97sGnndye
	rlyh4yQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa17Q-000000036Hq-20BZ;
	Sun, 06 Dec 2026 01:32:48 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa17N-000000036Gz-2aDM
	for linux-riscv@lists.infradead.org;
	Sun, 06 Dec 2026 01:32:46 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5Na2Kc3551254
	for <linux-riscv@lists.infradead.org>; Sun, 6 Dec 2026 01:32:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qPMK+YKX0ewnkzJ6aTSQEuSIArjFgW44mSRD35PMch8=; b=URlIYmY9dK5yx5NL
	huOQxvVDyaOeBfDS8YNZfT72htqfc+9doOjQhBGp4SVyhmcY6pYc+B9zrSi3G2HZ
	iAyNupYZ0H1w1DYV48w0ajZb2F7AELnJRna69TihjoV+DNFu+f+AuKvAfnsa9BbJ
	CZacmNxPIjrwEbe+hwZdmwaQlbyUBxYDS5c+fIEa9oPhAK99H+xDguhTrtmB3Sks
	bgKun7Id/fP96RhP/9YkR8iiKYJ59m87tr7j8yinD8cxArwTzxZtO06EaZeosiC0
	aGQ4dXURT77m9b93s6+HCtIl/PlvUmLrlH2B2pCR3Clny702vWo3QyPRvF/0P+un
	COHurw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4tr8n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 01:32:45 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b0bf2140b7so34233377b3.3
        for <linux-riscv@lists.infradead.org>; Sat, 05 Dec 2026 17:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796520764; x=1797125564; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qPMK+YKX0ewnkzJ6aTSQEuSIArjFgW44mSRD35PMch8=;
        b=HVxglnN/CpgFcL9En8xMk1LFii75PNEktKsmhux+3JP1Sr1bLdwGMjS75L+SphJJdy
         3+sAlTeNS5+TyFbKIVTvTcVdpz0FM2eyILCSz1FGJLScDaQblDfuf1vcKp+sY8qIzgb/
         6ksVMQ3hLXcqOajIVYw+wAmLEnnJE2cAH7TWVE3zcaqRDllQ7l18tsptFYu/wTgs9LQj
         aOypnD7KL4HHlGiWH/cM09SHhSvdBSrEalk5fAc0Ka4nAAVdHdD9y+sOb5mi+D5Cy9uC
         +bVqqHUcHOu88t5u8Cq5dLW5nvqzRxi+htaZs0oWxxfB0hjz4ZVfVV8kCiSDoVuT1eRT
         q02g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796520764; x=1797125564;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qPMK+YKX0ewnkzJ6aTSQEuSIArjFgW44mSRD35PMch8=;
        b=EAeP0H7vUpE7D317VV2XB/DD5v0/YQz8WsgLiJ58FYSHZNNHZqKdIhLlZNLhsSahNk
         NcthHP7BhYFhkf/eqauv9oyQouVYzEkqd8FPKhsWsIOBpRVA7uksbH3M1BDiH0Jw1k3d
         +TjjM0GADxWOiZLsOz0k4eEAIvANmwSBwpzg2897D+l7aTwe8gKtpzB8j2RALhgb+z2c
         dgr5XDYNIVoZPZx4f6qyfnIZzd9UB2xaOT2bYi5bqvgAk9mo5FL7nt8IIwE7bx0Pjpv5
         cath8sMw+xy8NFHmw2jQeLQtBbSy9+Cq5QCwHzy0DElTPKmswgopHyZw9elRyvMxtRqv
         eOjw==
X-Gm-Message-State: AB4q+uFn+l540XDwSVYkMHPyUUSPa8cTUYCYL1VkLS4ekYM+9PW4Z02N
	NRcXfB3MZCPd8FekMPjTwTE0EHOZoSkL4UxRZbcMIMz0Rdy2BztUqzAacQwh4Tsy7NcIsKbTv2f
	t/eNeYxLUX37fcqccIyTZW0c+601YMBki6lE7alCD+R+EiZFiMGbbQEuv4esm0jiSw8Q1YZ0=
X-Gm-Gg: AZFdTZfimiDcugSVk1rLNHkyVA+Gp6qhZek+VusIMts8vxAvt8hgAnvIoYVDLJxn+0r
	laXP+mCDj79sPLsU8BOrw+SaxjFi+ygCBVdtXtYfSk0BY2rtBTWDYGSmyAfn+hVx1pv8pn6c3Vx
	8AY8wlZ8MQFbluHiKWpliDzMdJE9bpYbiF7Z98BfoAoUlWhjC5oD/QG5FkC9D3g4xkbixYXfB/h
	eGaKiy7k2o+s29Pcg7ku04kGgo4C5DGbYqHJfY0jp7KKQfavvD4lsn+1UldWp5zX7aC+NR2s4nG
	FJXuFv1broJjJveJHUGazVs0pIlh4u4x8C0YIf7qOKw347InK7D4O4IXrDewczBU/aMhxUWdeYG
	d4c7ZxCeRYozlLubSPByPCcqqSF+I/lfVwnvWtV+QB7ElzSVnd9jJvo8HHq52yK2BQS46qDXzx9
	pMhT2/Lk0GbQ==
X-Received: by 2002:a05:690e:bc5:b0:67d:99fc:2e48 with SMTP id 956f58d0204a3-67f6ec99763mr3185264d50.47.1796520764122;
        Sat, 05 Dec 2026 17:32:44 -0800 (PST)
X-Received: by 2002:a05:690e:bc5:b0:67d:99fc:2e48 with SMTP id 956f58d0204a3-67f6ec99763mr3185250d50.47.1796520763335;
        Sat, 05 Dec 2026 17:32:43 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd06396sm2930309d50.11.2026.12.05.17.32.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:32:43 -0800 (PST)
Date: Sat, 05 Dec 2026 20:32:40 -0500
Message-ID: <0c146852eaddf2754e1b0d3acd52e6f2.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Radim =?utf-8?b?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Samuel Holland <samuel.holland@sifive.com>,
        Andy Chiu <andybnac@gmail.com>, Zong Li <zong.li@sifive.com>,
        Charlie Jenkins <thecharlesjenkins@gmail.com>,
        Andy Chiu <tchiu@tenstorrent.com>
Subject: Re: [PATCH v2 6/6] riscv: hwprobe: Report SiFive vector extensions
 only when available
In-Reply-To: <20261110175048.82208-7-radim.krcmar@oss.qualcomm.com>
References: <20261110175048.82208-1-radim.krcmar@oss.qualcomm.com>
 <20261110175048.82208-7-radim.krcmar@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-ORIG-GUID: fkXS7PW_GdD5E5jhzwP3ODdVyhAgZmqq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAwNSBTYWx0ZWRfX7Tih+xVruQa7
 d0JUzyaJzd+67L4kXA2EtevJAwNiJ+vMwUmJ5E+UfMX4nRMa8I0xk56MOqFt6v+6tABJsNflpbM
 yl747COJSj8QY+RUCKbMAapc1Vw9PoA=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b14bb3d cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=t9496tuAAAAA:8 a=EUspDBNiAAAA:8 a=yKTjZOk7vXKTgSIRYZQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22 a=4wQ91nGE5lQcD7eh5OX0:22
X-Proofpoint-GUID: fkXS7PW_GdD5E5jhzwP3ODdVyhAgZmqq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAwNSBTYWx0ZWRfX4HtGB6ArXgtH
 MOEm2h54vWh+QU8LZFLqvErTmhElS9p/BVjG58TjKzPY2XXxOoPLKmNqbGlFT1Rvb1gV81UgiY3
 2Y6gTT04Dupk4mY+zJ1mfAHZyS5ryHNNQWEEEF5v45E3lVcjol1HQDu9OHH1yvlM2HK3Yua+bsR
 SLuoDncrWO78f+5fvRLv9J/KwCrEzkkesTjt0tsEI5wVDvkyTsr9ScJi3VQ3QGN3548tHr9O0SW
 KyoQWs6s8FOKPx6kulpX9A8imPvm0Y3z5BmImFaUzQeMUlcnbXG/QAf1UbUyCXnlUEGPSye3ghG
 D1eJDH4C1j4RZUpL5FN0/l9ajQu4+6ezfwPWbyqLnLhNrwBI3oiCsffX50PnKGUhyvj3+zlHIoE
 bBKXzg8Hu0MOU91k5cAvvB4CtjkW5E4Bd+GN+bc7Bf80lwCPM1hbEnF0g1D5jC7KrXTGSi/7LHE
 oTMdXYHMSQcS2OP6pRQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060005
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_173245_674638_A5F0D046 
X-CRM114-Status: GOOD (  10.29  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAxMCBOb3YgMjAyNiAxODo1MDo0OCArMDEwMCwgUmFkaW0gS3LEjW3DocWZIHdyb3Rl
Ogo+IFVzZXItbW9kZSB1c2Ugb2YgdGhlIFNpRml2ZSB2ZWN0b3IgZXh0ZW5zaW9ucyByZXF1aXJl
cyBub24tT2ZmCj4gc3N0YXR1cy5WUywgd2hpY2ggd2Ugc2V0IG9ubHkgd2hlbiBoYXNfdmVjdG9y
KCkgKFp2ZTMyeCBvbiBhbGwgaGFydHMpLgo+IFhzZnZmbnJjbGlweGZxZiBhbmQgWHNmdmZ3bWFj
Y3FxcSBhbHNvIGV4ZWN1dGUgZmxvYXRpbmctcG9pbnQKPiBpbnN0cnVjdGlvbnMsIHdoaWNoIGFk
ZGl0aW9uYWxseSByZXF1aXJlIG5vbi1PZmYgc3N0YXR1cy5GUyBhbmQgaGVuY2UKPiBoYXNfZnB1
KCkgKEQgb24gYWxsIGhhcnRzKS4KPgo+IGh3cHJvYmUgY3VycmVudGx5IHJlcG9ydHMgdGhlIGV4
dGVuc2lvbnMgZnJvbSB0aGUgcGVyLWhhcnQgSVNBIGJpdG1hcHMKPiBhbG9uZSwgc28gaXQgY2Fu
IGFkdmVydGlzZSBleHRlbnNpb25zIHRoYXQgYXJlIGFsd2F5cyBkaXNhYmxlZCBpbgo+IHVzZXIt
bW9kZS4gIFJlcG9ydCBjb3JyZWN0IGVudmlyb25tZW50IHRvIHVzZXItbW9kZS4KPgo+IEZpeGVz
OiAxYTYyNzRmMDM1MzQgKCJyaXNjdjogaHdwcm9iZTogQWRkIFNpRml2ZSB2ZW5kb3IgZXh0ZW5z
aW9uIHN1cHBvcnQgYW5kIHByb2JlIGZvciB4c2ZxbWFjY2RvZCBhbmQgeHNmcW1hY2Nxb3EiKQo+
IEZpeGVzOiAxZDkxMjI0Mzk0YzkgKCJyaXNjdjogaHdwcm9iZTogQWRkIFNpRml2ZSB4c2Z2Zm5y
Y2xpcHhmcWYgdmVuZG9yIGV4dGVuc2lvbiIpCj4gRml4ZXM6IGQ5NjY5ZTMzYzhmYSAoInJpc2N2
OiBod3Byb2JlOiBBZGQgU2lGaXZlIHhzZnZmd21hY2NxcXEgdmVuZG9yIGV4dGVuc2lvbiIpCj4g
UmV2aWV3ZWQtYnk6IEFuZHkgQ2hpdSA8dGNoaXVAdGVuc3RvcnJlbnQuY29tPgo+IFNpZ25lZC1v
ZmYtYnk6IFJhZGltIEtyxI1tw6HFmSA8cmFkaW0ua3JjbWFyQG9zcy5xdWFsY29tbS5jb20+CgpS
ZXZpZXdlZC1ieTogR3VvZG9uZyBYdSA8Z3VvZG9uZy54dUBvc3MucXVhbGNvbW0uY29tPgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3Yg
bWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
