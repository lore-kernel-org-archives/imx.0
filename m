Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860166;
	b=3nM8xiizJuxsAOG9S94Bqbl7bfQlR6N/ly7Gg3DVFHfIVokxrJjIl2KyO0+LDS0Rxz+L
	 QE/tdHIeg7pTjMYD/WnwP5+a8vmT4WWNddWq1pLe0nfaFoi3NPIXCmSuJEOzY8L7HBhiZ
	 kbL1rCEPVG75Kj//VRi0Jo1mhqMdcFnQoMG8Uh/jUfagc/vDIhI+EOCQtuaVcGQI8mz+T
	 Ml6HEQFWGUAlEBNUPOwsvoCcozY5jgHEHxF0xrIR+gvG39jt8Ahi8P4/CvwaAp1XDHVjc
	 BWXOwVh7DqyjSVqMb2lBwyr80eOF4tNNaSpaouqkADrEajNiNrT5wyhITk2Pj2zlSNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860166;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x2x9zx4XieLgoB0+Gf0xxhUimvHAVkBewXTheEjQt5A=;
	b=ztKgr1geIqUjP7V4M1VYy0sKO9eUZiW8ZyKcYbwzaiX2xbZNBjnGL8OTsrUsgDQ9HVKs
	 3zDyMkLbnHCoqV1Tu5N+F4TautmmYK/LwiQKqij5WB2L7GPdlX+YayVXyags8HqNjI/gM
	 +YhkRSZF6o+E/aOz2bfvtFkNjcD9qPQXtvTeQFwf3E3ljMuBQUVbGkezHX9Ed63k6Fj2V
	 b5eecliFbV+8mre4LORQsEzt517aROC0hmTAU/FHq7w2KAUPAhnU0laq1Ykm8Xfll1f/8
	 0kIkadYg3YLHigUdA7hkhbxK2d3ua5xtSu/lYAE7xdGKSCDkH8mypypPaPopQEMMfCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EnF5uIsE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IS3joTdv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BCAE606A6AC
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 13:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BCAE606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EnF5uIsE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IS3joTdv
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVP5m2350057
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 13:36:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x2x9zx4XieLgoB0+Gf0xxhUimvHAVkBewXTheEjQt5A=; b=EnF5uIsEJT2ZxBlr
	1P8iQzoCh2NOkv83yT4klnzF3SfN/evXC+9EvDtkBB05aXGlE0N4MgthYn1S2+s+
	Ovu0c5iMnR/k24r3QYIviYgA8fREZ3fcVi+oCq4HO6KO1oBWZJJxlEzY9pp2oPuI
	BWBJS4jcG69PTvjslskCJRaiTuhpqj6Z8JrAtnwmLE73J6hg7pRKfolgTfTWFq/R
	LU744m+AglSHM7HAGQaQ6DslC345sq65YkxQyaEp6RD4iYdJoSXNO86y3bynlD/d
	6WWFb1CsM4EnAj7krvjIiEQuYmcsQKMuPL/9DiabuAyWeSZFYswznjt349JEOfw4
	N3S/sA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j9c4h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 13:36:03 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd8e7e7700so64257137.0
        for <imx@lists.linux.dev>; Mon, 21 Dec 2026 05:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860163; x=1798464963; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x2x9zx4XieLgoB0+Gf0xxhUimvHAVkBewXTheEjQt5A=;
        b=IS3joTdvZRr5ZE3OhWLypGI+yQjB/JM9XG4yMn5/OaVlVBSNSUQKVE6Z9Wnmynw+Qe
         1qRzxEdgHxij/WhrwnWwpKEOWAg7FC7abSR51HcQFb8aq8RZ3svKNS78MbWddi5SrkHr
         u/BaItqGXg1NSm6LmFVX8pRStn/AVUtJFxzDvMYUJ3T9TbbQwZKX1KvoJheRA17/ercD
         kaRu4b9DgwCNwoaYeY5lJI4z6k8Trq8rgngXDCw8GdCB5AjPxGayfXrDgzGfm5pWMnq+
         nD5EYhcYy/IweO8ZzxwiI/ae07/8LF6KssJLZUBnzFhBQC4R8uAAg6fwkn99opLPNeeU
         U7iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860163; x=1798464963;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x2x9zx4XieLgoB0+Gf0xxhUimvHAVkBewXTheEjQt5A=;
        b=ZdKYY9rWZjGakS4dsaUHHrOVWn4eoCqVdSmtWNhCc4CJcoBL6nGcVGxgWwBzEBZIOJ
         nIfm+ejPJ/TmNhBhJhrNeeCIsVUGu5pjMasa8bzRxfSQXNTLKU6J149M1eWC8kD4ZhG5
         cdw6B8oTLXiZSaRwhTdAKO0/+MQG1/KmbOc3FYD5SoxUc0MmdDt+D/AxVpAJCHIZjab5
         ONKppdP456S42iWdymaDPzYjO0PzGFFXg6jY2A46cSrHXzk1dgeMjdz+ze3/7G+C69BR
         S0kBxjFiVRh6fQJQlojj3pF/gJmJcv+1GAV/7NpiSnMArzJjr0S9ZDdDWr16X+nmveYT
         J+2w==
X-Forwarded-Encrypted: i=1; AL+hErGL/rYUXIoxBGYnQ9HaZA6ogMJ7SOQ0m6zsLvHj5u928cLmTbyQWz0Ls2LlnlrH/xIYARE=@lists.linux.dev
X-Gm-Message-State: AB4q+uGRFjvz1ZmNbhJe4qbzp+7L+wvbbRAvK+IESgpP7nuhv0VxHXY0
	KAoLltRh3tBLealkFI/l/7e1hm0qL8pxQvqHfzV7mz3R1FM5Xmhnfh0YCPw/S0r16DGqkMu+BzV
	PuEoy+Ahp/VPMEbkmYvWBYrLJFEnjfN5cz7BMAkj1FFSmKgSCmdrkf/K7VnLas+o=
X-Gm-Gg: AZFdTZcn6eSKjGeDlNOYQZ4FkcryMOCEgxH/CaDXk1mJcM4TKqmwIZ2i0bWmbbv3Tp/
	iIMSoYX8xiLq5j4BwDHb4oBwfRtlcbJd3HiaJDowMYkYTuafR2Z04v+vKboSGfIPf6zHnnLRAOd
	BiAwBn1zM59GqeAtcvoPUDbMJBiXj1BoGi2CkQeoR3IqhWDMLKN5y04oaD58mwqsh43HRrPEz1i
	2Ttep23Z22KdjYWrd4MZi3RVf9y+2Gqhh9jNMjpgvzvnevuoP96XerTgPC8+sAwAelRpSrU6OVy
	6ScYip7WkQxs4PsGczhVfxnw4uGebXIEgjbRnQY6mlNmJP+EgaEeWEWnoKFbccZ/omQf0GR5nj+
	KZTwU35axbZCCtF5rlZhyTDuGCZtshFNCXiOYEL4KgTMMnHeN7gxNJJX6IGjXU19NyCK0GuIKUX
	WrYUYSkw==
X-Received: by 2002:a05:6122:4a1b:10b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1d8796909mr1932200e0c.0.1797860162655;
        Mon, 21 Dec 2026 05:36:02 -0800 (PST)
X-Received: by 2002:a05:6122:4a1b:10b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1d8796909mr1932170e0c.0.1797860162233;
        Mon, 21 Dec 2026 05:36:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm174252866b.52.2026.12.21.05.35.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:36:01 -0800 (PST)
Message-ID: <35faf52a-1c51-464f-8f1e-dda3689db0ba@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:35:59 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: monaco-arduino-monza: Add camera
 reset pinctrl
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
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>
References: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
 <20261218-monza_sensor-v1-1-b2bc4891c1fc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-monza_sensor-v1-1-b2bc4891c1fc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX5Gr6ZGzEf+kt
 IaEVczGkKFcJ7QGw7V+/TmcB3zkgV7S0eKvMPdxgbWnxCh/thW/h5hEailRsnMOwXwYnS+V0thS
 wryS4yuFODPDb5iYmd6v8PNgEk7HleY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfXz72nfpuXJ6MP
 vZcAMBglOVGGK9qI1LlHORo8NASkLlDdkayFfkBMGFjpd+vG4Gc81ikbMJZEXd7Zz9W9QH5JwNv
 V25sKnPSC66bxzNSR+l9Sw9n06r8JES6NYDAh0wm2v+TzBC8HWuI1f8i+FyKfG9bWQlU1pn7iZP
 2sqDGlyMdXibiRPgWYHhLZYQFn5DDNSLGL9hQVYrmLpMbh9KTauVY2Pz5RKJV7CPP2QWrt9eoIv
 Fzj7TN0jobCQ44pZ7UmkLGXXkZBgUataM0vov0efWCU0ddwYPBlVQ8liLaTGvLkdywsvWP2OQc+
 x+qvz4/RETRhw3/B1cG9RqMmgTiRtVgyARFC/UertdfpI9lkPADtUgYACTkvl0Bk5i3ALv6nYOl
 53Lds/+VueJIyZcMyXQ8HSeENL2ej11udL9i2F9Os4j3QZ2VY+IP31Q1muZLU4AFtffTb8jDk0k
 HPUmJ6t7RimKZhqoSiw==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b292b43 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=SlmTgtfvocr4oP7HvWAA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: ZGzt3iIK4uzmWRojaBWenxQA3AibohEP
X-Proofpoint-GUID: ZGzt3iIK4uzmWRojaBWenxQA3AibohEP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210032

On 12/18/26 7:40 AM, Nihal Kumar Gupta wrote:
> Monaco Arduino Monza exposes three flat camera connectors, each with a
> dedicated camera reset line.
> 
> Add pinctrl states for the three camera reset GPIOs so camera sensor
> overlays can reference the board-level reset pins.
> 
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
