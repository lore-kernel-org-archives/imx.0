Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736899;
	b=N9BEedCrOHrANp2qfKhXMPSUKuDHKDCs2dL59RVsIDRZmGBBv9ts3Aaof4O3/1z0khYK
	 RaNCOzzBL+hU2fNgv5//xIZBQiyAHLxMZHRXQ+4zPIBxNirFyO+bj3IVIMNbMTdLx5xI/
	 Al8h5cvEJ0H0VVwFclurGZ6gSGToFWmDC1kwW0uxZDIm3mvJgTICU9YMxsObsXuF2VQBv
	 JZ153HVGrKTpOnBxkdb7/F8IdeuB33YaX/SgItL0d/RK41ObL/vEQdgom+VD6LFmxQfr5
	 ZXBg0Yk9AAWToH/fJYZeCYnrAoJH8XnT11TprVGUkD/uK4ChALsEgzOjS3zYHw+PxLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736899;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Qn7ce+fCHPbIUzZVse+8UfgO83t1sQsKALCn60NxK2w=;
	b=Clj91O0nMZfx/Z7kOIiewG21MDyTAUoj4+dvCZ9rk7LPyFCYplmj3qyvsMLPIHdV/FW7
	 Vc9dltyGOvBgcpN8BnWCdVH9jcgWDTM+Oh3bQGenuIJeDgipfOqmynrcCzCfEY8TLRzTR
	 wq+3IiGfXkLPvSKFlW2bE5hqlsnZSQyIu3svz24cmT8NCHsXccdzcuMMIpFDJ2h/lRTE7
	 U5f7hgqvc5hR6MQQ66wlGgkUgVB6ZcAra+erfqo8S022zdYcPXeJx4u3kOy1vxMRDIliJ
	 rfgXJLLys/6Exlub71JSrQ/rqe9MCmrPxvasJymJdFHNGuaj644QNIoFXzREwj0B90g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MxnubO3n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14C5606A336
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 13:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C14C5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MxnubO3n
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 56A41205C6E;
	Tue, 08 Dec 2026 14:34:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796736896;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Qn7ce+fCHPbIUzZVse+8UfgO83t1sQsKALCn60NxK2w=;
	b=MxnubO3n/6H+f6vMSofGxywH7Dej7vJMrDIME/DoJvwIfl42CPp4Lbj2bu80uZMp1mH1XD
	PB9dwj2pfUaxZqAhQb8f7TDgfXgp2WbvNckxwHZasYp6nOYfplQLQFBFVvID76CaSAm5D2
	pazukfvfsF/JFOeGq+vQqyk56ftgH5Trme6vQEIgltrEY9fHGrI/aVH0YG8EtBRRs9HRJz
	jpOBGVZnrneJ7++kITEcfWl71rLU7kxv83dJdlJFFTpV2SHNazG/VCGd1PeD/7fr/Jk0h2
	YkqZZD64bK0ZqA8dbIDsETrch+yD71BHxwBiLCkN/mtgx+YdnI6jvuUkv1qpNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796736896;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Qn7ce+fCHPbIUzZVse+8UfgO83t1sQsKALCn60NxK2w=;
	b=CrmCs1WqkTniVbrYas1hBxyEt/oD/QqKZF+zLKUjG7IteeQbRHjBxnhU6oVpY2nz0hSnFr
	JwcGIe6F0cjW5Dcvl0jEsfoxdag67LRFEOJxgWHN1jQ/5lT46zMh7O61WqYVp6rSqsb7n6
	XmoOIu3nuDftyd3lYMBL45muu5P6+UgrnVP4203nnW+nV15TRMQtRvSJ0Y2Xe1TVTdOGHi
	ji/M1HOfwamVqxaGLetkPEy1NwnKJBBj1mDH7wmP/YlSIVlSbEbsyJhlPODKMN1V88e+QH
	v3NFRMp+XHiPuKNKC49l+Tasd3Jv9+QhWM5kMfEJq38yaJVEuSjI1Np+Whtyfw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796736896; a=rsa-sha256;
	cv=none;
	b=Qpg+wa3OvCTqUtUtNwJnDj9Vu8AfAoC57TPeEKVkPOM3+HodUGUdEZ10HnpzMcWi+N6kbW
	LrG+Myw/SZW50RTCY67bgg7Z5qMF730zEya34QZ+rQ/ZE0sftzZyNvbKCaf8kspjDK93rn
	3QklLqr7s81IKHPCNBRR1HcQJwYIiyUFeaCIZOeMSRAk13Gmcn3AQiKTbgQl7aKYq5SW5R
	PqV4D50Ahrs3xdQjD88Umz2zQV1X4a1bNQgiXYdDbqCuJkHFGQXPFW2J9Tkg70modiSb/N
	RAhkC1x44mJ/ns8qYieAMaFPyVHkqVtHTP1pCmH/kBPpBUzIhW+fTF1lLTN8iA==
Received: from ptz.office.stw.pengutronix.de ([2a0a:edc0:0:900:1d::77] helo=[127.0.0.2])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <f.diener@pengutronix.de>)
	id 1xavLM-003QPd-0r;
	Tue, 08 Dec 2026 14:34:56 +0100
From: Freimut Diener <f.diener@pengutronix.de>
Date: Tue, 08 Dec 2026 14:34:40 +0100
Subject: [PATCH v3 3/3] arm64: dts: freescale: imx93-11x11-frdm-common:
 Describe USB2 VBUS supply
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
Message-Id: <20261208-imx93-frdm-fixes-v3-3-5e42fe477166@pengutronix.de>
References: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
In-Reply-To: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Francesco Valla <francesco@valla.it>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Freimut Diener <f.diener@pengutronix.de>
X-Mailer: b4 0.15.2

The FRDM-i.MX93 USB2 Type-A host port receives its 5 V VBUS supply
through an SGM2526 load switch. The switch's enable input is tied to
the always-on VDD_3V3 rail, keeping VBUS enabled whenever the board
is powered.

Describe the switch output as an always-on fixed regulator and
reference it from the USB2 PHY's vbus-supply property.

This provides the PHY with its actual VBUS supply instead of
falling back to a dummy regulator, which else triggers a warning:

        usb_phy_generic usbphynop2: dummy supplies not allowed for exclusive requests (id=vbus)

Signed-off-by: Freimut Diener <f.diener@pengutronix.de>
---
 arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi b/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi
index b3dfe516b1d55..53bca5363f087 100644
--- a/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi
@@ -49,6 +49,14 @@ button-k3 {
 		};
 	};
 
+	reg_usb2_vbus: regulator-usb2-vbus {
+		compatible = "regulator-fixed";
+		regulator-name = "usb2-vbus";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		regulator-always-on;
+	};
+
 	reg_usdhc2_vmmc: regulator-usdhc2 {
 		compatible = "regulator-fixed";
 		off-on-delay-us = <12000>;
@@ -387,6 +395,10 @@ &usbotg2 {
 	status = "okay";
 };
 
+&usbphynop2 {
+	vbus-supply = <&reg_usb2_vbus>;
+};
+
 &usdhc1 {
 	bus-width = <8>;
 	non-removable;

-- 
2.56.1

