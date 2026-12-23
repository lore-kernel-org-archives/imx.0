Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023624;
	b=WYWeoh8wicYPnh4axSsWuevhfmEeGCuoLSbdF9MNg1TU31xEGiis6kToDxFFYM+kw39F
	 nuvDG+QUxyRWqkfVgsxDWLxTFZp8+2h5Ry8W/xGYZkIpumhPAKy07SfAXCPXqUNsBMVWH
	 fMA8VNh8mAeDws+hdUHlnrRR00042pcorksKlVwEPF2XApzAmDmgQ3V/PvfeXC61i56sn
	 cozejNUk4daFW63YBXbzocjRVNF5UTLttIVnr9OK3zzvTZGx4YUmJRLAef7qzJDpYhS/h
	 Yp7WKyEp1po6EVP70ro47tlqIlhxgVx6HPSEvHmQ/6RilxAOlP4MwfhdiUbwPZABprQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023624;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1KrdO/AM7JS9Yufi4FdRmnSyv6mgH7p71iFMkJm3iMM=;
	b=nnygjFlHdksvsJcuRj/1f+HSpB3gBEclztB/etlvDR9uCpsZNXIjmHievsdKNXBurXqa
	 o+1fwamu0dq50juQ5IZrCgxgcQI3mzLCL5I8vutDkN0u9JxVb3zdf/81xT/UCmZ89OzVD
	 ibaAvSLSYoaoqWw56bP8N0+0jHjqqujnQoGxz1TZNoZhcGOD0wFxfs6kPDFeV+0TJAhJM
	 Oxsnh0vWIpzG+ejaKQgF+KkQkJdtDzprlCBGAga+pL8Q0WxJ+WQVNKTu0Tn5fPQuErUk9
	 oqzIIzOLburqG2o1PmfmDsd/051o2gkNjtM0lQqyGFAPYtOsn2cowGlJgxoGUFs+YEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UmoqIG++;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HS1yzDdT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C26606A33B
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 11:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C26606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UmoqIG++;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HS1yzDdT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pEEY2160392
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 11:00:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1KrdO/AM7JS9Yufi4FdRmnSyv6mgH7p71iFMkJm3iMM=; b=UmoqIG++NAhrF5JB
	U3HG7yfkFA6QGr+G0ZmbilgseVENGen7yV49/OIevloCjRJULtp9wfJ2o8+XjBaN
	8sWJg/uImHXaRsPPB7fuuc9zXE1zQ3UuglU/HGuRk5DgO+joOskhw16oQiOx+ezi
	qTo6BgbPsLxJskh3vmGPd7gXlzXpRlhwZv9683TezOdnRXueo0NAnXfCYXw3zBd/
	g0MHItEjMhU0i0g2FruAIBTG7vORv3vDElw2v10nYVuyOVnLBhh6L8CU7QsIYiJk
	3WpeDlkoRc+LkmW6syB25qRdal6OnaI9TAzvPL1PwKp580hDgvwU8I7Z+Ln+AShU
	2eyouA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st8qwg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 11:00:23 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbf7ced1a2so77715a91.1
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 03:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798023622; x=1798628422; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1KrdO/AM7JS9Yufi4FdRmnSyv6mgH7p71iFMkJm3iMM=;
        b=HS1yzDdT/dW/5IFa8qpxXq7Pqy2dPOBkYKgEg3xeOy3zzVffG8I86uF04ONv+oseyZ
         oKKcv80Q4p0aGeyqxU2im4sYXNHlSIu6B8XyPQnzar142VTuWNGYafqdkik3rCJhpKlN
         AcmWFMWOhoOlD4M9GYpYaQ3r+h1HCFVRhCo1I+33oLuRROVuFOHJ6YLUiwrtx3EHfGsX
         GZtDV04P2wVf+j2bXd1GdVp9BSgm62VyMw1kz8sA67SkPb3q8gQdUfGdUeMcyVYO9dMC
         pTpZ/3FwXH0I+jky8oMpbwK+Sw+SbE8pFf9x3fVBReuYsbxGnTvVkybcvSk8h4bvccp4
         6pvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023622; x=1798628422;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1KrdO/AM7JS9Yufi4FdRmnSyv6mgH7p71iFMkJm3iMM=;
        b=tZe2IMOtScVDnjRNpdNW0YMH34tcrywzeKnnjjmYqGAiv54WnRZFTUZSQvEctVlpUJ
         Bh8DjGrrZ7+3jQnJw5nrNJI6nW9wDRtu4DG0Va74gxFKMGimBj+KmPXdsCMOtkNGVk0c
         /ER7GKvymUeNmbtBbJMO54AeIG6SRV1EADqp3GkP7WJuHdIX5ZfUlNkK+x0Haqbo3w7d
         aYJw1+dmR60yieTfsVEIUEP1kk05a/ne+bgVqPRo4nSFMJsChgsjB8gvqnR7EZEoDaqy
         1sAY3X1Bga4/moXxP3EwwKJFe8WH7nlrB2CgPx5ImOkC/GBv7WWYB0NghMmT4ftOBBoP
         hzkg==
X-Forwarded-Encrypted: i=1; AL+hErGY9eA0mMPqDNdIInZp2kLKcgQgpt5Qq8/qkv3LtIApU1Y2zGGFHJ26gVTpNuLpAPiUaKo=@lists.linux.dev
X-Gm-Message-State: AB4q+uG6IFmpYDV5mhjGHXJiPe8KUn3QfrF+3FmRuFGjMOSckyWUGA5h
	s+ByiegsbMb47Qyx9spta7He34b6VnzLZ/EZ0gnFRu/LLXTt6IeWX+8xZsKV9PQRKgdezhi3bTu
	pH+Yqd1oJcsstbQi2KBs1n2NHeR9pF1kEe7h3bPdvegFjHZqp+LfP0rs=
X-Gm-Gg: AZFdTZfFv8+Yo77lscPig9FXBCBaO9OUAIRS18zvYoavMAcEPYYGGZdK7nmHpAcr7Mu
	zB+N3Psi73WIY8zUshDY4msaiLXBbDoibFKfepf5tYFTvlGrylMhHH4cMl9NHK3J5w9bnxQe3fM
	fC+nrkdpI1kC5KqxoJoGv5OKppRHg0+unCfrJaUTFbLhy7Q7mzsUClUtYTzU7nyKH7VfY99lbBL
	kg/upFXIurY2b3g+McPHsM00bmSCA70WDz8981dLD5Op41Aa00lcjQUXQ0QDN5ABvW8Kz+GbNJ0
	fL3EvaoFVWP+Ayii5vnJLfP3X6CExjR+/VthS1rbpJ/5IiGmIqKNn+xRpvhM0+d5HsxAG+cgTYg
	z/yAUP64MXLFlpHhA3xEF6h88YFmqPxpGxCUk1+HsitY0/+iE/epNVwT7CuZnl1GmDpNNdG4EpJ
	R9cgq2UyMKCPV2bP8=
X-Received: by 2002:a17:90b:4b8b:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3bbbb0e7e96mr4210831a91.11.1798023620892;
        Wed, 23 Dec 2026 03:00:20 -0800 (PST)
X-Received: by 2002:a17:90b:4b8b:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3bbbb0e7e96mr4210718a91.11.1798023619574;
        Wed, 23 Dec 2026 03:00:19 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm3296897a91.1.2026.12.23.03.00.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:00:19 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:30:03 +0530
Subject: [PATCH v2 1/3] arm64: dts: qcom: monaco-arduino-monza: Fix camera
 GPIO line name for Monza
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-monza_sensor-v2-1-b1abc59269db@oss.qualcomm.com>
References: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
In-Reply-To: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023605; l=1667;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=GHL8H5k+hcB92I0Y0n/3KyBEo+opB21hOPZAXS0/gOk=;
 b=1gH8gMHr7MexQ5CvSWQLwRPg11P8FYkFy+SQFeO/HVI5Sc2f2P+HRGMaoH8QUwNabu8v+WHRg
 c19P3Oy9GX8Dw25yCpwrOjw+lS7E1XXwGZz3Waj01wd9lZTC+9kWB8P
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX7mkz7zU8wmuR
 REEXyBvdNPFvS353wQNDfa7H8bBV/vlK6yov6FVoBUgRPW1Op3piGHBkP5eMzlTuFq1S2KH5v5D
 utXxUIMG+kaWD8BEHtbzgofvNc9FrPo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX8i9Xz9ROixi6
 L/G35iTH5SB3VQamOHF+qu3uLgVXofwIta1scCOmI15ENEfY7rx/mJGQ4lxQfDMqm1jS/sfAtRg
 OP0XM5qy/rREk4eXZybfPLO38LBH/wNJu87OYupizHOG9NgMsYRfqnSIFn2ZAODBgKeK5iEr5pu
 1yiyJSJBjpZYFL/D+lHy34IUCdzViUx47MOfsbCdshz+cimi9n6Wtd469M8nXTrEHVIoiPu/qLS
 Y0yKNdgTqtvbsPPEBbrp1O0I0DdkyKYLtKLGrCIfwX9TyKsBXK07Q618dOTx7pQ1Ze7zi/ldk3m
 8zw/deOOyzH6I0CGrXaJcNW0Gxwsh7/KM6L/6pUx/WNM/XsOnr6koKxn3+/hrCMoFZK2FZ9u7jy
 Z1CfkmHZZrOdsGWHahOQ+zRnCMyAqd7N8ItJ1csOlOLtvYL615CGYpcy0lH/LHJ1KV4cPavKx/Q
 KSj/t2C8xtigDe37m0Q==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2ba9c7 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BkV1-k2FpCErq2zs4woA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: gmBOloEVxOVJsSdIvhhGzF_pwBfIUI0o
X-Proofpoint-GUID: gmBOloEVxOVJsSdIvhhGzF_pwBfIUI0o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230041

Camera 0 reset is wired to TLMM GPIO64 on Monza, but the GPIO line
name table labels GPIO65 as FLAT0_P17_GPIO. Move the line name to
GPIO64 so the debug metadata matches the actual board wiring.

Fixes: ab10953c2678 ("arm64: dts: qcom: monaco-arduino-monza: Add GPIO line names")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-276852@kernel.org/
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 51e536b6839fced4c0281b2d90e751f21e56e0dc..70df8f9e66129574c62ec7060742733898d26ad9 100644
--- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
@@ -639,8 +639,8 @@ &tlmm {
 			  "", "", "MCU_BOOT0", "CYPD_SWCLK", "",
 			  "", "", "FORCE_USB_BOOT", "", "",
 			  "", "", "JMEDIA_SOC_CC0_SDA", "JMEDIA_SOC_CC0_SCL", "JMEDIA_SOC_CC1_SDA",
-			  "JMEDIA_SOC_CC1_SCL", "", "", "MCU_PG12", "",
-			  "FLAT0_P17_GPIO", "", "JMEDIA_SOC_CAM_MCLK0", "JMEDIA_SOC_CAM_MCLK1", "MCU_PG9",
+			  "JMEDIA_SOC_CC1_SCL", "", "", "MCU_PG12", "FLAT0_P17_GPIO",
+			  "", "", "JMEDIA_SOC_CAM_MCLK0", "JMEDIA_SOC_CAM_MCLK1", "MCU_PG9",
 			  "MCU_PA13_SWDIO", "MCU_PA14_SWCLK", "", "JMISC_SOC_GPIO_0", "JMISC_SOC_GPIO_1",
 			  "FLAT1_P17_GPIO", "", "JHAT_P32_PWM0", "MCU_NRST", "USER_BUTTON",
 			  "JHAT_P31_GPIO", "JHAT_P33_GPIO",  "FLAT2_P17_GPIO", "JHAT_P07_GPCLK0", "JHAT_P36_UART_CTS",

-- 
2.34.1

