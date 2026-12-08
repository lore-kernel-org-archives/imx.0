Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729188;
	b=VbHn7JFmjyc7/uazrGihhC8MtV3lsbO1pww/gynAsUKaGkpkvJTQFmVqR1/e249TX/Jh
	 OtzHH+Og2j6QKtqcl5z8yww90/CpMeS5/oGNrwlWma1RmK6cDVAjuuydnVk8rwXK3ubFg
	 YMaQ4s8eqqLqpX4WNAhRP56xDxfGTJBvEJppiXyDaJJWq3u53D6sW4d6MQ5K8VyOL/uCb
	 /KzcVB5dtfJUkRCxt8K3WYCQpSxZLHJmmmHuqJN5K8iqj4BEUKLF83OqmetsoansvGvhD
	 DdzcyRkykm4MJlJrgOdZSpl6APZC28HfytLDVStg38iwyV/s3g2obiiKNm5BWKm/YMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729188;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k113fL22EqaBT0fOmoVBNIjul10ZB8WV5dyRgltnRv4=;
	b=gJqEnEUtpb8zw+SFXqdrUQl17VoZnQ9hYOKnBDyjl+xOvO5iqzAbcCRmF4wqaqjfgiwz
	 d1KfC12Qwsamj1/MZRR3VmPQunpnl9CzNl4dggOAkXI+erOd65D4er8C2USj8uKiGRbqm
	 ns+QUIol6W5xYEjkrm1ielZaRYqaqgKSyrIV5dlHTuB5WNLxcPMIBPZExe7CKQUbbNZxn
	 /PDKgaC2PKUlzsXQ5iwaBcUoGms5ZRrZSyTwd+B0u3umug0gnMImvPZvGzjp+cJvKjS8x
	 H4XjMDqdf3M75zzVSbYe7zVp1HVjoy9oJEZM0dz8Z+D/cdCzZv1OWQmOhsFMfgbKt+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bmM7mvoE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LFDrDr8D;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B133D606A31D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 11:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B133D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bmM7mvoE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LFDrDr8D
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BQQqY2056034
	for <imx@lists.linux.dev>; Tue, 8 Dec 2026 11:26:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=k113fL22EqaBT0fOmoVBNIju
	l10ZB8WV5dyRgltnRv4=; b=bmM7mvoEgRib/KPB9Vkm9So3/X8gizqB/G8KHRqm
	eJE5XSCuigGSl8Zsvfc/aCGsmFoOW3obb9RvpY9a3j4Si1LisBAxiKoko+ChajAl
	hmJuxsyTot6zbLOsa1I+Ko93+NqlpTYdugwFVrC5sxhrwNeK5L7ZiIgnq/DlSdmh
	RmH7MuCtk5GOR2bNV4ZSm7//r3Nw1VlWgf2cJLzjmGrRV+WfNtCOnGgM/IhS6JqQ
	t8l9uQPu+GIngAJ+oRQK+geaquvVVU6RRsTk2I1ub77xXWRsQ2VckTqygTRFLzKB
	W9qJhieZq2hEmg6ejx5SRiRCQNQTHGFmwzF7QQXYs3bOSg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea9bsb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Tue, 08 Dec 2026 11:26:26 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2cba05824so3243668137.1
        for <imx@lists.linux.dev>; Tue, 08 Dec 2026 03:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796729181; x=1797333981; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k113fL22EqaBT0fOmoVBNIjul10ZB8WV5dyRgltnRv4=;
        b=LFDrDr8D5R2qZwdXiRK57m3uQDBbXqKfaGoakGlEjQtHa4QRWTPb0NENfBCWwBHoWl
         GPFRKPy8j3uZ1zjTPDZWN6WcULB+HM9eWj2H/KYbJrUOLoTr28+WVCCSpg7Lp1isPvzy
         zemLy9dwF9PCmjcTz8L4vktL0y2mSSFphvLlcWuwFSuwsDjNv+mqd7cAhz2YmF/dz54U
         Tat0WmRPxQrAKgi0IJ6vm9xTxc1BvbNZUu002umcUSZtPlYb8iMUDr2pqgaew9oGoNqf
         a05/qOlsB17ySaAcGTjDOQc/+dn+ajUCMYt0lRChDiG1gr7ggxOOEFCZwoE7WNUquT1d
         GZOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729181; x=1797333981;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k113fL22EqaBT0fOmoVBNIjul10ZB8WV5dyRgltnRv4=;
        b=T26WiK+/E2w1I8SwmvFWX1Tug1lVWeIIdNmKlbDZhNkEcT7RF3bQVjt19zFlJG7vfP
         GUAh9FMC3EQle6QDCKF87mQY7qpmQT81L9XP8Tr4UFZKaAzif1t2ClSUkBB5cizQIy2u
         LElRuPdfyKupicAxNqzeFs97axuq9eDNlUvOPSAO8Mw0TQxzkgJRQ8rqKGypzIyrgFhB
         1uLCobZQjp/mqtk6UQq960+KwCZjnRVM8SrbQmQ1g7wO5+7qn+E5SOXl5mXBz5vR1d1M
         7Xvr3MXwQg13NMyuRsKhDxX4Xnv8ShlCGjR0usfSsgH7cCbbLvR4JY1cXSAEw/wMEUjJ
         mTvA==
X-Forwarded-Encrypted: i=1; AL+hErHvKjOjDYq/oys7jBfYEWuBxcOPS0U6Q+vjJC8jaxhdD55LST7Tj0c22eWVUY6zPHwjdTw=@lists.linux.dev
X-Gm-Message-State: AB4q+uFGx3rIiZZlKLAezG/AFW8LCDrUg3qA5Y7+6S98qehRTRpxwGVm
	R6FObRQSDurRJ5IgfIW2cq01EyqBKrfF37PI8NKYBHCJ5waoemd32/4naoqpmtdVAWaSTv/uqjY
	/33mEuZwkp0pFfTiI0ur6LtSUFPD2AajgEL1rh2DXCEHppo1RI1iA7O8=
X-Gm-Gg: AZFdTZeFTNI0QKxvzezgahNpoI+Lux2BFEs2+At13AKG2TqKlmNVrbA37yWxbC9SShe
	hm5pwT2nTf5yf/t7kgyfxyEEx+BUBw3I/RKzNsuOY7H0Og9eBUwRMl3i7HTn0Ck0/P+zs3NKMZX
	lkHDj+Oy1mX8RGesvIIuSM4MgTKZCZ0ijuzMBaZxudciiz2OQLqjvo0S6XIRFGwEbM3jhymBtrB
	soyA89FCK8iCz4dn84BVRNffnqIPnpSbte9DI6h3OYgl9UZhPw8d37qawHm3r6d/fGmdsX4F0QX
	lPml+mXjxSBU5ug8MJEyh6sdakgp7GaRoclWiMGKk6XIiUbfHRsWxz1K3lq7miuEE0B/xisQ/4r
	vWce0pFlyXVTBOaPX60uhztPGsYhP2FuLIoFkSFccM935zOTWLx1kLu7rnF+M6A==
X-Received: by 2002:a67:ee4e:0:b0:7db:e29:cec4 with SMTP id ada2fe7eead31-7db0e29d5a1mr5339749137.12.1796729180700;
        Tue, 08 Dec 2026 03:26:20 -0800 (PST)
X-Received: by 2002:a67:ee4e:0:b0:7db:e29:cec4 with SMTP id ada2fe7eead31-7db0e29d5a1mr5339726137.12.1796729180046;
        Tue, 08 Dec 2026 03:26:20 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm31742835f8f.59.2026.12.08.03.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:26:19 -0800 (PST)
Date: Tue, 8 Dec 2026 13:26:18 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Yiwei Lin <s921975628@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pmdomain: imx: imx8m-blk-ctrl: Fix runtime PM usage
 counter leak
Message-ID: <vxp53xc3ic6qlpf3juanrm4cq2wznzs77jcuebiu4i3txakv3g@q4fyj3efy7wv>
References: <20261207171927.59379-1-s921975628@gmail.com>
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
In-Reply-To: <20261207171927.59379-1-s921975628@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX4cUT/5yL0L3d
 uhHm5tKkR6IHZnYIAiDJ6WesDXKPmqb1pXusgFwX8D3pj9A97mkZrBMkvHA8PbtqYHE5TSDEwQt
 cj9eE+ZsJBzHyp9nhQwSrnsRBHP+KFwDFSuQieVChekKZevAyj8wV15YmTAos0x11Fpz1BqCv6q
 q3FlUBU7jiCIskKiTDI/Uhn3hBC90GXT9eTFu/6berUXF2LF/5XXytdseeEp4emgxUmUIa9bUNu
 Cp2nRSHRRrpblONlJw9gxG4vkS/yrYqFUZH8fjn7mYeEGN+utdt1NllRFlXroBlBorBM+lOnH3I
 r75x77WBfu/kyzpbtRaHqSAK6zEFF0nuxBeFjS7N5Pq6+/DwLo2f/abJnG5/QLHh6LuZCJ4WgmL
 jE7OmAxo7unRRVbXfs2/j78bb/XKnt53D1S9l2Oon//J7qw1crvo4BvKe712ui/jlZv72eqcDYL
 w7br4Fk+P6ZbPOcPFXA==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17e962 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=-Av990TKnvS0KlA1dWQA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX0oyHhloM+ZkG
 TzNcqy5F7YtKpAYgO2v/zPpLwFiTLiePWKArArOqVPb7WzUd5jxQAK8Ki/JjKBNnnALKa+4WJCa
 pcBM9iaGJ//PcjANZRj2hOxpMwQfXzI=
X-Proofpoint-ORIG-GUID: DUoM06tJNR-ZF1JssWo5rqpcO8ZN8sml
X-Proofpoint-GUID: DUoM06tJNR-ZF1JssWo5rqpcO8ZN8sml
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080038

On 26-12-08 01:19:26, Yiwei Lin wrote:
> pm_runtime_get_sync() increments the usage counter even when it fails,
> and the error path here does not drop it. Use pm_runtime_resume_and_get()
> instead, which leaves the counter unchanged on failure.
> 
> Signed-off-by: Yiwei Lin <s921975628@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
