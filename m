Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508309;
	b=T68iHMHMxuHh8tURrLKyqeH4V+Jb2VfjEmjTBzrD+Gn8amlgs+A1Zr7jELkA7V5JxFus
	 yF1PU26ULpJ2w8kAypTC/VCkt18CBHwNliFqfFmuYgqQhTaETeWa5CW2mh+cXySzriESY
	 vYd5S46vm7XR6s4W1EZgVZIksD9+GKjyOr2/sevxOQdOoHHSetMq1Q3Jn/rjNwle0b0z/
	 PgDr1LomyIKje2bq4bKURCb/onQ2OG8Hc6YNxwAqMOxSKOk3jTOz3UokRyNUi5Ywy66+a
	 5Fby9UJaH75eFageJcdfyeT5FTvV5kYD45mxLjZYetB9z8BxMbftcXd+9gwP5vFK+JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508309;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4DU5h/8yCGontoWpB9dV/XI0oVF0vjb0cFw+zsA5Qn4=;
	b=KZ8oWyEEroJCWMc097WFocUD5CvykNMv3O77/hfH6yUriYM53R07bHvOTHTCJpR9TirR
	 pYlkG5MLuJDwunLzdi0x0oX5kh5HcDJeAifvDV4CwsE1Q0kld2S1bAiaLu57nB/29DJJB
	 QagsHoNla7NgytiPwG9YmFDjt1JVcmKKYuvrw+iezKhNKxmrUMnd2dRJxYMqHmU+u+722
	 FBsFpcwSgBLtfgf+4Y8nfAhtn0I8NVePMlq0kA/nF4b0bwwZxmq2nm1w26AcHIkN4pvgS
	 5GZ7GbqEwEWqd/BU6uFCZ6MNkJ9BAMTuhmFrbTdoGycO1Ydtizcfe+QKy+ULrnxjyFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYScxxBs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TngA17xp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F363B606A322
	for <imx@lists.linux.dev>; Sat,  5 Dec 2026 22:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F363B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYScxxBs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TngA17xp
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K5uJU3616959
	for <imx@lists.linux.dev>; Sat, 5 Dec 2026 22:05:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4DU5h/8yCGontoWpB9dV/XI0oVF0vjb0cFw+zsA5Qn4=; b=XYScxxBs157pT0Cz
	IuYZ4INTKZAF+UeV2W/MoTScFlDcfnz4dBsZWhGSSq75r6M8HdpMvEpUpJ2vP/yI
	3inLXZNFX/9SFRN6+ldl8YFcgPdVz7W8DSGdeVrfpAaRZrdlQGqjUe1ZpBSpAgDI
	EWywbn6wfxx+OTNuvF4AMSFETafZWLd44xbSJa0+aEBz36z5O7oVP7kgfXag1PN4
	E7qYruZb9MvBgzo/j29FCjvh3f3O5L5vKcEIvOdlUH/tehr6iodDzo2fPlTyRE8t
	2HdaxvV1M/Z8+40G06MTHUNMy2FWLIgtrtL3JNfGCB1hQEmpVkPKGSxdMdZtiMLc
	RM/Acw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh27e7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Sat, 05 Dec 2026 22:05:08 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e0b2d9ba4so1798550241.0
        for <imx@lists.linux.dev>; Sat, 05 Dec 2026 14:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796508307; x=1797113107; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4DU5h/8yCGontoWpB9dV/XI0oVF0vjb0cFw+zsA5Qn4=;
        b=TngA17xpeNtO4hFUXLXrUmgMLv8emlyUYx2jI59sBl6QoBbTHj4HjJBfdTvoVC06mr
         Ak0bIH6ysz9rkZ3uc34jmdD58DuhjDcDdzmQUX8W33zeAZP0p1hCMT0d4RKeOuq/Hjni
         coLFDSKj8bIFApQ8EVtUOCUXHUSN95NgkYbAdB5DJG9R6d8sCGJVsBLAc0alX1JLZY4K
         CY5S8saDo9HzCc76amg3bdu/Q5wrymzufyY2SHHAy+jVaa2u0TQAPgq6ZinpaueW8zjM
         4yNUk+Yr+ObIipMm+5fJG6Ir+pxGehpAOV+iofHXpjB2Ze8LZnRKyJr8ReCPltAli10L
         IhzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508307; x=1797113107;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4DU5h/8yCGontoWpB9dV/XI0oVF0vjb0cFw+zsA5Qn4=;
        b=duUnb9j+5bZWjBFQRSNEp8WJ0H8J9ce9k9l25uvSSsi31rOX1o+zBIIxfXBsuqDF1U
         7UPaSLBt6MwsO10yTgkmVFVXltuSu1nwv85QpAbWdkho+BEl1E/x28sZIlUMKSakzfco
         PkXenGealsceOpA1UcYDZoZ9F/bhXJKItzrQoBvc2cE20kegRwihG9ZYFv9/dajwZnbj
         3ya/SYwgN8SzJk1lbKr6TaFFvOwuaoYinD3xv6GG4vGzDqzSwnVOB3zVYcxDvP2KUTJG
         ZRjp/wVQN0vp7UKGDq2FqP1qaM0L6G4nFfCf+QeS2BNDlawZOw/r8FXxAUalRrKndjPB
         v28Q==
X-Forwarded-Encrypted: i=1; AL+hErFBUGoOTjLbnTrQpcNdCpKSOKxwZp0P9MVJZuiYogwH6mBypw8yo1KM1Au9sG6gpch2PW0=@lists.linux.dev
X-Gm-Message-State: AB4q+uFjizmnnaahBsamiYUAsf6P+Fpc2G2VOQe9ZZZ8NaI7fVuYrsjq
	jTzmFaoBF/3qQPjJOt7vVovsRZu+WJSGhwEIeVO0JVfJTnWjSiJUEXwcm+nN59gQ/Gse2o2bg2G
	yfAuH+dxmpqZ6fsU/jzOeu6B6UTIDFJNVF8ga+Mx9UOu/PhMz69PynR0=
X-Gm-Gg: AZFdTZevJOIwFOYLxqXsrmBwxFE87WpGoL8o6VRBZCjg7ErxOh6WNFFaLRoEdhrWXZr
	P6BO0nch7yOZOk28rcMQgjBghpb6pyEew5Ea7TRoFlFzMd5jusX26W85JF8t2/ZZ0m4i/RSHKYm
	ySgE9BV3EEg3vzE1g9znKPQfvusqIM8iRrMKive3d01QPDreXfogUqr3/3ASHkJ5e9tNL15zcGU
	/N6hx1/SR6aa9PQlmOiX17abtgMVKxpnqf22qJHbb1KJJAXvFT/tHZlpYKwbvCnXLFwz4HwayGu
	DYwIrSiouP74zjzHlqUIb7KbxnQ3UZirDlDK4Dw8O1xLMWfHYG9QYUkbxCbz1qKVqR2ohryc/Ut
	Ct3Syaenqlhu1BEZEEjkg1BoABuOPrDORY+cCpXw7CA8Zo0dNYztWisUTKrjfrLBr7CuPw2XXCE
	8=
X-Received: by 2002:a05:6102:5121:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db10b17be9mr140265137.37.1796508307088;
        Sat, 05 Dec 2026 14:05:07 -0800 (PST)
X-Received: by 2002:a05:6102:5121:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db10b17be9mr140220137.37.1796508306453;
        Sat, 05 Dec 2026 14:05:06 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426821asm12998462f8f.45.2026.12.05.14.05.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:05:05 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: abelvesa@kernel.org, peng.fan@nxp.com, sboyd@kernel.org,
        bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, Frank.Li@nxp.com,
        s.hauer@pengutronix.de, daniel.baluta@nxp.com,
        Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: kernel@pengutronix.de, festevam@gmail.com, linux-clk@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Florin Pavelescu <florin.pavelescu@nxp.com>
Subject: Re: [PATCH v3] clk: imx: pll14xx: Fix potential integer overflow
Date: Sun,  6 Dec 2026 00:04:59 +0200
Message-ID: <179650806958.1763228.5699169277632432327.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261109134032.139050-1-stefan.ghetu@nxp.com>
References: <20261109134032.139050-1-stefan.ghetu@nxp.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfX6aEbV6/b4i73
 YMCAV/F4+9flk+FW4kqYnXY3P2fUq+DlYwBfhus5kmkjt+Des/MdBX5wFZHceLIfNwKnw5gukc3
 iJkA7NmP6Ida+Eb6eVhKI+Xg4KFN9WxgCEeS0m7Mw0SguJB/k0mZPaiJe/RRa00O74QWkJYUXKF
 iY5JwQdXl9vrJT51MEW8xDGoiqKbYZaNkYHrWo1AoH1Er0SsHl9ULhnXzZpnfPhsT84VyfwlYEY
 Pk001fzSaElVnNzC3kHSE0/YzFHeV1RlCiJsBpGV94eKOvuEKI8PGgeVPkqamrZt/3i7UAB3qEl
 l7dwCkljNIVpbMu42odaJ6ZAK4dkeFv3hG6kZRizrny/u4sImEANyYzZf72yhmWalxrFFrvzWRL
 VZxgHyKNaZ/HDAAs99OKVJw2YtEUUsc4EHbwaEqKUVCM81Osm66txHALYtP7sLyA+N8yDalGLR5
 ToPvDR6rhqJpWn+WWMA==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b148a94 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=bNxPa79DB6-aC-XuIkIA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: IPqkrvtqu8pkipaxwHEd9XMONPm7g8IS
X-Proofpoint-GUID: IPqkrvtqu8pkipaxwHEd9XMONPm7g8IS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfX1jSfYjp31yHp
 6sRaU5qKadEJ4NU5ZPIcKsyNuEchbh+pfa4JpWsqGuExHiAwpMT6Jucw1MULpIujzac4JH9b/TQ
 GKfzpPjja4fP3cgod4A6OgKWlOywrsg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050087


On Mon, 9 Nov 2026 15:40:32 +0200, Stefan Ghetu wrote:
> Cast to u64, so that multiplications and additions will be done
> in 64-bit arithmetic and the possibility of integer overflow is eliminated.
> 
> To silence the Coverity warning.
> 
> 

Applied, thanks!

[1/1] clk: imx: pll14xx: Fix potential integer overflow
      commit: 79114a37ce4751d295d30d04121474fe36f019d7

Best regards,
-- 

Abel

