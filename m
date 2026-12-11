Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002326;
	b=d1PU+/DXKVrUTnK1xpe3KCoOCeG0pHI1gozd3MEL1dRBUMAcu2f1he43Oivx57PDtb8k
	 nEQli7GNr2D/zynxFNBg4FZSIALPC/3H91lHy8K8/B5u7zh0CPkGKgYJEynYuZFht0fzZ
	 yuCScSlmDc4+tmfT0Ti/CJJjGDd/Lh3jfFh6Ml8V2Wcs/szIu9/WzmJDo41Xe4wid3+H/
	 D/V8MBy4+fkzOe+UCRt9I0el364eDy9Cpa0v6KljI9N4Gjll9PMZ0GWlSUTLWkrfFYG1k
	 eVl3eRstGGk6mZVvr8piw7ks532tbmHhoG9lnLqBK19mJtExLWGaaQICgC/6nGhAPYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aBwMlW/F7TmnTFlVXG9FEW4xHPV77zIhCBh6J6wW/qU=;
	b=5OqS75JetNTM6GNanBLvsyDq6bWSX4TPnB+XdHatuvCqtVO5mJniDokY2uN5kXmo+QHx
	 +vVPfJs9B03/sNaTOl0nsMj61bwuXdDYZ2rLqUO7QwNxsTX6QYEXmQ34ZbWswOh/CKcHi
	 FubTY5u52YkaZuOky8TR4yCnSgofZrqQizWrAZfMezCExWBOchLAxI0et2BZ/LIWuEcao
	 WxsOhn5OMCiXiIApIKbPPV7IQlSGLXVoyPsT1FB++/A4XYxGntImENrVPCYl47RLnxYyf
	 jvs2pu5vQM3bCngDAv5kKJFc3nn1/Q11TQpNq6y6glK5ijGwWm02OBteVIcz9tbLHtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8U9+y7B;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A98606A31D
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 15:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8U9+y7B
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38747f42472so1512889eec.0
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 07:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002325; x=1797607125; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aBwMlW/F7TmnTFlVXG9FEW4xHPV77zIhCBh6J6wW/qU=;
        b=g8U9+y7Bx9YxQMfuRHobkKl0hOAVxe4B86EgjMiPhKVm8/EL4xEGrr5tcna42k1MqT
         IAS2uJyN/xdB+sJlYa/IjOgSHGclBcc30YkuvAY3SQXPpb6VvL/Cm3YglMFQxaKubfqw
         +lSPUURNaEZCgP4V1O/ZTQ2outM7plJrr+NewxUVhNyaZwafXYPkAf9nW8qzelfFwIOh
         nVqoy3CDfJHJsYcU0XMjjcFLVFcphJsQQRamliVegZkVQLuGW2I26z0/CxLjlta7P9N6
         fleRDoNf9sBpJNStDqvZinfL+Og/VL8niKQpDsfodDyHm1/FRkpGyOUYCwmXv3kJG7jg
         39Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002325; x=1797607125;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aBwMlW/F7TmnTFlVXG9FEW4xHPV77zIhCBh6J6wW/qU=;
        b=keq3lJz7Z/8ScLX17156TodYnhIp9tR1V1jkNEu7rNZotHcscru/Y31s3OBYji4VO4
         /cUZyzCEHnP00tk/hVrNne3Lx3cKpm8VTRw65h7MXBaPBC+dX7PcqRhE5hcM/IKDsGY6
         MoHjseuCss4KYZSuLwgmOCLXUaorYcqamqR37nAd0COiuUkVO5IhsG68vMbF3s9j+a2c
         f0rr/F3XuP+AzorrZUUCSiKMz2/fkDv4LMlanyHwFy93x1YMu6mhaxJYRL597F11YN+Y
         5zY3vOl6UBChOLF/SpIzDDFLjoU7eFKCRtcqE9fbUtMLxBjb1fsJzvbPMzOVX1ogrhNr
         S8Aw==
X-Forwarded-Encrypted: i=1; AL+hErFEhvr4aER3r2r2aTrPSsxQuMigaSVzScf4TvXv9T18ydL8fQkrFWXpdjPW4X+jvfzqcDY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHGVlExS6bMi7Zk3l9ak+ex/bOHWhHQ9yFWhYxg6OmY/HY2FygA
	fCdgePyCrTRwV5ShGvBuLiXiss+KbU1mLveXkAGxQ0pjXfpbylWTPiAS
X-Gm-Gg: AZFdTZdKcGMe1JrFV7ZW3KcUv9kKaG5ae4xPYTCHjWlI+F3tKP/e0JI5wcFR67w227s
	IsfMDXQYV88T3+L360yHnR9GHbJxKq1y2B0GicI/t6X+RSWN2nzxOsYbqBObM9qMQvCA50iJW9S
	bja5S6BBM//8Cif24qELEwYtoltVkUNjv1zXQSq+pEtnKty/F94CyPUAvIN7YHu4X/A0rQD2XUq
	Z1wkXdBLkDtY87C2UPrkty7mjMi3+x7uInGgsMmiNRCnRELMqxauLzmDILELXmtTp7kVxfcx2k+
	nryKygCScvpJYpNzTZ7ZepGAiD3PGnrnkftgmd8olqou8T4jOVnLl2rY0G0BVfvCINPj3ciElt1
	iIcFC66Nr1606wkC3I2yCyxYHBisj6nxs1zUl8OhqQbj5/dRbi7qZlztAMxV69SOHgwfF5Q9pdW
	rX0DPz0dSRmvhs4pZZK1M68scLJNb37BcyZv0YBZHKvgljx7DJmbvjiZnvcc9N/Ucl8sGNbUaPT
	TAYAmXSipw4v9Gj9Eu1CGlirXQoBz77szzUdwU/SdeMsRO2Wk/3Z18uCKsnQnrvhtFs6iV/BGnc
	MYlMBctFH1kcXrTDzftMsmChXtVSShrutQZ2VXgtW9dzoKYLC/+wOg49hUvHmKYochp3oa+IaVP
	iFZs4oa7SRXC75lt9EbuGff4=
X-Received: by 2002:a05:7300:6c84:b0:387:db0:ed7d with SMTP id 5a478bee46e88-389e361240amr2882195eec.15.1797002324912;
        Fri, 11 Dec 2026 07:18:44 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:cdd0:dd60:6cdf:dbc4:2f17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77f1dd7sm6483332eec.28.2026.12.11.07.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:18:44 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	stefano.r@variscite.com,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH] ARM: dts: imx6ul-var-som: Encode Micrel RMII clock select as <1>
Date: Fri, 11 Dec 2026 12:18:31 -0300
Message-ID: <20261211151831.898287-1-festevam@gmail.com>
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

The Micrel binding now requires a value of 1 for
micrel,rmii-reference-clock-select-25-mhz. The shared Variscite ENET1
and ENET2 descriptions still use a bare flag, which triggers the
following dt-schema warning:

micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'

Encode the property as <1> in both includes to fix the warning.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi | 2 +-
 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
index 6b1e34347bec..083a13a19180 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
@@ -39,6 +39,6 @@ ethphy0: ethernet-phy@1 {
 		reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
 		reset-assert-us = <100000>;
 		micrel,led-mode = <1>;
-		micrel,rmii-reference-clock-select-25-mhz;
+		micrel,rmii-reference-clock-select-25-mhz = <1>;
 	};
 };
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
index b29fcdc079e3..d410dcca4866 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
@@ -34,7 +34,7 @@ ethphy0: ethernet-phy@1 {
 			reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
 			reset-assert-us = <100000>;
 			micrel,led-mode = <1>;
-			micrel,rmii-reference-clock-select-25-mhz;
+			micrel,rmii-reference-clock-select-25-mhz = <1>;
 		};
 
 		ethphy1: ethernet-phy@3 {
@@ -45,7 +45,7 @@ ethphy1: ethernet-phy@3 {
 			reset-gpios = <&gpio5 5 GPIO_ACTIVE_LOW>;
 			reset-assert-us = <100000>;
 			micrel,led-mode = <0>;
-			micrel,rmii-reference-clock-select-25-mhz;
+			micrel,rmii-reference-clock-select-25-mhz = <1>;
 		};
 	};
 };
-- 
2.43.0

