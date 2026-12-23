Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023616;
	b=VbOPlRWLrM7+pIzZznKNMMSSEs/y8SKFE37iRSaixGSN88TccOcDGkb4e4UG6qbhSrx/
	 Xf0iHOGJGaCaDEHOmouhfJYfRAlH6ZHvSxLxiyfwtlzfg14LOI4BHiU0vaauevY7/rXok
	 UT4ZKMJnz5bfURgTFCXVAvqX9f8r6+IKDgv+8TOPMZC7pnwcVtcv8/1LLpu/F7rYI7Ltk
	 m1O9jZgnWMoajIBHZn4H19QPPk69dTbqV7IqxOOzQIpyXnauO/hB1j/9/uLOlcUz3UFRH
	 bWUYg2l0wJk5eakOFwxWaqymsdTjlXPPNBb3LM1nruIC58IbTOdNaul7RSgMkQxuOGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023616;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GtgtvDXjHa+3yBv9eGWp4j8hWZ72rOj3znKFfEND7bI=;
	b=quQWe1g95b2P8KGLrc5AhM2+pPjiBf2+z9fCVQoTw6zw38vak/6q4i45Vit6JjeUr0XK
	 e/iJAqBsgaU2nWoAoEn3A18FGMTpEfE2BaxpQl6bHQL1zNCU2bVK6Pz3U4Wypo/Cl3lvW
	 9IOstX4MTCWdQ1qBsMmlGN3fWEZa5SF9J0NOHOPROC4DQ5Wn419WUZQ/tkREwqeQhtX2C
	 y9ichyvJr6ClppdCeIPoxp1wSPiebh8lFHCAy9fW7vVWtkrzSubuIyz+/piQuTiqL9HrU
	 chMAkjMESi1588f4JDpXVQZB9iRjy1fcpVtmsER5yAXGpPf/hYQPSJzCPnoX/5VPVNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nzR3Toma;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NHTp/lUs";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7217606A333
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 11:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7217606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nzR3Toma;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHTp/lUs
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pEEU2160392
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 11:00:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=GtgtvDXjHa+3yBv9eGWp4j
	8hWZ72rOj3znKFfEND7bI=; b=nzR3TomaCq8i9Sm1aUzeFmOswoAx7d14rfJEGc
	SIhN9FYrhCl/AiW2f/1d6Hvv6fCP9ktzoJNSOhcXee0y7+w7i/iZwP489fsYGCCa
	PdykYvmCBCbksEf0ckmKN7yDONW/8gg01adLYCU0frqKSVJd4yR7+dyo9k2+xMEt
	rBNhMxdv/tPTmgZNTdAy8Z45ipdTVwxoM7hpy/FQabyam7JVkmK2qKYigzQSQKuE
	4IGIvwq6OzPp6LUBm1v3kxtXatZXiwD5fLxBEeGxTRgAe7gxrJD/7vV4d5Fa8jIv
	ZgwgT3qz9m+QsBardjmiK6G9ZFStcVDd+cISgD0MfsACN1AQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st8qvd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 11:00:14 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb813188f1so1659888a91.3
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 03:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798023614; x=1798628414; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GtgtvDXjHa+3yBv9eGWp4j8hWZ72rOj3znKFfEND7bI=;
        b=NHTp/lUsOXJir16iSSD/O42anbulkS+oJefapDJ/47Q0nDqSkYaZdzkXj622j9RMzE
         LsP6z1ZHfr3T0fUPTv+VCszOUWySjM0EjDtpEh47gKbrPmr4x+7U4oecKylywKdRfzJ5
         sp/9SkrhzHkpZ4xkdAYdBLiB0EwN5Y4Dleevuca6hqID5+3x1LW7jivSkVUZKx6uVbae
         EHaM8SpU9u9hXizKbp/8qy5EPBJK17WNrbw/e7GuZw7eO6oRG5LYhIIbZrNaAwQzjl4R
         bBTa9IG+Lh7TNMaVbwBNgdEuhiis0FlvwXXxlziEHcNOessSHDE1U1HLzNePVOv9Wkzi
         VyMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023614; x=1798628414;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GtgtvDXjHa+3yBv9eGWp4j8hWZ72rOj3znKFfEND7bI=;
        b=ALD0KB5e9M+4sk808V+vh2hdu8IfQsIqFLI1LdmUjXnkgrTWyE3CBbod47J6/AwwTl
         XYyCdMu8b390PORPHEAp134ImrAF6awO6rvCIX8Nfw6UkHO4B2HWcEi0+nfwoWEenHgd
         lT3sOXZSU7g/hMlRKTbc7bznsPqcM2PwRglOWkjsz+SqiV4bXxm93EfBOSPXi/o/ngdW
         nRMOa02/Ix1K7Po/fE/eanqLt78Feay3WpiA4DsSbwNRvxn0Gb1K+MBk+Z377k03xJU3
         AebETk5hfOaUY4unG1sIa3JjbvgcyBx3bwF6dOwArQaVzsN7cx9nfGhLriniWKhZZmrF
         C31g==
X-Forwarded-Encrypted: i=1; AL+hErENtZ9g0423QEnJxh2AfsPPGkmvE1M4cEPPC6DF9yWdTHhZ2TyxrG1AJ7A6XwoDaTqxeRc=@lists.linux.dev
X-Gm-Message-State: AB4q+uGrfuzVLwpkr+FXYIZh+cIXgBI3GxZPXwjKjoP/kbsj6W8doc6h
	dSZVP9wwchmNeJuaR9PN3cqPuZA9bA7issl2MCthSk8i7TipQkmJzb5GyqptXsqKtG0p62afovn
	czjyUpzZAU1ImQICXWQNT0LTCwjjMIo3Lii3QEDTUp9r6WjWkM1s1OOs=
X-Gm-Gg: AZFdTZcBVzoZQo+W1tOvj7tyQKm5ikzLsi/TBrsLXUyqUJ2QQ4bWc9LMaDa1FNo1CfY
	Qsxogq0h5nnr9IhXdoCb/JnYmdn08X26ZwfZL0fHzG1wE9KGBnuXiXypE38lPJCbanLtsHiAx8E
	cRDNEIvUu48ELIFMuZB4Wv+tyN5OfYK9+adFccR+2MoJw2pjWADzeeSUxHNWsZ6BD/rvXI4UrVI
	tX2fdCMNTEOyXAIQdTJB6ZPtTge9j7YlvV0g6SIBgto1wPLhaY3ZOMAC+EDfCh0eYUaqNB87gLk
	l6WEQx67De4vOzREItQqXzEyMpg+/17TAa1J8GEhs8m5n/Lv425a9fiZnXu9Vh+LcGqB9edd2YI
	UzP0sAahAuvzLs3IjVlU8TpDquK5ACRJARb1pelvIaICpl13o/vkithWYiUp6/28zyuPSzndeYC
	VFQZyKUu7syVCzcy4=
X-Received: by 2002:a17:90b:39cc:b0:3bb:a373:d99f with SMTP id 98e67ed59e1d1-3bbbb225544mr4284250a91.11.1798023613374;
        Wed, 23 Dec 2026 03:00:13 -0800 (PST)
X-Received: by 2002:a17:90b:39cc:b0:3bb:a373:d99f with SMTP id 98e67ed59e1d1-3bbbb225544mr4284219a91.11.1798023612792;
        Wed, 23 Dec 2026 03:00:12 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm3296897a91.1.2026.12.23.03.00.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:00:12 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH v2 0/3] arm64: dts: qcom: Add IMX577 support for Monaco
 Arduino Monza
Date: Wed, 23 Dec 2026 16:30:02 +0530
Message-Id: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALKpK2sC/3WMQQrCMBBFr1JmbUonlLZx5T2kSBJTG7AZzWhQS
 +5u7N7Nh/fhvRXYRe8Y9tUK0SXPnkIBuavAzjpcnPDnwiAb2aHEQSwUPvrELjBF0SuFBlttet1
 BUW7RTf615Y5j4dnzg+J7qyf8vX9CCUUjjDS2HRRanOyBmOv7U18tLUtdBsac8xfXc7hurwAAA
 A==
X-Change-ID: 20261218-monza_sensor-7991b14ab7a6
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
        Sashiko <sashiko-bot@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023605; l=1635;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=KgR5yK+QoyEgP3wJR7vMSkGDko7a5MInT1eASpi9+JI=;
 b=1oovBeTLALEtSYfGFRIWAKo4vMcZlviXLguIhFSmQlChruYFD4rm0ciIQTB00DhpgfUDZFNDT
 cBPTgr7yDMuDpxa92tzyi/s5D2EVxlIQATmofRxRRzaKgxxjR1gijZy
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX8pFU+kGyGCK6
 6nQ6qQ2fmZGqKRKjZ1q56d2X3Qf/+0PWFqXrnyh/9mYiectvE1bSOb9TgucUOTJ2OUVllT2ABeV
 jYf3lqTgs680dgdUVNdJsttmh/Mb7EA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX9nRd1A3JT1CC
 OXypLHmvKQ0cRiGz1toM6mm8FbBOF8mwEmq0X/Sq8N2pjBnFoDLoJt0yi7Hs2BnN/BLIz/odTrz
 2ZU6qqKYHP6YbjRIIH06pvf8Z9ysOhjS84W0MqxAHy4AZaslbrrkvxboca/qU8D/rJ0CWychGqY
 61TiRScmiZe1qQ9v0XxIOU+8Vr3JDXEtZsrtUQyKI4/TmH9rRfUV3Ohrp3RqkYeTDmtOzjqqL8i
 SGCMINUig3OKBZWsByOHlpsF6NOu81ZjTO6K/XAygcGPyO2mxOvp5ORhv2KbvirBaia8W5Ga6uT
 xaiOB9h+wqMzO7zdHGIr5Mna+duJKvU06B+oqiEXGlN9WyissYOF8oGE8xbdRznm6UXSU7kLHzm
 7Cgx4ZHv1hks04q20Dmuv81IB+kQAORfg28eFl5Ev7IcffSTpv9lTl2SsQrn1jHkdPvB4hGFCg5
 CJfNSlCKLnnQ/Zs7NHQ==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2ba9be cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=AIaEhjwAKverxwsRFK4A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: Zu7hCXkYhLfxw3E45BU02BQ-vp66zhCL
X-Proofpoint-GUID: Zu7hCXkYhLfxw3E45BU02BQ-vp66zhCL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230041

Monaco Arduino Monza is based on the Qualcomm QCS8300 SoC and does not
include a camera sensor in its default configuration.

This series enables an optional IMX577 sensor via CSIPHY0 through a
device tree overlay. It also adds the board-level camera reset pinctrl
states for the three flat camera connectors.

The overlay was tested with an IMX577 module using libcamera:

  cam -c 1 --stream width=4056,height=3040,pixelformat=SRGGB10P --capture=30 --file

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
Changes in v2:
- Add a GPIO line-name fix patch for FLAT0_P17_GPIO; camera reset is wired
  to TLMM GPIO64, not GPIO65.
- Drop the unused qcom,sa8775p-camcc.h include from the IMX577 overlay.
- Add Reviewed-by tags from Konrad.
- Link to v1: https://lore.kernel.org/r/20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com

---
Nihal Kumar Gupta (3):
      arm64: dts: qcom: monaco-arduino-monza: Fix camera GPIO line name for Monza
      arm64: dts: qcom: monaco-arduino-monza: Add camera reset pinctrl
      arm64: dts: qcom: monaco-arduino-monza-camera-imx577: Add DT overlay

 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../qcom/monaco-arduino-monza-camera-imx577.dtso   | 71 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts  | 25 +++++++-
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +-
 4 files changed, 98 insertions(+), 3 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261218-monza_sensor-7991b14ab7a6

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

