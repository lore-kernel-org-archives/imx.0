Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777602;
	b=a72h1WwhT3Xix1cD9+B20jngwXiNYewoLsVcdbNKyy8pRgac0h1wggfxVlctG6UMRZPI
	 KQUASwPX8iVWEsm3vCztGpzVIgH6eCUi6XbyQxNr5K2znsN59gNf0Cg8o9XFkvkXfl4Nx
	 Ziil6bIlm9/51O4eC9dGAY7MZi/p2NnyThyXkDALBdm+K/95krLCZsQoHTeSwvemAs0zi
	 ySnh5M/bakub3R0jZ5wWAs+9JK0asFBhz2RBuVbg3PqA0jF9satQLVcOygArKxr5Pk5nP
	 0VJS2kUXgIFXycJu5VLPerh8XejuFE62e5nEOtbTyg3PyRm5H3xOvyliDV/+XjCWiFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EFkY+tIjnYYHjMheMwQYSuyMbNdP5gzjnEd7dPKPd7s=;
	b=mQxVCuF73aaHrk7ZgfHEpipLS+bfhTCRR6LOHSnFngmbyt/SkX2IBAhNHlzFPZpnMtYI
	 kjwLuiqhZineI0yy2Nn417ExGAHSHpFR2EqCeJY7jPYRj0OHmrVAgUyKEvCJs8noEucGq
	 tnfLy+KPAvWRPX3nJDmGaTknBDHrEN3TC+Rle212/0N+BBR9/hdJdDJl6+jufWlP8x1Eo
	 z7XMmd5clxjwVBsNhrEsGN+dV12gC1j8Ry3vRdGLcf4c3UYjeLbwUrGmmYg/1iGIPyYQr
	 M07hyWD/dv+E9QnxPfs1S30CWjKTTwMr1w44qKwRLMSRP+AsT/4BreULLnEaBt02tOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FciBINeP;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2343606A32F
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 14:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2343606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FciBINeP
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f1cf7d8e5aso679843e0c.3
        for <imx@lists.linux.dev>; Sun, 20 Dec 2026 06:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777601; x=1798382401; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EFkY+tIjnYYHjMheMwQYSuyMbNdP5gzjnEd7dPKPd7s=;
        b=FciBINePRWP3tYBfwVMdvNHytuT7EIs8pywsydrhACOGZOTILulK3bVtBL/uFCuK3l
         CODggLV88/AvjY5kiPRZ28xM7qtlI/YYtt32kO0o56d1AcOy6vhaUsSR+h+2Gv5KWmjf
         OIACYU9DFhLrhFfOPYe1Zj10ePzCveuuXiiyKsZPvwt1ADoROZ451lKqzk4go8pkLsu5
         QzBaQ6gSN62jZGL/PZZFkQRM8+xE8b4g0COoKqxm2m+KTjTWGk4kY6awS5ue3PZmvahS
         /1l3uWOkVf0PbDdGV+aJn5Cq9VPZvBAgE8lOmaL5EzIyzOVs8+A3eWkFkQWogQkC5qec
         dnmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777601; x=1798382401;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EFkY+tIjnYYHjMheMwQYSuyMbNdP5gzjnEd7dPKPd7s=;
        b=ks7IApavmPdN++LJeAoKbtLgmyKq6csSt4GCzCCuKkTc7JqRh1TJ2dD3KFZPyBf1yB
         WgsYZIWehji0+eIzWvWeQxMTNBzkREY6OzglwcpZ0F4tVLHuohMYrzRKmj3H3S6ExcjK
         Gkr1RKBXVNGsD+kDu0FlJNbYq0fvazdRoNo3fWV+TxI7aTuuVszCW+Mg7hnN5zluPSzE
         zD3wibx0dKU25a3uCms2Wfk9DHwInzvsDtms1RYfeSuO1fdV8Iu4wHiXFH3/wgtm8Cla
         wjwk3t66ATV2uv6gCwiZzLO6z4a8j4F7WvGjbvbcDyJS4oHj7aBr/gRJ3zq5BcvNRTXa
         osiA==
X-Forwarded-Encrypted: i=1; AL+hErE2o+Xw8brrjejO+cbyyWITBJW6TToEQ1IoRu78ikjs082dHlGFZPB4d5bkmjCeuFP8JUA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFb/9gqk6Fyx2rKgk+WDEk5R+SXmrCO6bE6f6glPyPmrezSkBB+
	mEdZpLG+vzzsux7XjBuDa+GZkgYrlpbOveg0kI6i4W7QTc/W9lzUxPMD
X-Gm-Gg: AZFdTZdEnyXhqSUwaDXwpaADwvt2RM0HdKqP6m/BFd/INFIN1sAdA4oWJl/TJTfImER
	DSlVIBp2SsdhqundBlWl1lomdQODic3jqdBRLvSygojHs5kCMBGtNIYg/+gLr8PtuD4/jkuNru3
	E+yF4XkrgluqATpPeD0+fyBstLemsTlYhuHxeE1Zi+09CuCFBmul5vJraJPA3l4803QJ/2FNJN7
	0j+gme+JlwG+A2c5a/pc0ZIODdvXwbBopHd45lvVgwjTcRMOWumNKVIRYF1nWNng8mKTzmU/WrB
	dR0aM0zZQNy3dg/tsVmTrSpx4n9a2dZb+nlxiBwyXIZJVCTooTvJfgb0VptA5J7wPS9ALTnxL9r
	uXH5mRoz3kNRiKMBoa+K2vvAPWimsG9Qs84zkvRCpmNFanGAakyVT61WhAA6LU6fDV9Sq1wClrF
	b8AoBN/B+tJoO8/T+HspRDE06gIMNw5e+QeMQdlN0egz34i91L2IrHf7iGJl2/TyQhW5P/Ez1bi
	Uz/ryHv/+2lt96suZ6O2TtGzHo7q7sOuR1eDwNVWVp4+0CvdE4/33dySMuNj2V+7YtnFHBW8oPX
	hljiqP9A92Ne3w/HZ3ELJyiTNvVVJhF9XgQHSVohf1oWZOgE/2x8BFTGbh2Z706sGACaTcDemhO
	bpuBc43ZdWYZ6Nzkr1pkAgKQSP6T6bPhFHIUtJTkAVrkRIQE3Cl3sXFaHWryQkjhH2jmcGkNGFh
	MAu4LvLX96KdlTatdDsYJCsgwc7IRBKSL1e99aGjobgGs=
X-Received: by 2002:a05:6122:f1b:b0:5c9:66f7:2f23 with SMTP id 71dfb90a1353d-5f1d886e3e5mr1123440e0c.2.1797777600628;
        Sun, 20 Dec 2026 06:40:00 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.40.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:40:00 -0800 (PST)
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
Subject: [PATCH 5/6] ARM: imx: src: bail out if of_iomap() fails in imx_src_init()
Date: Sun, 20 Dec 2026 14:39:25 +0000
Message-ID: <20261220143926.15706-6-davemadmaxxx@gmail.com>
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

In imx_src_init(), if of_iomap() fails and returns NULL,
WARN_ON(!src_base) only logs a warning and execution continues directly
into readl_relaxed(src_base + SRC_SCR), causing a NULL pointer
dereference.

Return early when of_iomap() fails, matching imx7_src_init().

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-imx/src.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/src.c b/arch/arm/mach-imx/src.c
index e49525276..f8897f2d5 100644
--- a/arch/arm/mach-imx/src.c
+++ b/arch/arm/mach-imx/src.c
@@ -172,7 +172,8 @@ void __init imx_src_init(void)
 		return;
 	src_base = of_iomap(np, 0);
 	of_node_put(np);
-	WARN_ON(!src_base);
+	if (WARN_ON(!src_base))
+		return;
 
 	/*
 	 * force warm reset sources to generate cold reset
-- 
2.43.0

