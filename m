Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004549;
	b=XcxIi0/Pqbw+WlcKUaqY0TvVvQeSj9JKZ5dUXPsbWRG0lJXG4ueGJIPYdSYVO55hIL3p
	 qZbytlC8E4N8PzQuGsc3OZ9zq0HbQBpUXqJ4OaQo4WIIaljySbn7uL+QJMKJIEOgCPiRu
	 1p7n1nm6u9X7OdTMth4kgNQjQzPqG4ajsQ9fmg0liPRe7N6oa3VpkpkaeL1q4ijI8c3RI
	 bu+zcT0SgnZ4JobYwWyFgOVMe07Kka4juaXGkjPdsNY709C/fquwKIjczhTabMl0LaNA4
	 AjhIWZvs5ItsjxMXjKxhPXeH6V6ekLRSUW1tj5eXOzXyXXiL0Nnrxq1DAPZ+ghMzxFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ovt/ccxNM8rO15l7kgZjwDjO6Utz4D0QhOTiIrOgpkM=;
	b=fuFIu8ZmT4gobaQGNZL772t7NfLjLnzsu3kJEUzY6K8nKZGwOdW2aZFEc1l8BqVE113X
	 AibKpvnVR8Sm7yIDy/tSh4B9wu52TDbOXSssYXdczTllqdwos18b5kx9lXCeIHfUc0S3y
	 nREHTY42iuFLP466o+m0UrieF3Wmlo0uppWJ+6e7yS8xyyC7txp5fGIrQNKRDxsZk5UdL
	 3BU3rsii/96qioJ5JrmrVqjbifWu2KS5PVGUd8s6BljjgCWt53HiAM89CfGUUejLLYLL+
	 qitaNFo3VmgP+HHf0I3vXdgyjMu6RaxBkjXzCcV1HB5+UfGY12vJWvDey/djZF1tLoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pOG/oxIR";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E027606A31D
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 15:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E027606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOG/oxIR
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386d1859e1cso678424eec.0
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 07:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004548; x=1797609348; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ovt/ccxNM8rO15l7kgZjwDjO6Utz4D0QhOTiIrOgpkM=;
        b=pOG/oxIR/GQ5ezKBQWlxjujaI6gvRY4mso7x+b1cJ2raHrwkMgnqb1DsOOMSeIM0Ec
         OwjLVsqw8g0tXzQBJRdcLzXxWPuTNGQ894YbHY/yFrI89Ypgdq7qAqY0c1ccSFheWSxL
         dHL4a6AcKirmfpQkyNw7RtBWShrG0I+FJfp18g+j8SnJy2HkkErGMvIw6PdeQReuTKLm
         5sUcs1+8sd7bYgO1/VwLJRp1qcq3gvsFIrTGDTXt7xMF0aoZgcd9rxpWsvAC1F6F3cld
         uRWAq7Lhv13NznyNnCjnaxopa8tDiycRlbV4Y1uaJkIIhi1SDRr/6pyzkFPcsVxTK/Nk
         79Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004548; x=1797609348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ovt/ccxNM8rO15l7kgZjwDjO6Utz4D0QhOTiIrOgpkM=;
        b=cE4QTBfcDj07FAwgvFfrxMNdY9yE1ozB4+zDVb3ujW7vgFr5XbQu9LfVu6vArEX9nM
         kHQB/ZdQO4RBSQA7C+dji5ubzboJIxgNik0PDWKMy36NlcMlc9aC1iYrCMrPwK5oD+od
         UK2yOLhC64P0yTig8s9+7//GftCCyPWP/JwzxukzeBwZlVzsjUl+e3J2K/IuTS3TynrH
         8GQb/FDwbubhV4ia6+r0xVcAXJ/t9tIJfINfLMnVVK3ZxC5EFcUFdpQWmbmwKcrfqS1v
         Xg+eW7gmK4+mLm2eRiitrve+ZavpsrvuoUbNoPV+q1n9w4GHFx+9CbMRo1ilsTQ66Iy8
         tL0A==
X-Forwarded-Encrypted: i=1; AL+hErFveCuzlnkD/wmirTeUVKNlGOL/fFb+pd8q+ubGqz9wKrWRh3L3IhJQhXOdE2PibDOI55w=@lists.linux.dev
X-Gm-Message-State: APuU4Z/mXv6hNnoY4FEYWF4V4N2yCYsaEzjyW0era6XfoSvtbd2M1Z9/
	xeZYa+Iv3sUuXyC/I00MTyStfoo1fLsMYWuEC3ROSY0/j35qlPgtF4pi
X-Gm-Gg: AZFdTZfP0vzBneLjyRpbheRYHAM5Uoq1ID/WkEcYmhth2GikPiSC9w63HLeMseZhO3d
	6D1jTQ7pYMrg4M3Vrj5JQR56N7xwt2iyVeocRocqyEpoVHuxKM9DdazvDu8WWHcgTZa+Kf+JcCV
	lQPMJPxxQtvucI4cy5yQAM0pTOKfW/xYpJGc24L+bBGlUCdWlfWgc6pfsoQNGZLeNVcaw+Ql9Nc
	gBki4Gnaj8Ptllz9PuUBu702/yvgXj4JpiP9Midj3uBT/xReK998n3VGUeuhv89brV2vy0ZcqwO
	ltSYl9Cw1AnkN8gmv+tTcOvZQfe4Hqknu+MF82hIWPUlXPSgcMB+dlECo4RB3+l8Dzk6qH3m3/q
	BAsbdL+qkqWT41jw5brKD+D+t1PJafeXdcGemx9xqSOHgq3S7lS3iXeKIOxaqH1E2dFmzCYlLLS
	Socjy6b8Z6fl2LXE/+yvTbwFPyUsAKEP4h8b6UG1AeAH/LTKCK1/jV7gOGy42Lkvw14mQ3EjmFF
	k0lLWuTyXAVvGezsxO/Uh+auawMPuPxrkIJYHAkU02MWd3i94wfO64i/z8Pfy6tB4NysH+iCagn
	1R7s0X1GYt/6bnoDsOeum047E2akQlTuoATJjrfV3x1Lxm5h8eD2EuI9SDkPiya2lbGHQN60yR+
	qSua94J04e3WwdMJTq8krgzY+c1uv5HR87HNz07m71oC8
X-Received: by 2002:a05:7300:bb8a:b0:386:9e9c:867 with SMTP id 5a478bee46e88-389e7e1bf61mr2354311eec.10.1797004548378;
        Fri, 11 Dec 2026 07:55:48 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:cdd0:dd60:6cdf:dbc4:2f17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773d7c5sm8985608eec.8.2026.12.11.07.55.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:55:47 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: gary.bisson@boundarydevices.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH 2/2] ARM: dts: imx6q-novena: Describe the Ethernet PHY address
Date: Fri, 11 Dec 2026 12:55:36 -0300
Message-ID: <20261211155536.916824-2-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211155536.916824-1-festevam@gmail.com>
References: <20261211155536.916824-1-festevam@gmail.com>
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

The Novena Ethernet PHY node has no unit address or reg property, causing
dt-schema warnings:

mdio: Unevaluated properties are not allowed ('ethernet-phy' was unexpected)
ethernet-phy (ethernet-phy-ieee802.3-c22): 'reg' is a required property

Use MDIO address 7, which the original mainline U-Boot Novena board
configuration specified as CONFIG_FEC_MXC_PHYADDR:

https://github.com/u-boot/u-boot/blob/f91c09acf5c58cde552e4036fe48b8e47e92d69c/include/configs/novena.h#L130-L140

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 arch/arm/boot/dts/nxp/imx/imx6q-novena.dts | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6q-novena.dts b/arch/arm/boot/dts/nxp/imx/imx6q-novena.dts
index fce04448d932..12aa5d144f07 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6q-novena.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6q-novena.dts
@@ -231,8 +231,9 @@ mdio {
 		#address-cells = <1>;
 		#size-cells = <0>;
 
-		ethphy: ethernet-phy {
+		ethphy: ethernet-phy@7 {
 			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <7>;
 			rxc-skew-ps = <3000>;
 			rxdv-skew-ps = <0>;
 			txc-skew-ps = <3000>;
-- 
2.43.0

