Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984198;
	b=YIMSldUwlc7feuLdXAYB+XIsMw5J0lykq2N32z0Zy2nkcZ0t1a5a+019xN1ipSVhIvAr
	 Kp6O01RUskkF2vchNEggZZ5M3qRn3qpgcIQrSidwNKVcRoNUdiYOdJvecG0sJL1gQ9BL8
	 XKlbnFgm6gktokCBvXPU11dPeMFgPr9RSe4dgF1QHi2VB48mLg2dKn3CWwKYXWVz/3Dlp
	 gKGaL40ydxoSE7coEamN2SyayFB6/fSHJC4X5tNk1qm6JqIgcZIKxd5F/Zvz+WhL1Cg1B
	 dEHuKQDET1UW1B2mOpirx35YWAVlQ+xg1mDD+Hqi82xKuUCG8wKwAhBYJD+FyWzGFaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k0GZyp/7QpHktcNKok3mv7JwfRxbsPeF89gRLgDYMD4=;
	b=M8kvvLpWwz6HZhhCC4fVrQUb5hVzt6J0t7ljAtPYeDO5EXlM4iX1RVOHbtQCv943upjW
	 vAt1qmKyiMmAdhuc/k69jbiMkdaROK8cxaglaMQJbh6gRXUo9pd314YcHbHOjUy7Vxxq+
	 0kicG+HICBGPV7N/k5JrQ80GwVEGtInUdO+q8qAeO9eMPrwUaaJSeaWnVl7JSIrqDH3pY
	 LcLsaXGFx5YiUazqwHwOrZ5HDM/ddUMMm8arCYSdsQ+1ak5551dGl3Rhy+KwH1ZxTPODD
	 5f20fimeHLXGKX+TNncIKf8LCNBFV8xqX+RhLHRBtvu8+ilSPpjFfIlxS9EwGHm6DfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=WVduhnOo;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3740606A330
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 10:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3740606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=WVduhnOo
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2d6c2339so2568725e9.3
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 02:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796984196; x=1797588996; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k0GZyp/7QpHktcNKok3mv7JwfRxbsPeF89gRLgDYMD4=;
        b=WVduhnOoFuzc4C/947CS+AjdAt4Pi7igjjxej9jeIr6dQ0Olyg6QC5WzQxOJngyYk0
         cIjZ4Q1ib864/64XDNJ89W9Hk5fAIJsAVedN+uS6gM0iTKqkB7QnaO47wGFSyu33Oogr
         qOJk78h+tal8X0OgNKyYI1M6ZEM9j7AbhNyrk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984196; x=1797588996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k0GZyp/7QpHktcNKok3mv7JwfRxbsPeF89gRLgDYMD4=;
        b=fBrqJwSiOdiPHe87SFV1dt6etPriUqoFknAC1trvnWC4qfaYZq2aD0cFStPnMD6lbM
         fLtPry6voziucMAqXNs1t31q4eHzEA3v3KvbtulHDy++k2F0h4Rh77BYQN4wIOCsJcAl
         jNlCg+rs8JwoXdq05oKQMMP+ySdOgixtoNygHANT0gi5/ses2MmIieAGJgbrn+PofJtm
         JZJD696NftldsBwaY/LkAZkexzsPd+GMOLdc49uyOpagDoHj1nbbomUF1Cf/pCHutw8A
         x3PjhsVWKAM9NWfbXgO7IoRoqUHk3vR4PtLfeLLTp4D744aBJR1RuO9V/rmIqMmcuPIk
         ImNw==
X-Forwarded-Encrypted: i=1; AL+hErHtiTCadWy3MX08ttpzRHeK7951TxZY4OS5IX++OUCt7mbrf74PeJ32WP9QaIlaLtWMFXA=@lists.linux.dev
X-Gm-Message-State: APuU4Z9TdEySsqQaiwmgj/Ap/OYST2DAqZStjz1DLQdaxc6gJ9wJbDY2
	/yjvPGOaS5XkfJPKwRTrLIaXoN1Qh81XvWf6QHFQ1qQe6M8DnpwR6ZyL4vp1arA3kOg=
X-Gm-Gg: AZFdTZdJKVgHNLaLtVbTPeyS1KPkiWPp/z0oABKyIMisl8Ei6WMYgkg8S0wDQPd9L3f
	7CLvHpUbTvhYn0VexToKQMf+CoHQE9eBoImRYB7kFDniszsVooUjF4VUNRNysepic6rdz7tGpA4
	WVUrIGsm4V+SQEiLU7P+3/Ygt3eYIVQXzvgqtMYrEO4SvvzMcpn7edZDznOkjfDr7y4th/UFmfp
	9MVX9RMdp9XJybkaklkj1JByYE76vxUD7dtgqi9LyqLzZMZG3U7Bw0YlW3XngyU2RKV45NGIohq
	rK/6HJvYXLnbSY7IonwAbqGAyGKJa63YpkcwHna51XOFMu6HiVef6Ev4zHGYKbZK7hiNyiKhRsV
	am9ckn2V0YsxFFM2bm/2W/ICthpXAWdWbO4xQRIq+owmQnTK7hqkf2WApxRtE3oowL+KbgG5ab5
	1yAON028WqtaOkuqoGnM56ZcmBTjsLPOimv6af8oyn6bRsjXZNheQZ6cpBvsenaYSA0woRKoycA
	Hh5Xu0F+fTm2uRXCv1Z5ddAyoisxsanq2IN2rclNvbeS89Diw3Dxj91wtD7DoPUqSDHv0p1XLtf
	2EMH2/4+kPnnrw33rjh9si8w6VVuGi7Qn1uuZRVj0D8y9g5b7t8NpciaPMPd5nWSQHFH0hi965P
	LIh+xDAHBO7A4IuZ99sNhaoazRERR3fQ09yuvwMebMW8x8CoAbEopNBcljGc+7Ldib4O5cZ++
X-Received: by 2002:a05:600c:e54d:20b0:4bb:71c1:3ca6 with SMTP id 5b1f17b1804b1-4bc27a253b8mr23335215e9.21.1796984196239;
        Fri, 11 Dec 2026 02:16:36 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.amarulasolutions.com ([2.196.40.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm28907785e9.10.2026.12.11.02.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:16:35 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: simon.holesch@bshg.com,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawnguo@kernel.org>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset polarity
Date: Fri, 11 Dec 2026 11:16:15 +0100
Message-ID: <20261211101618.1473593-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101618.1473593-1-dario.binacchi@amarulasolutions.com>
References: <20261211101618.1473593-1-dario.binacchi@amarulasolutions.com>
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

The reset line of the panel is active low. Fix it.

Fixes: 33f1be2df81a ("arm64: dts: imx8mn-bsh-smm-s2/pro: add display setup")
Reported-by: Maxime Ripard <mripard@kernel.org>
Closes: https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

 arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
index 98dec3c42060..5e4c3f00412f 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
@@ -96,7 +96,7 @@ panel@0 {
 		backlight = <&backlight>;
 		dvdd-supply = <&reg_3v3_dvdd>;
 		avdd-supply = <&reg_v3v3_avdd>;
-		reset-gpios = <&gpio4 29 GPIO_ACTIVE_HIGH>;
+		reset-gpios = <&gpio4 29 GPIO_ACTIVE_LOW>;
 
 		port {
 			panel_in: endpoint {
-- 
2.43.0

