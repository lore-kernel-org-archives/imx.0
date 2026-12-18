Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576069;
	b=X9GETdxbcUcia6W2aTSCKPum5qe+kTyvW+Kach07JnJmBPKblGqF2upoWr3mMZ9+tUHW
	 YmqbJmbJQQAOQlWDrNKlPjdqnmSLAijqtAxHR5brYAXDhen1nKsQKUZQPC47TQuP7O5f5
	 An3EqxKLwzwQOuOzSqTO5t/kCpiqgm3LZ6Qn3NzcOiab3t7ZN+g4SdLsEJdNbJdd2gEnw
	 3rh1KRQhNJ9RdcyUDTITZTj6+1z5oyhNeZEpNcn5wRQrj+Bt0gdoOQhnHX+zGOb38w3/4
	 Wm2xiPomi8J25yhJKLfPhw0n0fK2BX4VlEujazusldHEH+BQ/D84fwcliQgy5+e8qxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O23UswUFyFonxWatm6N15tCm5Vjl3euDkQiLDjqyYG0=;
	b=vE3b9337KEbjwVefCvj4O9bkM/K2W17z4hx3SB79qPZImrutNESG6PuHptY+AvzxIWJj
	 Vo6lkfNA+9Y0q/+JnCn8GXHeP+maC85brRp+VfdPZ31YjOe6z6eS7lF+Q711LicflI7x6
	 K2HzvZL5rigC4heOdkAyCyKulnTxIuF9YAlxxbrZy5xOLG9cqf8EokLMTrrR5w19TmF5c
	 saG8vYR9o0yCfF3Bamn/BmXS9EfBscCc0NZoHIv5rsK/lk7KxTojJc2QaG8m9C365+ZU0
	 /Zv/SOF0hZikeK5ST3F8jDSLPb5mZhpXA6AsWDuQoWDdazGGxquk/9Qj35mG814YaBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fhA1SAR7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DLql17p9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB25D606A334
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 06:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB25D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fhA1SAR7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DLql17p9
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bO2S1483503
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 06:41:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O23UswUFyFonxWatm6N15tCm5Vjl3euDkQiLDjqyYG0=; b=fhA1SAR77bM2zjNh
	iYSV5FteLreha5oaCNUvH7uNKmht70qBSAM3I1XoIgECQsCPuJZ/TCZnZTnf9FMD
	MRIds+YLsLptRyCsCcOghptV8NN79NUyj4Db8+V+wEkw06r7MnZ89lFISNsJH+n/
	nXMZ57opnqv2XmzsxNKVcKGYzqkuLBAE5l2HXnuHjxprgcs02I0B0Oqw3vE5F3z+
	zQ23XmrAbP3CdfWNrdD4/86jnny6adHuf4CR6QX3FVMSgAwYzRsJQF4MIKChGGRW
	SFYc0aaFc6e2Q5Tqx6zaX1efvfQ10JWVg6gMqay5FJR1mHM6SN1xTiBD4OwnpNGm
	ZrRVZw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aa9dq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 06:41:07 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0ac2d8225so15137095ad.3
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 22:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797576066; x=1798180866; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O23UswUFyFonxWatm6N15tCm5Vjl3euDkQiLDjqyYG0=;
        b=DLql17p9HBAP6+qAftE3enUYnyLVdNdrS2Mc7pGCPTlP7ygmQmH6buzyNpTH/bp9Wk
         flHf0GGaWksuXnhx3wBxKTzdFtKafG8T1JRSrdXQ6vIVwcGd7sDbRfZmT1ssMqphJ1HE
         TTQELqKehRoE7u7P8AnnGgWeqor0hpLnLkCXGDgp/7QnVzuqcnDHy8fd6pU1FHm1uY8p
         7JzhmNp+gljQLcRRXEl7oaQjI/yKds8ZmeC77o5ffqwDmZ5QI/hiJKhcotgD21hwsSUQ
         j9JgGrIuk04/uaLDzjYkdam6DLrpt8f4S+4oOMDYG88Rhg8wAM5khK7bDRoHy/+EKfDI
         B4Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576066; x=1798180866;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O23UswUFyFonxWatm6N15tCm5Vjl3euDkQiLDjqyYG0=;
        b=S1Kkby4hA7oaKV7UQy9PTdeiidbX49Da6rqRPkvxwPqFS7KtiFQB57fkmo48E8euVd
         UsrnMO/5dnUCsWGfZqS+PeaQyxvWMN8vovW3/zXGorYNXAjHiceG0L5SLbeUZQhhEj8E
         MAZHUa8shtzXpHFZP7TJ7WRLzLXDSOjizJN9qCeFgamHofcvvz/XkRQ3DrRmvVjqh7lJ
         A4pPVdOcx4fAiso1Ypnocm/nXfnIPLeuq1gdPRhnbGbcjAPRiXBpz/oXri1GIa8HZjRH
         oEUJS0tv0zOwjpf+RiyviuSSOTU/fF9sTIwrVI+kO48hXeTwyo/XOpXuq1tLxFzVS/Pq
         pAtA==
X-Forwarded-Encrypted: i=1; AL+hErES1KrLA4Jek5t3/LLkrY3aydpGH09OG+FGCl/qKWjyZQDyyUiBmQ5dec3rwI/HcNxq8cs=@lists.linux.dev
X-Gm-Message-State: AB4q+uGD34kMBzjZKykVpXPaAjlB8+eZ/yFO1Q72apYRRpTexGtHYizW
	Fn5aiKkDwhxF5wfu47k6E6N9ZjqgygTYNxxR/kjjh7M+nLRvnp6UEntBpcUqcTG54SubfD5GLj7
	mASKI016hxlpH+f6RYfRGfR8rTWuZXu/lU4ulHYxs/S6UYeMe1TXi2VQ=
X-Gm-Gg: AZFdTZd/Q8u9zbXYyywY48kWgB1vsIb34uVzxAByfXp4it6rk4E484wmpuo5yyMENSS
	JV0SO+o7E0H2VFTu+/d8OuS7DsUdY4mRElAYnN7X2ETBuQe70BArLimeqKqm3FV3xeqplzG1uZx
	+rBKBJfruIDDfdGusKi4rbS2O5l2rl7Wgt/0JNNgqWsOGakEZ8+U+rpXHwW+rH/3XM83IAYByzH
	P/JK1L0w5x1hVVf8pJfwVar5wcvDkWHfJW3cWAYrT2aPyfFZdKZYvRClno4w5ngMbTlD+gwoOu8
	G4rg+2NrtWVwC24P1Qaz8YlvL3R/brADAja53Xv4s6MfRjnss5vBDgy9SMg6mo6O96SczOuQvte
	2rSl4H3H8JrL8+fC7KcxRMK4Mjm6lIlgtLdG/hRMRV3Nj4Kc8wxq+BNUhACACtxHeCdaTj9mzos
	0krrReDJp2YILDFII=
X-Received: by 2002:a17:90b:39ab:b0:3b9:5a57:2f9b with SMTP id 98e67ed59e1d1-3b9701f7364mr3293230a91.19.1797576066378;
        Thu, 17 Dec 2026 22:41:06 -0800 (PST)
X-Received: by 2002:a17:90b:39ab:b0:3b9:5a57:2f9b with SMTP id 98e67ed59e1d1-3b9701f7364mr3293193a91.19.1797576065815;
        Thu, 17 Dec 2026 22:41:05 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm9779152b3a.34.2026.12.17.22.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:41:05 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:10:32 +0530
Subject: [PATCH 2/2] arm64: dts: qcom: monaco-arduino-monza-camera-imx577:
 Add DT overlay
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
Message-Id: <20261218-monza_sensor-v1-2-b2bc4891c1fc@oss.qualcomm.com>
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
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797576047; l=3749;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=SLTRyX6XsCazuCD36jNK5HJl0dltfLXwApfJCGb254g=;
 b=J1J3wNnlb/Z5qUdV4zfJCBnvWRhICHCP+US3mhJGPRRFg7QwME5+Gnt+kwBdIK83Tdd9uHssx
 k1ycs047QD1C43e8z8tGR4UQve7KwAxdqEfxSZWWxPopKxl3l6M9Xr+
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24d583 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=nFBmfCUKH4FirDOTGbYA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX1nnXpfFL3FL5
 pNsI0al+AUBNHNwc7TLWAb8+xNA8WVmDj6k/hvwh0A63R3FErKHyCNJqbASOIpiEZ8fTDO4Alxo
 zOLuWfpDsIomnNxSg4P0poyrzdtfvro=
X-Proofpoint-GUID: sG4g6W4qS4Wt7ACP1FS8KfHMJe2XxLwW
X-Proofpoint-ORIG-GUID: sG4g6W4qS4Wt7ACP1FS8KfHMJe2XxLwW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX+lDuni3fwW4L
 0A42b+vzBdGivQljUtvGt+dQt2mvMYJHKZTcsJqKEQ0cOyR4OUySUuhNo+C6Q3CqFGOoz1upJqn
 0HQpBzQvCHc9ZYqaj7VRoNKjjDQVLEMZ4bnGyp7DyZYL3/BGIQifPp82eEWCmlci+yI4sNShdHZ
 HML/vUps1TQyTtFIPPO3Qo+iGUxLkF99Bp0bqPffNC22Aza3ikTImCvuvF0byUh2m5STOfITyBh
 voIGwMo5j2c+oo2ksFGLHBRemX1Pwy2km2943DDqu5gL597t6fB+a/bGir9vf/qCUf3yEZLyRNW
 eDdNTRyg989+NlGdF4wavTlk/gfgYZ06v7iLmwqy37/SPAajwa34JZ3zohnMytgfvpDa08xLBlc
 lT3MecfhS4TOBkkfYjAR8epBOOtF7H9CZX9Y1nmSV3/VwEKZ/q7ZEhoLkih8RBoJ0GwOPQ5IjvK
 8VUQUJ0NsXcTftyUSoQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180026

Monaco Arduino Monza board does not include a camera sensor in its
default hardware configuration. Introducing a device tree overlay
to support optional integration of the IMX577 sensor via CSIPHY0.

The IMX577 module provides the sensor clock from its on-board oscillator.

Co-developed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../qcom/monaco-arduino-monza-camera-imx577.dtso   | 72 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +-
 3 files changed, 76 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615ea764d10ce2682d58c810a9cda087..0ddf349fbdaf8f2edef9455d84cdec597084baa9 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -94,6 +94,9 @@ dtb-$(CONFIG_ARCH_QCOM)	+= milos-fairphone-fp6.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= milos-nothing-asteroids.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza.dtb
 
+monaco-arduino-monza-camera-imx577-dtbs	:= monaco-arduino-monza.dtb monaco-arduino-monza-camera-imx577.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza-camera-imx577.dtb
+
 monaco-arduino-monza-el2-dtbs	:= monaco-arduino-monza.dtb monaco-el2.dtbo
 
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza-el2.dtb
diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
new file mode 100644
index 0000000000000000000000000000000000000000..36f3235649f745dd7e3eb48e5afd1982a4fb7378
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
@@ -0,0 +1,72 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/clock/qcom,sa8775p-camcc.h>
+#include <dt-bindings/gpio/gpio.h>
+
+&camss {
+	vdda-phy-supply = <&vreg_l4a>;
+	vdda-pll-supply = <&vreg_l5a>;
+
+	status = "okay";
+
+	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		port@0 {
+			reg = <0>;
+
+			csiphy0_ep: endpoint {
+				data-lanes = <0 1 2 3>;
+				remote-endpoint = <&imx577_ep0>;
+			};
+		};
+	};
+};
+
+&cci0 {
+	status = "okay";
+};
+
+&cci0_i2c0 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	camera@1a {
+		compatible = "sony,imx577";
+		reg = <0x1a>;
+
+		reset-gpios = <&tlmm 64 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam0_reset_default>;
+		pinctrl-names = "default";
+
+		clocks = <&cam_clk>;
+
+		/*
+		 * The IMX577 module derives its supply rails from the connector's
+		 * 3.3 V input using on-board regulators, so the sensor supplies
+		 * are not controlled by the SoC.
+		 */
+		port {
+			imx577_ep0: endpoint {
+				link-frequencies = /bits/ 64 <600000000>;
+				data-lanes = <1 2 3 4>;
+				remote-endpoint = <&csiphy0_ep>;
+			};
+		};
+	};
+};
+
+&clocks {
+	cam_clk: cam-clk {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <24000000>;
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c72e46af1e0ba4a249a77e6490311..95f467a333b793c2903bd641cfd57efb5e24bb0f 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -29,7 +29,7 @@ / {
 	#address-cells = <2>;
 	#size-cells = <2>;
 
-	clocks {
+	clocks: clocks {
 		xo_board_clk: xo-board-clk {
 			compatible = "fixed-clock";
 			#clock-cells = <0>;

-- 
2.34.1

