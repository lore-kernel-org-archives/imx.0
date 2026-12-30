Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642650;
	b=nWtb15UHsEX54fgMzn0M/btZJBfVaKi6x8VRj9/5e+gDujLS8qDP5CMekcDW3ZmU0PP+
	 fKlHoVb/xzacsdBo1XoHGuiaMUwJEGoNYGuVjjiSSHJlg2z8tpoSACF383hOO33jaf7Cc
	 oQDsNFH7iF67EVjuamCKj3s2HIZ9WLkO0+WUpHRxT9Qeo8qr8vqCnC5alKP1Yi8RNYYTM
	 pa8tXZ+McIx8y1KCHmMe/kNC5QPRDSr3fCsSSBykgmC4jJOnwiFgHzOkN7r3GqOUgRdme
	 +THVA6+rhjB3t9TUfI5nr9CsaNCFGhYxlu2AR0ZdyRi5q0gj8MY3aQgz/c0ucRPUOCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642650;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=yafGho6Qq/iIOoCS7dF3XeImYyZ9P7iVJ0qnZ9iLxD4=;
	b=LIE62l3H7wZpJrzK0PPn5XzM3a0vPmZ3MVZov/5CNtazx10YZ0hVKAILnfo6GOrKnCur
	 AU1DHqq9kBs/q3rZbrgeF+aNu3RLw7kUKsoeYrIj71iqDcMZ82UxqvB2Q7ylv3kdDDJMW
	 qrIZVvNddYgfah4kAs8GzHPzbViJhKVzWOsY/Et6RAdfE2k5Z1JDzO7FnZ43KPvk+XcDM
	 lNOt5AuLYW11IEwGOIlMyLA1Zt0AKkmcLY22yFcnO1yg2GatG4bt6hjWqJ76t5a8j+4Pp
	 pHcYVfskjue+hG3e6iRwOPIh3VLbpalefWG2UQuO9yGojzTieEb4CDLOvQvqkEF2epw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=gkx+MS2c;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868F8606A31F
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 14:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=gkx+MS2c
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E3C311037D9;
	Wed, 30 Dec 2026 15:57:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798642636; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=yafGho6Qq/iIOoCS7dF3XeImYyZ9P7iVJ0qnZ9iLxD4=;
	b=gkx+MS2cLhLUyQbcE1Xyr+Zoj9luXOz1Nu3A0L6HPhHmxf/Xy/+BA4rl470PUAe8hveG72
	O0XhjUVTtQ9wux1PGt2s7XbK0QFaYZwttiveTrbWVAO5hJcZ5kAoP9yd1bLXssI2qysRJM
	KgQla/rsteyyb+yu2w2vQSlz9051UlU2BTgZhi2TrQjKDbQwEX1vMdsc2aq8EsYj6ZXKrb
	BkLEQdk2PaXey3PV+1sW9rvQ6iWmt8x5BmQhkbMod3VlXNXKh88zu41BLlc9yINfkn9/fq
	nKlq64QNrGg11eP+o4MVlb34AZxtjVusT6pbFQ9ME8Qh9qOoPFrcnmldVzLaYw==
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
Subject: [net-next,PATCH v2 1/3] dt-bindings: net: dsa: Document optional MDIO clock
Date: Wed, 30 Dec 2026 15:56:59 +0100
Message-ID: <20261230145707.213850-1-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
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

Document optional MDIO reference clock and clock-frequency property
which allows configuring of the MDIO bus MDC clock from DT.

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
 .../devicetree/bindings/net/dsa/nxp,netc-switch.yaml  | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/dsa/nxp,netc-switch.yaml b/Documentation/devicetree/bindings/net/dsa/nxp,netc-switch.yaml
index 1b35e4cbd0490..8dd39cee9e030 100644
--- a/Documentation/devicetree/bindings/net/dsa/nxp,netc-switch.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/nxp,netc-switch.yaml
@@ -30,6 +30,17 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    items:
+      - description: MDIO reference clock.
+
+  clock-names:
+    items:
+      - const: ref
+
+  clock-frequency:
+    description: MDIO MDC output frequency.
+
   dsa,member:
     description: >
       The property indicates DSA cluster and switch index. For NETC switch,
-- 
2.53.0

