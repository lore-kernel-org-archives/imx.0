Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033321;
	b=jbVxy2gQorSxlTtAPiLVUFXYhpZKtiVPNKcIh0UB7ZjWLy7aNtxvXtN/Iz8xQ7EoxKTC
	 BwJydxA1cY8jK5J9+6jGKDWGTLRRkOFHdYCXt4BNNRb8AAkAKOE5G958PLCzIBDyIfcmH
	 olt2S1cxKXZuJ9TJq6gGCMd3n4UAXtw4ufDfY8ic6+8wk9Vanq19sxND1UVX/ouxTjSsX
	 QsB+f9JFxb0k+n9YmyN356Ngx6gTQynnFnV1I+NigvJY4SWn1CYcfQbKV+lNqOwRQV5D3
	 qqOpyDo5KgqkL3MkrcS7ldOqeibwVWEZBiVPFzD29cmSdZSBQDJqdJUBsNwx4Hy91ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033321;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UJQkgxW6qPKQ6+oD5gxUMX1xknUuR9INTprI54/E6sk=;
	b=MGS2O95O7OTNgV87nAk3E1ohz5+xU789uZc0CHuyoleJE8g1/m9u1zR2JuxgJEQeh5C0
	 newJptH3Rmp5rwGxzR8GopuGHFT6QwG928sdmv6hoCQVi5cQkssTDrCy1J9chUeW1JzbQ
	 vVh0QpL9nwSVk1Mo0szKZMkaEt/Oy02dvT3kM0lONdyOaEfnybUEgwyHLIYsHkaNo8X3h
	 N4POzPUz89yADFTIV8XBTz3HBtfpmlLbRaELzhgTb/f1KvxVX8gSB6YdCf+UFsS0AIGC2
	 KhTR6bjZpBRB3/qkfHgmWZwfcADWY0EfKv8Aih38iCtwi2/J5UZ2WDhtqHPWjl3El7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LhSmb1aF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fyWDJqX4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F43606A32C
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 10:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F43606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LhSmb1aF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fyWDJqX4
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3jdX1431405
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 10:08:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UJQkgxW6qPKQ6+oD5gxUMX1xknUuR9INTprI54/E6sk=; b=LhSmb1aFlCnFs0vu
	iHm+bHoNM6xYePEMwPTDogYO0s7KdVJqukfh6aKgl6yEob13+PiHBlTG0ExEVHAa
	cEOiQBT5EGIr8ZfRW3hlgyooGWO6MO61SlRIxbrt0L6n7kRuqMkNoPM6zJtyMo2n
	eMhR3M2uHI0Sol0nH0kB4EGf4X7fgU9604+C09gxmAMnIBWAfgemOoFhQA0yOIr2
	kbS8v71CF7Mwjiiu7FWN1eeuoFD5sjnFBr35K5+nQcFgoXgRQ1WGErSw8FXolJy6
	nxnSqDA1KMYNHGpbs7JsBkrKaaIg/HAekJSNMbwIBduLUhg/TDJkCbMhmdr5hRsV
	/pKW5g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dr0je-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 10:08:40 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f3969a2a7so1419890685a.2
        for <imx@lists.linux.dev>; Mon, 30 Nov 2026 02:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796033319; x=1796638119; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UJQkgxW6qPKQ6+oD5gxUMX1xknUuR9INTprI54/E6sk=;
        b=fyWDJqX480NQgSrdCleJUwjKBll3odXdkGxSSDVXGNx/Cpm+JRGvB4b3uNly97jpHD
         DLQR99hTRkM+H7VN6VMujQ4Uj7DOmYBuWq7iQJeCV2Awpfs2P4SO6cH3gjsYGssOw/WS
         U9a3gxLhqHmDCtKQPam6Gs2PPH4iY7PS66LJ6+4OVmetEde2bxhnCC/wKAObHRYOtOdS
         mAtYwClbdFYH7GEd3nr3xP0dJNXarZf86iBXsV7916UBjS3rpoatgYMFxQcrXLFssCa6
         EZCnFrMMZ7zBcCdgcIYY1s2p/ZITfARsHFeHXTagkK740oKMB3NscakMlqrFNJG/YIzH
         Tq6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033319; x=1796638119;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UJQkgxW6qPKQ6+oD5gxUMX1xknUuR9INTprI54/E6sk=;
        b=s0T242+tsSYW0BBhmCiDNz0mNXW8mI2WLxmTzSjr6c5tIj2OSOLF6KaFIi/BKmfs9U
         GLlslz9Bo6LAj0y1k8jExrc4HH9UyX72KfhNJNIROcrX8op9GP3YVTYYBdY5NeUV1GGM
         1hBYO6O7J9Gbe7H0l/NRuUn5l0n93XsQGzX+ihr9LIzzlQ1IUih71QrhWd8NKUVrBEbx
         M+mpypuNrDWyhlbmUepYK7DH3UgYEwPA/knN4HjUE+t2CUfXqEcAQQ3zBuSIH93Gy+N3
         8qQhA9C9+88o3XHcg4QZi7V7P83/NvuH6BdrJHoLANgVkETL8Yv17BU3TGoH5pI6ik3L
         BdOA==
X-Forwarded-Encrypted: i=1; AL+hErFFA7UN1qzOEQQCoH+HGCvFtkA29ZZ1lcg3V5bmHLRJ9WfoqvuOQhTLbyTB2Obxd7hcpYU=@lists.linux.dev
X-Gm-Message-State: APuU4Z8xzzSxz+HA7i1doD2QFwTMtEAK2aXhw/G4CNoPOGoB5iJ64Kiv
	8uJbFqI1gNuxwXdrgRbmQUS03wHvVOC0mcVfDoNHiMRHSVBoL4b2Is1mnT+UCPlaX+psk+ZlilI
	EUdPp2A8/fMILh7MYaA6jRdWDBEC5PU6QKi0pb+f95mGLTxqJwKwb3cNUrV0xtLk=
X-Gm-Gg: AZFdTZdyADNshdroSzWMXKjqLwkBilZX78fUYyKJE+I/5XcHdzchjRyzxgmI/8NQvia
	453WibxK9SfrISfIr4qpJgrS8riSaeyRjVukZPueBZ3JV6VW/vmoqrkEFiGQ7qGYBG8VnO3eJAM
	NmbOFUPCJ2ZAOqBrDWvgbnmH2eaKj4k/FV0d8oq9USZOS4WW+wI/gmA/i9QANkUu3fZ3KywEENT
	/3Rz2Itz8UsWxvbcT3Jk3+47WB9hPQ3YY0/NMjnbtYsZUClvdMN/m3XajYNsx5JnoyDKxLFh8Ps
	xsYK0zWBHQukZ2EPJ5Jr59IKUcSmJkCvKJAsOGU3xVUJylor+BzBPt6Xjv9NfwHYg/udJ7VPOdL
	VkCgEAr7/nMF/KaotSv/bauZtuNeBpyC6ll5WWqApo2Io1+u8sA+4OtZgvmkaMZtJokkTFp0wO2
	lYF8BfckgYt6MFKLFjfjtIWoDa6w558GiwZEcjgDShgYzT+7cWmlyruTXIXbdNgg==
X-Received: by 2002:a05:620a:8398:b0:93f:22f4:f0cb with SMTP id af79cd13be357-949bab1dae7mr6196481085a.43.1796033319042;
        Mon, 30 Nov 2026 02:08:39 -0800 (PST)
X-Received: by 2002:a05:620a:8398:b0:93f:22f4:f0cb with SMTP id af79cd13be357-949bab1dae7mr6196477685a.43.1796033318643;
        Mon, 30 Nov 2026 02:08:38 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm72877542f8f.14.2026.11.30.02.08.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:08:37 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: linusw@kernel.org, brgl@kernel.org, Frank.Li@nxp.com,
        s.hauer@pengutronix.de, anson.huang@nxp.com,
        Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        kernel@pengutronix.de, festevam@gmail.com, linux-gpio@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] gpio: mxc: Register syscore callbacks after the platform driver
Date: Mon, 30 Nov 2026 11:08:36 +0100
Message-ID: <179603331233.17865.13065760526555563090.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127113331.390479-1-202300460064@mail.sdu.edu.cn>
References: <20261127113331.390479-1-202300460064@mail.sdu.edu.cn>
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
X-Proofpoint-ORIG-GUID: esaj87566zYJC8B4jZc5HUgkPX_IS_wU
X-Proofpoint-GUID: esaj87566zYJC8B4jZc5HUgkPX_IS_wU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX6ZMmpBmCpS4F
 /DVMZNXbhiD5/rWPk2KwCDk9dTs/+WvANqx3cZ6h1XO+vqAFy1GO0Kqjd5cbFMzI5QhNt5/hhyQ
 OhRvnZt6Qlf8oLgjHxgWhECuk96QksR2PLf+U1neG+QOhVroIOEvIuGnn4txe6+dHG/RKY8I/3v
 YEXZHeN0nLSGD0hOVUWsYsfz1YME2HDKqElXZ6SwBGEi6pVshvEjq7gy4TIIdx/4qlvVtyYuhGU
 22mpAN3RXWeKXEp6nOpH6y8ntmOPJ9lWUCLX6bIwd+cFSX3btBQyyU791RuouH1sBVVQXozK/G8
 E29oHnkHwcf6QtQrxrfNBbKguYdnKjRGiqK5gyRXdp+qJSZpWZM0zG9AMzbT89wQOXdUpmSNOlb
 T2XXVAFwe/TSQQkywjxh4+NCsssVgGpeH8WUBR+ZXmd4zYT0a4DXlDVeYjO2t8ODRbvvdAUmgrd
 kKonVVldjwzlOv1Sx6A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX73AA2SzyEdm8
 B4uiXKPr5lvDdXtxrrsR6OcG8C0YQlOnafgXjL7/JEB+AP9sugq88cYg22Dp2l3CYfLKk1NVSY4
 p4JvSIHxEyWZ846U+sbW+Kx+0EvbIlM=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d4b28 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=jWtIVrMFbp5EBqwyaxIA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039


On Fri, 27 Nov 2026 19:33:31 +0800, Tian Xuechen wrote:
> If platform driver registration fails, module initialization returns an
> error with the syscore callbacks still registered. Register the
> callbacks only after the driver has been registered successfully.
> 
> This issue was found by our static analysis tool under development.
> 
> 
> [...]

Applied, thanks!

[1/1] gpio: mxc: Register syscore callbacks after the platform driver
      https://git.kernel.org/brgl/c/409a09dd6990f2b97871045a86b2f0cf2ea29b7b

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
