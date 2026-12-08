Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728355;
	b=kwkogiPuYcoyE58uV4FJGPxNSKI4S2xoiZV7EHNW4Hxml6w0d2juyqDeIuFkg/JpkZ9l
	 nuODAF+z331gmuKggc+vWdJxWqkT8AX5vzrdHfqr3nWbWBRX1XzduqIC+Ie7oWV+tSfDK
	 C0wlki+XrT3aedgOFuRN307vdaybdxtgzbDPdss0ilwSc+ISrCCerKcyHb6PeMrwDnJNU
	 YKGw64g8qLaSVMwfcx6sLfpj+57lj3GiAW+W0uQ1wz2xVx0+qLEKs2xTwVQl6x46T5XKN
	 yGVCl87tD6zl+JjzFPuJp3odkLEUfhUFE+2BESRFC21ImtR/CRwFPrfpC7PZNgfsw4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CkjZPWw+mlvJ5WT58bR2x4qJjNMUv5iOdpEPvHHjDIM=;
	b=IBSBy+/N2iW2f91F0DdDzRv0EfD+5ipiQoLiWIP0sdGfg4IxXWlBWViYN3ipAXpuU7au
	 CxowL5eTCbiJC9CFoMO2ZMYP0VCJ/MeZsvBSld19XsCDxa6cM8DNwCCyVAojxY/w+Orj9
	 vQVjfYTYLiKq7Z/dfol/wYNfsMwvxZ0Z46as98PTNUKVwkSUpFBlYtosqDBzAojbpgPoo
	 xxQyqCu9WJGVv2er1BTctwQwuwINRLXXcm6d39ns/eZZoiB2E6nuM28Hlv4g5YvDw7O+A
	 YyUVVES8tbS5dRNTZumm864QxiDEwt9nxYsuoZbJtzh/p56vrSsl/ep46Glj5NRzHrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HW0RTwJu;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6595606A336
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 11:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6595606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HW0RTwJu
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386c336eab8so889593eec.0
        for <imx@lists.linux.dev>; Tue, 08 Dec 2026 03:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728354; x=1797333154; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CkjZPWw+mlvJ5WT58bR2x4qJjNMUv5iOdpEPvHHjDIM=;
        b=HW0RTwJusAZQlDonJlbciqgFCKE6ayd8/Ta8txsGdMs9uNnb5V7GpeYV7R/jdHX40I
         4Nd8AEdiqVNfM7+JL3B9bSsVWVR27x8/fA03oufu08lMku4M2/U+e7QhOf2N3RiJmgfd
         FQKPN9Uh4vlkwOSA7S5XDT4riDeBRhChLNY89Q5DO/+o97nIqoEIHRqLbu/hmGUznzBa
         dCx5N558oWswIWa3z1t9zGYTlKYcrcwKqJYAYw0DzyfFgj3Y833FuwFz2mt1tMAm+po+
         ojDGs4RuPaA0rNZdpmMzqeceNQ0QvuDgbNfV9p9nwLI2jsp3GEpng9/LGuZE1+Y15ll2
         h7Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728354; x=1797333154;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CkjZPWw+mlvJ5WT58bR2x4qJjNMUv5iOdpEPvHHjDIM=;
        b=cg3wxVQBhLtWKBrjMCq4IglWV5bFbjLHEz7Xzt1rBNKhKZJp0sEUP7IW6VNBGlKZ8H
         GPBfziLlL54eRX5BqH02XgTGQXh90PBrh0cEsebICzMpgTnMiiNQ+pnM0wPmZDChIlHd
         bh+iP2BOqJjWfd6k8ZAlHkMTp2HwB3jIPrY13756hF863E+4KKlpzexfbr3mcBMsavQP
         ODxZRmDLVQVysP10BjxkfexzKWSbZu2RZetlk9Rovp4unmA0v5NWKrFCnybA+zX0r6ZZ
         4K0dm3wUvGHkHA0QdlQhs/hdGdsScbl/L/nPXoCizEgy1lsrugvE6PlfhjgFgaiq0qgm
         UcvQ==
X-Forwarded-Encrypted: i=1; AL+hErFcwFz8AmutRofFXAMh5clcZPzGeX+cuaLOK/DJ3+/O9ZWcFp/9LpHw/sCDZVnsnWmS+Ws=@lists.linux.dev
X-Gm-Message-State: AB4q+uEcWR7YrLMUyHe2seenLok+yB+bFk0ZD/4HixahyNkjVmVn78oQ
	aNsT1GhRuVb2EIfGRmoSmt60EfvvtyG83Li/hqVpbZJ308KHEPnBf+sTQPizsw==
X-Gm-Gg: AZFdTZcrLPiWBLdtohRVtHOwQzeSV8MKuGjBWAnjQAoNB/u8zY2Q4tkWxlJ37SAt3JO
	9aRG1CCbPu2TFS4+2MbklOTB2T0+tj8UiCdTCayWjhNgU7reyvhEM1FIzRcLjWC+PUe96u0fgo3
	QKSanczkMDJhbhmvmqMKLH9bDqAoA+LPX6YQGTsxa/2tQQvlemUChd21/PUXygQIUYJz7V+FpDg
	2Mj83HNItYUwNcdPIIkmtVdSeq0sB772n50s4Ep7+4OKGpTWApCCd/kTmCX1if+yx44/hMm8NEF
	e/UpfNRKdbPZLh0o8b32PvnQd0QDLmwQ0yhoX6snawZ71wfsDxpbdI27YgCbWYPbD21uSY5bjqf
	iHLlIHuhF0I30OewKUC4MrhJSw+vt0RM/1b8no2cYv/NTOv0e9LIGhLKVEugQw8Ns/6dDPe5vJN
	FQDVwRl6RPnPN3ZyMxg8/b4upg5GBTfeZkB8aPvC2hEB/5FawJrRNFGbWmz3iMJjCUEjj37lQO/
	G4DAXfsdR/GJJZKCCaeTpOhGz/EVzPdchEkgR8nD7BusukMt8ZKf3QlSqb3zBtuqwTY5Z0ZH5iF
	3XO0PuJGfeHGz/n7K9q8BGyqeWLhgDld0j1toPWcrN/LnofCzOV9IFlAE979YNunkfwI6l97zSN
	11ojNF1/dMxo4OQZm8bPzO2+yCKoTFUT2HkwzO8Q3hBtd
X-Received: by 2002:a05:7301:7509:b0:386:ebd4:c0e4 with SMTP id 5a478bee46e88-389abfe45cemr2409826eec.16.1796728353579;
        Tue, 08 Dec 2026 03:12:33 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:6177:222d:bdaf:9fa3:36fe])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm59450984eec.0.2026.12.08.03.12.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:12:33 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	bisson.gary@gmail.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH v2] ARM: dts: imx6qdl-sabrelite: Remove undocumented 'gp-gpios'
Date: Tue,  8 Dec 2026 08:12:24 -0300
Message-ID: <20261208111224.7630-1-festevam@gmail.com>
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

The 'gp-gpios' property is not document in ovti,ov5642.yaml.

As clarified by Gary Bisson, GPIO1_IO16 is connected via pin 33 of
the J5 connector to pin 1 of the KLT JAL-OV5642 V2.0 camera module,
which is the strobe signal.

Neither the driver nor the firmware supports the strobe signal.

Remove it to avoid the following dt-schema warning:

'gp-gpios' does not match any of the regexes: '^pinctrl-[0-9]+$'

Signed-off-by: Fabio Estevam <festevam@gmail.com>
Acked-by: Gary Bisson <bisson.gary@gmail.com>
---
 arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
index 308db8af7371..a94428e3c25f 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
@@ -366,7 +366,6 @@ ov5642: camera@42 {
 		reg = <0x42>;
 		reset-gpios = <&gpio1 8 GPIO_ACTIVE_LOW>;
 		powerdown-gpios = <&gpio1 6 GPIO_ACTIVE_HIGH>;
-		gp-gpios = <&gpio1 16 GPIO_ACTIVE_HIGH>;
 		status = "disabled";
 
 		port {
-- 
2.43.0

