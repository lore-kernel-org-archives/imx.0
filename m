Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781136;
	b=OM1Dov5et8o2jntNTkldVNb3KvZoXiOetIw/XHjZ7/AuTuloTlD8D0OZ5QMD9QnmTNh2
	 495feerXQKSvFQay4hz6Ppz41+Ys9SRkLn7yiDV5KnVysrQ9957irCORMN/dYB0j4Mxu0
	 +dFsz0yZ8T/ySESUFS0IHarCHiPyM3RW6F/nQTpMdtz0o+cZojzZg7trExtkDiWGITuz+
	 T2wEIxIM+41n6Q4NPGnGv9pKReLpMeOWKyy042oTjO3o9PtU+EuOC52zMEVqUsKnGrmXg
	 aqAF1iGPlFYsHWXKt8HWc5vfRd0GlB0Ks+k2zK88tDfDmCNEyvJ2gov0gHWRq7W+Crg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H0kQHEXiEX+/dS2Wa/B11DHSc6DlwSvvDF7nmE71hko=;
	b=jlAYU3hQadKXopiHVaH6z4NZh+VVwVVxbm1u+w4W9lQIEI3X9fQ9LtlBGhRWx82d9v3+
	 f+UZC8B4VhgEPl1/uOxZQYU3vXF6LZY9AgSneDzwNSYiNdBCWksOEAn4YUIRt4T5scQGO
	 NLCT+quuuT0rdUrj9/8oX3exwwj94x/p/pkwTaJy6CADcSeKDs5f9sFZuDEirrdVOUr1o
	 foclmSMevKWWQ0ethmjQB/Q87Lx232V+xuTmYRYihprP7JT8CbFROwoa+nLUoVpLaCYjG
	 NjCDLhnAOpmogsYJsfuqpff2o2Z5o5NnLdFlnubaW417MgnTahqmR4ZZqaRpoUXlurw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avyqYSlR;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E147A606A325
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 15:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E147A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avyqYSlR
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-9a35cdd70d1so138497241.0
        for <imx@lists.linux.dev>; Sun, 20 Dec 2026 07:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781134; x=1798385934; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H0kQHEXiEX+/dS2Wa/B11DHSc6DlwSvvDF7nmE71hko=;
        b=avyqYSlRG8KKQiQMxtN6GYaXD6PqJoI1xJ4/BaLWosoEPoGRx3LlodwWJ0PyuP2XPZ
         1o4IUPsBlUIbcwoRyMNeAOh5mZA3pBAzie6sAzFuoDNvlqG7V/hltR2pp23tgEMwLieD
         Z2EovBuEpCUZtkhM/YTECIT3rEIesB4z0AE2ZslMkby/yah9FzNwc0LcfOH7BoJ1zWA1
         NxhPp7f4LM6/0v6vUX9jd2DL5R+E5Htl5avbCWkB9/Cop9xicEw/d+G5KxteK3rN/xCO
         Qi0d/XmugREoIYMS11j7iJzYLwJeU+3Fl2TjJQESpH4kQTbvTXK/UGK10AhRrp1/C3ZC
         MY4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781134; x=1798385934;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H0kQHEXiEX+/dS2Wa/B11DHSc6DlwSvvDF7nmE71hko=;
        b=GGu52jvcdVZgpq+rXf9k4W4T9b0g6KkFl/rQ9iaUlj/Y080Lfit4ratOHQrUCqPCVP
         WW6RCttsOTcZtn5k+1DSzVo8zeUhGYO6aEr5FcRoYxhfnJ7p0nPlpy3s5JvHx8nWbS0E
         8M+CzxkXClXMD+aUy7uWPbW6yO5e+8Dd6jrfvSzSAAwJbaKhjYtkUFWByBxA1Wv8iAEl
         f2V9zGm8cBmkw+1t4pVnB+F2EsMozjXe8jgbmF2MpJKSqE1kvTvgbqFkcafTMkJ8K68j
         LmWxi6VzsWh377GIh1+916ZLFjVAT57wePv/CF5BDmBA0nemDb5d9Nm2sW71wgJOQC7N
         sROQ==
X-Forwarded-Encrypted: i=1; AL+hErHFHfPYylw9BaLIGZpE2/q7gwhX44Fz46DkxwS0XlnoHlKgPIhmo5+12manyVLZVnNhLN4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEdCIMNB4scF1fZdRlBZaf4sgQlhz8MxHNWpQZlYqnMgNFfqtUZ
	RJMzYIA2fFgt70L7dbCh56xxc08dmqE0KywLxcFcDEdoG0A3kLbLF+it
X-Gm-Gg: AZFdTZdp4g4i6XiVNUwZFZUa6vP5lgPfciSmLC12fU12mC52lDWHaWJZmuDhVf5G90Q
	uKYee6MUAXdfNTNhfgvcWmjy584BB+NniCCQEoL39GmoPlJtrXYoia8Po1TTfZpjmhJzUv/B5ra
	LjoRX3f70bORq3tE6KcGp4VO4Qb3gthUNRC1Dw+7yQrJGHPFVpsVa2tvOC9QHBU40KEtTHQaunD
	++KdAqFh3kIAaXywL+sK5nyfnrRCARo4fuIY95+ejnAag3DHWGyJ7lxGLeQGnOX2c2K79apPM9x
	K4/3jhR2W4tEsL5WEjk93JmFlLGSbvzTdC6lD8UR+4EIWDsyNrhLgvmLjNv0I33j2dqe7SR8DJ4
	qUZGLzjWZLKk4lIMin50MgNOwCm//77mSU3eRCBuNtyQyj9Yh2YhQEXtRCmNpjDedLYZIfc8w5y
	8DzCWfXO6XwODQqefvcpO/GiHIRD9YTyR1b3D/pLat+IG11mKsnAUjAN1We63cnaEJs8ok2f/SE
	Io8UTl9dFE1DSPW08wk3fknm44yuD7BdYlLgX+y1XcTbg//5xGRCKrpfvqh7QT5pZ6hky4t/e0W
	IonU5jteWL2Scu1AYThJAfyhZ7gGfxcRMhAuVgbTgM+XMmDkVvHk3+RP49u8lCqnm3XAMPP1PAj
	O2uVkIzrHCwR4G1BWpxhuls9goz1HoBCmpintoz2IkGhsr9j54HKYsmoKqNPdOpZmTe+DbAtuPa
	pVcVaQTNjYjmElZ7xYNt5Qxg==
X-Received: by 2002:a05:6102:418b:b0:7db:6b:d0e5 with SMTP id ada2fe7eead31-7dd908ec9bemr1192838137.31.1797781133827;
        Sun, 20 Dec 2026 07:38:53 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm1373459137.9.2026.12.20.07.38.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:38:53 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev
Subject: [PATCH] ARM: mxs: bail out if of_iomap() fails in mxs_get_soc_id()
Date: Sun, 20 Dec 2026 15:38:38 +0000
Message-ID: <20261220153842.26081-1-davemadmaxxx@gmail.com>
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

In mxs_get_soc_id(), if of_iomap() fails and returns NULL,
WARN_ON(!digctl_base) only logs a warning and execution continues
directly into readl(digctl_base + HW_DIGCTL_CHIPID), causing a NULL
pointer dereference.

Release the device node reference and return "Unknown" when of_iomap()
fails.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-mxs/mach-mxs.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-mxs/mach-mxs.c b/arch/arm/mach-mxs/mach-mxs.c
index c8231a480..69373d78b 100644
--- a/arch/arm/mach-mxs/mach-mxs.c
+++ b/arch/arm/mach-mxs/mach-mxs.c
@@ -286,7 +286,10 @@ static const char __init *mxs_get_soc_id(void)
 
 	np = of_find_compatible_node(NULL, NULL, "fsl,imx23-digctl");
 	digctl_base = of_iomap(np, 0);
-	WARN_ON(!digctl_base);
+	if (WARN_ON(!digctl_base)) {
+		of_node_put(np);
+		return "Unknown";
+	}
 
 	chipid = readl(digctl_base + HW_DIGCTL_CHIPID);
 	socid = chipid & HW_DIGCTL_CHIPID_MASK;
-- 
2.43.0

