Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602467;
	b=SDQe4WYKW1Gf5MWeJxij6L5GExuzl7EmCK3pnWG1B7gfsTLgYnEruIPHUbLliHKcA1Qq
	 uuC+7RYVB0UiIYy0SbAEJPZIyYh3/Y5cN6gUJD3iu1B0Q61mLTfqzIKiOyR0hvmP3RptC
	 FZ8lvzUHYLq229yPy5Wwzk+DAjJgFh6s1JDKsz88hburH8vLaxOSEezxGLKcBt6S+qxnL
	 R0L/eGXiga5qL2d3fyidvpe1sUxCaYGX+R4g/m/dNsKpdKJ+bImXUEUYfKngmfcw/6LNo
	 dyFLwn+hfV4rKatuSpT9S39W9OobzzEsqoQYAUNQ+DLq3dMkUr746YcJ+v7UVDqTJbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VNKlIEzumKJunJJ0reHHIVHg4xkQuG57MUi+hmb59bs=;
	b=LUuSsG1POuZSHPDo6axEVlhsj2jiniEQpvAvVdZtwPBnDQ22USwYBvCI+cy6f5RWQoHC
	 jrKBNMSjYWDwWUa1j0f1S6e/ruR0DvLf64mVwnafHd9NkmMJjtveP12AR6VuxHMJLkGXK
	 VNpm/UVwlB7ZrYN5ItpuCEdxMNv78L07BjSuVzpTAwJTDeRhHOmEOb2tXYSMPqBGyajWF
	 +g9KAlXhKg0ONalvbex2SJL/V8rAvabxFAEygkSMFw31e77/6wJn7UaAMIuiFUlihM0WN
	 wggONnbHE5izadEdKeKRrhxvWLGP/ACP+SvHKbovL7of3IR6Q9qyyNiAQhfkiztnXlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0Yd9abi;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5FA606A332
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 14:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D5FA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0Yd9abi
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a43c0b706so2970420eec.0
        for <imx@lists.linux.dev>; Fri, 18 Dec 2026 06:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602466; x=1798207266; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VNKlIEzumKJunJJ0reHHIVHg4xkQuG57MUi+hmb59bs=;
        b=s0Yd9abicpHt07S1aIjKmq8lVvQFZk/QVJzOlGPMBhkZRX6fTZzAnY6wx3ER1B6SlR
         pCQsYec8nt+R70FdxbG+F9rPZt5OeLngcUFpOVo283AVJCo7L/uVl93Yep8fNyboC/mA
         noWWRZCgPBZXXqbNEXzzhdmUQ1mSMM3Pc862b+kzyO/SQMBXsNUJiVax6B/CGHN+ceSo
         wmdc9PfPtevg2ovxYqLX+IJoGyev/KudXPMwuLtEz6391YVmChPJKhFdGNZ4pP8sv6ki
         qVrXv+GqVzQ0nB5EYzB6NAMQf+EPbC6gTnVCFk50gqU4oTgPDFH8WV3d5n7434oETo6X
         c/hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602466; x=1798207266;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VNKlIEzumKJunJJ0reHHIVHg4xkQuG57MUi+hmb59bs=;
        b=LOqEgrqUy7CuPLhAxMgLfqweAa8+bn2NIpRIJ5bCXlkj8LPR+BX7+LOAv1Zvgl+pFe
         Db4uQwZ2TZRwWJjlHxMsuZB//kkN0wA26NNdSOn3UoFpzLqhAwplHnWad3xldgbmGJNH
         o4qeoDH9F2ZuUBsQH01aph7epU4JcBVkOJcsb28wyz8iQ0fdA5pmRyGE3aUiombx/tUk
         0xWPDPt4vrZ0zC/m1wma1y4fWDQ/GYbNPeSLap/A8DxQvwjevrnAqphZUlyURibrwPPK
         CbfEEGRjyFilWiL2pS2HGCSLNV9TNqUKyJVOcOLBX06OhQUvL1bgwuttEdGB1xjUnLVe
         ngBg==
X-Forwarded-Encrypted: i=1; AL+hErGgT8SZj7GxVzbBtfPWFrCIRJH+pd1vrm1GFJ9zkE1GEGRoTlgjw0Ov17KflXbeugRaIYw=@lists.linux.dev
X-Gm-Message-State: AB4q+uEPdhfGyYn4nYyK0gR2mijrunwNFFmQ3DcmR9n41BADcjxhxIjK
	nSozQfhatfm9wlw5xJk9KStSmCQvUlCaBMxnkjB94Ee+YKg3WFV2Sma6
X-Gm-Gg: AZFdTZdEd7fW4V62icTvLHWJOGg+vKp+WgWuycBFsmk3tPQukU7FD4sI0SaYh3wOnI1
	Fnw1TskTOPEhfbQ0HKtA04kDcxsM6zMeku7zkPsM6YfFJFmOpDPCsxkkmbkRJ2e10HBr9R8DI+E
	5wXvfa8QwWoyMdixQA6Ge9gwKZMTVCNBL3Z8v7VrFwvXFkvciyFJDAB69xShcpUH8XMOALP4wZw
	+cT6uF31iqkDkIgcEkV40/tvQ1SrwWSpcGPyVBRpXc75fnUgqULd4tExA52tNbDxMV8sAA9h82m
	yHIcSuVSpunimiTVXS8BdaU1NYrABo/SYClHGw5ip/VC8g+eu9Lfs+sIg2Ajh56D28svqLaKg7n
	UpX01wmAtB4zz49jB5jfhQsKnHefmITlohqkXTKX8Im6UIAMTlXtqSJvIC+W7h+DdS+gDYJ1Ica
	+Q5fARxCyA+wSqHUEDkW6gLzSGBQf2rjb2Tzx0XCiRTdbyKOYX1h7HHYt2HXiTltGo3fN2K1BPm
	X/j3Y2O4mrGg1Zi9ACGQOE6wvFZTbeBKY79doAv7h2cMoBrkXEB01V8x8ovaBDowIx8ktOFp+3h
	uYXtc6cVhxf1vRCxuTI8iCEw0c42I3YhIa25KN/fW5YirXiG0EfDqIDSUTijTnUB46tpqkTkd+E
	FTgmaE4DrRoe81AhoxOxr31BfMMvhbgHo0JZvjkUT1kZu
X-Received: by 2002:a05:7301:3c0e:b0:387:428e:611e with SMTP id 5a478bee46e88-38a725fc313mr6355151eec.23.1797602466307;
        Fri, 18 Dec 2026 06:01:06 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a801:4013:6475:f87e:217f:a218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm32284403eec.1.2026.12.18.06.01.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:01:05 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	alexander.stein@ew.tq-group.com,
	maudspierings@gocontroll.com,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH 1/4] arm64: dts: imx8mp: Reference existing LDB endpoints in overlays
Date: Fri, 18 Dec 2026 11:00:51 -0300
Message-ID: <20261218140054.34765-1-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The EVK and TQMa8MPxL LVDS overlays repeat numbered LDB port nodes
without reg properties. DTC checks overlays before applying them to
the base tree and reports unit_address_vs_reg with W=1:

Warning (unit_address_vs_reg): /fragment@4/overlay/ports/port@1: node
has a unit name, but no reg or ranges property
Warning (unit_address_vs_reg): /fragment@4/overlay/ports/port@2: node
has a unit name, but no reg or ranges property

Target the existing LDB endpoints directly and set their remote
endpoints. The base tree supplies the port numbering.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 ...x8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtso | 18 +++++-------------
 .../imx8mp-evk-lvds0-imx-lvds-hdmi.dtso        | 10 ++--------
 ...x8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtso | 18 +++++-------------
 .../imx8mp-evk-lvds1-imx-lvds-hdmi.dtso        | 10 ++--------
 .../freescale/imx8mp-evk-mx8-dlvds-lcd1.dtso   | 18 ++++++------------
 ...x8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtso | 18 ++++++------------
 ...mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtso | 10 +++-------
 7 files changed, 29 insertions(+), 73 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtso b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtso
index 4008d2fd36d6..aeed0b4fdafd 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtso
@@ -27,18 +27,10 @@ it6263_lvds_link2: endpoint {
 	};
 };
 
-&lvds_bridge {
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&it6263_lvds_link1>;
-			};
-		};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&it6263_lvds_link1>;
+};
 
-		port@2 {
-			ldb_lvds_ch1: endpoint {
-				remote-endpoint = <&it6263_lvds_link2>;
-			};
-		};
-	};
+&ldb_lvds_ch1 {
+	remote-endpoint = <&it6263_lvds_link2>;
 };
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-lvds-hdmi.dtso b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-lvds-hdmi.dtso
index 9e11f261ad13..58448837df6c 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-lvds-hdmi.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-lvds-hdmi.dtso
@@ -17,12 +17,6 @@ it6263_lvds_link1: endpoint {
 	};
 };
 
-&lvds_bridge {
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&it6263_lvds_link1>;
-			};
-		};
-	};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&it6263_lvds_link1>;
 };
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtso b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtso
index af2e73e36a1b..f9366721b084 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtso
@@ -27,18 +27,10 @@ it6263_lvds_link2: endpoint {
 	};
 };
 
-&lvds_bridge {
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&it6263_lvds_link2>;
-			};
-		};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&it6263_lvds_link2>;
+};
 
-		port@2 {
-			ldb_lvds_ch1: endpoint {
-				remote-endpoint = <&it6263_lvds_link1>;
-			};
-		};
-	};
+&ldb_lvds_ch1 {
+	remote-endpoint = <&it6263_lvds_link1>;
 };
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-lvds-hdmi.dtso b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-lvds-hdmi.dtso
index 527a893a71b2..a1a0feec7db0 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-lvds-hdmi.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-lvds-hdmi.dtso
@@ -17,12 +17,6 @@ it6263_lvds_link1: endpoint {
 	};
 };
 
-&lvds_bridge {
-	ports {
-		port@2 {
-			ldb_lvds_ch1: endpoint {
-				remote-endpoint = <&it6263_lvds_link1>;
-			};
-		};
-	};
+&ldb_lvds_ch1 {
+	remote-endpoint = <&it6263_lvds_link1>;
 };
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk-mx8-dlvds-lcd1.dtso b/arch/arm64/boot/dts/freescale/imx8mp-evk-mx8-dlvds-lcd1.dtso
index 1b71890d43d5..dc08bb286efe 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-evk-mx8-dlvds-lcd1.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-evk-mx8-dlvds-lcd1.dtso
@@ -60,18 +60,12 @@ &lcdif2 {
 
 &lvds_bridge {
 	status = "okay";
+};
 
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&panel_in_odd>;
-			};
-		};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&panel_in_odd>;
+};
 
-		port@2 {
-			ldb_lvds_ch1: endpoint {
-				remote-endpoint = <&panel_in_even>;
-			};
-		};
-	};
+&ldb_lvds_ch1 {
+	remote-endpoint = <&panel_in_even>;
 };
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtso b/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtso
index 129b02a69ccf..8d8998149c79 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtso
@@ -52,20 +52,14 @@ &lvds_bridge {
 	assigned-clock-parents = <&clk IMX8MP_VIDEO_PLL1_OUT>;
 	assigned-clock-rates = <0>, <988400000>;
 	status = "okay";
+};
 
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&panel_in_lvds0>;
-			};
-		};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&panel_in_lvds0>;
+};
 
-		port@2 {
-			ldb_lvds_ch1: endpoint {
-				remote-endpoint = <&panel_in_lvds1>;
-			};
-		};
-	};
+&ldb_lvds_ch1 {
+	remote-endpoint = <&panel_in_lvds1>;
 };
 
 &pwm2 {
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtso b/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtso
index f6aaad91d7f8..5dfeacd5dae1 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtso
@@ -42,14 +42,10 @@ &lcdif2 {
 
 &lvds_bridge {
 	status = "okay";
+};
 
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&panel_in_lvds0>;
-			};
-		};
-	};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&panel_in_lvds0>;
 };
 
 &pwm2 {
-- 
2.43.0

