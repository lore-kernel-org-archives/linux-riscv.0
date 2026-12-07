Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48AC606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 06:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l2OS4eYu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oEBw/E02;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T/DxAhyl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:Subject:Message-ID:Date:
	From:In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DTF5ZIL32VWzVFHYvyx9hnOPhr6/VbhkLwC8mWqU2Ys=; b=l2OS4eYuQFTWcCK9OFcgA1AqhX
	e2LKKvraJ4ugRw2qBBpw63I+vPH8RcNwg37/IVI7ICXaPje7yNqrOhstTPk4DTsbaN5acSb1uBjMM
	RG2JuM4oZxy+M6n0zmtjwhAqSjEHP8Z5KLgjgX9fBFDzOees6gW3W53jVy/P+VmqA3cBQlaSrxCtH
	D1WOeoG3VH2tV1H12uL3Pc3xyFx8yK9MROlfTG9NNzEdXCXw5xRDwAbqGD8fN+6SnYkFdTVfZFyc2
	59TiS+6w3JeabaI3CH53416WjyRRKDMo8wFqkO7/Kc6vPa00C7IvOtEtxXc+RbkjtKgJZeLVI42DD
	ILVWEE7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSBJ-00000004hpg-1UCX;
	Mon, 07 Dec 2026 06:26:37 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSBB-00000004hox-2mK3
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 06:26:31 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746I0p2916517
	for <linux-riscv@lists.infradead.org>; Mon, 7 Dec 2026 06:26:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=JjHs5hq6rZO/6nx894LgAupzJs5gxAylakPuqF7RMbk=; b=oE
	Bw/E02ydq3FMxwe1rOAz+6TLj8GyC+/sUFMp7NRGBqe88XRC2/xqD0lZ4fLc74/L
	qQfCg2eTuaSJ4n+gxqxtNvmcMMGjJh0J0l2+hPf2r4qYEzwHA7EYHf5Vh7kL6DEi
	L2bBuVHQy4Y3cC7HnrRLUOvOwLhYAbQCxkI/TWJmXmMlA03UDKsa24K50NSb0Xuk
	cYwAqWxLVtxeCrn76nBpV5Y/ac32joa9LxWJeBCo6FORHBBZsYtiv4NnTlADOfmI
	aWqUWEL7bjhzO8jTCLI8a6BdarwWwIDleTR4u7lIRWAiTDl+RvQbeeA2k/u6hGcP
	JJh3hlVdHD20PcWzaCDg==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4x3fe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 06:26:28 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67bec5d62ebso4918626d50.1
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 22:26:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796624788; cv=none;
        d=google.com; s=arc-20260327;
        b=aehQUr56T87cOzpu7yMI7670LIiBMpBfU+yknojtrxon5T09aUqFCrYu4OOtB1z+kL
         wdlDFtw+2b+jbpmO+LpjRJPPnSh0oglp+tv5tbe9hCZ8hNMEWznN96Pg/fmbolbi3x+e
         ag3f/WksynKUUKhtHG1P5DI+yFmhUrk5WGRCKM1DxvGfZyeMYYsvMp405DV7AENIMAHo
         gZaa5K5q3s2OKqTRIU7UPsoE8P7DFiaLEjwv2dY+jLpQVNzJ9HbElr6K74x0Yj3I1fup
         3NglWgB98TaQJl5/1/ZQtpqDHeGn5/GrG0wSqZPDmKPjFyWj3diOvxmuBGvG64nDlam9
         W55A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=JjHs5hq6rZO/6nx894LgAupzJs5gxAylakPuqF7RMbk=;
        fh=3M+S6oXn/xbi/epN66zUOVeolPfgHSr+j/AMbuy7xXA=;
        b=DD8t0bD+eKHOuq2xWEXKzACaRQUNCAgEnH7h4i4RlB4y+slQYmHTWQqJjdFPtfYgKx
         mvC+Mc9nfCAp8Ve5t1zqKj9V6T3aioG/JuTMUYkWxtuLgZd4mm8I8cwn/qdsRXVjOlKM
         Aj4ETDzeL0t78QdUw/JXr4cWIqx/qdivDNwDQ/k0qOYMwd1fMGZPpcdr9lNAirf2ktf4
         FesoGD/2ZClbEWjws7/SRjROVhY4v29eHcCOltYIihiI+lpWj0OMzB0hG4zT5gnivAnW
         km+8KExuKPP4tX2mmRv8f95RAoHb5ihPny8OV+Tj7use/hEAxkLehgv/cv82xwSL/kYQ
         4buw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796624788; x=1797229588; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JjHs5hq6rZO/6nx894LgAupzJs5gxAylakPuqF7RMbk=;
        b=T/DxAhylnpgDrnXX5zZeJUopx7MhevfKVUhT8g+9V3abVR04YJMJKb1oJXJnEg0yw6
         fZ/QOv4Z/IpmB34tA3vD8qwgOiA3UOkK0LFiHfS9JmtsCpZJRbGJqI/ctNwVdhCcDt77
         8C/3Z92eplw0V6M1TLY3Z1HWvUm3vV1R31Fx1GMd0JaFXC/amFpw7+d+sVYsv4XbwEs9
         oQznTWYNminNnKz5R94bkD3XYE1wtDjzhdlIOYJSziucWR6cz13M+JbqpmifWKfjX+OC
         D5NBf+q+P8qq+Uvn16c0M/n+Oiqi3WBLwGuBSt7unZmSNEUBrf+wJNoSiWIDFpdSAomJ
         qJow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796624788; x=1797229588;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JjHs5hq6rZO/6nx894LgAupzJs5gxAylakPuqF7RMbk=;
        b=cO5EV+3cgiRRdPnoEzsbVAjeF4zlSmQmITyKci1Ffn5TV16Ds9SgpqYERUFeLCxN4L
         7RG+nMZayr8ZUEe2JCj0brj0P1rqOZGoF287SAVm8eAq+oEgmwC/fc7IIK8XI58wTrbN
         k+miw/jyVlzjirzN6yio4fVkqO4u57d5lwKy/YcMHnPpkC+uKJc0t4ah7lsPCCXoUfSz
         EbtB8zwngqfPiiOedNTmpROlVliRBXowcPmSAB5ROjDh58jO9eDeqzbAG41wN+1414kE
         wq+SR+b4B7qjwdklJZL+w3aPGrMlY64Tl3HJWqHpHpmNTjffdVrvNptKQsOeWcx+K/d+
         yqSQ==
X-Forwarded-Encrypted: i=1; AL+hErGdM7AiKrO9GGOLmFQ9y8EAMWnlYyzbtCCtGDVJiYyNGSrzb6lEefhR4qtmuN18s67q03/welCX6xsnQg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHgzIU9h3LeLCHl49DrTBmiAzSAnCB4GOi0zKpkLNgqIqYR+bYh
	ZtORKi2jAkA3AzZ0ubCyVIk3HOn2oZ1QPwKv9Of0jTkxkDw6XLlkVkbiT2QvcA5OM6S+yZduUiy
	7lP9MVChr4bJPjvBGVB60xPF2oSLp/k+d9F098dyXKTeK+4FHQF9CzL+JH8KaQjXZkCSNNSHglR
	1D0/3kmEB2P/gp14iPT6Yz79YKtGeDXOFiTsUGIyIYIFQsYg==
X-Gm-Gg: AZFdTZfRMwdnHzHVUDCbwvizOQxVDu82r4cSZI6zLk8P85qCAfZDxbze9AfwG8OnwN7
	KeNpUuCYqaH3fFAjugu2vSdEizXmP6uif+5tEi2Cjmt0rQx9TSZTj9OALpV9+FeMyZjQga6lUZI
	Rn6u1kMT0zoVfe4Nc0cZ0Fn+NEsBDhc9csGO9xNToyz0TukzxxDxRDGKU2ytQ=
X-Received: by 2002:a05:690e:4145:b0:67c:1ebe:3847 with SMTP id 956f58d0204a3-67f6a39971emr4575930d50.2.1796624787955;
        Sun, 06 Dec 2026 22:26:27 -0800 (PST)
X-Received: by 2002:a05:690e:4145:b0:67c:1ebe:3847 with SMTP id
 956f58d0204a3-67f6a39971emr4575924d50.2.1796624787616; Sun, 06 Dec 2026
 22:26:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260813153851.47947-1-pengpeng@iscas.ac.cn> <20260813154432.57786-1-pengpeng@iscas.ac.cn>
In-Reply-To: <20260813154432.57786-1-pengpeng@iscas.ac.cn>
From: Sunil V L <sunilvl@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:56:14 +0530
X-Gm-Features: Aa3M54og5xlCzIgEZVpmNriMY1OmXNb9iS4XkFMIT41Qy2LgSgVg-zipeLPlR6E
Message-ID: <CAB19ukF5fEZ=rNjNaPfYxr+YnWag1ZjcUqiVeMZy=uibROJ-0Q@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] ACPI: RIMT: validate mapping references and ID arithmetic
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
X-Proofpoint-ORIG-GUID: gIXuSEUcW1tEK5SWFcLp_ENo6hTDCFkP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNSBTYWx0ZWRfX2Bh+vtXqO1g5
 +MlKWx7Fp9otxVhOmFrP1nwN3EIKLIr1SWxjownW1hCyX1uzD1ta3C6Yh8a6w/DTKyRtps4IC4J
 UbwYyfwg3n0K+MczPuR2XFi8LQyhrbE=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b165194 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=B6i81fCnFyIFOzgqoIMA:9
 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-GUID: gIXuSEUcW1tEK5SWFcLp_ENo6hTDCFkP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNSBTYWx0ZWRfX/Isner9/A1iy
 49ZLN0tELnJJtIEh/F9KeCy0zpIStGcLncHZ/rHqu6e55UtwT4I0teUsl5Dk/PrigaX9ewu3UXk
 Az0221MHP7XZ2JCbuV9KmfJaYgZw+JKO9rQiQ2QQAAq+fH7FIYgSXGdsCA8eA7acpT7nO3DIPk0
 3/Ze6/DpMiz/gevW0a3y4w2DvsebUelNFsalDvtdYDfRMj7kgm/ALrrLicRb/3SC8h6tvd/beRU
 vGfztInj4X2xZYsSZ5/d46o3yLsLnl1Ih8PPCX2Cx0yEuURoOUtCzPXQs4rIsLmi1rqibkK87QA
 /2eC0KV2J+LnVbY0PjWQwC9zsH+0wOxBIfvAjl/ZLEJcTos6Zj5XLmKtkybm0KfNLNc8lUrqE3k
 s+fIklkXuMkQUaVh5SBgkbN/yOSvY0//NobBd2dif6MPr1AQP+fTL3rTvfUbcr9XxyQAEb4cvAE
 GLrEP1Jceu5q5iU7+Gg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070015
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_222630_514827_81B909E7 
X-CRM114-Status: GOOD (  13.11  )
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
Reply-To: sunilvl@oss.qualcomm.com
Cc: Gary Beihl <garybeihl@microsoft.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, "Rafael J. Wysocki" <rafael@kernel.org>, linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, linux-riscv@lists.infradead.org, Len Brown <lenb@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBBdWcgMTMsIDIwMjYgYXQgOToyMuKAr1BNIFBlbmdwZW5nIEhvdSA8cGVuZ3BlbmdA
aXNjYXMuYWMuY24+IHdyb3RlOgo+Cj4gUklNVCBJRCBtYXBwaW5ncyBjb250YWluIGEgZGVzdGlu
YXRpb24gbm9kZSBvZmZzZXQsIGEgc291cmNlLUlEIGNvdW50IGFuZAo+IGEgdHJhbnNsYXRlZCBk
ZXN0aW5hdGlvbiByYW5nZS4gIFRoZSBwYXJzZXIgYWNjZXB0cyBvZmZzZXRzIGludG8gdGhlCj4g
bWlkZGxlIG9mIG5vZGVzLCBjYW4gZm9sbG93IGN5Y2xpYyBtYXBwaW5ncyBmb3JldmVyLCBhbmQg
dXNlcyB1bmNoZWNrZWQKPiB1MzIgcmFuZ2UgYXJpdGhtZXRpYy4KPgo+IFJlc29sdmUgcmVmZXJl
bmNlcyBvbmx5IGF0IHZhbGlkYXRlZCBub2RlIGJvdW5kYXJpZXMgYW5kIGxpbWl0IGEgd2FsayB0
bwo+IHRoZSB0YWJsZSdzIG5vZGUgY291bnQuICBUcmVhdCBudW1faWRzIGFzIHRoZSBudW1iZXIg
b2YgSURzLCB1c2UKPiBzdWJ0cmFjdGlvbiBmb3Igc291cmNlLXJhbmdlIG1lbWJlcnNoaXAsIGFu
ZCByZWplY3QgZGVzdGluYXRpb24tSUQKPiBhZGRpdGlvbiBvdmVyZmxvdy4gIFByZXNlcnZlIHRo
ZSBleGlzdGluZyBmYWxsYmFjayBvZiByZXR1cm5pbmcgdGhlIGlucHV0Cj4gSUQgdW5jaGFuZ2Vk
Lgo+Cj4gRml4ZXM6IDhmNzcyOTU1MjU4MiAoIkFDUEk6IFJJU0MtVjogQWRkIHN1cHBvcnQgZm9y
IFJJTVQiKQo+IEFzc2lzdGVkLWJ5OiBDb2RleDpncHQtNQo+IFNpZ25lZC1vZmYtYnk6IFBlbmdw
ZW5nIEhvdSA8cGVuZ3BlbmdAaXNjYXMuYWMuY24+Cj4gLS0tCj4gIGRyaXZlcnMvYWNwaS9yaXNj
di9yaW10LmMgfCA4MSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLS0tLS0tLS0KPiAg
MSBmaWxlIGNoYW5nZWQsIDYzIGluc2VydGlvbnMoKyksIDE4IGRlbGV0aW9ucygtKQo+CkxHVE0s
IFRoYW5rcyEKClJldmlld2VkLWJ5OiBTdW5pbCBWIEwgPHN1bmlsdmxAb3NzLnF1YWxjb21tLmNv
bT4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4
LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
