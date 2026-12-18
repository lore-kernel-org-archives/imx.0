Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554693;
	b=iNRJB+92ETnMvT9FbKpAzRAPd1WlGb1SqIfAu9s+b5JS4vjJdQYujfAppvTnEhhGNYkG
	 vTnmXg80RTJhWnbkwV67+83PLzvAuyLeyJXgDdjGCWTgorMul9kaFbDlfBd6VLtsJvuz2
	 kSHdboXfhCEmEAecmKCHg8CyW+kyYWZasdPZoOYpm9DJTotKz8anHyRekM02NRLuCGh8y
	 OVqKyCyVeL8WmuwVPNOHjqhl9+O1gBK0Qgq0aLEHEdBBd4c5JzSMt+fyHWuvh1GQRboEX
	 hGKvcCmRL6Jbexgnr0l/rx721bf5sThj7MJArWtGXyLBhIX6WTTZNfAEjiXTBOAGmRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NFcW8yRtj2lWNa9Z/vrSM8KUuABgFXoBpf/8dQZz1Gg=;
	b=05FNLHaTVnwOL1bnVklldPP46slg9bu//efZBEmC15LKfVVSWVxDGmJ/OmH1tLn99N9J
	 cZvxKqs1PM/qABmIex9ycwtCXin/qKRFuebmbXR2+dBTLLVSod0CvSx3qnRvJGjopn28R
	 WrNvnJB6yyChARRoitjOzXL8UmgdJNFoQMDi+dr2exTIcCdqoxpyA3LCSyqQ3EBePr6vR
	 mi5SM7OJMP+6xVFv8OLje7kB2PBneBU3jPm0Xf0bCou+41PARl1HGv/ur+2iqRXo8zYCZ
	 bivVy/7g7Mz6I44cbBaiThI8J/KMLjEEfPsEfj9rryCiXSRrL813RS1Csv7zshK6SCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nvtqpZH/";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441B7606A323
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 00:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 441B7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nvtqpZH/
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386bd881d39so2743196eec.1
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 16:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797554692; x=1798159492; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NFcW8yRtj2lWNa9Z/vrSM8KUuABgFXoBpf/8dQZz1Gg=;
        b=nvtqpZH/cM6IYvlWbr0okWK2imEVoLsyCNC7nXe/HSYqasG9MX3XAUrsVfVW48SNZh
         sEJZEokzzy1oGMamGNhY6LXUGCFiWpoq5NAWAXusn/SkiUZjJMlKZtr3eDuIAg6AeyG9
         T03H7pA4O7+To7tMknkoLaCS8q08t2UQ0KcBrhvbwbqA9D5DfkFJKnI1d0GsOhUiDmOS
         rClhX4+Utt5FRbN03kyVhxxT4HWOPQXMt+SRI+5BtnUB5fpVsnEgSJPwJ05qKNmANFMx
         qSUljeviBG5b6rl93iH6pauMfsghYuwI9xigIJ82oFVhoJmPM+J81re6UYhmTbhpdR7w
         yLWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554692; x=1798159492;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NFcW8yRtj2lWNa9Z/vrSM8KUuABgFXoBpf/8dQZz1Gg=;
        b=iHSIDhfOL2Sz7I60h7XKzIDF2+AHJgqYprHAhiJYtgcg/sDsq2GLfD0RErLDSPovcz
         kTJM+HBRq6cX4bYzzUjA7KU4oocdb2FcJz2oKIdOyIRoswvhSQOWij+NTdOTDYGMTyn6
         t0YQfpph0Aq4j3YBfugpYUGAp52OnS09oWQ8GsF7Zj/IFai4F5YQXy8C7zEpyF94qPTO
         voDMYAOnv3ChUcQXbR48kFJDTVJAig07cdbpO0K4WDP+S3rqCYZGOsoA1l9qZe28hLZR
         c/V19pIGZ8iwek+F7+gSDiPCwvrssRrvOE1j9+kmklAngo2o3UFt53SBzWKmudweeyPz
         SiKA==
X-Forwarded-Encrypted: i=1; AL+hErHvwr4X+1gqWX6kH8jtod2Y8ONRyUW1yQrC6jf7uVBsrCUBkIraed8IhRViZK+5itkv4yA=@lists.linux.dev
X-Gm-Message-State: AB4q+uHtJskCSzSUzWOnZWU07Uq7q0X/y4d+sWIW//N4//b95YzDAAzQ
	yak0grgDY4W9I1YYz86I4Pscs/azgz/VgXk4v1zzCbpE7TRj6sJTxlGX
X-Gm-Gg: AZFdTZef387OGG6gTpyDyIljy7o2Orf6OaKampSENFuVr/wUUn9CWOqWW4B7u3ISqsX
	NeDa0Kvv7s1AKsoGXFj4Z4Imc7sBjVmZ/lqm/rNyuwY6R14KrVjNiAUf2l9TYeN/A3o2ikSUUyH
	SjFbnWbbh7o5c+jijvFFybZXy5Luyp1AQCBeLJ4NY1zx1itivoQYqlIJOatWRqVJSfAtK/DL7+B
	kLhpHGJXsbh8qTHr4fruQosbXrSOhs1OsM4YlMCDAbwC95EbSqFjTsSylR7LwrV3ASIDP/vr7El
	vZaMus9qonYabHloVTjwdlnsHJ8yE4wLStAyU2ee2Uhs2f+1BgK4oOZc3Wl452j1mw/N0wo4yup
	j5xsilJduCnNKebJo95f+2zJxYF19sl3ZZWL4BDhJAPHlhtG1VHyOToEWrznUSmIfUvriv9zyxv
	7vHmDHTv29tleupXKVNUbRDHtqEOnZb5NSyD3rMjl9JVgbh4pbXiVNayWsoPZgR80ko3VI+ZBop
	IemtsGCZSZO2f/tMs2vrhDqM9r9lEBPGrFcKnCkPGvKxDPj4gaX/n3JMqs3TpSboV5GO9TCMlVA
	uhfvq8l7EK/OaL45rTnRhXPoROOBQZsIjyh6Dpf+d98u0Kg6+0eoJ/4eMyOP+OLkitzglX76PBK
	qGmvZAzgxEQDuXxB1Oeuc/hrPl6VHLbUR//NiI6wN8WbD
X-Received: by 2002:a05:7300:691c:b0:376:6530:248f with SMTP id 5a478bee46e88-38a7261a7admr4461772eec.24.1797554692148;
        Thu, 17 Dec 2026 16:44:52 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:cdd0:2452:deb8:b338:9ba9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm10577700eec.25.2026.12.17.16.44.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:44:51 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH] arm64: dts: imx95-19x19-evk-sof: Move the CM7 node under soc
Date: Thu, 17 Dec 2026 21:44:44 -0300
Message-ID: <20261218004444.222895-1-festevam@gmail.com>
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

The SOF CM7 node and system RAM use the same unit address at the root
of the tree, causing a unique_unit_address_if_enabled warning when
building the SOF DTB with W=1:

Warning (unique_unit_address_if_enabled): /memory@80000000: duplicate
unit-address (also used in node /cm7-cpu@80000000)

Move the CM7 node under the SoC bus. Its identity mapping preserves
the SRAM address used by the SOF driver.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 .../dts/freescale/imx95-19x19-evk-sof.dts     | 34 ++++++++++---------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts b/arch/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts
index 264703f6eef6..7058cab01af4 100644
--- a/arch/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts
+++ b/arch/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts
@@ -8,22 +8,6 @@
 #include "imx95-19x19-evk.dts"
 
 / {
-	sof_cpu: cm7-cpu@80000000 {
-		compatible = "fsl,imx95-cm7-sof";
-		reg = <0x0 0x80000000 0x0 0x6100000>;
-		reg-names = "sram";
-		memory-region = <&adma_res>;
-		memory-region-names = "dma";
-		mboxes = <&mu7 2 0>, <&mu7 2 1>, <&mu7 3 0>, <&mu7 3 1>;
-		mbox-names = "txdb0", "txdb1", "rxdb0", "rxdb1";
-
-		sai3_cpu: port {
-			sai3_cpu_ep: endpoint {
-				remote-endpoint = <&wm8962_ep>;
-			};
-		};
-	};
-
 	reserved-memory {
 		adma_res: memory@86100000 {
 			compatible = "shared-dma-pool";
@@ -32,6 +16,24 @@ adma_res: memory@86100000 {
 		};
 	};
 
+	soc {
+		sof_cpu: cm7-cpu@80000000 {
+			compatible = "fsl,imx95-cm7-sof";
+			reg = <0x0 0x80000000 0x0 0x6100000>;
+			reg-names = "sram";
+			memory-region = <&adma_res>;
+			memory-region-names = "dma";
+			mboxes = <&mu7 2 0>, <&mu7 2 1>, <&mu7 3 0>, <&mu7 3 1>;
+			mbox-names = "txdb0", "txdb1", "rxdb0", "rxdb1";
+
+			sai3_cpu: port {
+				sai3_cpu_ep: endpoint {
+					remote-endpoint = <&wm8962_ep>;
+				};
+			};
+		};
+	};
+
 	sof-sound {
 		compatible = "audio-graph-card2";
 		links = <&sai3_cpu>;
-- 
2.43.0

