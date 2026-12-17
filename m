Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.71.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526882;
	b=nTXTtlfTqWQp9m2NNPr/GOW6y9psAza9RlBTBjKxEs1OmBk+DgxtqO1vna6foHBglb0A
	 rpYmjxINmSbNLTLRsls0rMp6Uy1FmMuBMTxLJmxzBm/pzIk/1e/03EJbQsRaTds/vhqJC
	 0DvTL7seerOr0PCjxVhCehg8VgFr9OcHQ/vTRwiKc+LF7Cq2/lEgiv5jK3R10J4uyr0Ba
	 wpDHxHUAGrgFkp9fb9kyhp1nE1GnbwUYrayRYnJdT4TwnxRN9/eUNgcUA81PRkvS/Jfm/
	 uSBVbtAcM0X4KRoB7BYzR3lV/aQ+VEcrhuEeuQcSI8mMMSOOxJcQ8XqxNq3CE4qM9Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526882;
	h=DMARC-Filter:Received:X-SECURESERVER-ACCT:x-originating-ip:
	 X-CMAE-Analysis:Received:Received-SPF:Received:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-CMAE-Envelope;
	bh=2ebwJjDm+rEwwe12Dxa9H3ITgW8oBUJDH7Mcix0qDpQ=;
	b=XraUiMZOgDUKqDcM8KzyUi3UYJ8JNh2OhobJotkLM8zqzqpk8WQUyLYVblTKdcmDt2c/
	 2e/N+DVum/jhXfWMxcF/4Cg/fEDBtOK2tysDtlhc1Z7Vww4w6U/ZnwgXakYD/o6KfQZK+
	 XKpjWp+hwOwricR7LLPowo6Nkox8tYJh5tBo0BPm6s+kMBrKyyaD8rXnil8lWFEa7DL3K
	 ZkLL47v2ZQKoMKA0ZiVesafXV8uyMd6aprZjDPO5dtSeXiBLa/zlUx93TlLgsOIERxsXF
	 7dEQlEQnufaMqoMS6s4ABkRkoipnD5jKPBAdA0C3JHa5ksPDHp5L37YrVSSc4bQ0TNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ronetix.at;
	spf=pass smtp.mailfrom=ronetix.at;
	arc=none smtp.remote-ip=92.204.71.222
Received: from sxb1nlsmtp02-04.prod.sxb1.secureserver.net (sxb1nlsmtp02-04.prod.sxb1.secureserver.net [92.204.71.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC415606A6B3
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 17:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC415606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ronetix.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ronetix.at
Received: from 231.29.205.92.host.secureserver.net ([92.205.29.231])
	by : HOSTING RELAY : with ESMTPS
	id eEpvxYoH0VYepeEpwxcKNx; Thu, 17 Dec 2026 17:00:12 +0000
X-SECURESERVER-ACCT: 92.205.29.231
X-CMAE-Analysis: v=2.4 cv=d6tgWhjE c=1 sm=1 tr=0 ts=6b24151c
 a=LII3X3R592Ck8OAKyCFUZw==:117 a=LII3X3R592Ck8OAKyCFUZw==:17
 a=pUM-KoujPXoA:10 a=zPMjwnpXkM0A:10 a=LW9cNjHqm6Rms-ohjTEA:9
Received: from mailcow.ronetix.at (unknown [78.142.71.97])
	by 231.29.205.92.host.secureserver.net (Postfix) with ESMTPSA id 7DF4BD053B;
	Thu, 17 Dec 2026 18:00:11 +0100 (CET)
Authentication-Results: 231.29.205.92.host.secureserver.net;
	spf=pass (sender IP is 78.142.71.97) smtp.mailfrom=iliev@ronetix.at smtp.helo=mailcow.ronetix.at
Received-SPF: pass (231.29.205.92.host.secureserver.net: connection is authenticated)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B4012C2BFE;
	Thu, 17 Dec 2026 18:00:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ronetix.at; s=dkim;
	t=1797526810; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=2ebwJjDm+rEwwe12Dxa9H3ITgW8oBUJDH7Mcix0qDpQ=;
	b=R9ADXAdLDfhINJTqzMcKlp44RL9AoCzE4vn6QqnsMv5wD6EVSByqpfYamwEE1PO8wJh9IE
	tbrhr8K5zO9snwN/nqZADpKRGO6kps+0teHM6KdXDMcBqmh/7+gUH7y6gb+g+OlyXL1xD4
	dH701KdIrv7r2ykglXtWbejCCM/o1Y8rg0rSz6V97RdOcG34+495SqxygGkF14b8IkNWRj
	40UsSCxnjjYO61UkaIDAN2NskDZ3dRHND0cWwlxSuP20K+diliyMsZfRfKpXROdWaTaJlY
	SXE2KkCrTfpWmJmqC9HqFbcPYOh+D27PaTEgzPw2QNNf2Ozm5sKnUmVnLZZQpg==
From: Ilko Iliev <iliev@ronetix.at>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: kernel@pengutronix.de,
	festevam@gmail.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ilko Iliev <iliev@ronetix.at>
Subject: [PATCH 1/2] dt-bindings: arm: fsl: Add Ronetix RNX-iMX93-SMARC
Date: Thu, 17 Dec 2026 18:00:03 +0100
Message-ID: <20261217170004.835405-2-iliev@ronetix.at>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217170004.835405-1-iliev@ronetix.at>
References: <20261217170004.835405-1-iliev@ronetix.at>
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
X-CMAE-Envelope: MS4xfMUbrElXE/TGSlM7ZdBZ+wzJI43yw/ISeVj/kC4AR5z26jGZ6E0egzC/gJZ9y6p4vMROPF8FFsERmNBK5yTIILrBrAFjaWGlG4Wz3r96Ib44FTIdzM7l
 9KtLHRngVtaRUmoQxXRsdeR+zMA5rHa+iaZXF1E74m14zpUHIR29skA/NKkhvWq/5RIUve3QbfQFYQndey1h2eYdXjoc1E52dwP7fuW4A58+8kfJ+PGNOqpa
 EG87k6rrFIxOHfMujs1XGo2Gl5za7V5/iH0uFL+XEh2IduGz0PwB7tt0l4vijdiD3f69OLqVifslGlf8rVDutwsB1Lx7kymDC6KdHmWUFnD7at8XrplnkDoG
 t79h/svPZAEOP7CcOOwWhvaxWRdrlVbPgq9FJCGqQ5XRyUBh8+SGiKAlX6xnzd8MiJzZqEBeD5V5VVK6/AUQnb7kWYwBxeT8Jn9YQx+pX72xC7qAfE5hxhXa
 hAObcWh3L1ayf7PImOsa7eThV94FZQw14BWNR18/f8zlSdz4kVa1wXR2dm+EIiZFSzX1wI7XTRgqybTdXny+rzQiaF1Bvhzpde0esg==

Add compatible strings for the Ronetix RNX-iMX93-SMARC, a SMARC system
on module with the NXP i.MX93 SoC, and for the module on the Ronetix
RNX-SMARC-CARRIER board.

Signed-off-by: Ilko Iliev <iliev@ronetix.at>
---
 Documentation/devicetree/bindings/arm/fsl.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index ec0ef6d1f..b4dd47379 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -1790,6 +1790,12 @@ properties:
           - const: kontron,imx93-osm-s    # Kontron OSM-S i.MX93 SoM
           - const: fsl,imx93
 
+      - description: Ronetix RNX-iMX93-SMARC SoM based boards
+        items:
+          - const: ronetix,imx93-smarc-carrier # RNX-iMX93-SMARC on RNX-SMARC-CARRIER
+          - const: ronetix,imx93-smarc         # RNX-iMX93-SMARC SoM
+          - const: fsl,imx93
+
       - description:
           TQMa95xxLA is a series of SOM featuring NXP i.MX95 SoC variants,
           designed to be soldered on different carrier boards.
-- 
2.53.0

