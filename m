Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249242;
	b=5FAGgjCNV/pxm6WRjCTGch8kfwtIaPqACIc++E/wpfyCOv58sryeZYZAYjM7IMsu4uut
	 qPivTb+AbmX2QvkT+xLY7QkJ0DqTwmDtd41BZK2q3AWTFJc6RWes81sejCkez8e7l9HVa
	 Uv9HPRBoV1DZs8WzzBDos86EfWG9fSxVXmenGln3PATzR50VmJzeAP4jrPSC+g2K5YRYl
	 3m9ohfpPxy67IJnYt7dBcFQ5RabZ5fvqDSudmx8aSQqBBrFeqwJoiv+M/6wycWcmONt47
	 Lx1Hdn1vwPfSaE6JbpJ3XBBqTDHF/KPZPqWEV2ckECweGMfqiTvecHRLxBv12pQeERw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6Wjnxh8BT5o2EaVHQKU2z3uuuVkI4LEQKEHI7BxO3tM=;
	b=AeCBZPfZK3dlIMJmNs+2JNwYZuLl/uTgcYn1UBCuj8cJCI3WMEmbTnSLmAJ8wYoa5anI
	 WeaFXu3kTzs9jrxTfuqw9mlAU0c3ldPMa63s8n1ulA5LrZZGO0Hg0IhaELIcNl/Krz/XW
	 7CcPDhQp/3inbMGuWFe7HAAx8P4mas9F/y6gpB360Jd5JJrzOq5UfrXugppm48+9WBAzG
	 WggZF6a5qSSsLWgHeymqICQ5dpcYS2rcRQBEvz37vltI5jSRS5QhKg2XqWIdQVfH1CLRk
	 YHsm5nFBvtjkvwH6GvtvfWqcib6zjZHalmIK8+z4mf2q1IVRbnt8EE60scTHzLUwjxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jzfhE1Jo;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30CFB606A31D
	for <imx@lists.linux.dev>; Mon, 14 Dec 2026 11:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30CFB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jzfhE1Jo
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso29264815e9.1
        for <imx@lists.linux.dev>; Mon, 14 Dec 2026 03:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797249240; x=1797854040; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Wjnxh8BT5o2EaVHQKU2z3uuuVkI4LEQKEHI7BxO3tM=;
        b=jzfhE1Joyo6K43MBtd9tbS/3PxVCNmkmCS0MQzZcLAV9IMnjx0rmwNwEVNpzpdTHyb
         78q3GqKLfzD/GAcrsuaQNs61fRYnJ8AyyzPFN2nTqW9MgdEt0Sqjky9HhoKgtACKe7ZP
         J3AsNSPtM8eworl++UXQssUYdDZ2UU/3cn7NmHSH03lqEOpaH93RaLKrPjyxGs+oTKBb
         i9l7Zm8sCzqT85hKY/jQhQ4M0wdO2anX9acUW+cY1JA5lJnO5uSaz2i+FDkL2fCgKdfN
         y1rGtuuRtT+Tjh4/P29ZBZnnSM9KtfGOSKJCZ++vcTh8Dqv8QdzV8nu1+pfMmr3uVCPs
         tZng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249240; x=1797854040;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Wjnxh8BT5o2EaVHQKU2z3uuuVkI4LEQKEHI7BxO3tM=;
        b=qSYSXvz+K04b96Nq90/UesuRZTRkljeFaunWhhaUamb3OyKlygECAeoN0AbKtvWv10
         m+hkpcZmGKOJcKoWt5XotOcst2s3CuxjvRsweU7qAhmLkXdnOI5hpnShQRtKsfGrjTs5
         zVzA9Vg5h7whnIcCHELwz5QkSgdbY0W51JZR0YIHQhcvffaTZpIypt4c8CCeLZG9UdcV
         ZwDglRd0J11lfZJ08rZVm6ShHYzKWbzZHaRUlbTCisGHyjhqBUv7JS/bM8+ejoGsc7so
         C3nCesffUembIHepUw4jFaDKwD+BuZ5jYSfpq1NtZqDyqmOIL7XyiOEKlUMoIRglRM6W
         ow3w==
X-Forwarded-Encrypted: i=1; AL+hErH3yknTnjvmtxsbGm0ZwPwvs8pHM1uJAgfJsCjRAxf6J5uDcqq+kn1JePfzy0AlYYu5qwM=@lists.linux.dev
X-Gm-Message-State: APuU4Z/reajv5Z1DhqVOA8b4bW1B3rlmEEceuwu+9xZ1DQxwrOjhVlEy
	eTsYIu5Z6CorKapQA/nRbY1M48Fsq8SIz8YWtLI0TqcK+LeJnd+0paV/
X-Gm-Gg: AZFdTZfq7PohutmklkB1IsQTfViqQwiogTzoWBxIEN79cCfVjycAxFAFK0QksFqLTsG
	S1PMX6UzIct6B+ewaqys4IF2y5m3Z34u0rTjiISoXfZCzga2b+MNWgECid7h/DVoADIKNyRxYzq
	j5+/gOmjkY8aALtZPH2W2sPlHvH+BnhwSlYG1SaDxUUNRJkm6NBrLzIiXF7rd+ioDgZMyGc+x3w
	TOFx0mOzdCIkFxGplvsV+DwRfhFko55jtlOf3ApM4gpeeQFAP6RUrhqYLTiK58ONmcChohoDIL3
	xKtSDNgFjLGVB9ZZXooA0X6lWjgSRdJdIErmzQ1dQYsEMqa0Ty4TrNMQIy8LTyDSwZ/KDWhtsBh
	xLW0FLiKD7VtfUxb9Zc5KpMdJXF23oBo0ajhMWf9kpBC9oh9F4pa7X3oTmvfFX+s1JZaf8I88lb
	e7z49HSsiDPP3vtXFEuCYTPzJ/g8sMFtD8jUrwv+kJLiWzg7Ex8gshFPm9ddSjC3KZq1gbb0MLM
	DLVy5knHcjsxBT2AUyJnIisuP7RQ3N6Qt+ejSDRnwkK/F4hs6L2Jpz4YabQKahRyznQAMpRPHJc
	TkqWj570wpsYFayA9KzpntDA8bcVpQaepw0ij+dlFBpLSdq5WcXUo8cA
X-Received: by 2002:a05:600c:8589:b0:4bd:812a:57c with SMTP id 5b1f17b1804b1-4bd812a07c4mr50639075e9.12.1797249240440;
        Mon, 14 Dec 2026 03:54:00 -0800 (PST)
Received: from SMW032656.wbi.nxp.com ([165.85.255.136])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm273124025e9.1.2026.12.14.03.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:54:00 -0800 (PST)
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Elena Popa <elena.popa@nxp.com>,
	Fabio Estevam <festevam@gmail.com>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] arm64: dts: imx95-navq: use "dma-channel-mask" to reserve channels
Date: Mon, 14 Dec 2026 13:52:31 +0200
Message-ID: <20261214115231.1039-1-laurentiumihalcea111@gmail.com>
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

From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

Use "dma-channel-mask" instead of "dma-channels" to reserve channels.
The index of the error interrupt is equal to the value of "dma-channels".

In particular, for MR-NAVQ95, what would happen is SPI 143 (index 30)
would be used as the error interrupt even though no error interrupt is
specified!

Fixes: 3893cb7b4674 ("arm64: dts: freescale: add MR-NAVQ95 basic board support")
Signed-off-by: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
---
 arch/arm64/boot/dts/freescale/imx95-navq.dts | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx95-navq.dts b/arch/arm64/boot/dts/freescale/imx95-navq.dts
index b668c752905b..bab62e5dfcfd 100644
--- a/arch/arm64/boot/dts/freescale/imx95-navq.dts
+++ b/arch/arm64/boot/dts/freescale/imx95-navq.dts
@@ -50,8 +50,11 @@ &edma1 {
 };
 
 &edma2 {
-	/* channels 30-63 owned by M7 */
-	dma-channels = <30>;
+	/*
+	 * channels 0-1 reserved for V2X fast hash
+	 * channels 30-63 reserved for M7
+	 */
+	dma-channel-mask = <0xc0000003>, <0xffffffff>;
 };
 
 &enetc_port0 {
-- 
2.43.0

