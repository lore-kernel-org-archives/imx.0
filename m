Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126541;
	b=wA3DlWAIOQLDir/wZU2qb+T3D/g7Af+DI/L/QKwSmsTw8bV7w4N2cZuIq09W+IpNyPlU
	 zGRxBcDuc5HZxSijhd93WIqGp7OQPCTJ/nWokiUyPWJO4wZ2suxGbDJMb4tFGlgsj1xKv
	 r/bRFM6taWcNlxhYbVvENyY5ChsxuO/GXmFu6yrAZvogR07WE5ena5P2O0kg20VACpNT+
	 GyyBe18FLMbP0xvHeqSB3aoNKDC65gJxRsvy95RL0a30guo7T0cxh6fAR5Rimi1z94LUC
	 pnnEkItBzoJurHi49IP73iccLUHsiu+BYmNifwZeOpAHyLmqvUJFoPrY7gG44rGdM4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vg8GdqthJhN3BC1A3gtpH7UnNiDy3OO3QzX1s4AUUYo=;
	b=08TP3sobRryj9+JA4aBExsWesTzEvKsCMNTZUaICaqN0GR/7RbbQDGVAjv2say+HnDu4
	 Ww5bRFakJfC5yqolaWszMjl5QJCNuRvkpsa1ftZ+05+nxJf4xV+KB5FZAEhmcvger/n+r
	 3WnekkJdB1y0KiDeJseqkEegaiVd34nyuynFPq8Wqir28JfKH+hbsQbVX7vFqN2Jx3GdJ
	 mMn3oA5fHL7+777P1/rzW4zE53gq9dF1oXGfSvhhhvHBdppqByIke1xITYeQHDucTAnpf
	 udCjFsG53ooCI9cGVt9Yea0Gn1M7Wy//HogCPSJd7VmZqExVvn0bTzDOBwBQmOIlkvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6pxAKmY;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E4FE606A31F
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 15:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E4FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6pxAKmY
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efce28383aso1819686f8f.1
        for <imx@lists.linux.dev>; Thu, 24 Dec 2026 07:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126539; x=1798731339; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vg8GdqthJhN3BC1A3gtpH7UnNiDy3OO3QzX1s4AUUYo=;
        b=u6pxAKmYncWTbNj2dT4NXE0zDF1k7dFWnIfY7tXc/Z63FBxJRb8wqqTdhXOl234rQ4
         gE8/2ODE5dmUtgbzM1UKjrlzRiulT7mui4NXnIU/DsXAXtcNABGBelr8pUzgiSDNbeY3
         +O4YR9HamhbAnetqfLk7RENuTiMSG+3zfuQMgkQMRV5m7xPoZfA8PfHZyKooCJP2+oYU
         0yB/eNskYNglTX7yD73RO3MZ7P8ql9+yauFEhdB14Qxek0KrtDAjnpeKU+xhsPJwxE0Y
         N/059Swuy2qbZbZ1z84WxkjLCFinciG/5ZSb3yuMnvwnHffiwh8R8V4xw1HckvAHc1vt
         frrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126539; x=1798731339;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vg8GdqthJhN3BC1A3gtpH7UnNiDy3OO3QzX1s4AUUYo=;
        b=gp9UIuTjccXmfjEscv5XEwF2sdlXxr+0/UZyvU1fZ/D7HvHMolREhAsdfa9DKIX8yO
         ufWSIqFq9J60E/MPE14vHjcKWIcGL7JJhu0BEWRBdymZ8AGohKhtJC2xG1b6fdSsVjJm
         Z/H44vm5FxLbBHRYr/7FIGsMkQblVYPr5lZ0TejTdepFojV8HuyEAwh0+LkRQHSRI/va
         g2RAxUC1K42P/dJwHfbMprTyk0uKvIc9i7wOjYSQxWTGZY8vWTY2BeMbAbz1IZxu3Svs
         5BCfKVpi2w65SziEz7YHoUNnRDEJj7fIOUWEORmsLd1QwyOUeBtt1euwZTpfTUq7/iw/
         o0Kg==
X-Forwarded-Encrypted: i=1; AL+hErGSrP8TvkuA3kemWQ4ckNSn0Xk8RNx7P0ulUoc9HBs/QYOMMxtmFvmENcouGYhS0eSRhr4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEUxou+NaKlBvoAhPLh56mLpJ/05KrRhY2v7uJybFhtkQ5R4mQr
	Ujh/iI2ai+G/Qd3sa8W2ITia3wB3SPcCkgl9cdiiKSCuqPqqQ3T9YONq
X-Gm-Gg: AZFdTZeBKK0S645kbEULIuPVjvz2/68nGZMzsWdz+SA1ZOkUxjeTGGU5VQWrYqoy1Dh
	AFpnVqjaCiB35O/4MO8gC4wtXdwBj6UGSHtLT5WqztomuxeTVWb9srDPx2QI5uJRSWt4JqJ4slj
	gcxAkmuypkvrtord2M4Bb3ThhYLGyJnNgnftxoYTE6y3GHBYGN4uEqBkUdlHtuOSjRyEitG2dKJ
	9dOy4cwe6Wungmmhi8/0agYLbLzkczAQVm8vTwHxgmQDfGQu0S2cQu/9/YbM2oX7zeHRIgEEzMD
	vkIKjXESnZQKu4CQejYhDeWbzHuVtqNyvQayDsfZ1TX2YM2A7m4vSFv3z3z3MeWyCkPsZI9R5UP
	ypVMvq0bxSqi/4+Zi95HvOVfKHKTRsD0OcBJg3W0XhT40UbivybZT/a738vmBF7DBGRSkAt4dWj
	SdEy+DiDCVmYlKwGtl5bnhGCwhQiyWRncTY8i6sISwGywYckkTUbqQY7eqBAIETxuhjN+X6uF5d
	aHX4MJCS4xo5H9tUzWYAiFhi0jJo5eSIjl/NwH6NswYKjV1VTrylPIPkYD3cSSMT0QiUPdCGoZX
	TKx9Vg5kePHnTbxu8GLtbrOBU6yGBqaOjXwVNNPUnyvh7/+s3e1uf20PqgFRb4Hl25MBOJUaaPM
	eKQ==
X-Received: by 2002:a05:6000:40e0:b0:4ef:f30f:28dc with SMTP id ffacd0b85a97d-4f005ffb7c2mr16111342f8f.26.1798126538821;
        Thu, 24 Dec 2026 07:35:38 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm17846705f8f.41.2026.12.24.07.35.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:35:38 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v6 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Thu, 24 Dec 2026 16:35:35 +0100
Message-ID: <20261224153537.321345-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Patch 2 makes a NACKed DMA write fail with -ENXIO at once instead of
-ETIMEDOUT after DMA_TIMEOUT. Patch 1 ends a transfer under the lock of
the interrupt handler, so that a late handler cannot end the DMA wait of
the next transfer.

Tested on a Colibri VF50 with PREEMPT_RT and with lockdep.

Changes in v6:
- 1/2: handler lock instead of synchronize_irq() (Sashiko)
- 2/2: read i2csr under that lock (Sashiko), Reviewed-by dropped

Changes in v5:
- 1/2: new, synchronize_irq() in i2c_imx_stop() (Sashiko)
- 2/2: was 4/4; 1/4 to 3/4 are in i2c/i2c-fixes

Changes in v4:
- 4/4: end the wait only while I2CR_DMAEN is set (Sashiko)
- 2/4: no Cc stable (Frank)

Changes in v3:
- 2/3 split into 2/4 and 3/4 (Frank)

Changes in v2:
- 2/3: new, unmap the buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last DMA byte (Sashiko)

v5: https://lore.kernel.org/linux-i2c/20261215182952.2883404-1-mehmet.fide@gmail.com/
v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: end a transfer under the lock of the interrupt handler
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 77 +++++++++++++++++++++++++++---------
 1 file changed, 58 insertions(+), 19 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.0

