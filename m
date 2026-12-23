Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022514;
	b=F+t/IORHXSplW5X3izGnBDU/IzD08uYKOqEb5FpALRCAqIanaNDuKt5p+6SJwyVnWdjE
	 6LCR1zOBKdsVkPPHjDcVHyQaXh9oxOCil+9hhRNNRp9s/tfR1f4hCyf04YJG6Uf1cDdzf
	 /Mg5uVeiOTeMis5ZFNCP/912VM0XU+Dyy8ArRIG3aNhT/yMCXTVziar75s4R0mHu4jNet
	 tDFDHD+ZeZACKTlEp5Ml+z6qOoum3IQZ4/AZQccOIo7cHzvaobuH2HQcs3KVrx7qhMQX2
	 dVFgsU48ncZe7Wk/8MH/M3ITxN76I6rNm+q1x1ffYiG2Ft2t33qgRvVCln0PzicP7zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022514;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KF05g4Q5qP5tPIvryIbwiTKZyrmfOuM7LnRLMUS+9Go=;
	b=x0x1HfVJROT2TYg+Zoq42PCdAXyP7TUzNYnoEtPLdWi7g1kfd1EsqpmwxeLiUZ79OkAd
	 gT3Y2xgPf/9xjsa4ojnU3Dsn8mYVCBK3hZIPhPlMWftHB6cbcgWi1ZkQUcjhU/j/1ADZl
	 MmpESDfJwCLfSj+iu43IjGCtiGM69xYtzPpKRxDGQ42UuRI4W+ASUmQD3Js7AeN0woRsa
	 M6MwMTTmTcwuajgiESASPe3iiD/v/U48r+Sj/D31G5Ar1q1bIv4PWD+IXUvJnlLv5G5Lt
	 o0UWN7C+ubp9WVFLqIL/xFHGUhqG96lwkT0jni/DkH3K2lrR+TGeIsUln/Fw+yGjRtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=zv2h9fxE;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC8E606A333
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 10:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC8E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=zv2h9fxE
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id D69BB213A8;
	Wed, 23 Dec 2026 11:41:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1798022510;
	bh=KF05g4Q5qP5tPIvryIbwiTKZyrmfOuM7LnRLMUS+9Go=; h=From:To:Subject;
	b=zv2h9fxEQqAtOusMyYwRwXZAYUApfaTBGcRzV87zv7QLuFwWTIq8U1OWYIBE0rvxq
	 sMDWlgXsmaZlLsiJJg3OqrEmHBUVom9w4+S55XkqW3Jjxv/ZwN88X3uHPR55rzNrRA
	 jkuqA75xPrz8rtL9zMcbZEME7uAc3mx1MYYe+h1ZjlH9yJJuwors8vCv3/wqDht1vi
	 A3TZWQc5RuCTs1cJ1ow5iZmZelybUkVN/H68fJEVrnM4LEhh5igwre7UFeJJh0lqGm
	 7f3ISQOmcdjoK5jyQ2+LCS3snA1uPetIlfRJuwRApgCuOB6mcqfzYYZt/ef6fM4V/G
	 u8OHidx63uyxA==
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Linus Walleij <linusw@kernel.org>
Cc: linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v1 1/3] dt-bindings: pinctrl: imx8qxp: add ENET and GPIORHB COMP_CTL pad macros
Date: Wed, 23 Dec 2026 11:41:37 +0100
Message-ID: <20261223104142.130916-2-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223104142.130916-1-francesco@dolcini.it>
References: <20261223104142.130916-1-francesco@dolcini.it>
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

From: Francesco Dolcini <francesco.dolcini@toradex.com>

Add _PAD macros for the ENETB0, ENETB1 and GPIORHB compensation control
pads, as pads-imx8qm.h does for its ENET ones, so that a devicetree can
configure them by name in fsl,pins.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 include/dt-bindings/pinctrl/pads-imx8qxp.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/dt-bindings/pinctrl/pads-imx8qxp.h b/include/dt-bindings/pinctrl/pads-imx8qxp.h
index fbfee7ecf844..35474d15f93e 100644
--- a/include/dt-bindings/pinctrl/pads-imx8qxp.h
+++ b/include/dt-bindings/pinctrl/pads-imx8qxp.h
@@ -747,5 +747,8 @@
 #define IMX8QXP_QSPI0B_SS1_B_LSIO_QSPI1A_SS1_B                     IMX8QXP_QSPI0B_SS1_B                  1
 #define IMX8QXP_QSPI0B_SS1_B_LSIO_KPP0_ROW3                        IMX8QXP_QSPI0B_SS1_B                  2
 #define IMX8QXP_QSPI0B_SS1_B_LSIO_GPIO3_IO24                       IMX8QXP_QSPI0B_SS1_B                  4
+#define IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB0_PAD              IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB0 0
+#define IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB1_PAD              IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB1 0
+#define IMX8QXP_COMP_CTL_GPIO_1V8_3V3_GPIORHB_PAD                  IMX8QXP_COMP_CTL_GPIO_1V8_3V3_GPIORHB     0
 
 #endif /* _IMX8QXP_PADS_H */
-- 
2.47.3

