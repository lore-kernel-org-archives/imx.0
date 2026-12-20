Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773377;
	b=SEpNeBmyLPzDUWisiGY15iB9aqSfhLJE/EYXLpxjTPRuAYSqWYAowXXCh+X+RvGUDonV
	 p/Omt6RepVIi2L/I+8klGD09DFN89O4x+h+KsQ0z02RNkBgR0+S0wsgO6uUmnrSmMAArr
	 DhOXj2KNaririLG0ijtUbHessR+NtdW/XslFCvcRSdKMw0NpF3kCQ9pCtYbLkKjSyWrf9
	 VEfRuHR4NwPyAcB9x6uvZKJT2C1GfsdzHKhYpswk0VyWjrm1jorpzdHmZGa0CB2QZD96w
	 KuWngQLSwsKTGTKqjBYK9/8O4o2j+Hgt1vtJYICTaCnJaudJ5wDvJhv2RrKMHAfnr1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8+aGh7gi477U6eMfRsJUWrUm6mtCrbl+HdDBKaL7wjo=;
	b=fdbLimsxpKf9HhbtUxiLEp+Cd+N1MVBgDhP3pOladX7i8XVRx36p4dAUAgcvHk8ACN6l
	 MWY+BMjCpOidfgYObfaPvegwdj/2MwVdZQcCP8+PWQQrNTLT/xofBylQ1V7B94kanWeia
	 2syo4/kNGTXzm1CuIBrSllqtn7T2h8gBE7sratEnnGQjoTeAXwr9Rmm6+yHKU98IaF8SZ
	 R/U69NNf4iJPVVEQupLndORtfCNuHDg6H9zpQqffuhFdSjq5yY7/X38LHhokD7jwTi4yQ
	 me7PC0iEwqfDNDKOjDB6CzpbHo4+7Xa3WXueJqwnTYsz6gCxi59sCn6lN3LE7+ns4xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQzYVLwS;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A14606A325
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 13:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A14606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQzYVLwS
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-9a36929ff2fso27718241.1
        for <imx@lists.linux.dev>; Sun, 20 Dec 2026 05:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797773376; x=1798378176; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8+aGh7gi477U6eMfRsJUWrUm6mtCrbl+HdDBKaL7wjo=;
        b=FQzYVLwSU6ZHz2xj+lirK0UpZmhp8ve60V/BwDnu6qR/so6hi+JjJlFnCF7WuG6Ca9
         bZ3lxRnOqYQBlL2V+d6WCAD2Cnu5GapbynWZUIKFqqqiF2nubtObeT9xj8xpCZvJy/zT
         zsXEtQZZB6blxnchZ7GuwlJrNL5S2SeWK7DXFB7Kpfjx8clkah0zOmNyapwB7F2SKEaM
         utL2oLQ9VY49+uQxAovpBJLTTB08jS+k5ZiEMSbTJna1iMSYAcfMG+d6nBHCzuHMVfRZ
         dKswTJRUjjXxuEvx4heIAJ4o3Qi+Nm/ZEfBEwfu8pnQKlwpx078fkvo5gKyYekBQxRGI
         Qr0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773376; x=1798378176;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8+aGh7gi477U6eMfRsJUWrUm6mtCrbl+HdDBKaL7wjo=;
        b=J60iyG5Z4JZkEyN6/6NyeZnQVJeyNE20AVY1GWw17MWVyLYv7yYuo16LR+cAOLRC8O
         rCeMLM5n1FkYlFUL6x2chf04lQmcwVFhaUFWmoVuE5u2ZqbHfVfLRoeqSUCVt+CxzX2V
         OqkWD392/ztuOPlAbNCrcx83saG0LyFDgvnmhNoHSVnNaIVnw4kDRgMiM1I46RAfwC25
         oxABKY8z3NcloUBjiqNoBZR3m5V3FxUyTB00nqRV8YqLH7kUVpyS33S8U2Ml8CEj5ZT6
         dlPOK9Y7lfI7BSUoypy5OZ9EX5IPqrN4PuO64VrJ5ccB+YCHn4YGxqrw+vn/Hte8pnZ2
         30XA==
X-Forwarded-Encrypted: i=1; AL+hErF+KODCMWc3k15gkhFI6jK0xUyh8W/nEbI4AqGeMBgsJ0w5zrQ1E0iQY0Eb/bcPpYUqu1k=@lists.linux.dev
X-Gm-Message-State: AB4q+uGX5zYCJ09rbSOMvClTdcLScTW7Z0Jo55vyVop+LHy3zTW5wvRu
	bRpPfgr2I7926nqPPmlbEwbM7ols5GTtqn5bLqIYewrgVtOg1crkvfYm
X-Gm-Gg: AZFdTZeJyW8WO8GKo07ZS5H5ZTSJ6+UV0PSoAMkZCT5DgpICgmOudWbduS0Iy/9x70R
	K9rBjOHjRm4OdmZwyeGNoALpBsyn0SrjZ5brFpJquYIE0FAF/PDF7nQT/ZpsoOmVt9uWeInC2Qb
	+gmJCOnyIiHlqMgRP1vp8gHCAtk8bamf04XPT88AihVboTY6AChthQwhtmVwUD3pDOYPDkWvL/4
	LhXMD6O1UtTSt08FyQUaUqyb7lI6F5hLEMyfKU1qWhzJIuiIKHVijbF6qvEoev93DaBKm+1AhwF
	gxzYou5vKDVT9AxsI1pwP+3Tkpbi7Nrr5pnwLrtAh5/wo+bpgUTFLJmaTv0kGv8j/csFnnd2Thv
	EM4A6pB2NzrfpInVTP9spv5qLKdEukIbuTsSjhsbv1rBoAFSJZsLNmx6g7OXa8HJUQimMN+HZDU
	Q5IQJjbLJ6StONKsaOyS/Osz5FgfZLNOSsnQwYw0vC5NNmLnqIAosPQOpL1P6pZAfoMmxadqBPi
	2XhJNZ6vUKaSWELmw49f+B+0nU/oYHwmIAfzl181FKeMu/lWLoHxGEVFBk9qPEgl8+xpP8+B1pL
	268V52G0Km/P41XdIid9IsPQYeOkiEl70fBW8wOzYcGEtryuX+pVrbsFXpaBxXdAAz/PTMBEk1I
	SvuEgRWUyxSn44MfWdmorwmr9RfD+d4UmiSiDXuxE9bO92C0PPvay5aq8UaXLz5MQZih7Qx5Ouf
	xnryNW3yABMFwD8LjuBq20bQ==
X-Received: by 2002:a05:6102:2924:b0:7be:37d8:1567 with SMTP id ada2fe7eead31-7dd9302672cmr729242137.10.1797773376205;
        Sun, 20 Dec 2026 05:29:36 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359267fe0sm1096366241.11.2026.12.20.05.29.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:29:35 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] ARM: imx: mmdc: bail out and disable clock if of_iomap() fails
Date: Sun, 20 Dec 2026 13:29:21 +0000
Message-ID: <20261220132921.11273-1-davemadmaxxx@gmail.com>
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

In imx_mmdc_probe(), if of_iomap() fails and returns NULL,
WARN_ON(!mmdc_base) only logs a warning and execution continues directly
into readl_relaxed() on mmdc_base + MMDC_MDMISC, causing a NULL pointer
dereference.

Return -ENOMEM when of_iomap() fails and call clk_disable_unprepare() on
mmdc_ipg_clk to avoid leaving the clock enabled on the error path.

Fixes: 9fbbe6890c88 ("arm/imx6q: add core drivers clock, gpc, mmdc and src")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-imx/mmdc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/mmdc.c b/arch/arm/mach-imx/mmdc.c
index f6d993b9b..4acf5e9f3 100644
--- a/arch/arm/mach-imx/mmdc.c
+++ b/arch/arm/mach-imx/mmdc.c
@@ -560,7 +560,10 @@ static int imx_mmdc_probe(struct platform_device *pdev)
 	}
 
 	mmdc_base = of_iomap(np, 0);
-	WARN_ON(!mmdc_base);
+	if (WARN_ON(!mmdc_base)) {
+		clk_disable_unprepare(mmdc_ipg_clk);
+		return -ENOMEM;
+	}
 
 	reg = mmdc_base + MMDC_MDMISC;
 	/* Get ddr type */
-- 
2.43.0

