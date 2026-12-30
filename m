Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798672937;
	b=UTaLw5UPguvhFRzkbm/qmP+6nnj26agQt1qInYHwrm97AlUAb6YCmv+pM/3sqBsJBD+U
	 wJaDAsFfW8/uINW0Th24d7Sir9EsmoQdSjQET6tSVbH5TmuzVpRfZqQsmf9ZiZypbshEs
	 HDnUU+0ll4xJ2UgUg+e00DCR8bObo0RrB8R5O5vN30UehtQNKShQVoDi6DB5KgCVH2p9D
	 /F+RQKwK/6A30WAFJeN3LuMBIl6/tI3k/YMFTFiOPc6KY7Tc7BhIha1PKLBylc9LR0bbV
	 qsuBkei7VdSH+tDIJJf5Scp+ojlJo+U3vtHU5GcYqPHeRySq/u6KwyHfFCLbqCbpxsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798672937;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=9ZQpCHQ9btAO/dXPv0pEtryXFATnW6y15+03vxJvfbc=;
	b=XiHayS88wG0zZnMPGzt/AjlvV3VFJgnAtzMyDDB73hz5Ut3aGkYnDO07j8CGsT4KX6WD
	 Uk+KReD99g5gXYz1/7aacwiV8QE46iRV/+PjgYpfOxNMyrjlNIafMeZxl7FerySRijVeZ
	 i3XGUwPb2A4Ul3bK/BwFv9Z4Noevcf5yAp0PaCq2DpKYTxj88GnZcHua+HA78kZ2cnJo1
	 FWCS1CVlE57nJs8x/c5dXPVeot7i2epVW7xEaBGlFVIcbw9Aq8+P9OMTTQSXalgeBg9BR
	 e1H+GyqtO0edAtcAGYGzurWWpBwTjZBj/Q8i3psiKjQXbzX50hUSpZxrplI2sizeisg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=bHzzuASu;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA2F606A31F
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 23:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA2F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=bHzzuASu
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 04A2E108AA0;
	Thu, 31 Dec 2026 00:22:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798672931; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=9ZQpCHQ9btAO/dXPv0pEtryXFATnW6y15+03vxJvfbc=;
	b=bHzzuASuFqhOZpIppSl1s0AUF6TV1EBBaV+CWlRJSUBRS1h8jY3iWyCOHfSesRNEA8sLSn
	A1qBlfQwqU/WBCPdbCeBENxh4qYO7PDSiv26vYMuI03CYLyqv1srsTWfJQvicLP8Q/NLBt
	POPfqVKDHfuyOpELnNQozteylbsLSU8fd5DPAX61SIPfeQrJjlVKvqQCZADo5495NVwSkw
	nPBMltbgMiq9kRrirzTb+cRwqneqp014ytKzhJNh5GXQr8ihWl25oGZbNM8+MMKVWo0gSj
	d1BcAWx2iOnMFR92MNj8RK9OBty3f8DkpA0RU0XBZjjYp2QB1AvHlItYwpeP5Q==
From: Marek Vasut <marex@nabladev.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Marek Vasut <marex@nabladev.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev
Subject: [PATCH] arm64: dts: imx8mn: Disable RTC pull resistor on ifm VHIP4 EvalBoard v2
Date: Thu, 31 Dec 2026 00:21:49 +0100
Message-ID: <20261230232205.376943-1-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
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
X-Last-TLS-Session-Version: TLSv1.3

The ifm VHIP4 EvalBoard v2 is populated with on-board pull resistor for
the RTC nINT signal. Disable unnecessary in-SoC pull resistor.

Fixes: 5eb7405db99b ("arm64: dts: imx8mn: Add ifm VHIP4 EvalBoard v1 and v2")
Signed-off-by: Marek Vasut <marex@nabladev.com>
---
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: devicetree@vger.kernel.org
Cc: imx@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
---
 arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
index ddfab6e2795c9..49f9b8398cad9 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
+++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
@@ -211,7 +211,7 @@ MX8MN_IOMUXC_I2C2_SDA_GPIO5_IO17		0x1d6
 
 	pinctrl_rtc: rtc-grp {
 		fsl,pins = <
-			MX8MN_IOMUXC_SPDIF_EXT_CLK_GPIO5_IO5		0x116
+			MX8MN_IOMUXC_SPDIF_EXT_CLK_GPIO5_IO5		0x16
 		>;
 	};
 
-- 
2.53.0

