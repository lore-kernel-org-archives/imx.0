Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576062;
	b=pbpG5h4wjKMqkVoPXu3AT7uH0pyoKBRBZgW5ubvKrGLsA+NRWreTO1hCHFm+BOSbI+BE
	 d3N5f+qRsDKjgtqvcYp/yjtC1t0POBDHX8i2V73ydyGCz9kPqVhMC5GPOEI1y4NDw9kX7
	 KUulXuK0OyVg9FtI0gvK+sE3eb/AEVUHuM3T/pc8qZFlAohv8X10fodgqhOow6JWjrcwR
	 ePv6gV/SSM4vzQD5EoLLznAB3YDrw88j8QfOr/MvB6WOeq1lfPkzTGHmVMURFUXk6cvsr
	 +KrthPkp0K0Dp+/X+QKpbePPfHn8b5Jg2c+XU8CGk44J/mCD4pj2FVdbiXktCXrjS7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VEkWsn2Krus5lqF2UegWBxcheHe3nswRlvD95lox8Ag=;
	b=eDVqvoY94ZJzX8u5EdQI0gNwcLWh+Rj2uA6aW+WE2ElnLOIUyHpc+2q6J/eNh97IENv2
	 bDTaEaICxMGQT9oL6hKBW0kIkNtUGl5IXa8XNBW2Om98I0LfT0bgOm3CfLtzGLxzVhGVM
	 OVRVOtfM5kNdszr4Oq7o6Z9hIn4k5Uwk8CGRbA/BAv335TRoqJdPrLRbJu56/Smj5jHkV
	 e65kQEZbMdRxWjgL6GWlN3IDVi20Iy8rvIhYoxQI8A+xLpPl5I0GxS6qJ0q0yy8rz9cBD
	 OhLVW8knhQTHs38DAIOs2Htj6QUuPqXS3Ot2t2Z4YzZ/VFY28CrAak63745bRQzaOJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jTNumcX8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hHAB0/4+";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA8A606A32E
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 06:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA8A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jTNumcX8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hHAB0/4+
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6HGvf2967127
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 06:41:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VEkWsn2Krus5lqF2UegWBxcheHe3nswRlvD95lox8Ag=; b=jTNumcX8VpyQmTUt
	18GI0SKP1gMTBHt8LTImJdy1MBjkLD5d7RnHKHt6wfDhNih/AMiMYnwyICK2oj6S
	e+dFEX8rDMx69KEbSaF1k6/7yhDnZ+t4/SJ0l1YIOvo82hhI8sbH6Z9Sg8puH3s0
	sJk4iW1qkXalsh+f0OFyQBO/PWGLjvFkrlqV4gC+tAzA77gIlY92RV1aCo5xQjTW
	ZO2jAXRHoKa8m+g04KIUe6woDiIyk48oWp8SF7eNQ6/b0g8eP9oeSpEUKv9cY4xv
	fME8zMrZHbeqWQnnLTtCNGV/VXtdXUiSqxEITxVAi7U5+odQdUqvBIrinGC8OhMy
	0tELlg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea82ak-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 06:41:00 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e119cacab1so1161809b3a.0
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 22:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797576060; x=1798180860; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEkWsn2Krus5lqF2UegWBxcheHe3nswRlvD95lox8Ag=;
        b=hHAB0/4+su9ZyF0KtasGyaR84tBTYNlhGXWtIi35faY5AmxGA6b0sPMr6F3ULWoJpd
         cbAjA4MQaqTv2B9w6KHYj33/TyL77My0/B1iR4yni+36AAShexD9ppuKaUK2/woz/jTt
         bj8VI8or5AVJti6QjdTo4skajdh0wc6HLWWiUQvkuuMaVApBCitUGg8ZwsFYwYuscCI5
         5gNmIqoDX27uzKPz88w22Db47Ff+3bep9YCvJOur2LNYSfCezsslJvJDb1eTtqaldwcJ
         2QudAH3tbJ9zPnitwqFF5QpqXj+jBCHibBSNkrTebE03u1iIOIzPDXCMSjoZEtnKld3+
         lbsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576060; x=1798180860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VEkWsn2Krus5lqF2UegWBxcheHe3nswRlvD95lox8Ag=;
        b=2MZ6XFRkJGGakKxuVA6Di4UjBbZa0HutxGV52E3ChBzlrFBQgXvBVLtlD0h4GY3tge
         3GzgLBVknc5WCama7nWoU6YA6AJpC1B3a35ftyfQs1ybJ2Rb7pWtRjGsmEnuIezP2QE+
         WYfJ16VXoj0kT4zbI4kDDN56WHtWYUAr2zF2rThXf0cSpmNIij/WYIJc8tgmosDyf4qO
         0XHuGJXxpA/fm2cSpMEM42azSC4jysulQO0pVyLF9tDx3+rKomel8dusCpRpA0oZ5ZJP
         vWbFzPpfpovkah2Qo4Bwj/N9BWUC8kpgZOouAw0VjDasibpSzf9U3E9/2Qe21VQytuGB
         EtMA==
X-Forwarded-Encrypted: i=1; AL+hErFTyknk9ry+mweiLP4AJvO9Ccu0b4P5B9PB8v4o8SgaGbxNtgq+H/kF2ptffxz2PvUIQKM=@lists.linux.dev
X-Gm-Message-State: AB4q+uFnWn/QsF+slCABUrFEGBcyxBvCw8bBGWEbRKjJAW2AatLDoY+n
	QeT3SAr010UOYjr7Xs1EFgJf4o+ulUofJVb/yS9/la6YS4zoFAAq/aw5/OfvhhCUMhyAHQR7SzT
	2NstnRKBFVs5jJTIZxIXlEsdBn/V3tma4lLV+vaXJ4CKnRmKwzH68oYs=
X-Gm-Gg: AZFdTZd6ml6aU0pEqVN7qnxGDAFwVpGTt+2a7WWVCAYBibEZ/m6EufCqDg4iyKbe/mU
	bMQ2NGBSf//br36C5/J60aTpBMJ9TqGG1evGKWibiN730wqy/8Uvy3EcWE75UMOz0QVcvyCdapj
	gNXot3TajfBnro79eqtptdpac/aBOQPjukxePcGAaR+HhsHWzBVtMyQ9o7j3M3WRjS0ImSMWDRs
	8G+2BSlV+qPB7lEpChR/2VQDZtl3zuFd3vGVbVWV2A23gfaD3RMwWy/IR+ltAaqEMY6f0dIFJXn
	7vJpvIMTxU3UERNj/0X8OQVfn+w7DW5y5AQx0gw5xUStEXnBmR3yULNwHiMQiuDs6ZALitkt3yw
	3IklhNTra5AvzGvDfRSAoBU+943jmcSa2hnKU5DRSghFkbuSsEESoNC13s05+NndqWy6Bad5Y4s
	Zy5peBWx0ZEHK5xIA=
X-Received: by 2002:a05:6a00:448d:b0:8ef:10cf:da85 with SMTP id d2e1a72fcca58-8f210f10bccmr3312846b3a.58.1797576060301;
        Thu, 17 Dec 2026 22:41:00 -0800 (PST)
X-Received: by 2002:a05:6a00:448d:b0:8ef:10cf:da85 with SMTP id d2e1a72fcca58-8f210f10bccmr3312834b3a.58.1797576059785;
        Thu, 17 Dec 2026 22:40:59 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm9779152b3a.34.2026.12.17.22.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:40:59 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:10:31 +0530
Subject: [PATCH 1/2] arm64: dts: qcom: monaco-arduino-monza: Add camera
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
Message-Id: <20261218-monza_sensor-v1-1-b2bc4891c1fc@oss.qualcomm.com>
References: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
In-Reply-To: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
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
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797576047; l=1496;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=/EYCccsJEw4D6H9LNK0if3lO/i+GZiw0za8DN/eXfQU=;
 b=hLVDf07EYQjGgDOFqHaoFq4Ww7YwoFY2vXVykYAlzpaTpbZhDlU4CRmL7Mdj2iy9GXLYuJjq5
 gc/VfJSv9mhAxkvVPLy3eCZAyDm+LTrfJ4aSvLooDTAOw5YIHkryAQZ
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfXxXndpavr8snw
 2D/Xu5sIQ7t5IgxyHSRCH6ytPVMSiQoOOLwoax1zLkajq1XUCO4CAPlWqKzU0dz1CClQUbyNFHL
 DuVHaiSpcnYVheC32agYRz0WCyROF3+/PQqAQ2CMLNrF0q5V23xy8koPAomt//hAogrbfhd6zxN
 j1dtPPlbQvWGK13Ka4j8mPaeSHPDZq45ft+LqUMTO7funrbdvk6LiUa0xfRbpUwPQNjoB9P7MtB
 SY0HftuE49idwlyM8zLbRAQgEH6VutEe3gjpFflU7HI2mLEd3JhyeiIbp5pzzBqdvnmkaHG/+Gi
 YhCvGqLV2/aq+hneTfzZ2UKE8g8SV1dcIJ64aXHd+d39xBlK1PddCOyBP3t1Wy/H+/dB3ys3rJh
 xfVgHjL2NrUFYQINaDcb9QWLWsn31n5ZFN0x86FTJIEASy5ObL6CnSncxGq5XaP1+hp7E/Ay7J1
 uwzCJVy8nDdZi0ryagA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b24d57d cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=eIGfae2yBcxxGB5RXN8A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: cccP8zpsoHw1scSFeeIZpgx07YyQCdiT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX2k0jJx9sH8oX
 SQu5gIJFCFXKI/tLYVmZtzIRZccypL0DZZTOYifiIyqQBQklD8QJ4QHL1KeMBBC3KQrxfT4JFsy
 oRCyHGFdASzIkcFm9XXekK+PjOVO0gs=
X-Proofpoint-GUID: cccP8zpsoHw1scSFeeIZpgx07YyQCdiT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1011 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180026

Monaco Arduino Monza exposes three flat camera connectors, each with a
dedicated camera reset line.

Add pinctrl states for the three camera reset GPIOs so camera sensor
overlays can reference the board-level reset pins.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 51e536b6839fced4c0281b2d90e751f21e56e0dc..4315cb8f9eceec980263d867904e7b559f09127f 100644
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

