Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023637;
	b=daFQCFGGmKFOnkPXuuC1RtFXB0fZZDxQD+Sz2/V6KhQule01HX4aRLnNHAu1+wZ/IEvU
	 Ml/1+d5RqUjj3PmFcOCwxAnxA2b3FDNYSBM7EOYfDA2cBej/to4PqoGsad1VzEMauJZjp
	 s7jn4psmuFEEAFKHPEdsVPpwazcMCBVp2FTHEm8Hd4ByyNyM06HV4wqPceycL4rN0ve8s
	 CXV6v4zbnHO82VqXPe6bcH36d6KIEDevV+aZxapD5Axl32aP/QXYqgzNOtJOyn60ImGdh
	 Sd9jdtzzbAszxZqw2doQu5GcZcjauvfZbhFSvqSI9Bph/rDybxVTXGid4PH8+h2+1FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023637;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KVDVerEsRMCShyb9iRjH6GbDDatMHcjDJV0ECJdglUA=;
	b=gOCkB192WTdThH2U6VJbbtIJeg86+bIyrOr19SkuZSJ8VnaOIM9PtB+jCVP0+W7crt0x
	 OKPeLQTKmtJcQ3G40O1VblW2ATowFWTalVlcZl/3BB8XGRlLNzQRlZs9Xhdz8EG/DKlzQ
	 nNBl4/0vzv3ju45vwP7vZcahZsPKJTBQ0/m4NXnf+WJzXNCCuUve+Hu3W0nAAFyNjQO3C
	 UtcqHrnep6sXZxqbzfl1aBL25YlDq5hT/hIjslZUMUnFiUyGS7rOEwYMN3Zlt5TLQgE82
	 xSCXOpTQnxUUL0u4LbETQWL/dnjzP1mmwONjuZ1a+F0X8dr5jfXYCawIwZRkBPtVE8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Obg2KT6N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CqHbEi3G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC97606A33C
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 11:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AC97606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Obg2KT6N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CqHbEi3G
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pQ7l3637768
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 11:00:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KVDVerEsRMCShyb9iRjH6GbDDatMHcjDJV0ECJdglUA=; b=Obg2KT6Nn1Yma4go
	raBMOdag8Kxb5EF50LJwd2Im6g/ii5CaDIRL50eNbiRL/Z8TUckBWMoFiOPyw1hb
	IbET8U49Mv/IKYAoUT8d+MkY8RW90D1fBuzfjpZHtRid70tzictuXR5T7XMHNrpV
	z/HOs5gXDGINpir+gakRB4XETDmUXYYQ3Zs5L5hyNerGBxHHCbp2VB2tWHD7t0Km
	lwShbNUo8ClVCS5s3IIUPCp/z5D6SZRrisVbNaP780U4ricIsbmUjTqFwdkXiI+V
	EXhkQ/erkrU5tJh1nqQTh1043lYN2dkRS6dh/2NIdFh4hD0+IsmGwTkraeXsMy6o
	QlsSig==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp21be-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 11:00:36 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbcb19c339so1572149a91.0
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 03:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798023635; x=1798628435; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KVDVerEsRMCShyb9iRjH6GbDDatMHcjDJV0ECJdglUA=;
        b=CqHbEi3GXYNP80ybFUUa1K85FzSFY6cbWt7QDRMw3t9HzCcdgnSeY8GmxeYnHdjceo
         WW3WLRTpi3wd8/po7x6fRnnUYV9ZuH8c55hNP0pMgrWKEJDaSY/kvkI0EqvtShNcJjDa
         s9mHHXcqeDJgvQFRKzWKH2c3krQwV1wH0atnKRK3OeHEa1OArXo+8qGmXzGFLk32bmdo
         G0Pu0BrOo2euYlw0F5fXvmlCw59qq0P13cLkmjB1KlHgg0TULYiMf4VGufT7zXoino/9
         GUZZETsOujSxlvMLWFd4FLYRWlyDFXKoJiaTL7OVQjloxswVNmcQLhVsw03uqKY2FTcj
         EGTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023635; x=1798628435;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KVDVerEsRMCShyb9iRjH6GbDDatMHcjDJV0ECJdglUA=;
        b=pVn0sCauguTxIkvkk7ENfMjr+HnfQE9JC7sIcDA+m7Qn6F9HrJMdcKZfrA5xrstABM
         I7caUhN4RAuvKN/xxq8cpokFIrMw/CdTKIFLo6nm4Jhus7QpI5HErFzZO6jLvNA1tbZc
         7t/JbQBdpKUdqQWVAJBii9qJLHaITA6Lmcw7ABXVYYGyg65hY7sMSwfy3kWkw+MgC6NA
         7FWuU8o5VMusV6rA++S9wd/aHwGHqDFQaDcE0kASnJCkJhS5ALiWTplyH6eKwDErKh2C
         P4k3MEYKzTaVy0WboNoJOHidkS1p4h7VeMk4doUGVvWgZJInUaXNtIvKpu+sGY0TMcp6
         Mf3w==
X-Forwarded-Encrypted: i=1; AL+hErF4t6yRXCYZ6BdkXqHo/YSoczAfT336E3T1i7GxOZwYh5BQ0NVmzuDIJX6Q/EbBRm6Vcqs=@lists.linux.dev
X-Gm-Message-State: AB4q+uFGtdFoZ5fLoyjNM8Kkvd6wxLemWvdgLXztbhUK19ztgVsjASkG
	5YsCvAmC6zPJzNfrbyZwZevE9RdG54F5Brxfij0GxsO/olWvKEOw3L8af6Q5iVmQepXzhA98Gos
	U7n3nmVD2DyohWlf0bHZTCdhA4ISfbeWXozeRAdH8MnfdkFL1XdpFFqQ=
X-Gm-Gg: AZFdTZdvpKjr6heAR2IPsvTXEiVeHO9VzrOk+tMPQl8IfGpqiMLHSs090R54gnyKK8+
	+A1vdG8yzhUTvPmVLLiUrBfHb00Pa2oIooVmFPuxCqFUYlls2n6kth+Jo6S35+skjUiPIQWQhdj
	EhNF1dwF2i0Q+HRVBDricdtlefoqSvHmuWbOlQfZTI+L1WtSpXXLZfMTnHJ4ZBS4KGXe1J/2G5q
	wJrUekRx4paeZA3K/ZXg/x7JAiUFR5QKLwWyvh6/ddX5k5gMIGGWy7xKMBdOZxxHPW+dKShKsY9
	sE1d8TlcHmhrp/63SV++e4/c55y1ynqmh4/WwIVzr3IZkYzZ7U0pus0+Z/v7XOrpCzT/LQpC3pI
	fVv/w2bxmLqQBJga5U+TgCy4rOZ8cYX3sCIASclK4gLADc27ly5c1jv3UUReUY7w1LwJP8g53cT
	vF4hh3waI3ykEfXgw=
X-Received: by 2002:a17:90b:1847:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3bbbb8e08bdmr4420587a91.55.1798023634266;
        Wed, 23 Dec 2026 03:00:34 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3bbbb8e08bdmr4420544a91.55.1798023633736;
        Wed, 23 Dec 2026 03:00:33 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm3296897a91.1.2026.12.23.03.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:00:33 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:30:05 +0530
Subject: [PATCH v2 3/3] arm64: dts: qcom:
 monaco-arduino-monza-camera-imx577: Add DT overlay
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
Message-Id: <20261223-monza_sensor-v2-3-b1abc59269db@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023605; l=3758;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=27ouODUoPKgnCna07k6yZjmWSyMJ74QBwIbppQFhNVE=;
 b=46QJEgduSy1sNx5RfMdHza02wuKdYiSzvzzaSVprAbYpSLrDQmCWHMPAzrquWTYOCvhgXVecc
 CUAQSShbz1iBBp1BK4U1XKLNEStizGWYnTwv6+4N0m7r3YpBqKFjSOp
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2ba9d4 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=nFBmfCUKH4FirDOTGbYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: DB7hNHLhkGBIXtbQhOpOMgf2VfNNCaQU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX533qQIbmRjTB
 VcUwtexkf0t4a5RprhzxbawfdlmyUbLXOkhrMCebOMx9L+k/J10sl3GROGMQ/gOAfrvGrEwxtP8
 /hw6aVoTrR7VyRLT9v+enB5VymGJT7U=
X-Proofpoint-ORIG-GUID: DB7hNHLhkGBIXtbQhOpOMgf2VfNNCaQU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX55RYINwkVwMy
 jgk83HRVbc35QhZFU3LwIJVEih0mWHF3LoD6IMTTCTyiEMorvOsXcOOrDKnp8qv4M3lLhpnVVPu
 KeV9PUdpI3Fnl3r7+OEIxx4W1KMRFRv7pRKtcAPwc1pQvGy3Hjh52P9Dnd2OTalEDMkg0j/LxNM
 yywuQ/O43Z4NzYwYzg6chYOydOE9Ucb2kCwDQ42q8de9WGtBey0A2v22/EX7mLJnKVqgxhrNNMl
 RokeIQDvY7hjPPT8f9lFYuBWZ9k3nxKs4u2Pw/TcJUIxFCYKXAaoqUdI1h/xJaqs8pvRXmAxc5u
 3beCsPoUW177anNYKM87oU2btmIymSKkIdFSryf1Ef8D8b6kWvHVh2820aGD7QQSEuokBD8FveK
 zu5DRyjdTXCAhou7RaetNwcbAEK1WSLRnc2R7Jt4xb+/9AJXlcvnmkhuJ0F+f97oLZlrEkLHS2x
 Ti5xLz/qsEsoikSSY2Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230041

Monaco Arduino Monza board does not include a camera sensor in its
default hardware configuration. Introducing a device tree overlay
to support optional integration of the IMX577 sensor via CSIPHY0.

The IMX577 module provides the sensor clock from its on-board oscillator.

Co-developed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../qcom/monaco-arduino-monza-camera-imx577.dtso   | 71 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +-
 3 files changed, 75 insertions(+), 1 deletion(-)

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
index 0000000000000000000000000000000000000000..dee2f4d8cb5876b677fac0ca641704ba90d2ee9e
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
@@ -0,0 +1,71 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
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

