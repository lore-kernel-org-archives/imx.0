Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736898;
	b=xvvBOwh10CkGOWUmi6A9SALP4bnh9fi9bkT3A6/HghPiLDsdo9GNM9yHQ3o4T36oq+wa
	 Me/lP7DrlpcR0l2w/91QHaUd4Qp9c/rgEtFgsMkbz/jBPcLnboZaQbTi6P5mUSKIC8geH
	 Bocl7S8JvDfisKcnJNyBYyYfgzM5NR61IeQh/qxlC1EobNav2dswdPBkIHrRLYQq91Zyg
	 E1COiHQ11oB67t/o2d3y0WCXhdp/rpFHl3hjVgMtvOBRLA3Wgy1opRk7xLGZ5h/jFtPhV
	 vsduQkVgYgSQ41KzSWfnJ0AGCMbXMAb2mokBFyFVDBIOilbxEgcy5RxP3pA1lfB4bsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=t6XMgxwOYLVvoDxxNvSq0zNpxhPrIZJsGfYUjrYAMLY=;
	b=ANEkEn7sTUFHjUF4fYzmzV11u0m1qgc7tg52LGVV1547qBDCvgDnjQoov3NvGCvn8kjc
	 1VK1+rhMBBC9cg29nm61asz0i+Fsol7zy7qJLXN6rHYKLx7U5/ODpo+VpxEm5rHxJgou5
	 hkDRJwS3tqKa+GFlqugE8pETx52PcvYx9UUqwtHJeb5q/CV0nKP8EXSaNm5ep54ytZQfo
	 YUp85M58v2rIXtAIlVFk7aYl2RidMGJAYnGvbNIKGFntebcQTNOpMy6gSk+mH1QqXQPSz
	 93V3AqAmDcBiIA/hhGbvFb2I5uZoOYC0NYkxCZePokz5gpAHa7JcUvoY8SdMPgOglLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TqFqB2ey;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DD7606A330
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 13:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6DD7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TqFqB2ey
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2ACB4205C6D;
	Tue, 08 Dec 2026 14:34:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796736896;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t6XMgxwOYLVvoDxxNvSq0zNpxhPrIZJsGfYUjrYAMLY=;
	b=TqFqB2eyTWzKXaobjnje7ZxgTDz7nrOjMLLTH00edQJXfUQkt48FjNZXKhsc9966S+XfJe
	tyOP6UsgWSJJIm7PAzImRp20cFe5wOVgQcxTQbQHsVdTEG9bMbeyD8uMjmjA0W/JI+0ExL
	cR+QAWZYMVFGLn3eZOXAZxoOr7Nj/dJpCWWktsV7FW4ufkwcIKK06pXpJ9vADnsXTuZw0h
	wfhibze7W7YI/XSMDhf3cMCySXiVH70wwdJU+nzFWfGXUrSlsbl/zk0Pl0aw8GBov/NZcx
	MExpYJYaXjPcHwnGvtIb67Lfc78l5dYWONwFvNoiWg3xHKWPEIRyUVA8/epSrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796736896;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t6XMgxwOYLVvoDxxNvSq0zNpxhPrIZJsGfYUjrYAMLY=;
	b=XUVQX2EnEnc6827FV3IrOr3MpIL5iRQ+cmDGvR7vwgz8Jht10NiIAWq01lGCE4Y6Hv7bwe
	VErdhWymXaSNB0ZHY7a+ckbdX4VbQlLkky5DQQsJ0lir9FR+4aKeiwBn37fHOkNtEQhmjC
	0qUT040iXw+MAcxmOiQaQSin/CF4PVz9WFeoKuD4wri0/Tx/CxIkfjKWykLKVup7tYi27a
	4uRiIXcDmuVZfYQuFJfx8jno0CzVLIHYddFDom9ahTjwxMXaUnz2M/D+B2jq8NcCnNDtvN
	buTfnSnoM5N6qU3xTW0M/I7ka0Xx3SZGs2DPlT8zdGGMkmI/BixWLWROgQiuUQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796736896; a=rsa-sha256;
	cv=none;
	b=dO5uOmFsP6TSTCCxMohziTYPCiUv67rrXOvXgeFaHqF56nSVdt+PCT9XEq7QMzL4h0pnHn
	5sOS4FcdHKj5W3627Kjlt/sSi9Dy5knPlEm+V+GHbE3jG/0ZK/89zZM7gvDhBjoaeiFkNv
	IOYBWQ9JdyAYyKItKEDKqBOxpw1VJnCz2wKApbqw/o8DvQF6AHo2F0g8+zshPp/C4U+nlY
	l7DTvpE7vKph2T/eaPijWd0N//HcM92971pilEq98rOrKsD7lf/uXBUOt7W/tcXxGmuJk0
	gsBgQuEvM5gVSeC/oKMsyS6bZC7Y17T/qz2JMpenFdhdw/4W84trLZw5dfuQwQ==
Received: from ptz.office.stw.pengutronix.de ([2a0a:edc0:0:900:1d::77] helo=[127.0.0.2])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <f.diener@pengutronix.de>)
	id 1xavLM-003QPd-0H;
	Tue, 08 Dec 2026 14:34:56 +0100
From: Freimut Diener <f.diener@pengutronix.de>
Date: Tue, 08 Dec 2026 14:34:39 +0100
Subject: [PATCH v3 2/3] arm64: dts: freescale: imx93-11x11-frdm: restrict
 USDHC3 to SDIO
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
Message-Id: <20261208-imx93-frdm-fixes-v3-2-5e42fe477166@pengutronix.de>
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

USDHC3 is connected to the onboard Wi-Fi module by default and can
alternatively be routed to the M.2 Key E connector. Both interfaces
provide a 4-bit SDIO connection.

Add no-sd and no-mmc to skip unnecessary card detection and avoid
the HS400 warning from mmc_validate_host_caps():

     sdhci-esdhc-imx 428b0000.mmc: drop HS400 support since no 8-bit bus

Signed-off-by: Freimut Diener <f.diener@pengutronix.de>
---
 arch/arm64/boot/dts/freescale/imx93-11x11-frdm.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx93-11x11-frdm.dts b/arch/arm64/boot/dts/freescale/imx93-11x11-frdm.dts
index 6e8351d120160..40997115e4a26 100644
--- a/arch/arm64/boot/dts/freescale/imx93-11x11-frdm.dts
+++ b/arch/arm64/boot/dts/freescale/imx93-11x11-frdm.dts
@@ -73,6 +73,8 @@ &usdhc3 {
 	keep-power-in-suspend;
 	mmc-pwrseq = <&usdhc3_pwrseq>;
 	non-removable;
+	no-mmc;
+	no-sd;
 	pinctrl-0 = <&pinctrl_usdhc3>;
 	pinctrl-1 = <&pinctrl_usdhc3_100mhz>;
 	pinctrl-2 = <&pinctrl_usdhc3_200mhz>;

-- 
2.56.1

