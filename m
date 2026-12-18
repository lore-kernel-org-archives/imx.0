Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576057;
	b=Pb0BdyS3g2slZ9OrMWWCYS4wLnqSDGoqM+oxJBXYAwfsEGDH8eurBvrSp6sVyZH4VGWO
	 +9GB0SlbS9fuZA2zn586dJMk6mqhI+++4BnZY81QF1dUXsqI7bgKf9UvszwJm0dtUGL5N
	 ACmuO0HHc0OQuXHa7YhGvDSxxsEw7heRIiTWL7Iefc6s/gUnxHEAjHpECFL7v5enph4so
	 3iCqMhcha5jIoXMZFmMJ5/IcoJGxFCijaOs+pH06aAZRZM21uwPWdhl4+cUBhZF9QkjEm
	 RWO8Ye3qMt5rJt73y7YFbwEGKkJHGjWohgGQnEgbuOXxhxJdV+j5skGzMz/0n9TNnWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576057;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b0+R3JuIMhw2dlzS+TpMlvBM6PjUqA2Mo47Ev9rHjjM=;
	b=nv8v/AHWwAEEVoGm0z/sar9UaH56wG+FZpsuBBnPquRWs6ifShK3AWZSjJ/iLkfLMMmt
	 akxa8BAbC45YA90twO8sao3gdnd/mi/Y+QwtTBRv6+Yd/FdN0HuTVdgkLvwEE8cYndhXw
	 astADSxPIBgbvgHd6ZqLQiQcYV3Bu1mmoiNTh+DKZuzu2nqHnpO+bc/P8WvO+j667IT1Z
	 Mn5W0ZjatKzm7oKc4+6woHxNL99oS97Xz+tUVX9hKzLpIgPopTIA1r3aVZ02I052QzpeW
	 a6DerOCXELK7pOKU3IZ/b9165iLf3rCsc84XKI3IGBjqzYZ/bHgmB8mVwiyLzoCEbrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YnyVF4LH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D8nsTj64;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FBB606A32F
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 06:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48FBB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YnyVF4LH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D8nsTj64
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3cHgY2106989
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 06:40:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=b0+R3JuIMhw2dlzS+TpMlv
	BM6PjUqA2Mo47Ev9rHjjM=; b=YnyVF4LHUMB5DCwNHnBsVaEWjKnI4bntE/JjaO
	zolyRcWuUOmzE3zrKGvoB2mlhrMnffG8Sr1sLInqWOnJpKmPSY+iBK5ceTDbQXhN
	7WD1zPenMKCIvqp2Ojj9eIxcE24HMiG88AYHU553zPggPt4rjBcwKvfUiWCVWZ2R
	fqd5CqURoJmqYxsgoeaHbJm0CvghKbxXZkL1xFemtLxqua+BNaPDswsf4IZxPXoe
	3oJXSQ26qV4HNj0HpZUpqzzLVV8Td7UOmbitM/LCExqnWfnagldvL+dtie2qJijd
	tfYKD6HsvZ84wXvB5CoqHeha/uyC5CHTznjAdIZa/F981/OA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp88289b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 06:40:55 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd97f89731so193728a12.1
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 22:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797576054; x=1798180854; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b0+R3JuIMhw2dlzS+TpMlvBM6PjUqA2Mo47Ev9rHjjM=;
        b=D8nsTj64wWcH6leFpbcqkmSlbvXy7X0UOP+elMT4Y+RmOw5XFSjdIXC0I4cWSGTwEx
         hwa8Eyc1a7fbXBh3PhxRtimkq+rcJxpbys+/jOHjQCFpma0LYcbnVBrXDmppdmKKNW2c
         ck4TC/zTlGFWlIUaa7xRnobXR5s2zo3jwIvMAYSRUqR1YWZ3yo7olVGh8WdDG+T12XMQ
         wEpEpO6pfgxcFyHkqJs43/HkYAMzKJJEn3hbOVzZwUFmlMV95+hZyZCAdl40VTjdiRAp
         puCar/VPZWRxPFaT38B0lLMVnY/VnA6avT9W9vpISyFovgnWpvfkRRqcTGi3rUOpsLk8
         B+9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576054; x=1798180854;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b0+R3JuIMhw2dlzS+TpMlvBM6PjUqA2Mo47Ev9rHjjM=;
        b=s350s41TFFObi8kUpzh7xbCPVQyiysDklqj7AjwcoQyYDBumPauMGsnQFuVM4ftJCz
         9C0ADKiqbzqXuwvlim/w5Txcaxs7uj/p3Njs3GST5+TO0UdhPQ3ToF3q5Rs43FCxJBJA
         PiSEFCtlBiMMsCOE8ldHgvEku/NqxqRnkO3mkyseUXsppXDI3kPxNMU1+Hc+Ack0oPgE
         RGh34nHg0wsxIXhLEtEESNADWoLXVS+JB4D1+5TVUG72xrm5HlJijfy3Hk2NcFN6VTxK
         ghn6wkLyhwLZnaa7RJvQHkWZ7TbC0S0FFEWa2JLmc1AxPdR2FIuukm3wEl1ut2jGFZr6
         horQ==
X-Forwarded-Encrypted: i=1; AL+hErHEVWqxKZD/Gss5211NohJS0ZaFNrr2h4JErrdx+t6zWntFdyK5HQXJ6vyP1DlanD+W0fc=@lists.linux.dev
X-Gm-Message-State: AB4q+uFd5PKlQmfTtkoelBVpc7kIIvHhWCB1ns+vx8aqbaJP7udacELK
	YGUbwQ1QoMf8TvXDTg07xacjBHyNqBQvmKPklmdnPbF3b3EypK6zC8AdK0Yv6hlAFFJuOFtqzXa
	+B8bacekqWgflzqVT5boHV/pp+zRkpvvil75UBl7I6CuYUpjafVqwnUI=
X-Gm-Gg: AZFdTZcgL8WHNFDoIs+kDqUR+lvXF3plhbUBuAOrtIny7KSwI3b9hFYQCCeb8Hffkzs
	W/teN5+NEgSJxvWC0NrWGfpVgwJrwkouYwBp2bkz4H1dvJREV93874pUBMhw96esxJVpXejWZei
	FT15N0Q5u/6F1ppdPMQDG8PgWA+MzgTxMIl9l96TM7rAjY7irEuE1FHY9Xz0h68yBB8oDxIV4Hk
	8QZVWLfur8XQBoE2QR/NPtAUW1YQDs5tNGpvC3FIsT8/arpM49HL5NQX3PoaAj6RGynjrppy/AV
	qFYdtDCBSbEjSYupjFttPDfNts40s7ZuYIPWEMeE3HrG1F3BJeSCL1QaTrOtRi8T1b6/W3cEu2Q
	WOY9HcE/t1Dhnj3dKi5EQMs+YRTLaJzosDIqApcD14bZf1WEeFOQ25w9lWF2JdPa5f1YmC/EYHG
	5bUM7U9OtOEhdCPjI=
X-Received: by 2002:a05:6a00:3695:b0:8b9:3df3:5106 with SMTP id d2e1a72fcca58-8f185bc2257mr3592162b3a.7.1797576054093;
        Thu, 17 Dec 2026 22:40:54 -0800 (PST)
X-Received: by 2002:a05:6a00:3695:b0:8b9:3df3:5106 with SMTP id d2e1a72fcca58-8f185bc2257mr3592148b3a.7.1797576053630;
        Thu, 17 Dec 2026 22:40:53 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm9779152b3a.34.2026.12.17.22.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:40:53 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH 0/2] arm64: dts: qcom: Add IMX577 support for Monaco
 Arduino Monza
Date: Fri, 18 Dec 2026 12:10:30 +0530
Message-Id: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAF7VJGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3dz8vKrE+OLUvOL8Il1zS0vDJEOTxCTzRDMloJaCotS0zAqwcdG
 xtbUAQPsF+F4AAAA=
X-Change-ID: 20261218-monza_sensor-7991b14ab7a6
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797576047; l=1212;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=UL40kB6F51D7y/OzGj+7zS6a0Zl7naW7MQC0Wdx8UeY=;
 b=eO+vGz19zQOagYXOypZKMkzhiiv3uLOaVelYpnu+Ewvz7QwpIcjdRqnO7a4FbSqXajdLrdNH9
 8WgfVe5YcRVBlzhyWPOBtcLS3YvjrleAKXisJMw/z10fHMf7Hz/p20c
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-ORIG-GUID: BZbThHW15EM8MRVH-goL1MHqv5GbQC9l
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24d577 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=AIaEhjwAKverxwsRFK4A:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX3nNB9jqRpbHq
 gN58o7ri53tL9RTQDopOM2ekCDborNaivXA+pwFLx4IRlTlUux2s/USghBRx4X/hanPSiRnYJeh
 748qv6AlMs74DBqGA7RTpknV7j2K2FyHC2tRulM5GHWbS9hz2YjVDPcmJUeGVq/5ALWxp0rDA0A
 f8KGb18eFBGb9C0rIjjgREsE+W8f78mejz01lP9SrHDWy4Bva84r7MVHdUn5kggmqxkfshyOD5w
 8hXa4H9zAcHHwuL08wRgya1i1hhuN6p1oEJRKP5Y/M2+X1pCXtT4SLsW5LrMWcBnyJuosV+2m9z
 TfQTKM7mG2jMrRrGaUoJRQIj5fDdk3IsyZ5dqkgpcWBTqte/prr/kcN7Bph0gKxdPbTpBtNzIbG
 lR0j4faHxqJY/KuRj6/puPD1genq/otiBoertKRKZGOlhC1Ce+aS3DMKCgNpjg+khn1UaVH/TYN
 hK3rOdBZG0OWybpH0Aw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX1GqhHcp1A+Wp
 FSYIQsXF8vpDZVWzhSg/zTkIktymTTFUMLSkzCqADdKN08n44DqGnAgJpUYWSzl4lc7GG9d3Opx
 9kWOTT4sgA7apdFBNUMbtHI17PMefHI=
X-Proofpoint-GUID: BZbThHW15EM8MRVH-goL1MHqv5GbQC9l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1011
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180026

Monaco Arduino Monza is based on the Qualcomm QCS8300 SoC and does not
include a camera sensor in its default configuration.

This series enables an optional IMX577 sensor via CSIPHY0 through a
device tree overlay. It also adds the board-level camera reset pinctrl
states for the three flat camera connectors.

The overlay was tested with an IMX577 module using libcamera:

  cam -c 1 --stream width=4056,height=3040,pixelformat=SRGGB10P --capture=30 --file

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
Nihal Kumar Gupta (2):
      arm64: dts: qcom: monaco-arduino-monza: Add camera reset pinctrl
      arm64: dts: qcom: monaco-arduino-monza-camera-imx577: Add DT overlay

 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../qcom/monaco-arduino-monza-camera-imx577.dtso   | 72 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts  | 21 +++++++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +-
 4 files changed, 97 insertions(+), 1 deletion(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-monza_sensor-7991b14ab7a6

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

