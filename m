Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508230;
	b=0btpb5RpZlyV1g1NqLQodX1sHavP9HRrk4ql1/qnZ2l00Cx3E2aiJTXouZouvX5zhqOk
	 PAKqNsRorolBRbRe4M3PZ7+OpjvjRJ7T0enfnYz4a4pE6JpV7JkpFONoUh03OOyH44hdp
	 JYt0ZKmUpx5chysAzEXjjN/9+obtQ3TAV3FE+Hv5up7ShE9jcVYiOtDnSohVfhEMv/4Tv
	 rrZ2XNxabRNvmFs7aP8A7h643GmcjJigbV9V8YceOk7XC8RrK2GMTwGzc2S3usenuVyXg
	 GQa2g/2Qqz4JWBEoatW/MYnqe+Q4HcVyJqlgHiYLAsfyIMz+P8QotfI1Bmp+h94aHmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508230;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IdEnCFt3AJw7d1xBSKRtKl+DJIrrQnwK9ChBxuAiDQA=;
	b=UwTM1tpcHIsgNpQ2mNPlbC7F0+MGatl3o8hUVPe83a+tytUYYvH5LpBOn8IE19fbv6AT
	 eZbNx8Up866JumkTnyCig5SSyRyTfaGX+VMScCzJxeJyEGOVP2Ydva2PRnd5ZDneHesU6
	 2RTrvTnBycLg3Qa50uzt9ycbaL7eZ6v9WVnyEkYrt1xU8xwMv9p0BADSHzTYeux+JS3iE
	 DB9TcnEz0vzaT74CesHONYrkJ3+LbzAHNMnWaUSE3c3usPA4bHzveEHuEEIUTIhO0SwQZ
	 w+Fmj7UEINBDgAVxR1XOf6J+k7qmTaislAwMI5BWDW0W1x5YZZykprQF3GRkXkZENyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvkh3Mm+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ATSL7HwN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6ED9606A31F
	for <imx@lists.linux.dev>; Sat,  5 Dec 2026 22:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6ED9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvkh3Mm+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ATSL7HwN
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K6HeY1784574
	for <imx@lists.linux.dev>; Sat, 5 Dec 2026 22:03:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IdEnCFt3AJw7d1xBSKRtKl+DJIrrQnwK9ChBxuAiDQA=; b=hvkh3Mm+r4RFcSOs
	7utJnZJggO+SV2kmooLJPJmS5EH1xlBWAw+tFilHNR2dUiQSbjaxgwN648u6Hsc2
	cpkBImTvJFWxgPdPVK5/gHwWR0JA5b3sbKsyLvwI7JT6Y7qJJivwOxLJVP2AFkzf
	hqJ4pinfgby+cA1Re0ZXVT2aNUlFAbHpp2k872e9wTzL6250XYFj/6pUSONZ1uoz
	DrouKqaodJH23uKdhe9ygy9tifPZ9xE80bUypS5okktehVZL0Nn/ZZ5CfSmvMjYH
	86u5bUUft30ctEzQxL7SOys79d6t8sKTI9dS5r04F3bdwKI13/qKq14B2Q+Piere
	30r6YQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw8a72t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Sat, 05 Dec 2026 22:03:48 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94960131b4eso414619185a.3
        for <imx@lists.linux.dev>; Sat, 05 Dec 2026 14:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796508228; x=1797113028; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IdEnCFt3AJw7d1xBSKRtKl+DJIrrQnwK9ChBxuAiDQA=;
        b=ATSL7HwN58e2+XKRBc1u8x7zeluVJHvbPYxUWPFwA/XVPZRG+YJ6iPfmDy6wGt30q+
         qLW459XEJ2r2HyfkgGsfqpMq62a0uV5AZBzmTmDY01QS+Un5+WHK+0D1VsQ7tO4118+u
         tiTvkreR14w/oJJDMSEBhJkkmvb5YY1QWAj4pSvnNEkVZh2QcGw6dYFdI2buS2JKFeUS
         asz72wOp1II524FxkOkdtUOAdnzGDcxf6TV+ncM1sUx+yRzUM5LXLxMVjTPlU4Z+JLxD
         PZool5fDx+gWTMfwN3+VqS2VZJaMAVSEPkIFn6p0pRf24RGP1YwkRGgc2rpir5OGB9yM
         kaSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508228; x=1797113028;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IdEnCFt3AJw7d1xBSKRtKl+DJIrrQnwK9ChBxuAiDQA=;
        b=M/263Ib9EK6u1tzMUadwBrb60fp8qo2xZIVaAxf/KN11uhvAa2xkzl5o8l5lKap3dp
         DItS38ag6xM01oHvsYSDS+lRuwdhOl4+Q89ouAcEZLQqFlY2gVjDjzAhPVovHPEgVEgg
         YzNDWVY9c5HyCbB0FxA5nP2/X3jWDyFoyieRLS5Bg9qp07z6AXBvQNSazUeanoxnOBPt
         t9JOb3LEKmNNPzhxpKKxqbLnyuRe9DbGSWdTue4MKUFZFcplKscJ5Za2uOZ/xXReCR4F
         Wlk2oRv/3ehNKaZr6cOiL2vTM44ji1tddJdVmFmP2Vbf6v3Fcy8Sor4oR0rzXnEd6NdN
         TYAw==
X-Forwarded-Encrypted: i=1; AL+hErHsf5w9rB+TDbV8++EvdeQOd7fbDuvKZEqHug55pbuNEAoAClMicb7DqSODT5YTfzLYrdM=@lists.linux.dev
X-Gm-Message-State: APuU4Z/GXa4IkGj7DGMBNSll4UYPOKq3heLHHZXzzvqbEOBgp6uXZOKh
	fZUx3tvHhXRNhhibbWOSy8foBrjKRUB+yncm2L/Yaj3+/ZtXlMLtGXY3cWK10Q1hpQSwVMwIdg7
	3LXHo7v6G3oLUyuOk1gru570oZmnKhg7A2qlnibw5UUUycF+VFhKIlJM=
X-Gm-Gg: AZFdTZfv0AmyzZZB4Z7lkkFeVzTWpSuQMVFHt88iBujlL6btjpita2BL0tuuumC/89r
	hZ1nhkn5lxPf8xaGwrOe/abVV27rpdP1Yhmrb8QHur59r5oCEPJW7dLx0ATDYz2unVzmdlEUtRq
	tZrLvSAGE8nk+WWWO1Nf4YdmMsR3CcFRpOH4wiUj6Sqplv+ALndCDXH8b6YLVB3d7b6qQ1ERhhT
	+PB5c73aLHvBm0VmViGYzwUDP8GJOMI6Z9FzJ9pqa7oot4OHK0DgtzBwNQYnzKpKwvb/YcBsiwB
	JmSLqbNMFtB7naDmLavSTB9C0opwuVWQXRckcJH8Y1z8/sEa0OHiNNiViORiVE+4+3HWIXuyz4A
	wSktVSOYeBMYhxc4fjuqQc6nDX3+IsOU7S2/c/j52aZEkq9DdvVRBrS3ikIzSKIvzJMmqKgPT80
	I=
X-Received: by 2002:a05:620a:450f:b0:93f:5445:c661 with SMTP id af79cd13be357-94a82de282emr952381185a.57.1796508227779;
        Sat, 05 Dec 2026 14:03:47 -0800 (PST)
X-Received: by 2002:a05:620a:450f:b0:93f:5445:c661 with SMTP id af79cd13be357-94a82de282emr952379085a.57.1796508227287;
        Sat, 05 Dec 2026 14:03:47 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm289977885e9.0.2026.12.05.14.03.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:03:46 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Dong Aisheng <aisheng.dong@nxp.com>, Shawn Guo <shawnguo@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 0/3] clk: imx: imx8qxp-lpcg: Fix the clock-indices parsing
Date: Sun,  6 Dec 2026 00:03:27 +0200
Message-ID: <179650806957.1763228.5964750472600461124.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261102-imx8qxp-lpcg-duplicate-clock-indices-v1-0-1c3fc3fe727c@oss.qualcomm.com>
References: <20261102-imx8qxp-lpcg-duplicate-clock-indices-v1-0-1c3fc3fe727c@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfX2Yl4IzFut7DB
 mzMEkFnaNTabg6adUt3eercK/kh5f5zdsdlZWGOeSiWeAZ4QmbhTkzfbf2Jl/C+M56gwGsAkzk5
 FLbDYBdpyvV7Xb8tkzKV+kWAtVaFc0I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfX6Kuac1OsHOCE
 pUntaZzD0P/ZLmzYDxf4LmszBXdMDIsHPnbuW+xLoVF8J6ZBA7oT3LEPZ/TWRE0HpsPTcqRuDNY
 S+s7L22l/43eUgi2XcQqV88ZD0zj9VTYSTanya7RK3BiCocasZtMpWjn61urWFboiE6PH8Wa5CQ
 tU7qLvyD6PvSoaLXmmSl6eI6wjozjz18HrfuRUdMuCO0GeEeH200GojX6jqiky5GXSIjvPiRd4a
 O3+0AwO3YSgGUdl6390l2LG4lbNlhNIs6dsvQZn23SBtLE6bxFbFQopD2M+a1T+5v2b8SNasCNP
 Ykj5kibmJxz9+77+Gzu/R4IZich8Y2RoAxIEMSXbJPwV7eehIGZLpgAjM7N/BTSDeBD+AEgvuLZ
 wGdcOZsa2XtRTNvDx99QegJhlH8RxiHMDn8uFZgReGvBHXkUan8OTrxpYPCzNCUpi+xspZea7Qn
 iTQHSjg96Zodfx3a9FQ==
X-Proofpoint-GUID: 8EN88uwWV9WfGUlrxtj5KKqBgKehfAs4
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b148a44 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=tLMlQ72j2-ukZg8GgxgA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 8EN88uwWV9WfGUlrxtj5KKqBgKehfAs4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050087


On Mon, 02 Nov 2026 13:48:48 +0200, Abel Vesa wrote:
> imx_lpcg_parse_clks_from_dt() trusts the clock-indices property of the
> LPCG node. Duplicate entries leak a clock and make the error path
> unregister another one twice, and more entries than an LPCG has clock
> outputs overflow the on-stack arrays the property and the related
> clock names are read into. The first two patches reject both. The last
> one makes a failure to read the parent names return an error code
> instead of the number of clocks.
> 
> [...]

Applied, thanks!

[1/3] clk: imx: imx8qxp-lpcg: Reject duplicate clock indices
      commit: 1c13bef128b6644ab53e08e8b1d8fc5ae38d171d
[2/3] clk: imx: imx8qxp-lpcg: Fix stack overflow with too many clock indices
      commit: 0e8978abd53e82556af0ce52a9ab4df961afb0c8
[3/3] clk: imx: imx8qxp-lpcg: Return an error if the parent names cannot be read
      commit: 6eba3fd48a2e8e488063e43fcabe1ea84fe5a562

Best regards,
-- 

Abel

