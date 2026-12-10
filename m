Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.77.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910532;
	b=L0TQ1TwCyz65API8onUt7eCgJ/+IvlnzXLh11FuN7TCDhStobdSCvBhvT1akh9oAX79M
	 JBebf70ROucAGpBiV+LwMoOP2kH9PM25o19aCqNPMe5cAxBDbMruDR6KvNaZIcBVg3SRo
	 uPE73hEIgpT4+heMur7nUv8CrgNJ9xIImqtdZ4s+7CgYopEzcYfLRXNNDT5RZz0ZGIKgt
	 OWY35Hd3xEcRkjdb9AMrVKFVF3WmCV9tTB245/OBLaSKV0jd2i2pkzymoKlR4BD8H8Ye6
	 JQGJY+A7jZPPQgc1znsB9LqWcDcs9cCTKc88sPtW4Gc+l0f89ZZmOhTj9aNQzhlOTZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910532;
	h=DMARC-Filter:From:DKIM-Signature:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=vzxhQ+c11OjhYn4/uOvSNaZ/T9hugYqSwmGHNVrnwJU=;
	b=LtGPFyC8U4GLaSEoOslOgMa+NcXK8mf0QBeZ1g27XVdK49FYRG8N9BcxMyFaaBW5vLa/
	 64hvaih1YGDEE2Vh1j/zV3w7QI0RRcCFNUJAc+rk+8De3HVAbq8/lcRywAmc2uOH+PelP
	 b2LmJbbNCcU0GD3kZI0hjHwrftsX61HkexZYLD9WFuFIPmjldntb1LXBsmfwwt/NYyZ9A
	 J1O93Iaripq2nJfGO6wszvmqj6m0VF0FVH1X8edAtvxqcLMRH1HZjIgeTnBBRIB+FUT8r
	 ZVJf8ZQBPaHdmSiNGPNhQGgO2yTjhibv1+QybgY/CBKVUOdNaUw8yenTtSpkWjR+gMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fris.de;
	spf=pass smtp.mailfrom=fris.de;
	dkim=pass header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=Q6TkkttG;
	arc=none smtp.remote-ip=116.203.77.234
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F1C606A32F
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 13:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F1C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=Q6TkkttG
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796910524;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vzxhQ+c11OjhYn4/uOvSNaZ/T9hugYqSwmGHNVrnwJU=;
	b=Q6TkkttGPVaEzyTMUsPim/QOB0P0TXtSvZZK+Er/Yl350zeFWqYH1oe0Va2wkdp5ZKqzpa
	3rs3PV3b1jxrTGcTUfMfASHKUKFv7D0Yt/1RLwp63DcML7hQhn/kU3MRvOkVsUxnFhl8St
	XAepn0jQKhPX0S7ShxpJZpdipwN0AJKXnRt1NSg2bWoLld/GbwXpTNFF52rHwOINJcw7Zk
	GPKcSb1KT7DybugUiq1UJn01H8CGeSqWFBAFGmgehrq4cn9gmJi7RuaOo5VED+IjRoQZKl
	wpAcwrkMxdAxeOurkCSnyvXZhfvvWyBTWM4dra6jVQzHHVEfnUbsU9Wf85bZjw==
Date: Thu, 10 Dec 2026 14:47:58 +0100
Subject: [PATCH 3/5] arm64: dts: imx8mm-kontron-bl-lte: Extend GPIO
 descriptions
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
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v1-3-48b145dd6975@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, 
 Eberhard Stoll <eberhard.stoll@kontron.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1170;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=L3HSRwulFaT/cQUPiU7BOrsq5jy+TCXrUtxzm45Yymo=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtq7c5TlwuNGmZwWpbzCrxY2hT2fjXf+WqHb1Mu7nXcu
 0I4ZlJsRykLgxgXg6yYIosUv8VrW7NYH/lj1VEwc1iZQIYwcHEKwETKnjEyrGyyZX55TDil/Fxf
 2YG5NpuX7+cU/DBxTZGD4uLvW2bqFDP8r9fo+dy5c+GV/q9n9c8buIcc0bsnsPjuj7hHpbuUFe4
 GMQMA
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216

From: Eberhard Stoll <eberhard.stoll@kontron.de>

Add names for LTE_BOOT and LTE_DTR GPIOs of the LTE extension board.

Signed-off-by: Eberhard Stoll <eberhard.stoll@kontron.de>
Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso b/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso
index 324004b0eca3e..b7559c6a173be 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso
@@ -98,7 +98,7 @@ &gpio3 {
 	gpio-line-names = "", "", "", "",
 			  "", "", "", "",
 			  "", "", "VDD_IO_REF", "TPM_PIRQ#",
-			  "TPM_RESET# ", "", "", "",
+			  "TPM_RESET# ", "LTE_BOOT", "", "",
 			  "", "LTE_LED1_B", "LTE_LED1_G", "",
 			  "";
 
@@ -122,7 +122,7 @@ &gpio4 {
 	pinctrl-0 = <&pinctrl_gpio4>;
 	gpio-line-names = "", "", "LTE_RESET", "",
 			  "", "", "", "",
-			  "", "", "", "LTE_PWRKEY",
+			  "", "", "LTE_DTR", "LTE_PWRKEY",
 			  "", "", "", "",
 			  "", "", "", "",
 			  "LTE_PWR_EN";

-- 
2.56.1

