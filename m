Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898721;
	b=DC8WR85oaL1kPqdxN987IebjhuWaGvhTw/kSetsoL6ftYC2h6MV/DBkzVbArkDeERfde
	 9hl9Q7Wi+HN7V01aMBN8xGtTdLKNNpt/ZpgWDUcqTJnfNaDDEHWKbDN9cckoa04sDwFlZ
	 HY4L8swHQYF86iBLPt4dkEsP9lybe0rbuyCb1brBZfH8y9To5Ihi0adNYf1FGl8FWjD3c
	 Qz5Cc1XhsdxAsWDlh9srZau3EaRRBKt8CC37FoSZ/COM+BZL/rs/UaCWA3oZ42SA/R9kQ
	 DYqj97y0jFVMdGXYZLK2/6jqjbPg2V6m2X//AxbF54eYiZII6IJMK1ZnijxHbQ5/gKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898721;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X5byt3vClgKo3Uo18++kZjxhn5Scvy53mdDxbW/Irt4=;
	b=yrsvaWDT8dB5TW7QABUVxIAcHzs/paEBNMQ7w9iDQMmMGj90mQOQ+TSdDCmjJ6WhpLkn
	 TVgSYiyRCX/MooWP4TWGtRpmwjI4KQ6q9KtRwPBruiMi+qOj/MbRb27HXt5HiA82LkpTW
	 xXn5PWval8CC6vkDj5FpLVhqz3rZWbOVQOvTfHwSr2eKI5rtBhclLdDJIQGQWBD+Rgmup
	 1jddeaZc7A8Xys+C23k1AHFTAzpWRXOZY6P9gmJBFupaLljiE8wYbAADIKfhxU9iFei7f
	 HhoBz0FE2aKYIE6E1MR7nDh+y9EZdKojO+viyJKDWloR7Xq+fxC7kI2bFqEC/SzNrbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Su2IKbB5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="PM/PuH4C";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D56C606A331
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 10:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D56C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Su2IKbB5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PM/PuH4C
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7Nn8r097756
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 10:31:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=X5byt3vClgKo3Uo18++kZjxh
	n5Scvy53mdDxbW/Irt4=; b=Su2IKbB5La4vO0Adb5yFcBT5N+L7+n7OL6rBvoGF
	0My1PwT5dNyy4i31aKX8hwRMgqNOchqO9rtgy1aZC7r8C3ZOdz8p4raZiq41XaW5
	yDKYWJsJxf6EsD91ZmzLCkj+Q5i3ZigS+52haWfSOObR4xtVmDhTD31z8VgBEK8z
	o7cEF7naGpyiY3Xd468aFTjR7c2gsxV+kAOUHYe/ifR+6MeTCUF1pQ1585MRaYWM
	bKyqefiM+jsnw/g9ZXRjdeKpuoJFJzk2T8uof2In18XvLdh1FnMFgle6Ym0WD+GH
	uvjFwnbl5/4ramvqUW3JFc6mJ0WgLFvJjfiXnTYzxBhW2Q==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnggrav-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 10:31:59 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db179783f3so401690137.1
        for <imx@lists.linux.dev>; Thu, 10 Dec 2026 02:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796898718; x=1797503518; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X5byt3vClgKo3Uo18++kZjxhn5Scvy53mdDxbW/Irt4=;
        b=PM/PuH4CD/rVgCSFvesVPm7cUcRdxt3M8FvAwzEBvCHBBDGpowEtIOPEPr/x1316P2
         TvKrz2uOLSnQnMyntmY8aihLVyfEfFRu9xRkUigddeC9bp/meA3dO3T9ek5np21CgUV2
         q1Fup1lOhOfdJHehizrK5fmGRDA7B6Xl2EipGyweG9nk62vCGd5cpXMWEYGLsfRwWIz4
         AhAVzP5X8gXxpXXtce9nsPeLr0nFFPAcSoH8jkzMO+xdlTUAS9rGswRPaNix7cGuBjuH
         upzSba7d9boihTm8NZ3HuHQGY1cuFnex8kdPAPr6YsbNztiDTQu6wcONjGn2F/rk3QA5
         fqFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898718; x=1797503518;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X5byt3vClgKo3Uo18++kZjxhn5Scvy53mdDxbW/Irt4=;
        b=Pk4oURriBSs/lLL17D5PyhdkI52Mfq4zOQSPKuAb9Yx05unKh7/iqmu9VW6h+17gL1
         zLS1hluYGb7wbvoFFGiaduRH0Nu7R6AmxY2QGyapkaVVS+kXV2+Qz2U4VPBfUouDl+kZ
         tiqJgsnSkhmOgzVfQE6LoNw9fvHX3U7Bl+ulabsD2BQf7iwv5sh5L52RSwmPnMBFlE2U
         Hh5sHluZ7jwtoGxEcM8fQWcZMjVdV8S68lqMrdJ44JrIvw/0TJjqFpizVRI5uNq3AL72
         gzoFo5bJPp89ou5Gu4i9mPPc+gb6g4j6PkqYOXQYk6yfeP5AuedcF4xIaCc3UivhBrP9
         0OFw==
X-Forwarded-Encrypted: i=1; AL+hErGu70/NsbsWhVsSqmIJyOjZRMRT8Jk6sdSzBXrSJHFh7FPWJbfWP91F+DCwRoGTil/KBCA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFAMcIhanQ59lSq2xGlvC7+6LPxvspIVSEBt9bOlV9gqnY0IDDt
	HwaBfxHUOdwwy/u6IX0t2xiRGrJVrijc0ie7FK3c/6n3dyyLClZi1MybDgT38W1cVX3zzR8Bd0D
	xRAV45DlFO82N38sFVzBJYWkKGioIc5ikRGO4cFQTRsRwSgpHSAzgROQ=
X-Gm-Gg: AZFdTZfw4JuD0NOMgDVUoweF+OzcFP1T9f61f/E9dfpc96bILNtitKXw379n8c8RV3D
	60hdHHe40eLdBRZen4ugO4vfsQ/DbonZrc0npdQBze9/DfO8N55Ve4iTDMnALRyeEz0agsiqfoU
	k30FQWehn0S8ySC3iNfwSIPTeMsVs+p+tYCr2Q6KYZaTCUGAMKWcH2YImf+T31GUggY2FW5uM8F
	Z+P0jGTLHrnO7Sh/pJ1Fq7lHIclSrZc+dgxvx9P7AaPmuGl+/cIq+PO4NGWZB2Tr/hf8WqYkv8s
	ckD8tuXdDVFVCRiuMKoHkFv6l0+nkQkVZX5ryZ84dqBxZmquQAzuiIexwm72gI6CLIoFXsSxRGW
	j2/bnPH0qN5lZPF/ZluBrIcoTNYG++cZBUyfR0ySaOGoUzqF20SAw4DmDTKxCCMuI22vr5A==
X-Received: by 2002:a05:6102:6f09:b0:7db:1ccc:42dd with SMTP id ada2fe7eead31-7db48ac8f5amr2634293137.4.1796898718432;
        Thu, 10 Dec 2026 02:31:58 -0800 (PST)
X-Received: by 2002:a05:6102:6f09:b0:7db:1ccc:42dd with SMTP id ada2fe7eead31-7db48ac8f5amr2634273137.4.1796898717919;
        Thu, 10 Dec 2026 02:31:57 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f1608sm12439048f8f.40.2026.12.10.02.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:31:57 -0800 (PST)
Date: Thu, 10 Dec 2026 11:31:55 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, Peng Fan <peng.fan@nxp.com>,
        Pengfei Li <pengfei.li_1@nxp.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 10/10] thermal/drivers/imx91: Use
 pm_runtime_resume_and_get() in imx91_tmu_change_mode()
Message-ID: <axp_mymRyrg1-cyN@mai.linaro.org>
References: <20261203195529.3063246-1-lee@kernel.org>
 <20261203195529.3063246-11-lee@kernel.org>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203195529.3063246-11-lee@kernel.org>
X-Proofpoint-ORIG-GUID: rw0XIAmv3cdjzf6poy4Q5BlmXIyX2iM-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MSBTYWx0ZWRfX5qXLTpF1dBGq
 9cH09vgjbvNwKy8UqHTdinwI6i6JRT+GEvjq13ZCvbeelL8yG3he632+KTB8M+8gDGu9PnZ3baS
 M8fpV1g/i/YUj5Hz5x8poihUZAE9EKDepMNbIowh2ZlAEkOaUcU+nYHORkoHjpnzlvBRgrG4x2j
 4lpP+vMwKRC424BWHYLCJ/0gdmPXmIHCEebFMPnto0r5+4Bx62nvcV6sbkvXqpa0effmFx0UFOb
 N9/f/2+zagTS7eYEQhvewmFtN5oChHztBtW3KZyAMxU8QOBKDtI14eiUCLm/zu7WIfg0fQNE96N
 PYOCgqAX+AF1xF5lDHsjEGdu1XiWQRBxu2++fRV76+00DY7sbc9GrylNtQ1g+KkhyYYp0CtWQWG
 Coo2rA8fDqjRDRXf0gD9Oye1NvEnY0LRfKXmwMgbSrvga4O9kEISULzID/HJPxLvwcdGNov07zZ
 Ob6kMp59QKwkLW07TEw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MSBTYWx0ZWRfXx0yihL+DAtkB
 Lp442gne25NbBYQS6yEsMbWlHBBYJurnY4Ub3IdQvzzFrBrDCa4APC6RYeRXh7xHN0YGSjzlT7H
 +3sGGvEXj3+vi3C3Z7Ypmj0vBy3KQsA=
X-Proofpoint-GUID: rw0XIAmv3cdjzf6poy4Q5BlmXIyX2iM-
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a7f9f cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=NXT0im3LJDLon-yWyvUA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100041

On Thu, Dec 03, 2026 at 07:54:21PM +0000, Lee Jones wrote:
> When enabling the thermal zone, imx91_tmu_change_mode() calls
> asynchronous pm_runtime_get() and immediately writes TMU control
> registers before the device has resumed and enabled its clock.  On
> error, it also returns without dropping the incremented runtime PM
> usage count.
> 
> Use synchronous pm_runtime_resume_and_get() instead.
> 
> Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit")
> Closes: https://sashiko.dev/#/bug/linux-c0418783-a24c-4ee1-a794-72b47eb4dfce
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Applied, thanks
