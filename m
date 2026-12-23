Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023632;
	b=KfTl8oxSO5x+KM9GPb0ZhbYSKruElEfU1L8Zw3dbQPvpa/Zk4IrZ8/wyApRYkSw3ujVy
	 mTD+ahR4SkcTOGoiKo5/scvEkGslmIINa1fHxqZPo8LyAd/RJFf9PW0sfQBN1e2vDJt0E
	 FJqGBhEnQsVg+FTQVFQ6lzaDDZb1g00HbXFGLA1WPkCfrlsNQDI7vAXjIbDgKGJh7O9dL
	 EDuuGigctaJe4D+JIvhQGlZCwTzMnHjtJPqijsmp/eTF3OJdmbZh2tqeUvbVP8+BD9BhY
	 uhpgjq5sYDlz7nKYqFzDMcB3Ng7aYskmFE8137JD9uFdPdj6XKdA3H9C0DF6Kvasqvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023632;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PvLyza/ZiSP+IjZ3bQCsh+QlcQnrCvy/kTI691CieSE=;
	b=R3T3xfykj71azywQjWAhza43XkP39FFhvXWJrSQVPo0uMOGoVe251EbZ7Cqr/NYmA7D0
	 y13WM2jQYlJWuOQqhjUu3HpJyZX725NG2uyNlXNRFp6tiAqglSAylKOg215yVg//9xERQ
	 70owgL6oBoRwcc/gJaDY7p2ZHDIJQg/1LgZarRp2zq0/Pn5EZrhdrip/BMtjumfTvL5JQ
	 C8pPFCl5HtOklfewOLiewiVlhM/Q9IJcnpsTharNklqE1PiHum7z0fhPZAXW/GIUeE8sY
	 K3mGmpBrT92tL2Pun+1aKyShGZ+OAdQNFNgwS+YKFGtfQKeqJjt3HEy7K3/NO++Cu/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RQ3e8BUk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BsbcRy1z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 563C7606A684
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 11:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 563C7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RQ3e8BUk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BsbcRy1z
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pHNL1864209
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 11:00:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PvLyza/ZiSP+IjZ3bQCsh+QlcQnrCvy/kTI691CieSE=; b=RQ3e8BUkM8QmuQut
	spzOT50HVXVs6oaxD9wp4D5yqT+hiDu53Ycne+U0F8equCD+l8tHvSevOYt3xYtc
	vUPLn4zkYW6sAvQvE9/K0CseMYk5vN7UG6WkJYQ2sUxvmFcrhMr6bTq9xMz/Sd6t
	EhaaIhODTPmlX2jSiaG22hLbx+WXOPsMXLYyF8fLozA4+ZuSG4OLlTVNjED2dBfs
	zsQ1gqx9Pza/35HgZCMmh45Nu6xW4MsfwJPvrthtNdoxbkNORaAKtCjijeRPQwru
	nP/zhwaP84CjQ/Lln11LxU9oSj/QsDwkHTGtpczfMvMEdn1LcxjU9/C51MOmMS6+
	GiP1xg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bganrf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 11:00:30 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so1245307a12.1
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 03:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798023630; x=1798628430; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PvLyza/ZiSP+IjZ3bQCsh+QlcQnrCvy/kTI691CieSE=;
        b=BsbcRy1zZLSOLQzjnYnhCBY/+dC27GcTxJj6DRk/RJIlOV61FMCfKzgUUVXybVuefM
         9pSk3lfburemflMczNkXXJwYP4fXYsFA1xWgp0yM539iZD93Aa06MZR/pgngmbF1TX24
         e8zdc3jzyDEIqWLVWctiBJD41/jlH/n4UqFFPR7yYCBKOGNk6aTpiTZ70/LH4BiLMJHd
         YGMcMWRnHROWIMIjUuYIvXUmwlM253W/8U/ZzHfyXt/OaEd87CzSK9zcOjp332cYdxSv
         H9CceMx0W5/43VdApwDO4YQMtPLc9cDGPOrpV83rA2uT5X0LJm/3Zc/IxDE01sLfJeIe
         2XHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023630; x=1798628430;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PvLyza/ZiSP+IjZ3bQCsh+QlcQnrCvy/kTI691CieSE=;
        b=adGKQpMf/JkSpErSBo0mcL++j+b+DKBKgHjKZ9dten5Rm1aHG36hMnAR6X3coLkhRU
         9b9aQuSW/hIwCmGBOD8DP8iKC/Crc1I8BTdTC1XT7OeF64L6RfiVf/G8XnQ5ggflsNuU
         aC284+vqXzvwPVA/cE7cVvQs64Yjf0xboUU8F+b5d47F/ytEcV3W9XbV6mya/XyjcwOY
         idWHOxRZ8/KVQq4D4PpldtlwyFXhKZa03E5zv1UYVJcT+O9JO46WRBw7t3BokTAaBxGA
         p2QXvEZ2g5hG1FKs7g4GRMbEcg35csvbuIUCpikkVQrTjO1fe3GS875cXdvOLM1YYdU3
         hwqg==
X-Forwarded-Encrypted: i=1; AL+hErHUb7A5ZIjV96FdBsAfSxHO6fCMCtFNsVaJnlkC/vuufZof6xtbn97ZZZp/bn1hVzYX/EY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHQmNGZyq7thQpfuoS6/ywfYYL6GfhH5hlelW7+gVdS0Um+nt2X
	6Ceqln0TYXWWe4gboF4eSeHMvWWnpXq06iyyykoe/gC9L76NFgeESNyUXwgOgk8mbfSKbP+qrAy
	uxDzBvOl/S2yGCJzJ5/miW/6U7aMatD9Y6OM8H4A+pkQvnGxhZ+T49OI=
X-Gm-Gg: AZFdTZcFvApVTJ8008cwy22QVs96r7KFV0VXOIGCM49sDHYHhFP/aGbvFpt5CNLSXwI
	uxPIm7/47167Zo/ktG3VYSnRom0mcDMg3aYx+tukQM77V4LqM0JL843NoGBNRnYmgX5H4WIvmqs
	mrjF9xmP9XSeJFwEHRaiL0tGEGg0HdOBIsJKxPzjalEwBk5DVdhfaS6UHsMAnVOfqXFR+qkwEJz
	jxeG7r718JvhWkz6GI5UVEf5A1cdmgC5+BHsFFHWi4SDqWQKnAwoWvYH2hnwMeye+hw6NEWsv3q
	sPa67LRsgKpLWgoh5Na13eVA3kfjpwLPOyuRFUuxU6htM+YASWXcKx7vmgP54OGoeJ+//1/uqLa
	bcAaHKNknxMSPie7ikGLRYG3EjjnFr1NYEzBEf9WsgSpjS1SK6k04qNbHIxSGrgKRQmXu+XItQe
	qO6I4OEiv+mACujsU=
X-Received: by 2002:a17:90b:268a:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3bbbb7c6913mr4730490a91.62.1798023627551;
        Wed, 23 Dec 2026 03:00:27 -0800 (PST)
X-Received: by 2002:a17:90b:268a:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3bbbb7c6913mr4730445a91.62.1798023626761;
        Wed, 23 Dec 2026 03:00:26 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm3296897a91.1.2026.12.23.03.00.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:00:26 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:30:04 +0530
Subject: [PATCH v2 2/3] arm64: dts: qcom: monaco-arduino-monza: Add camera
 reset pinctrl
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
Message-Id: <20261223-monza_sensor-v2-2-b1abc59269db@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023605; l=1557;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=a1cp8dwXc4aQuVQkH9jR5AAqHV3DEtVG2DRZbT6vaYo=;
 b=O5vsTVZ4Ek2i4ZY2HsUVXmc5wNlp5dhXXGwfyTm2zOJybL1BFTgABPLBOw08RihMRHmSJmuz0
 J/bg//NZDGFDWH8ObKlddBcWFshl2AwYF50/s0D01xS3QDG9fJYyenl
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-ORIG-GUID: h58BUlVU8QYz3Q5TSarVY5a6_IFebkwl
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2ba9ce cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=eIGfae2yBcxxGB5RXN8A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: h58BUlVU8QYz3Q5TSarVY5a6_IFebkwl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfXzVGmRaxLGv/k
 UGu4webY86GVoyh17xpVjiz6b6XowEJ2Tuk4AskWXlXUDt6tH9oEpIBTAWxfbr/l1LUwcQDJx7H
 8hEGSJr3LTGVTQ/aqn3lZxRZ14BNrEU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX3zh4YlYvsppV
 BOSrkD3J8pCsN8TNQLr01o5Jh3IyqRHfuPRsuNItebVJhDKt2QfnGfB1+VO+31wjl/uXH8dxJxV
 YX2SeAZ/4ODlyPBoBQ2Qxh8y6V5JIWjpV1ETikPcW7xCfRJRaMNPKQeyPi24OD94ahptnQNhDE7
 RxkmdB928XL1AEQB/KTP6BeyKswE62KYXt9797NvOvX3JFEuHj3wrBbhyF5QMXth2qf5tbfycr3
 jcwTSuE1z+de89vcKEzzXgM0Asx2JBDmceJq2vdyww5SU6FTVQlIUS7aHqszndJnF9DDalcJuD8
 CCz+bZhqa1EEF8gsLTuUEdRoRxqYUwgoK7k3gH8ym1teHqlaXS81y73qyZ19cngRvU4tL9Bcak/
 MGeYLl/hwGeBPbYnQbkt9r+4ZW6soI4roJQxUEDihuxDzsbU2w6P7PWwU4jYF698lwFxRMdKXn+
 WVmub+7t0ajo0G56QZw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230041

Monaco Arduino Monza exposes three flat camera connectors, each with a
dedicated camera reset line.

Add pinctrl states for the three camera reset GPIOs so camera sensor
overlays can reference the board-level reset pins.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 70df8f9e66129574c62ec7060742733898d26ad9..94c85b60115e84ea1d9f7e8473e791c38567fefd 100644
--- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
@@ -729,6 +729,13 @@ perst-pins {
 		};
 	};
 
+	cam0_reset_default: cam0-reset-default-state {
+		pins = "gpio64";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	gpio_keys_default: gpio-keys-default-state {
 		horizontal-button-pins {
 			pins = "gpio69";
@@ -743,6 +750,20 @@ vertical-button-pins {
 		};
 	};
 
+	cam1_reset_default: cam1-reset-default-state {
+		pins = "gpio75";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	cam2_reset_default: cam2-reset-default-state {
+		pins = "gpio82";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	adv7535_default: adv7535-default-state {
 		pins = "gpio93";
 		function = "gpio";

-- 
2.34.1

