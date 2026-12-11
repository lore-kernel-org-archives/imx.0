Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997430;
	b=GHzKHN8qI7liyi7NY9Zy07HTYQ9B/wHOu/kHl0+8UyZSupXvfXDi6prT4aIM0P5bL+j+
	 XEIlgw1FGFF5QQ5pxFpXszYVUDQWQIwTb/YEVRUxzRPVx3Qj0/X5cu5HvQfvzA50nj3oL
	 SPhAKCQvDdUdRPPnW5WlDqLd/VqgjMqFter56zuiPjYITeVSm9iGpbWocqpAEpEAgqUm/
	 z7eGuEMYifDrur7t5Om+X0U/IEZdgwAdNZwc8xDDx+fz6uYTrps97465FyWKc608brrJW
	 TxIXMJHupuw6IwEYGl4aVpOLd0MonhzZfYiXrgbdCSfw9hF/7H393OrIKz1rswhqASg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oT+SO3Grz+RECdBuXMeHjoZOh0NFjKAG/FIwSfOLmiI=;
	b=XeSQgx5J2I3GrI6ua133P00BC5mJLpH817QH+2Ck9xtiDOJLqRMfHE3T87bBkY9vAamF
	 7pHJp22v0dwHRQDbjBn/gUHbTmpnr/yKBSlrawtA3zlbTQCBXogOUrOYNm9mzh6NMT7cj
	 kbgvSXwC5Jp3z58CrqeY4TlBet5I4/kDYq6wBJHn94rV/1GY0ULyco68/dm6+X0pwKkMx
	 VVMd4sL7D7O+qIOS5vDlnduJm/KvPGq4AOpPVfRAYcwGrLrd2ECzAQ7W8tHmEm1DvU8DK
	 ygLswIcTw6TAgObt8OhDTW1EpwotmwDjv3GWM8ASx0d3T3k/enPjo049TY6YfliIdkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GyUVB8PF;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C01FB606A68E
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 13:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C01FB606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GyUVB8PF
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so8442995e9.2
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 05:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796997428; x=1797602228; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oT+SO3Grz+RECdBuXMeHjoZOh0NFjKAG/FIwSfOLmiI=;
        b=GyUVB8PF4PofAdJHOz+pESEnQXIRkye47k/01VJR+tMUwrCEjRbZ0UxtPSUzMlrlWf
         sa3zoZwHRdP65auQdhBrj+3kkSWN2UGDMx32gEBz+XphUVuQSb9gYzOXXYGzPUpWKP3/
         ATCKL/RSNjiqmK5A4noTcWGSAZi0T7oiCiU5k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997428; x=1797602228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oT+SO3Grz+RECdBuXMeHjoZOh0NFjKAG/FIwSfOLmiI=;
        b=wcPSKzczgAXIRHFvU/25WU6bO+iSkPA2YFJCwxyJF2lVPKfrV/mkuEMdYHF9odkyVt
         IaLYDVtFcLARSq1mAkB/3cFoCncAnBi5HnnejsNRkQS33iaOoHnPq+5GOdEmCtpliC1I
         PAEx9LB2JLJ3k2YZOBHcSnaiO3tANRpWd0Q7krsczaYbb87y+ls35tk5gyzZf1lkTH3a
         RL1G+Zs589cfjrCMpZYwR/FB5Jrbp++z9k9NltHDd9r5kSwNChsOVeuvxQGHwkI7wOch
         SEIvt9MSe/DYo+pFP1lFxHyqQEsdO4N8GV3XqsSzqK4mXR6gVheQncCneRDRl6xLR1N6
         yEtQ==
X-Forwarded-Encrypted: i=1; AL+hErHO5oPhvUoTO3koXJZr9+mfl3LF1N7oKGY9OfX6psUyiZL6r5ysEsr6QFnqZ5TdIfEvhtA=@lists.linux.dev
X-Gm-Message-State: APuU4Z+t8zmK+zREatBAGQkmbgOFm6gF1YhtcC66qwWd9ipV2r+xyjCN
	fNW+sDnGsQIyFMlZ7/7jEnrpYLJYzMx9/vn5378Fk8ftncg7B0o+s72CZkvpuXMZrlI=
X-Gm-Gg: AZFdTZdCO2znEVl93SJvB4cvBBqD1j4tBHFw2uzd4KSqYX4m3tHcMh5DWoZedLcnlFs
	TC8/Yj2/grc8HEhK5iF5PE4c2OR8aDHYujrTQKrM7LZJwFv9xtEqO2HTZXmCbTAyaFEE0RaACjH
	Ju3TrRxdfOTh90z/dQn1EW7Cli5xwB7y+93mxLfInF0MPRUJa8G/HIVBm8rzkVDLs7T/7QAZXb+
	S9HNQEEUlNH5p8Yi9sI5NWWSVkEc+7nXeCiBLBIN5uA9HPHH99ZVWqOQde6gPdkwHhS5lwkRnqQ
	dpRU2SSJnSSGbtcbmD8mLJ0lGjbecrbuljtDTxsIjY2xQArAf96rDHCzrym2ylKJUR9P0WolSrB
	WiV/3DDB/jESzaslfzADg2qCx4kb1XldW/mE1oqD6LDhI2aQ1fFOg3pPV4XDvluDs1ZhMMfg9Cp
	p9mMJpI1kp+7fmaYyFBaW9coBjr7IgljkHfTJuVV9q5hsFs8YuLT3wLTl3StJ1OenOmKb00g4p6
	0yVCnGaLaJFqjbNwoor1NwoEcLcNFNT0o3kJpDqM5R7hzfsjlErY1mk+awGuApHUXQ4Q54W3BfU
	Embaei6x7AJdNBseclj8P2mlk3MwZgiTWvhZh7d0xsUdnmIfhrhhe1RL037Uw8zVE72x6hKOm8r
	hhWQPFeOtU1mDdUrxGS2saryLCTPzLRZDy5WD/UfGygG0lldQXwDl3kKvCUpqAGq+HbR7Xntsvh
	3gMGheNsAr8APHi1+p5Mx2D8D0/A==
X-Received: by 2002:a05:600c:c104:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bc27a3d82fmr49533315e9.23.1796997428205;
        Fri, 11 Dec 2026 05:57:08 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm5867247f8f.33.2026.12.11.05.57.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:07 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset polarity
Date: Fri, 11 Dec 2026 14:56:54 +0100
Message-ID: <20261211135659.1610084-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
References: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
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

Reported-by: Maxime Ripard <mripard@kernel.org>
Closes: https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

Changes in v2:
- Drop the Fixes tag. The patch must not be applied without the
  driver fix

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

