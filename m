Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723858;
	b=Oo6AIEVgVN56a7fNMjkE3Tne/QZdnCd1YZZ1hzNm8S+G+8IhTKer2GJDYFDC6eb9Nf+E
	 k9dMltwnFSjO37k0mjJtyO3rnN/h0cBax/DTVRcPyFkynuGIAisHMHfVbqinfv5drsucu
	 4Qeuj9aHgRLOIppG30eO95yfvFVB9a8DOnYD2c9ZIuqLK8X8sGwFp67QFUfJPv7llgSn0
	 TmxG9QWlmlW7TUQMHG/A64k+oPj5b20vhf24SHpTfCXl8SGhPtVZqKyoUVimuKZtDRSXE
	 d0C/uSxo0KT7EtCpJBXrX0V+xOpLCq6HJevetmT4x5FGbrJm3DIB8wF1A3QH0sdftzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723858;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GgIPP2S/f/P/23SqQAJPaZqeskadyoJHXdIW/6CK4zM=;
	b=v1P3qYxJRlWKTpL/91VN6ILHOqe43Lxc0SBztDkA229lYFmIpd7kAmJGGYoTJDAk9eDI
	 4qpoA2Vo21RPxbzv/jXuWBNEA4FQanrfOPJ8TML+yP+xCxS3Fn6mFS/tHRKJr8BtHCnId
	 6FN4UGOsB10G3aAb71yRPxIZwJdgujyUaWHE12SuyHxXzqtqRx49meuE0VThFPoVwuobT
	 25tzUXUM01feSK6g5d0DN0z+TlYsZFZcEOVPrB6rw8UxevOFAepEclIvrEqqHfudSzAam
	 0KnLmn0yav/eM/JkODbx1OMJNsaCaZOPK4kZadQqUB0m6UigMwXdyOOMw6PC89b8U3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HjSajMQ7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CWQUGnaa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E1C606A6A0
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 09:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E1C606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HjSajMQ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CWQUGnaa
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88G3nH226171
	for <imx@lists.linux.dev>; Tue, 8 Dec 2026 09:57:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GgIPP2S/f/P/23SqQAJPaZqeskadyoJHXdIW/6CK4zM=; b=HjSajMQ7WcilPJpv
	W6i0cilquZI41bFVLJWNkHOsppwttiEYl2fPcg2Vvb3pqVMtsY4AYo+9CXUSZ1Bj
	dl11FI8dwtLu5iVkPrt2maLMtdwkbs3417wEjMxa5yZfOeY9DSbRueblo5Eu3GDz
	egO0t6KOYbq8+2Z4NnTEOkiOiPv3KsAnJGsUG8jKC9Emv54QG1H3ix9Ghons5A4q
	1IrT+aXlVedrSlGsyKSsBeJrzG8851t3i6pxE2mY9ZsiT0F2pmuKEINEMnzi4bPO
	mxpj/h1GvwaSENcwM5gAh1aF0yk5yawcCwKLn0MnQJXbt6QGvRsRuV7FurY9JhnC
	Mk10MA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygc3a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Tue, 08 Dec 2026 09:57:37 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f3969a2a7so615963285a.2
        for <imx@lists.linux.dev>; Tue, 08 Dec 2026 01:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796723856; x=1797328656; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GgIPP2S/f/P/23SqQAJPaZqeskadyoJHXdIW/6CK4zM=;
        b=CWQUGnaaJatKVXkgoBY4uXIauCJ7lFytwRjFuFEeLY5UaUVzgrgQdNwZ76WI8eZhAI
         3eIyl+XXiVdnNGDe28OfQ27acuHHBZNdgC9Uy5h2cYFHVvzRTFGzLcojpzj1Da/or/ML
         jxI2C97y99LFwDHSXcat5pinXjUTxW1TgI8qIjszhDHIyUpKk2jN32p85rUirLt6uasW
         Iuu9bziQKAdvpSnurTMVb3zLXt/FZmYL5PV7G78thm2ti5OaB16SRHjB6skuTnThiHp4
         gWQBrPG3/CizX2DFAwvnxOIcaebM3vQxT4+P2khS7TJIj1uYOPW++2+qPLzhFOEtllhl
         D7uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723856; x=1797328656;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GgIPP2S/f/P/23SqQAJPaZqeskadyoJHXdIW/6CK4zM=;
        b=nULjAYm48lvKpMdxolkv8akB4aSbQ5xKJPf6Z4Od6JdiRifsKu9st8paUlUn9LPcNu
         Gc5S2g8Dgyciea6LZtbqfgoPlMawgFxbZKpEkcWd+w9XjbLKRrKZhN2pm7aTQBkc2Q4q
         lVhJmODCsoIwz4UlF9iwNfNkuEkdYdyvCJv6IhGu1wQdenU+QZ/XliNpITOHuc7C/ush
         +wG4LAKkS7RWfOFqa0iAtpmdWjk8g6/68Fxpw8um2J7xEMEsTathHuqz/UwpDCG8f/zX
         +F2e6tu6YLq6BxUcfElBS94BCiAX3Ymmy4QjOvqyh32TgowUBF59sr7ht4VkrgIZCx0S
         DA6A==
X-Forwarded-Encrypted: i=1; AL+hErE3rOW36USjs01i/Cbu6OObPMEXfpb+YLgD7kflnODSzUCsbmqvKfrgsYkTdISROxuWVt4=@lists.linux.dev
X-Gm-Message-State: APuU4Z9B1fhkUJXrhATVpFYfbw5XmWCKYeclvaRXi1LLXb/FdwoktMJX
	wcWX4RxCgmMJIGFv2ZuNvXELTPZiORNHPdcY+sut0ty0AYM0sfBah6Stu2dlh/So8O3st0QhVdR
	bUptCfi9uea4i3xUQ+A1pPxbDp5nxCzGYpF33bTE+9dHFKCti9yL8AjM=
X-Gm-Gg: AZFdTZdU+adQN+ecS0cPX/leFDHUcIL0uR4z4RLLS47TId3kzMKecsV4CWQzhqYcMAR
	pYg1Efe+FtpokUrhfQp/38NH1SXbVwWoMTQWxIcD3T5FAWhzSGLSa0H7xWvMyd6KZKCqPTdCtz/
	TXMbeWuAkuWRk1uB/dQ9dr81/NXny8PNcFuTdhogsAsD+U/VweEL6dSbqi65JsJQfpeX4PhnyeG
	8YaXYuW+fGmaayN3e7aSHJti3fJKfAx4mh6YuiLQLRXa6xJu5UY48oqc9vsMEF9qZsvBHJolvWH
	1EXyvNYOM4gn6KxsQHZGAye4PZ77WRGU7hmNa2pZqHktASVaJl5c+uNd0QYkwkLR4aaWqhVUmjT
	xytdL7yK4N1xZ+FMxJpmWVuLA2s/ViGuM5XhyfXHCsehAXHW/dHbSdY9pN1EzZ230xjyLoKriN9
	hiB/+MQ85CB66pIm2CzDuRgPCiloF0iA5aXxeQZyUyTsTQ4Zv3uH3zwKw1mniZWg==
X-Received: by 2002:a05:620a:4142:b0:949:3c50:135 with SMTP id af79cd13be357-94a82de02bamr2038656985a.38.1796723855950;
        Tue, 08 Dec 2026 01:57:35 -0800 (PST)
X-Received: by 2002:a05:620a:4142:b0:949:3c50:135 with SMTP id af79cd13be357-94a82de02bamr2038655085a.38.1796723855441;
        Tue, 08 Dec 2026 01:57:35 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c30220sm59745255e9.7.2026.12.08.01.57.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:57:34 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: linusw@kernel.org, brgl@kernel.org, frank.li@nxp.com,
        s.hauer@pengutronix.de, Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        kernel@pengutronix.de, festevam@gmail.com, shawn.guo@linaro.org,
        grant.likely@secretlab.ca, arnd@arndb.de, linux-gpio@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] gpio: mxs: Fix potential stale handler on probe failure
Date: Tue,  8 Dec 2026 10:57:32 +0100
Message-ID: <179672384954.39517.14462992817116405907.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202125246.182994-1-202300460064@mail.sdu.edu.cn>
References: <20261202125246.182994-1-202300460064@mail.sdu.edu.cn>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfXyDZ3LbmPfLMW
 E8o1yefD1G36cuAbJbTd8Qw6DQK3sEn3rLTm0+7zr5zk2Cq5kVvMq9WoFtzByLfKbAlIc78ljJ2
 V/Ykw1FajYH78WdQ63aFNVoRj1O10F8IjLmfFQlKWGoQiwvfa0yZkuybivxF0ODb1pH/yOaKMBV
 4tOrK9eqri4c8lsFwrcGkIFqjTaP8msQVt78jGKryPeuAe3eE0Aza+EPbM+04r/r5av99v7xp0k
 YVsKS1xGpF12K2mKmHdCfVY4T4AIGzmNk7YDuHu0u0KhOieVikdRQPkkfm3Ikb0/G7wHlCMoncX
 ohd1Yw1sbewfM7Dakh2Nz3mtZqUXKDyJwzACKMPkdBqmdWNA6Sc8Zwc+ul61dZwrAFZJNjNIIry
 5CUPJbuzi9P5RU20YUkIKQOSZH8GoLZKmQ+kweRW3HFqZZbKJ1uzRNno3KLWhnUAM4DFWV+Vy10
 T4Zqv5WxajhlKUhCVYQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX8mtDy6enuH34
 P5g9gLEpBXu5PK0ownz7gGoD2QONcz4LR6Ds2YYIuZQE31qctqiofS2nyLS/m5HowkwYQbGzev2
 tW22OqIkF9Ec9iCnxzV20soRlgg7Ax8=
X-Proofpoint-GUID: 1Hdv4jLCuHyKZR1jd-ZrPAV5Sd5e-_9I
X-Proofpoint-ORIG-GUID: 1Hdv4jLCuHyKZR1jd-ZrPAV5Sd5e-_9I
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17d491 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Q15vCLe9Tbv3K0dFg_EA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080032


On Wed, 02 Dec 2026 20:52:46 +0800, Tian Xuechen wrote:
> The chained handler is installed before GPIO initialization and
> registration can fail. Those failures release the port without clearing
> the handler, leaving its handler data pointing to freed memory.
> 
> Install the handler after the last fallible initialization step.
> 
> 
> [...]

Applied, thanks!

[1/1] gpio: mxs: Fix potential stale handler on probe failure
      https://git.kernel.org/brgl/c/a128cbe5598c25039597e476aca8d35b067c6601

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
