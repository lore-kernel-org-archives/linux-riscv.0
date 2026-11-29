Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A3F606A327
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 10:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ivj437F9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V7XYQjhQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bvJ8z5A/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6MyWLPC8523uRQqbsXoEIrvp2VspDxJMUrV3ZAYFoUk=; b=Ivj437F9wHZvMUuFRKwPXEfujl
	gmMZDYS0GSaVTJvZ/2W8r/D/NrumFxlvK34TLZeqKCkxNsLsppVE6KxNTU2bkfE9Z2Pks3Hqohsrd
	t7oyHRw7YBP4caOMTxDldnyNbGOm+8YSP/00o1BoJl2p89kZcUG3bhhRliltl2jjyp0v1xM4pRwd9
	5IgYV/gg/ynszw0Rm8M1DPYSRBb7yS9Cz+L4skBfJLz+UHbEwoTmncSUiZNhRLRQ5aor6fEX2O+Dc
	v70ALtANLL6c/bk2o/gvVb+LUe/KP1kd38QgGdYRfPz0bJ6IJlwqHBNGnCP34E7T/vR0LUv5F3tZz
	Q/YT9j3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbuA-00000001oeg-0Bm5;
	Sun, 29 Nov 2026 10:13:10 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbu7-00000001odt-02Nq
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 10:13:08 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT4I4Ut2857072
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 10:13:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ckjr+xSwx1mqdAvlZzc8ZicIgPY4YVhhj9qhIu3h3y4=; b=V7XYQjhQ70KXEiAN
	pIu1ixs8kHwXNBPGRioQ6xoUUiG9jirXJ0cn43Ra06ZmfwxfqisBPD1h6fSMQ/u8
	n3zqtjIj2lQ34ebX23qZ00hvmGbUWQX13/8qUsyHpNyYUz3iGqUQ+4HyYlaxpOQ2
	YySWeW3yqXonate8AUnUAGw5rgY8k45Qf0Gim0MXEDF8aLtaWMAUMHA1zuEX4lta
	yWejutWqp7s9Ye5UezA1QY8JxXO5Ilh5AFRHRamT3ltDju13VAjMJcY6/8Kle+sv
	zuXgqTtMVhhIwH3qMqQ2eW1Rl5Sb+0Y1z5yf2sbJAPRaAZsB8FJZV84RH3LmEbh1
	tM+1jw==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q632ppb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 10:13:06 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9213c7a506fso110720536d6.1
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 02:13:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795947185; cv=none;
        d=google.com; s=arc-20260327;
        b=OCYziM95iVVd1/NIwqYM+4hx7b24zAGyJsP29DMpuItVyMF6HhmF6XEZPP8ZP3jyJ3
         nBgu7G4udplsm4BjBuBmb985pYqOaz3duVw1Ao2EenYo/yG5DBDWpJPLH7H20TVvrJrj
         hyvjvKplsYzT/Nhck2C91Tpdmk4sVWx8wwzaD6ohgV6FU1JpBqkqOt68bVpuhU95l0Fn
         crAs+YcDJvJq7WzFJ6DxO1Fov30W4o22vW09sBVKApQy2lsOiCKOU1uraIe02B+AORbo
         qugLbw9J8GioQLSlOkT1w9nMXAC45p3yxYpUahQuKWQUmxbzsDj9unC225u4q0f/5UD4
         a4bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ckjr+xSwx1mqdAvlZzc8ZicIgPY4YVhhj9qhIu3h3y4=;
        fh=ZUEvJPoqy5znZoEcR8v+eUflvP3+/ZWZ+syfE3DvNd8=;
        b=dHeoF25YH5opnirYhmKLvgh1r8z0EHwpWWOedTQzmEn9G+Iji6uLjyMtyj+syqcjZL
         xarRpD79uHLSKTElLo/4QK/9KvIeT0Ewl5222iDex8wv9MuPrIwHAALSelw3/nFxu6TN
         Y7HSyOXJKFM9nWvj1yN43/zWwd3u6UUe+ptJH33eWypiRcowUz1sK6KwyYP8VK/YUbtL
         Sj9UBA3/hRNMU9pBMvpRJjh6RpoX9lZZGa3HKoJSqc2YbWGqCE7XGaf/8A1LbN68aK0L
         QI/QgXEARTywl2AFZrl2mtqM6a/pCY7kb8h4zgdim94tF3pBa1bN+giyYA4JNCFzWeHv
         na3Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795947185; x=1796551985; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ckjr+xSwx1mqdAvlZzc8ZicIgPY4YVhhj9qhIu3h3y4=;
        b=bvJ8z5A/fatLsY7Qc7KMA7qDD7xqLSOGYcx+/Qltn2ewq8ahCaWmrEGlx9OGx+ODCf
         v2hBwZZlvEJ1tfjdeeSkh4GLfbpPEaY9SejIgELPdsywVEiK7JBzOKqxqdrA86zq4Ull
         skML24kb7da+UXN6Ybii8edOKdHjzbw8A0vC2qR1sdTLuIhbqjGkxZA0XWdQQiM9CdP7
         ZrMOsxL98qiNdwwkBvq+9bOVTx1PEx8qlT1uaQkYYg0tXJv6cA4yAR9J7MEKrYWNMZbe
         gDc7kp4Qb8U/uykS6ORqcDNIk2RcNTVuiMz2ffPg5aiBGTBwb7q1JXgybgwqI7glUIdA
         qvTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795947185; x=1796551985;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ckjr+xSwx1mqdAvlZzc8ZicIgPY4YVhhj9qhIu3h3y4=;
        b=y65QaBMlfow4SGbbuI3+K3iLFucX9ZdKtwPfzOXZCvmwiddoDz9LkDVfKoVo99Y9gq
         lP/Q7HLRPMWmCOsSX2nkbE8boqso/soFI7OMWgWwQ5Fv+WhU/NF0FQaejCaemZeDWWEx
         h+QaaMYatxT7TSHQFa3z9tl64S55TQ8G+sthmoNTfjAQHAMbAVEdA4QINb2q235O5NPl
         Ubs0D7/hUyzbwKqV6AuPr6xxiEXp1IsPg2NHyyXtUgB+wVvaDlq12ASMQwQB2OEnl4V4
         oRJiwK3UjEuyiKD54Xp/vaKlVlnVJhvlBAmnr27EvwlS74DlW+atngbm3SeNv0kPhEYP
         xwTw==
X-Forwarded-Encrypted: i=1; AL+hErG3zyZ/obiJRCuwciswSY+RqhJdUnRtSjhz4HlFxDa3JWTFFQ7IKC7aJ4XE6yk7nLm8w5WZ34abEBanhQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9KWMKgANczt/gYk7JZLGt3lBglwILogeF3242MDacV4i3GodZf
	ccEsx27ML0lP9TaFUeh9oXg+eX8ODdGtgxUDvuEnJI1D3BiILPPYYnlJ3T5MbpONuArzKRWwksU
	B8cXcQbrPi/9EWIOq908qM9X16nX6zh/QyFC8Mti4SzWhGsKCpsjIt/2kUrNLfS9LcJSIFr+ERx
	Ov4o+DOTmBy1J3N0Zw330Mc9LR4mWV/3/g0hGLh0YSDWSWcS+qpBrfDXqK
X-Gm-Gg: AZFdTZd8xeJXbke4/y2tjjYeOl3ImQUbBGqspsYIhfe/9g74cchAFmCrRAiwi0v/GMB
	Qamyx3GCokA+wmDwju44fo2zuLSUcTWQjjVlsD83FiG8+12jOMqQ5vzCWbJr5t6tzLIJayTcCWe
	IeSF5rztq6++50jmDq8z2LgELCGbYdmoeZMA3xexBPFOB6uxSiN0n+hBB+APL2+g4nNAJjhNuo5
	PDx83o5bIwjRDMPcQ==
X-Received: by 2002:a05:6214:2522:b0:91e:8160:55b3 with SMTP id 6a1803df08f44-92134af59a7mr550414256d6.53.1795947185368;
        Sun, 29 Nov 2026 02:13:05 -0800 (PST)
X-Received: by 2002:a05:6214:2522:b0:91e:8160:55b3 with SMTP id
 6a1803df08f44-92134af59a7mr550414046d6.53.1795947184963; Sun, 29 Nov 2026
 02:13:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261116040049.1795610-1-anup.patel@oss.qualcomm.com> <20261116040049.1795610-3-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261116040049.1795610-3-anup.patel@oss.qualcomm.com>
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 15:42:53 +0530
X-Gm-Features: Aa3M54rYmkgP33p-g3sW3ep-Ljd89SwQQF5X19rMmVy850O2-0FVcbIV__0umtY
Message-ID: <CAFR3w36=8HTCYV6jeX2xqf8nKHC42mQpoFV4sJVa=nXJeF_ncg@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] RISC-V: Use irqsave to prevent interrupt when
 accessing MPXY shared memory
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Sunil V L <sunilvl@oss.qualcomm.com>,
        Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>,
        Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA0MCBTYWx0ZWRfX0qTn1af2zQS8
 6e3l+NNqROHyUCbiu/19dtIRMn2aR1orenrZuh6FB4S3ZnkuipctShmP2icmL1hSaFGxbC2dLWZ
 AP5uiQUdzuIx979p/BJxo5m/aPpRL/Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA0MCBTYWx0ZWRfX6Bc3xHrppBsQ
 QU9BooHnEk5G3pbsgqEUCJJmtV2Kbd7dxPOGZC+yr7KYEnXr5mm6L+xTBdkqfj+5iKLusyK2zeE
 gQ25n9YtiBxCLelkzzgqzhDGLGDsl8ZPKsHYVpcap7LzegKK+LAxG1rH+EIHSKByKvoebBvg2Kp
 u51NtaNf30a9ABC8A8L0xKxB/fHaxckGPTLj/l9VmeTTwivku1p/GIX8BB1ZPgOtdUdSuQqi7V/
 /WBA7QmcZ3BDoxh+zBz+Qd3cvBlSyUWhJgd2O5UBDDAZbx5PUhiryEqDZpni4wWUSGKX7CtzWDL
 BsAQMQUZzROGhUjIVLCmOtHwvBsJqHM7cyOBMM/ndOVSy+3wLnIzEFjGJ4Vs82GS2tPkHD46LqD
 qijAh+vKzQd+tZxSOq+f4bWndCiXJLZfyE76Gw663JXc91ncChpEPulsxc5fKdRYnqx5o0TCMRE
 lYk5/WJsNWzU/iizmtg==
X-Proofpoint-ORIG-GUID: 25zQBWJ1F5KFB__uTtEjUcDdqUr2FW-Y
X-Authority-Analysis: v=2.4 cv=WtO+otfv c=1 sm=1 tr=0 ts=6b0bfab2 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=fttU59HMXKoIahiz73IA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: 25zQBWJ1F5KFB__uTtEjUcDdqUr2FW-Y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_021307_075906_55330AB3 
X-CRM114-Status: GOOD (  14.04  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBOb3YgMTYsIDIwMjYgYXQgMTA6MTDigK9BTSBBbnVwIFBhdGVsIDxhbnVwLnBhdGVs
QG9zcy5xdWFsY29tbS5jb20+IHdyb3RlOgo+Cj4gQ3VycmVudGx5LCBnZXRfY3B1KCkvcHV0X2Nw
dSgpIGlzIHVzZWQgdG8gcHJldmVudCBnZXR0aW5nIHByZWVtcHRlZCB3aGVuCj4gYWNjZXNzaW5n
IHNoYXJlZCBtZW1vcnkgYnV0IGFuIGV4dGVybmFsIGludGVycnVwdCBjYW4gc3RpbGwgYmUgdGFr
ZW4gd2hpY2gKPiBtYXkgaW52b2tlIFJQTUkgc3lzdGVtIElSUSBkcml2ZXIgcG90ZW50aWFsbHkg
Y29ycnVwdGluZyBNUFhZIHNoYXJlZCBtZW1vcnkuCj4KPiBUbyBwcmV2ZW50IHRoZSBhYm92ZSwg
cmVwbGFjZSBnZXRfY3B1KCkvcHV0X2NwdSgpIHdpdGggaXJxIHNhdmUvcmVzdG9yZQo+IHdoaWNo
IGVuc3VyZXMgZXh0ZXJuYWwgaW50ZXJydXB0IGNhbid0IGNvcnJ1cHQgTVBYWSBzaGFyZWQgbWVt
b3J5Lgo+Cj4gQ28tZGV2ZWxvcGVkLWJ5OiBKYXNzaSBCcmFyIDxqYXNzaXNpbmdoYnJhckBnbWFp
bC5jb20+Cj4gU2lnbmVkLW9mZi1ieTogSmFzc2kgQnJhciA8amFzc2lzaW5naGJyYXJAZ21haWwu
Y29tPgo+IFNpZ25lZC1vZmYtYnk6IEFudXAgUGF0ZWwgPGFudXAucGF0ZWxAb3NzLnF1YWxjb21t
LmNvbT4KPiAtLS0KPiAgYXJjaC9yaXNjdi9rZXJuZWwvc2JpX21weHkuYyB8IDExNCArKysrKysr
KysrKysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLQo+ICAxIGZpbGUgY2hhbmdlZCwgNTcgaW5zZXJ0
aW9ucygrKSwgNTcgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9rZXJu
ZWwvc2JpX21weHkuYyBiL2FyY2gvcmlzY3Yva2VybmVsL3NiaV9tcHh5LmMKPiBpbmRleCAxN2Ey
Y2VlMjEzMTEuLjk5YWIzZTU1MmRhMyAxMDA2NDQKPiAtLS0gYS9hcmNoL3Jpc2N2L2tlcm5lbC9z
YmlfbXB4eS5jCj4gKysrIGIvYXJjaC9yaXNjdi9rZXJuZWwvc2JpX21weHkuYwo+IEBAIC02LDgg
KzYsMTAgQEAKPiAgICovCj4KCkxHVE0KClJldmlld2VkLWJ5OiBSYWh1bCBQYXRoYWsgPHJhaHVs
LnBhdGhha0Bvc3MucXVhbGNvbW0uY29tPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1yaXNjdgo=
