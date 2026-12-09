Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840440;
	b=0O7XBDadwsWP7A3alFea2lSFN/7vLeQNizuKBBqZUAVeFW3oRFA+veIXBhaw0seZWoQ0
	 WqLJaz516edSPFL4ZGGgeTopvmfmnLAG7qifYcNxapLisAWmgE2IQ+vXaf3Ihyci4isHb
	 JS5o0q9eIzESIHhugeoykTveW3KrkA5SrU6gNpp8SeK9D7iymrck2Q9yGrS0FduRjNRWg
	 v0mkGGwIJz8g+wWTyF0re1bOCckgvDCt4GM+tMyn4nVmtxtDJoew9WM9MIr5+OdhnfY5X
	 vzP3nTI5UmOkVXDPWY+Djr7BkZD4f2wQb1BSWOwvb2ueGbeLfgj8bSJTmhlKDd3+LXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2zJOL2rQc/C8+r1gp1HehvgJOzBG+kFMQJQoc3P9fmk=;
	b=r5RzugP9ZhuFwgnRM8WTyM6BwvSZyYY7SB+DgGJwXJJcxVjTM2GMGX57tiHryoc4wTXO
	 uzPtkjK+vvl8TRl/rktda5fFqxQV0ZyYwjnTtx27TYhUXOJkGrhqrERQb8O3oAduNmAuJ
	 S73XnjAqsxOY9CbbBzuau4jV5kHAhRxs/RKA/7WqHrUHQu/B/noh/Sfe5Scs9gXysmCxj
	 sWiTHNBrT7Y9bsESYM3dD0JlFwEw4EE2vRrClM78Ij19iTgRYTXSo13bxPdsDWb7MYbZQ
	 MBuEGQqZBuI3QonBo+0S2YbQt93S+/jQP3WtFWsPBM8+ykHmXU1qSjKdJltHKv/EpfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M6+FyZ79;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FBFOcgGA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9204A606A323
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 18:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9204A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M6+FyZ79;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FBFOcgGA
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H5r0d2749078
	for <imx@lists.linux.dev>; Wed, 9 Dec 2026 18:20:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2zJOL2rQc/C8+r1gp1HehvgJ
	OzBG+kFMQJQoc3P9fmk=; b=M6+FyZ790NWVY0TEyu3d6NR+KnwXt0ahyl1HwyG8
	wvikxHWjXmBFe4BUUn0serbXpec/rxLNEnvb/TY18gKZyqwVgsxbqfcZx7Bzunvp
	H2w4aFXLRox9Olbg4IHL1+YWT2LjsK5OI9v3VrO7JYtIO1jCH2R254s79kUGIrrw
	CH+ur+B1hjmMeL9nnul78Y3Q+CIMtY2Ej/GxoN2qFAb82iRkh0DjPhmlmM0BYTnp
	Z8jYa+qKjsU983nvEqYDE5mWRvtpbw7ks/TdI1qfVCl7VYeC6kM02aNDE90xKP4s
	qDS8ZlX9O9hEDp+efd+4oG7BxNsMNH8T7ng/uKgL3b01Sw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3b8fqm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Wed, 09 Dec 2026 18:20:38 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55daa76673aso28197921cf.3
        for <imx@lists.linux.dev>; Wed, 09 Dec 2026 10:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796840438; x=1797445238; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2zJOL2rQc/C8+r1gp1HehvgJOzBG+kFMQJQoc3P9fmk=;
        b=FBFOcgGAdUjGtBJihLX+aQpj1UhIQ9JDfenFlHMHiUcR1E1pa3aP2yKpYAuXasqW5E
         nxf1/C/Uzs21cwxyOGADWIVn6XJx6JGWxXRHSAu3l66b4sFH9UkbBjJVj675GN8Moz0G
         KicQeU6kDnYt8Hsi4UdYcr1smV4Hu6uA/iunZmoHink2Hae/Wl+Q/ASnOPBzxXqtlDku
         3DykhaorjUxFaxGbowzxtnGOaW6n8rpE6X+lmERKrg3IJ772bctahd82RhUuIdQNXo+D
         NV8sW/1ogwZd+n7WRqKDSSKyej5/bBx4OfzQrnx2tQqd6D26BWMDkm49YfffMH00fEUF
         TJ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840438; x=1797445238;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2zJOL2rQc/C8+r1gp1HehvgJOzBG+kFMQJQoc3P9fmk=;
        b=yf+7fV+Gkj9Wm4BhQF4M3DI1DhT04RR059JajTTF5JtBRsmwQQWE5hZv3Ps95q9v0v
         ZFEh6S/4Hw+Tb8lm5qjRGTq6G74rm2H3m640jElwRpmdXshAjm6XCRgkRfhF7ojZXICC
         s2Feh7nyb5KJ23iR0cWka4Bud5PWtFD24VnqcwsZBw/9ohM0HxMS4ty3aN5fype62ALK
         sr41CUSjeo0mlbK1gh1iatxLKU/+4VFnxGUuPyzHFDbIK37g0/onTrlcG+/cyDXaOFUh
         40sBLEpdlfRvgnF9f71WORW2XXqkngeF3HSnXoRzN3BBxVH+czsDOvrJBMjVoOzbNCaQ
         t5KA==
X-Forwarded-Encrypted: i=1; AL+hErEM4UU8JaLo5/VpvlCBpaNepLG89dMhv7V5R+DyjTuXw5Q7dVPPVCkzFHMeJdetK5r+0TA=@lists.linux.dev
X-Gm-Message-State: APuU4Z/KFR/YDwTCCiogCeqgyZkoZUDkE1pKmLqpXB9B52xS9aSCHHga
	P47m4s2Jd5IcX11gxJrEkW2Ek19JAUQfk8VcT6qDwd6mL30NfA0FjA1Eb9BFkDE503UD6LfwowP
	c7sHhm1NTmS00gGrQe0ybhTfEfYukefbbuFBkrj3ae1gST9bB4rWQSFk=
X-Gm-Gg: AZFdTZfwNtxtA2ZBo/3m2dsIjj2usgxq/ZhAQ9HYckoczNj7zB9x0CcQUWSfHjaggIa
	m+N3iSHTbTisNqFxDcfmJyoa57ESqpj7UNIf3bnwaX0BWk3JKMDwlxWRxex2MMyZeed/1qsFvbD
	wNQPzyl5e1aF/lN60kUccJkg3bsi3Z6HvwGHrvpDYA2EWqxVU7OLDfAuluX2mSR0dOehFT+fEC+
	2jMi8cWIzQL/GDsn8UcKZ70uYijpmBlbYUOc3hUcyBz00QtxEJhVVEoLe/AK3gCGvYwa0CTGbdS
	16KIP4k0zP/CHHA0z4h1sm4+IuzW7Texo++15h/sOHMkz1sOYRhj98gth4u8gXtgR060OI0b+0f
	FgRN9c1Fd696c8nKkz2u+2LLAGMNlQIw6p4uacBwrVdn/lWQdPSbG+IoRnAvQJvOnZmwi
X-Received: by 2002:a05:622a:5a1b:b0:537:a19c:6e5f with SMTP id d75a77b69052e-55e7da4ddabmr49796391cf.28.1796840437620;
        Wed, 09 Dec 2026 10:20:37 -0800 (PST)
X-Received: by 2002:a05:622a:5a1b:b0:537:a19c:6e5f with SMTP id d75a77b69052e-55e7da4ddabmr49795521cf.28.1796840437026;
        Wed, 09 Dec 2026 10:20:37 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a019dfdsm4725445e9.8.2026.12.09.10.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:20:36 -0800 (PST)
Date: Wed, 9 Dec 2026 19:20:34 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, Anson Huang <Anson.Huang@nxp.com>,
        linux-pm@vger.kernel.org, imx@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] thermal/drivers/imx8mm: Keep the clock on until the
 zones are unregistered
Message-ID: <axmb8kAjxZyZnas4@mai.linaro.org>
References: <20261129-s2p-d97-v1-1-c47a189e6e64@mbzuai.ac.ae>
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
In-Reply-To: <20261129-s2p-d97-v1-1-c47a189e6e64@mbzuai.ac.ae>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2OSBTYWx0ZWRfXxWK3TLA0S9no
 rkudUfURHr80GaY4CbDy7Le1eM1sYlHvFaP3CXJ2mXatJW7bJ0Js27BWkxqB/RvE3l9ItyiGezv
 5392bUz+opLmpCcfnFAvFJbIfFBDb4k=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b199bf6 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=2dsKMHFgGmlpokZS:21 a=xqWC_Br6kY4A:10
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=Wbf5JI4BniaHpRA3yckA:9 a=CjuIK1q_8ugA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: njKndaW8xUotYiu4YPBlM5YvahC_y4Ec
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2OSBTYWx0ZWRfX+cqrWQGcTJM4
 lGUruwQdcOh6SOiXCCoUsGdbk6v8h4emRU/AlFCqwWuI81LdbE4ufrKor12tXAdOpNRgFYThf4H
 ceBhv2zcM/yNaDjt5miM1cb43JM3bCWzhGQU6BHaBU1Onx2UU6ktpziHbqvsoVttM9CVydvEHap
 wtUtw01CuYC0VeeAiG9OHv3+dQOj3GsVweEMxjHn927cWE/1CZM5A5UtUr+ytLpjNNows4nugCt
 3c8MrTwEV7F2at3T2VlxSlJaxTDGYZhCE/YbRVAfZEMb+5nWIRC8eebYBJ42sz7BBSI8hlCtjRH
 UF6onWotYErcqAf0vtBcReloQm+PSeAToKqGCRaFciqbeEfPgPTZGMnPXCtwtWMOP9gUdvz5T5o
 LwySed4RSSFhWS1TPt+7/vUvmteJypGSU1SmCVHOjGhv7KlX722nKC2fLq3IH1/wA0xU2mQYOo5
 mRQGVdYHuycdK0KYvgQ==
X-Proofpoint-ORIG-GUID: njKndaW8xUotYiu4YPBlM5YvahC_y4Ec
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090069

On Sun, Nov 29, 2026 at 11:31:13AM +0400, Arina Kharlamova wrote:
> The thermal zones are registered with devm_thermal_of_zone_register(),
> but the TMU clock is enabled by hand and disabled in remove(). devres
> unregisters the zones only after remove() has returned, so in that
> window the polling work or a sysfs read of the temperature can still
> call tmu_get_temp() and read TRITSR with the clock gated. The same
> happens on the probe error path after the zones are registered.
> 
> Get the clock with devm_clk_get_enabled(). It is acquired before the
> zones, so devres disables it after they are gone, and the manual
> disables in remove() and on the error path can go.
> 
> Fixes: 5eed800a6811 ("thermal: imx8mm: Add support for i.MX8MM thermal monitoring unit")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
> Found by checks derived from the spec2patch kernel API specifications,
> with the help of an AI coding assistant (Claude); I reviewed the
> analysis and the fix.
> ---

Applied, thanks
