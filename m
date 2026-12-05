Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508326;
	b=p4/Xgw1+0Onui6SH+Wsg1MKKfEHB44I9yBZjDPlcsbPa3sYyZ4CAaFFUN17TuDY3CiKE
	 nsUkvEKATDApaenmQHlRyJA58RMOBeBjsVvcI6+CBKBTNc1SodU/sHPBs7tGalBTw/uyv
	 Iza9MmxIAi+m3hCsA446AcBNaJpC06RtztVOFcE+kylv6BudpkFxUrLjY9gynol642+BG
	 akF1JW8phWRLg8yx5JGWGFJqR7rj7CxMVu6DfCeRmjOL4AGbNeY5t78vqkNk2dG5J4Kpd
	 6ghvEPdt7F3si65WbyprVNYwDmBr8kSpmfFWI+sdzWZl8Fd8iM6fLfpnj+IITYi7wiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508326;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VC6yDV+evKcn3rA1priGDEuZbaqZOsKrtXD3/IPiQHA=;
	b=QXqKGkJcZHnbjnCivRKmklXVXo2hWwEQGrUyBe+TheDXQZTwOb/3TeR9Pv7CVAPgQIxd
	 cTv71OJ3tRs++B4LHOL1UCqBJu8aePe3ntRoBuo7rzrd0b6PkGSX2blRcY67FgcQMk2cQ
	 Und5sFJJ3e4fTkFDwYmIgiwiShsnxRj8uXz1sG4lqApv5YNmBZJnrZv4gaya1jXNzPIMK
	 vLm0+kPta4S8mS23I7fWqadJTyj5BGYqfPgUc6x3fAylTiMUHSx6ORFF5jJWrO5WgzzV5
	 9sNQbsRWCHWp+vCnqkbItVvoNTiHTJ0gUWZPNDl1WR2O45bIw+NZ2k4zShXCURrrQYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E1qIYyV8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BdjzRTVr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED27606A32F
	for <imx@lists.linux.dev>; Sat,  5 Dec 2026 22:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ED27606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E1qIYyV8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BdjzRTVr
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K6ZDI2164095
	for <imx@lists.linux.dev>; Sat, 5 Dec 2026 22:05:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VC6yDV+evKcn3rA1priGDEuZbaqZOsKrtXD3/IPiQHA=; b=E1qIYyV8cztPLJ8E
	Q2NEUAu7F2UosiZo4ngNaho2z5HqbKpFi8dW73GnpR960XNTD9wZTkVvQnr4kJsk
	pUQMN6O4GFks3VUYDq4WYZ0enGph1q3LGIqx6Ol5TEhZ0vw440LYwSgFBtWiK+fv
	5yxHxkm+gifLoAFh++8yc1ziN/BFU0OHHelYrvNXrTPyhjgVlSqMRv0Cys25qm4A
	15lZ+ncXQfE48BrB/3lQOhcsTnNkefM7cUJW5P6UzMNGMUWhR9hJ7GADQxFpOxx3
	RemCaTptcvoQpoufmtLV6iYfYCPY+KzWyw1jBeLHJXIk6gfj4B/FmqNHxoGj8j+s
	xfe85Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs283p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Sat, 05 Dec 2026 22:05:25 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a75bc3ba8so339837885a.0
        for <imx@lists.linux.dev>; Sat, 05 Dec 2026 14:05:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796508323; x=1797113123; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VC6yDV+evKcn3rA1priGDEuZbaqZOsKrtXD3/IPiQHA=;
        b=BdjzRTVrwY7d5GWCluUu2rjVQR84W6jbt44OwfwDO/I8MF773AvEgR0PiaqPwiqJtC
         lglqkslnFwBDpDZ4OXMhO4e/i9KpZgEAG7q/OrsH8h3Ic+1vX1elakulJgHb7bfP9pSD
         PQImlNR0tJue3S9GFfEmFqhUU5m7pouecGmK0ZFJVOIvChBbi/LO/c8eirJacZXA4WrW
         g5DesYeG6Sxkg0xhijQiuVs/MgImswLJFLubPkstd7hXTWFBpzEs5cMs5lbSwQ8du4ND
         QZ/gotd1gEYrEl3tRSuavkAX32gKGx7rHKGLQyaQHgwIkeXOYVciU40Y/cniyssmdNAp
         VC5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508323; x=1797113123;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VC6yDV+evKcn3rA1priGDEuZbaqZOsKrtXD3/IPiQHA=;
        b=Hq6U+1b4O8gjjzYjwxahAM2h2wrqisM+8hTdG19W73sd7iE1gCaaz7wHuro7uIGdNh
         x3Ho0P/w/qyrG1o0F+J8UhkbecQkg0u3V8hg4r/o8ETT99TF4gqB3Xxwq+1oc13x3fi5
         cEi9B3/tqbLPl93BpyqlX+tY+tNkir/EXFCeqicIp2gMhCp0aFpaSEV99QvvFfEh5Ldo
         +5xRbocdgb0wrQkSrUMyjyT0xQbZv23/+uRLQ23stLyg6SlnNscFR1jHV8MTuHv0INbb
         HUvWzqeFdWddTYf5kBmY1iSWPP4Zu5BDJZDp7KApBRcrj8b+r6xKNX1qAUue97NG4JPq
         Tqig==
X-Forwarded-Encrypted: i=1; AL+hErHCKz/a6OdOB1qWBMixqinQY/XGYhRHRoftTgWsTpde+SBzeSWeHUJR1c4AElfZvMkhBBg=@lists.linux.dev
X-Gm-Message-State: APuU4Z9x5E4RjXgsxcIA/pAF5GhzjR33tEcPD6C9HSflai4a/LeAVccc
	cVkGZthpD7Cm30EykVNo/i1cF6yfrFbSxpRZFyaZioPZNz10ZTYcrRlX+70TRSurR/8rQ3AKppf
	vOPsoygVL4pQqPXcBJYMv2XhYU0hE2RAtqo39oS0ahvNS/di9u51+DhQ=
X-Gm-Gg: AZFdTZcNg41ix2INWc6TuvIPZ3duz8TvSJjp37Rwclf7lQiFrLRK6qCFtWb/U6rKaCX
	TQcY1TRLl+ycbjQxyncBB3I/sfofo4vsiTeTVk90CNfMrd5XxtHdbD65szTAZM+FSOZul5PUfP7
	JtAiCmHQEa+aZZBALaf1ka4sn6gOGMWk9+jkIdVz1vfQiiGkhN0TdW2oezyJdJPODocTk0j7xh2
	IazeVdC1MJUvcwMVbkaHGbsTI8WplMSrhPZqErPFf+FfPw1FbYGchwaq8FjwmnRG3OS0RVMTV01
	KHZ8r/YWTohwEMmHLjRiXkForU5QmTkD8i4xX0eFBHpi29SDldAUzb9r/qz4K9raV7qyVJB2/2S
	jUoQG5RRUo+MkwTYHievuvWMrmMT+7bd0Xt68Zhpom+SWB7Fe/wSijTlpATZFMGqA8C1zIHrHPQ
	==
X-Received: by 2002:a05:620a:4444:b0:939:6de9:4cff with SMTP id af79cd13be357-94a827db0damr999178285a.45.1796508323370;
        Sat, 05 Dec 2026 14:05:23 -0800 (PST)
X-Received: by 2002:a05:620a:4444:b0:939:6de9:4cff with SMTP id af79cd13be357-94a827db0damr999175785a.45.1796508322852;
        Sat, 05 Dec 2026 14:05:22 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeeef5176sm132467025e9.0.2026.12.05.14.05.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:05:22 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: abelvesa@kernel.org, Pengpeng Hou <hppiscas@163.com>
Cc: peng.fan@nxp.com, sboyd@kernel.org, bmasney+clk@redhat.com,
        jbrunet+clk@baylibre.com, Frank.Li@nxp.com, s.hauer@pengutronix.de,
        kernel@pengutronix.de, festevam@gmail.com, linux-clk@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: imx8ulp: select REGMAP_MMIO
Date: Sun,  6 Dec 2026 00:05:13 +0200
Message-ID: <179650806958.1763228.16220871399445074441.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130130348.78719-1-hppiscas@163.com>
References: <20261130130348.78719-1-hppiscas@163.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfXyd+Sf90oYFux
 LvgGmJEVW18hj3+J5L8ksEszipzUwe6tkbE+5S7W2bjN1NTd+vNzIZH+gQiGXA9AaTgq8WVAkHz
 r7qOZ+uMlU1fxxPKyvDLwQy0ORbKBEKU1DfR99TgmXV4jJ4wc4vhm1xaVpei0sOKcYKm5oduIPa
 4RcWTEeYGtO0FX6HoQfZwC6WntPjrEjUTaM13nxRdLKeFW+eHiB8UC38GLuaIm8twXJxvT0lxzX
 8ey/YWwweqUlDGVmfJYbMwkRmF3xuW60K3u8rlMPyNDY8sj5YNP/XGgTbQhyJhwZzOHgf34a72T
 jxmDCXx6kNnAFa/AdBx8WqCWcNIpF0hzi4S83dEasrU4/b1H5HEm4wIIpStiAqXJd9MIsFiqJxZ
 CqDhj/wiUBxHol6kq7uGT/fbK+yWHqTc6F2KgJ1tm58qnX1z6ziDh9Az1V7qIItF45L+ljv3PSF
 c3MnCXrte1FCQLaGGQQ==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b148aa5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=Yhi1oHZ5zbdxLsb3pL0A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfXylDfxMFKboGg
 /MT0u6umr+0KoO8IC+44f37wLmh+xLQ6gzchtT4kPZKWYbj8+23C9uhntdlM1a6BDTqW49gwA4G
 A/90wQOi3PQJdJ3+r/rkdPAsaQApCU4=
X-Proofpoint-ORIG-GUID: zEOkIaSW9-UfzXUFPYBUjHy7SOHIkBl8
X-Proofpoint-GUID: zEOkIaSW9-UfzXUFPYBUjHy7SOHIkBl8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050087


On Mon, 30 Nov 2026 21:03:48 +0800, Pengpeng Hou wrote:
> clk-imx8ulp-sim-lpav.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but CLK_IMX8ULP does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> [...]

Applied, thanks!

[1/1] clk: imx: imx8ulp: select REGMAP_MMIO
      commit: ef22a96a4d7de7d67e91a766f1b47b40f25b1f57

Best regards,
-- 

Abel

