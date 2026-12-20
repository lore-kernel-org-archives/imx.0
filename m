Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777599;
	b=0T2tKOEU7RCqH1BJNJBzDnnS7O4fJFcQFRcgsRsLZ5qmGPQI7AJbTfHmCdk7qNucsDqR
	 NVbeMGMO9uKKoQ59Eds+/nq9O7qIIMQO1E7Nq3xOCEuPdNbvQfYBbkx+0arRPlhNYGOEO
	 X5SwQ4MPM5e9deSJQImBDcBVLYScXYVbueCDAxtUD6OMdFy4p3/bANEEmVUVaNGTGJmgm
	 SZhrQGD+tkKIpFqGzxd1lMiWRGEDCJHZLLy8oZpp3ixo0Hgi4NzilzF40lSMQlhmUFYob
	 M9r11y/VgrIAJDWA3oOzAoTroddp2V9eCXV9paz404cJb+1U+BSwVGlb5gNyu6a0I+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/goigR/dW/aWiAcYWRi1dKRErbqex++nqgtZe8QMzjA=;
	b=eOypNRLdGaN7nxma/l8ebtzYBUxHeWZ9JyqD3XwzzGznzBmDDi+M482nzGTCqhLi6ysF
	 rbji7LEEFxeaEUJamqLrulE1NYVBtFRcs69NmQsXLrwL2AH+e5m8jlQkJ0dtrzzSBTjPD
	 A5G6Flf50G/2OOlNwmv74H60t8Do8ndMBFuNJbHhowA4TxWVqjIBEBV8xXPiS5p6rP349
	 U47tO9JVruVnySZaeRrCvvPclCqaOjYmDGnt32qUIOsScJPUZ2gfEU7sconvKlePBxLmq
	 4Vp4Rk7AaJpBui72d2MHapYLPw5jpqeSwvnQ4GiEftsYCo0equpsGVvWcp55tZ8SeVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O8SqY9x+;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF62606A332
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 14:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAF62606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O8SqY9x+
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f1da282e4cso802247e0c.0
        for <imx@lists.linux.dev>; Sun, 20 Dec 2026 06:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777598; x=1798382398; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/goigR/dW/aWiAcYWRi1dKRErbqex++nqgtZe8QMzjA=;
        b=O8SqY9x+f5jgP2LFDDcObDY9JzWE0i6XLKXwquPWegj7h4K4tNtW2D1+zondjGkMuZ
         w7jsvvMkWNg68KlySZaPrZ2JzXWim+o3eOAjv01Qjz4wQbQ59ToYx2n22oZ6oq58LuLG
         cMBkmGCbBWsLs5ClmFbiFIDleeaG+xOnwNdeOyQd7YLKHWs8BXcVzv8eI7QMiuRlnPa8
         lRLMQy6mtpT3UN/rE0MRokbT2NtgWVYnUJFnkzx1cAQoDYH6JrPBdQeHSF6Llh5h6mgI
         kD71Ox2hXXpHzldX3hTzSYS3JOTpwzC6NUSy1nzkWzGisCu+smbZ+OzBdh0xzNGqPw2r
         rcVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777598; x=1798382398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/goigR/dW/aWiAcYWRi1dKRErbqex++nqgtZe8QMzjA=;
        b=niEftT+SB9wAKM7jG2AYvlOORzRs9p9wOC3HvF1c7Fz66YiZc4o37LSwyevVa2IAiv
         goVbtDXe87RXVUEGRXhNzB8P+/9WwjU0px399sFJMZXkQz20QYacQ3wshw6i5El/BQj+
         rUHq9PoaXSxv/PJEtuwXDZTLCdN5YKbIUplDkyQsPqRYQuEpROVoBhosbkDTBaWwoJAl
         Qk41SR+RUDpDxJu3j2X5qDl4mBuDJ5XmP6sHWntyPQW7HL1m6j1+w+kRurfVB0ou5WVc
         eKIPYhOLD78o8P7ze1RLAm3gzMyLfgM3ppQiF2lnx906Kw9jAmHLSz3RP3iUfn7qsFWE
         2BgQ==
X-Forwarded-Encrypted: i=1; AL+hErFYO3114FRUUF2lQhlojBSTQD6J4U3h1Inshu1yPEVV+6Dnw9nOCEWBEtr2g1A2NUdcJBE=@lists.linux.dev
X-Gm-Message-State: AB4q+uHYSpD8RrBcWZme15BuUrmDC3cUctKZOrGvb5FDGUHhahAJ6uhC
	C+C6AMc5A1wn9/ToNeZ3TN1GgReMFLfY4ozj7y9yeil+2iLah6x7UCvEcvl7LGK4y6M=
X-Gm-Gg: AZFdTZdYunyGla/mXhpJvGCrD0zJTiMxxunWgQxZNwX2ZLeu4DDTsA2Fx/V5lrTyADq
	JYn29FZSmHJy8A6uJukjPSjpmgf83y5hQuL+4M39Js/dmxFL7SxQF2May7ibjbdFVHT4YzL5Ndx
	OE7WGlSIuFSl0cf0hVmRXueubS1zmoOMZpCLGPiRE33lx+r1dPIQsXd05KQ7XCizzfQaaVA0p8C
	rs3xn8D6HvgHm3A4AYG+vhMyT31taLlR+3OZgTp7PiuLMUzsyE4xzFopWB0vSuPy3hmPbYkbGGO
	b82u7AaDPXFNnZX91RIaU4Nu8QkOFY4Hy9iCGUcBCNzVYucKXRtQgjZ3Bcc8TvQaOwNlmf7XYl9
	zl79BJf7FVSoKBxuJiP4OeaeGWmUIQUzaFLb5M+TuHZ0Pdt09d6m5UHdcFONrggSH4+VjJOztPg
	qkUnLDmoSm+mCiSNoK7NBLK48z3X1vHJAjgt7WC95luTkoA5tVNP4oJmi8Pa4TILyhPhckCsebW
	QVN8xlIpo+88CdvKOHlYQLgZfRZElqeRfFqljms0hnnlspy72aNtS11Br79uPVXnpOnTuW0pE9n
	CCxAb6NolzkTSgUL47hs/U9i3QsJHQapLLwsNoxJaz1Wztb3FQhi7HdyMVVmb9cCSd6SkxTEQdZ
	FFKK8opqhOjiO7uigsHk5VP7eo9T+V5V0BxHZLUousZVoSw9kiQvRtVsYnHUJGGl3ajcTazDans
	l059TvlrxgFQ2V/pCm7AJX4iE=
X-Received: by 2002:a05:6122:2c2a:b0:5f0:45ac:37df with SMTP id 71dfb90a1353d-5f1d4b38d64mr1029538e0c.4.1797777597697;
        Sun, 20 Dec 2026 06:39:57 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.39.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:39:57 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Russell King <linux@armlinux.org.uk>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 4/6] ARM: imx: cpu-imx5: return early if of_iomap() fails
Date: Sun, 20 Dec 2026 14:39:24 +0000
Message-ID: <20261220143926.15706-5-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220143926.15706-1-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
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

In imx5_read_srev_reg(), if of_iomap() fails and returns NULL,
WARN_ON(!iim_base) only logs a warning and execution continues into
readl(iim_base + IIM_SREV), causing a NULL pointer dereference.

Return ~0U when of_iomap() fails so callers fall through to
IMX_CHIP_REVISION_UNKNOWN without dereferencing a NULL pointer.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-imx/cpu-imx5.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/cpu-imx5.c b/arch/arm/mach-imx/cpu-imx5.c
index a67c89bf1..00b85a78f 100644
--- a/arch/arm/mach-imx/cpu-imx5.c
+++ b/arch/arm/mach-imx/cpu-imx5.c
@@ -29,7 +29,8 @@ static u32 imx5_read_srev_reg(const char *compat)
 	np = of_find_compatible_node(NULL, NULL, compat);
 	iim_base = of_iomap(np, 0);
 	of_node_put(np);
-	WARN_ON(!iim_base);
+	if (WARN_ON(!iim_base))
+		return ~0U;
 
 	srev = readl(iim_base + IIM_SREV) & 0xff;
 
-- 
2.43.0

