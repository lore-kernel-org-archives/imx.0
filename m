Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642654;
	b=hTadQJuumP0lKas0CKzb4OSXw//dwGVU1aG5Fmyw7wuLEEBw4W6hBtOHwXid1M/K84+W
	 sywjR36FTLazBH0Obh5yRxpNT3kcChxzbi+zftHo90kVQooqmYsCWtd38AKRHrktCgmGK
	 N3Pm1YTkEcPahUWO2DKpwSEBM6aIQXjeolwNJW6v3Gv8nZPPz4FEQnNkLcDI3EeFxTSpD
	 EstuogDD8tcqDnd1Epe44+GFXjbyJUETTlI8Mml7Q1yjAiJzP2oOhZhwQhKt9+Jx0cmYo
	 NvijBZA2M37lHS/MNE9c7YBjaGqjCrB8EsHYjaXi78yXhhMMP8qVEdY4EgWQXEUCdNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642654;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=XXb84rH2esPhH9kQZBETf4XOo12qqxUfSXxZxXSqx+c=;
	b=Wd2/Uc3uBDuVBnrt5SxEEjHgXXRdxdTpdbRtAWox5LTbOu4FBpAj7jmXdpeqgrvtn0NC
	 M/c9IoKjCzWuUsiZkCk398PisGDDcCo1sMkSvHJj5pGdsWCyoT+4VFNWHfXfx4zjn4i9f
	 z/MVOj0uRxi4IISfx2HYsrs8KjcOcgqVWCmCcbSOzB3wwxHCsdOTUfxJmvRJ8eZLBdcNz
	 QvMJxjagthY/YiZCdSQhM20063cmt4GGR60L9o3EYm5o9lq7jewnUlbGXNA6BrZZ+8foU
	 /0kqfXTENt3ZxHUAFWpVYTYc/HKFgUbEgqsXniq+kbfpX8EVitOc6Z0OjQFrK9BbLaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=R16ox42s;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3855E606A697
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 14:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3855E606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=R16ox42s
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9CA8D10CCEB;
	Wed, 30 Dec 2026 15:57:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798642641; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=XXb84rH2esPhH9kQZBETf4XOo12qqxUfSXxZxXSqx+c=;
	b=R16ox42szv6jfO69ww1/GBzsljv1cGsuWKg7gplCis6eieCc6a+59LHkjjKphOqQTiTg28
	tSt4zyJ7ZWg9NZHfqLDvt4fnacTDvuqIw04L+8Itt05Q9TrHon2wFdtKb3w6D8BDkzoY4L
	oiUZJBBbgN5nDFLGVUZVD84FLYmAFgMyiLoFSN/jjrikRt1gAuDZhH2/UTbhdVCoeOfFnB
	3UADPbSwpEF28OEZN1nzw4fzxkeQUzIJIa77sPfGN23x5KX1jRKfG9CX/Kn+pYFhnLhTS3
	b3/OAPV9SliFLUh7ytv0wGcLByJLQzNFoK0noph5olbBfaldq8+vkO/67pwNSw==
From: Marek Vasut <marex@nabladev.com>
To: netdev@vger.kernel.org
Cc: Marek Vasut <marex@nabladev.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew@lunn.ch>,
	Clark Wang <xiaoning.wang@nxp.com>,
	Claudiu Manoil <claudiu.manoil@nxp.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	UNGLinuxDriver@microchip.com,
	Vladimir Oltean <olteanv@gmail.com>,
	Wei Fang <wei.fang@nxp.com>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [net-next,PATCH v2 2/3] dt-bindings: net: enetc: Document optional MDIO clock frequency property
Date: Wed, 30 Dec 2026 15:57:00 +0100
Message-ID: <20261230145707.213850-2-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230145707.213850-1-marex@nabladev.com>
References: <20261230145707.213850-1-marex@nabladev.com>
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

Document optional clock-frequency property which allows configuring of
the MDIO bus MDC clock from DT.

Signed-off-by: Marek Vasut <marex@nabladev.com>
---
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>
Cc: Andrew Lunn <andrew@lunn.ch>
Cc: Clark Wang <xiaoning.wang@nxp.com>
Cc: Claudiu Manoil <claudiu.manoil@nxp.com>
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Eric Dumazet <edumazet@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>
Cc: UNGLinuxDriver@microchip.com
Cc: Vladimir Oltean <olteanv@gmail.com>
Cc: Wei Fang <wei.fang@nxp.com>
Cc: devicetree@vger.kernel.org
Cc: imx@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: netdev@vger.kernel.org
---
V2: New patch
---
 Documentation/devicetree/bindings/net/fsl,enetc.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/fsl,enetc.yaml b/Documentation/devicetree/bindings/net/fsl,enetc.yaml
index 536dd6e3b49e5..61c8b2b911932 100644
--- a/Documentation/devicetree/bindings/net/fsl,enetc.yaml
+++ b/Documentation/devicetree/bindings/net/fsl,enetc.yaml
@@ -40,6 +40,9 @@ properties:
     items:
       - const: ref
 
+  clock-frequency:
+    description: MDIO MDC output frequency.
+
   nvmem-cells:
     maxItems: 1
 
-- 
2.53.0

