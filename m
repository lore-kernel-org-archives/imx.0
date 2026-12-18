Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554238;
	b=n/0rVHk3O/XcTWaKmW7CQhUKIs2iQ2dD3PB1xMBy6Lh+YTrwzFhDuhJboGRzfBJ07Vqo
	 oV2KZRzWMuP7LECj9rtjXbR2vd3REavtyRMVqxCoqPZIxYHzQswQeczyRX1w8z3EjfVQg
	 571ZwCz9LEM72iNMTeh+VadPMRU+IclWSTjt3aXKwoo5snzHIYiv+InbjUlFusJDrRUag
	 XPXZX2Ql4Crg9bMiwunrwi9nkrZBuuIqNh048PxBxEwNPAWHcGAvxf7/TVuHLKf3xFHKp
	 3RGtuDhaSjBECbYAhvp40l+ziOqrP+I9s7Yyzi9NBywaWKFXxwhCqF5lMHpqpydiMmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rlRDHOujDWkuxB9cYODeFdILd/sZo6y9rHuGjJ6Jzao=;
	b=EBxH9a1rX+5Qa54C8ZjXbfSth/EssR70Encibyra7aIO3QkXO1duuXpIWI1KCTcW94zi
	 9rj8V5+Gw7mlizyOWvlGpABQmGLzkT4nk7xUGIIK2VDQQETju1wFpgY/YmSGDtVrcjBsL
	 VoCIoSa6wgcIU2/AU/O0XDKj+alRr4SGRVP3gT9oNFDRALW2po9IU1+qkCW2dmQwksF5N
	 aU4PHr24oJ3Tv1dy/V5o1Dt84F+VyJpBzm1dvepAGlGxF2F37I8wD0SJ6hC3cAVq7Wt/6
	 TXdLzTKl8qTIpd+H8yL33V+rvcVBE0hM6Qr+XsUSLpKqhXjv1T0vhYblBuOmHpORtfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFDMOO4l;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9786F606A31D
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 00:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9786F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFDMOO4l
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a18d15c4cso2147467eec.1
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 16:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797554237; x=1798159037; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rlRDHOujDWkuxB9cYODeFdILd/sZo6y9rHuGjJ6Jzao=;
        b=OFDMOO4lT2CwZze/i1DSWp5YAKIF13UDxT0ztmqX4BWGgKbhKUQ3gwtk3WQbLwwxpR
         cRvOFoCNIn804Sv0DntsQGzfSlxtzyBw8qkcIi25mU1x6B9kIw3JcUIYCXk+f8dWudNp
         8R01tYaxU+1sVRQTyu5vwUOmDjT9uP1s0hLdm+76Do0i0zXkWBVZCVw94C0KRYNHfAmB
         4ecgSY5bFM+zFhiMGCZF/H2uwbZW/QWabQrYV/xsVpLNQZVjVgY+Z85jdrtUIaFpCOZC
         PZ2BXrwFiRYr/bMELClx0aIIHAbPB1LIEIKd5j+eVLxWHGRApEMEU3UOAPo0egMZXmyH
         lTvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554237; x=1798159037;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rlRDHOujDWkuxB9cYODeFdILd/sZo6y9rHuGjJ6Jzao=;
        b=zTv9zbW3ydPBcJ+PF8pZmSFX6RwMX7in50A2CvriM4x1g61yPRpqBKq6sydT8dUZ98
         1R6s/61z8HFyXPws0rWGBRhvrjdyyXyuLt5806hjVwkaBRGJAqR/hLECtqfjgtA9mBJc
         mvkwh8h2nqGG8Qh7wNhYG/vgX4jxTC2l8XSL9l04DuPx2zvm67IPBnwiB/dNcshOJ/tC
         CIbfZIthmCFEnIYbLQN0qDbEV8LHpFLBaNiJOYr5LXzbT1UoZTcgY3vYI1HN6pcznvaz
         +iPL0susuvIAS8XoB6QRYIo5+v3LT4pGKnG9t5TNoEmdr6jJtCWSMlOhh0Wqk5S61nFh
         cGAA==
X-Forwarded-Encrypted: i=1; AL+hErFKIW9XS1ehRJHduMRaNdhQvQPrdM64WFtZsmCkaQ5BAnbPAddQt5lCgqUKa5Nv9T/Eqjc=@lists.linux.dev
X-Gm-Message-State: AB4q+uHX9TMNeRmTCcKMXPyY5fg2Xt4be6j0eJ5UEpqDsArxqxMI0WZD
	BFhFpj8miMJEjt2IsZ8exE2dpL5Sb9SQC4MVOkOCutRPVCRAHT2SoDqK
X-Gm-Gg: AZFdTZfq6GEl0HFXik8KFA6IjPB9j+NLKCFkzBAjGigAAqBjHX4HN9vC1lKSXMFKW53
	Kp6nkNaqmG2ZrXUEL+gMSyXZ6hGq19eTe5aAeLVmSETQbPAnZhlQBrmLjkmk+6XROPzGqNgijaW
	kEnbaUe5ROwb4JIeDMU4zK67MHz3cvKPPuya43C0WiAf9z44aCkVoV3oZbTBm5203odQdWlO/RJ
	Zo1wocWTU8icCKufStSDkoCsh51r1hZVPH9woit4FMgF1uxkJD2oOyOMuFppd2UYPzxOme33KPZ
	pWn8+h/uhzMHZ2WHu3RR4S2YsExGz3wl3HdPfnMYP4asE8ffAFmkr+1jQyYBNLqG0glfGXu/Tbz
	z9RMLjJO3KHhr3ez5UMzJrvRjBq4GLWc75R6zQH11Rxsu/a08pH2KNEsSpFkavUn7jUwqd19yNS
	p9NX42XvpG0eqbsEWwbSj/dJRuPYB+xGqOce+dLSY25ZhfhdTMwdI0pcqpG8OemQ6DTpOHeHIrx
	4wz7RbkW7P3evKeonJhLO2x9F48PhTX9ALx+f7DOlcrSo4iuwebbFBtLZEjan/NHWtPdqDcMxnl
	PtGh8Bc10rBPGnvQXAch9KOFFeV6jLlGb+CAkzSVFmfqC0kNoy9/odxr/HoGe9F/26/y5n+x5od
	wBM41ErFxq2SVG+gYWclAY4N4vomwmaka4FQaSE0FQt6djQ==
X-Received: by 2002:a05:7300:549:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38a84d610a0mr440198eec.14.1797554236625;
        Thu, 17 Dec 2026 16:37:16 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:cdd0:2452:deb8:b338:9ba9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm22736104eec.0.2026.12.17.16.37.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:37:15 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH] arm64: dts: imx93: Remove unused DSI address cells
Date: Thu, 17 Dec 2026 21:37:08 -0300
Message-ID: <20261218003708.208822-1-festevam@gmail.com>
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

The i.MX93 DSI controller has no directly attached DSI peripheral,
so its address and size cells trigger avoid_unnecessary_addr_size
warnings when building i.MX93 DTBs with W=1:

Warning (avoid_unnecessary_addr_size): /soc@0/dsi@4ae10000: 
unnecessary #address-cells/#size-cells without "ranges", "dma-ranges"
or child "reg" or "ranges" property

Remove the cell properties from the controller. Keep the cells in
the ports node, where they describe the graph port numbers.

Fixes: 892f06a07df4 ("arm64: dts: freescale: imx93: Add MIPI DSI controller node")
Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 arch/arm64/boot/dts/freescale/imx93.dtsi | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx93.dtsi b/arch/arm64/boot/dts/freescale/imx93.dtsi
index 1123e372eb79..2ae41c5534de 100644
--- a/arch/arm64/boot/dts/freescale/imx93.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx93.dtsi
@@ -70,8 +70,6 @@ dsi: dsi@4ae10000 {
 			clock-names = "pclk", "pix", "phy_cfg", "phy_ref";
 			fsl,media-blk-ctrl = <&media_blk_ctrl>;
 			power-domains = <&media_blk_ctrl 0>;
-			#address-cells = <1>;
-			#size-cells = <0>;
 			status = "disabled";
 
 			ports {
-- 
2.43.0

