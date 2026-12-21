Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860159;
	b=ILaNHZi6T0ePZFgQwk3rY/H7520S7hpIp43Sn3z8WDLYL4phMiOHDDjbDLjMeLALyeV1
	 2y1LXzqK3eVZiU3oR+YT2bAMJxT2sYNPdk0ynPJiABpn+cr04m+Tdwwz7n5jbnAOV9UBz
	 fqJBmcLBH4Gb0xi0IA2PIidybFtlNZ1QVK7Z92WfNk4NyvPe5S8deYgO1s6OPIuM0Vheb
	 U0ZF7oWumy6R0AwW4p8lpwa4vwK4tceURqooBjf/Sod3EIfAotAm+hO3mCayGY3sAlAIT
	 ZsUaKfa5TdEX63AIZr/FK4gpOy3+OsMQ4OitF7TzwywzH/jXEtTm6SxScCtPKP9PmWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hs22sbewkst5lNb2HmohJZpyzmvPNtf2bFytABnyiIY=;
	b=krb0LujLMMm4zBo9nVFWf9Nh+LGTtbMl8UhpksuCS30cqa1wBaADVIxbmX5+g+4qRYBm
	 8WsFk0jb9FEUeDJsUBIjuPqduKgW4/wyOI7nG1o2N46FPX9Q4mvnsnKY3NVuf+zVLVR3O
	 /fU/WjdplNjWe1uRDS6J4XTeYfSgQAOBTLu1ZPlvd4rE7wemsnuoI98WdwumU0l3ZXyU8
	 yMzmdV/dyd5A8Yy0PwcuAs44oTbaokFBSb0GIAeawvOB6E2lv85mmwChSlsG6r8LbvdQ6
	 Y4vtRO5/oD82jgZ+VXTho01yAJlR2z/msz+F/SA/QA4Fn+WRRilZEvx58p00w64oI2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5l5s33Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jE/aQqd5";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18353606A33C
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 13:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18353606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5l5s33Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jE/aQqd5
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVGJ0096246
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 13:35:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hs22sbewkst5lNb2HmohJZpyzmvPNtf2bFytABnyiIY=; b=R5l5s33Q1+XK8G6P
	cnA9EaU1PXHsKUNZSjmd2g3FLyvv/r0xXnyBgpmb7N/JgV4LWgkTxu6LYO/jrxKD
	f9ZYRpdNiE7vZuCvs6MmL5eytjc5CRXDj0unUstLOco7xvyfQkdJi3IzNysgdqMu
	Yuu8pyK0YcHI+i1qzKpc7FApefyA+2qX9r0JtBcPuh/dbQScZc2GMiBZzhliuUlX
	eDh6ShbLuu6lUg5O9G+/m9y6DTmHy/XBcE3VHspJFp79phPsqSxDVE7mv2LU/6So
	ja0L1ezNP10Gb8O1odXB1v+mH2nggcdugjRMqumZ00lLRqq1zQH7zdBI5nRM5z2l
	rl2Rlw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2ahcut-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 13:35:57 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1dba327ecso45423e0c.1
        for <imx@lists.linux.dev>; Mon, 21 Dec 2026 05:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860156; x=1798464956; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hs22sbewkst5lNb2HmohJZpyzmvPNtf2bFytABnyiIY=;
        b=jE/aQqd5fXpBBcPXXknqUxz5eIG3iisM98ft9qufUqQYU8MwGvnV/7Sw9rWXc2jTpv
         SzB1EH2G5PqNV133MYOiTZtFFlbMuwkwSiPDGJrunc2ecxaqxS10ax7GhA1so3c/wtJC
         y5PxYh1CKQkItSrcrGJdlTek+Z1nFB9SO7l9ctggUyitENirQ1LOYuckREnezTCDa+w2
         H/ZMCeVQGr30ExSfVvdRamgMD5g5UwtWWqDtqoy+2DwGbI3UYfx3cUUHgfc2Dx+Dwzxy
         mn3jfmJ0IFG5uN80qjJxaphEeq2mEfdnT+RXOOnyonp6k8qjBz/uOwRWCj6+wdgkRJ46
         pQww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860156; x=1798464956;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hs22sbewkst5lNb2HmohJZpyzmvPNtf2bFytABnyiIY=;
        b=FGiYgUp5QPyrz5NFr2x25plchyfn3+s/zzbUBu16aRxsNHcWQoAoibu+quar7RnC9j
         hGyv7jv7jSB+7/WYffWK1bzD8wlDZlzZixZwZsZopW+QUkWa6l8zzdqeP3Y0DkuQ1cVX
         2qoEkbBHBFitxUJ24GLB6Ng2+NzZAZL2936OWU52rTH+Wv7VhQE4kS5mqvvJSznNNo3A
         7blMOxp+5a/iNxDu57LmbYFPhYf+CMccgPmCPkPRKxZ5yLUZQ5k3EF8/Tyu8dVzr6X4q
         fdcnN/gl6NB+bNIsesqOnpGcb29B04noyNklJ4vSjFbvEB7Hs84RY8HguoyXXDIo37Al
         igRw==
X-Forwarded-Encrypted: i=1; AL+hErEY19eUy0Nlr5TOJR15DBIPNgOlUjG43qu5h1xX+KBS5rvNELR5txLA9IQcz7YBdgloEb0=@lists.linux.dev
X-Gm-Message-State: AB4q+uGFZiO4Vv6p2E4MMMuZtZ1Smw0bHcFM8M70kantNZAs1a+LBaQE
	c6N2y9hyfsXM51jg1LlqgdbuIJfWuKI/kik7rnPMjFDQ63fg3Ib6FPyz1sU8TU714I5e1k+wHOo
	bVbaacep46Bak2JrpkTCyiNwtA3O048kx6+jYijJjdfHGcS3wD2bDj3I=
X-Gm-Gg: AZFdTZea2lNwcRtR35trVZKVfaNIV2S1JyAtB/+kk7FoyMH8b80iU2a50FhexjhX+OW
	1bO+wk21JTX9X+KpcML5Tk7oU0rbae3q3cGmicycj8mVEmjOtPrlFGWznAVjzuxwNSO1SByJfQa
	MgqR7NwQKi28YL/GaSWhnCLldShwzFtHltj9wZb5iJUt4iv22lUMqxaVy3f9Vko/oTFLqNEOuaW
	bc+9ha8fL1r5bmHKAsY1ZrXbw8uadnO+hlyOTRaFgQV6IcQ9ZFELYzkedftAz0mOLHCdz9S3Aun
	i4bvFQrFnzIR0+VFgDK0TIh1I2+F/D0nRUp0jCLJ19re6GDqaOMx9P4daXmrqTMJgOozjfecYh5
	WIOUVB09bRIe2vyM4YE8xVMXBEaosooOTUNgmdSSK09tzYsiy+Jzl1wTRrRyTwZhVPcBi8f+F9K
	sIVr24fg==
X-Received: by 2002:a05:6122:152:b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1d89af037mr1748117e0c.4.1797860156407;
        Mon, 21 Dec 2026 05:35:56 -0800 (PST)
X-Received: by 2002:a05:6122:152:b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1d89af037mr1748091e0c.4.1797860155965;
        Mon, 21 Dec 2026 05:35:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm174252866b.52.2026.12.21.05.35.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:35:55 -0800 (PST)
Message-ID: <ca0d95b6-19db-4d4f-8a3b-dbb17b68496e@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:35:50 +0100
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] arm64: dts: qcom: monaco-arduino-monza-camera-imx577:
 Add DT overlay
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
References: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
 <20261218-monza_sensor-v1-2-b2bc4891c1fc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-monza_sensor-v1-2-b2bc4891c1fc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX3oWQmKc/45j7
 ImEZBPfkFBRGohMWgt4UIja7Bym6DbwIawVyB8U4aExVAQehthxJGf8QdiRb7ZM1i1DSHKh/3Vh
 O/hxkl7BFY2kNjqj2SpLsWwAVa8ambY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXwf4xqzJuLaC+
 5umssGzBxHXjM3Y2nsYwtQboNIRE6TCYGkuIN2idOLNlmyW/qgqx50SMk8wQcuv6c/XdatcH0AZ
 eCkWEhbvKe4ykyBNYFr8SOVF0N39w26AzYhxXQrQvFRXBg+Zgl4Hac1pDaGERetUu2xR5SQhnNz
 DxvkIR4JQIQ4Awa1STiW1fMMyJDA8TJPmCZ/XqmD7fk/Tzrm8DT4lZozmQWQNPVmw6ZrzKpDWqH
 Gft2qTA+uq04sQ39MAxVaRWSgYoVUGz9eOc+C6MQkKwn4UmpitP9UljjjeSBqSIfKWCkN8NC60J
 +s2Cw3O8ZBz2VVCAUnoHp+qFRP5KqWuENwKwUC7LltMhQj8/cFXNl5zN1L3wEhBLfRn0BFIStV/
 9k809di01gyCz3lBUFZAWNuSMGaO2Ffk48pNWae7OEbrH4H6fEXWwUQoVHVVewaPFOUqiBQWezk
 tdnq44lj4LQIBnln5Hw==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b292b3d cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=fNMmvbdrdlD2suN_VgQA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: UJp-TI41JOIaQGfks7HoAIVYKH3bc6pn
X-Proofpoint-ORIG-GUID: UJp-TI41JOIaQGfks7HoAIVYKH3bc6pn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/18/26 7:40 AM, Nihal Kumar Gupta wrote:
> Monaco Arduino Monza board does not include a camera sensor in its
> default hardware configuration. Introducing a device tree overlay
> to support optional integration of the IMX577 sensor via CSIPHY0.
> 
> The IMX577 module provides the sensor clock from its on-board oscillator.
> 
> Co-developed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
