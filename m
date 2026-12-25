Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195297;
	b=AyKtc/EEgI+Ry1U04IFo1UURuwnvRTae/URMQnR4uBiAGrvkmo/LsCOiSpUx+t5FaydX
	 HC5Ee68A4SRp3MZYHpeSaEcGbpR56A81TjMYOWqclrM8yjkvkB7zAQDW0MaCm4jYxZvys
	 y8s/3btpNsDsMw1uFe2Yx2tcP2z4FX765k38RTy2Atk+O4UOFtUFSlpNlepIed3sgXQFo
	 qO9W1vM4XecADI5/wYYPQU+iz032iwIK2SfgQl/tkWmZPZnVj6h9F1GJVXUI4+zjaHfNE
	 MzRVV2puupEnNbwBNYeteHwPV3J3ftLC/2IA88ruL9pRzLaXYmM1Jou555N+ItAsrDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OixJmzInzLoui4p847skzVU/xAEYaUIzGK1LAIN5fQc=;
	b=YZrTuhAHXxeBAsGmkCDKXLdwhUAM7P2rHsUn2daELaThzCE9cApTZThEDeLt00lD0UKL
	 gwZrzcazG+jbwscb0NdIPuy8+6MN6qIciBuD1yNafzM9AYvTHHbEO2mdvFrvMbOw6GwkY
	 us/b+6qV9VRQfiwUMJd05LIbxcTHN55auRpfomj9ZDDCwnY085xOdCL4L5TtfBrZRWQL+
	 sIAFYzKiBx9Gz2UvPpE4okLME2D8p83sCpPrjI+YQ/jNijN1MIjKqhM3+sgNkbl71r+BF
	 MVLaeLp2V3Z08hpPQpVQqJLfUWZLj5N0bhtulZYDbkPTnox7FI72JGLOQXpEWCCxJxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJb1cU00;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C0C606A321
	for <imx@lists.linux.dev>; Fri, 25 Dec 2026 10:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C0C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJb1cU00
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd84544573so24248465e9.0
        for <imx@lists.linux.dev>; Fri, 25 Dec 2026 02:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195295; x=1798800095; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OixJmzInzLoui4p847skzVU/xAEYaUIzGK1LAIN5fQc=;
        b=fJb1cU00bn9YisV2F0Ofrk4qIluT58M/jKvO/ZPFjsdzs+YYzApeq7Z8YwJu1g6fyy
         MLgwkx0N99ySgvnBeI7idDsyefd7CM1mr8JZyt5Za4rMvUUAgNzy2WvjgfTlUqTvnd5z
         ivsqDpWHnZz/Ejlf6as/F3mSqBTK7ygPweTgm6zuQvwyIg4q5MZ6PLKu1UmeJLMMi0a0
         sIth6CkKb6iXIi8lIE8Bql3NPUnW9ajs8x7N5RM4LtIVvt6p61uki6P0fyX/iNx5Tpto
         Ny75udiSsK0SPuaII63u5BB6dEhlKsa8MCU9Z6d4COsLdbO45uZLSu7Kz0V6roFAqzuq
         myWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195295; x=1798800095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OixJmzInzLoui4p847skzVU/xAEYaUIzGK1LAIN5fQc=;
        b=rGfmrCZvR/p2xEpHRFpxjragfb/flhv87WMLKM5M5UlDO+o4Bmj/o17wSAL0rfjtCA
         BhCpU5MXDETzAxJbjFPicHK9M2aWWgpSxgLLRAXAcJTf8SfnougyE2olT8G9v8tTy04l
         MgTGSYaVGm4PWty4B6wIcIyJYpfZhXvDo1xG7PmS+9SKcoGCiIBArWXA0D9IipCDstja
         eLqRdGT7/elKXPtYM3XIk4f4JcUZs9IMKsKR3FWmBhcF6HSwcYTwYv/26YqdJfyyNo4Q
         4OKj9glNtsxybFeiwAlzydgBFtgUDEfQsugLVkhVmlSHBrClzB8VAkBVxPu08hoSbvWV
         QBig==
X-Forwarded-Encrypted: i=1; AL+hErG+nqo7aeq1IAKE0E5DOcfpSxscu7PE+9gD+L0arfYcYk7g8DEfbTX/9xNk9u5AaGBhIyw=@lists.linux.dev
X-Gm-Message-State: AB4q+uHveux/oXW9VamM4zaNIGcZLOJjaGdYPlr1kxRLXGdWCDGk+7rq
	tuqBNbvQcMm4TsF7MZoHGuLTzyGSWjlvx102XbdaXFHU3wxDP1e+AtZFjKV19VEa
X-Gm-Gg: AZFdTZd+XNXrfD+nuDzxaZWZiIs3X+zFzIWfCVDXIOCwT1lk1nN+d/uqMFiPstRyVvn
	3/iE+wOhfHMTLiLJ7x9OHPHQTzTGZxV+UEx+g5MignvuZIgMMZC4GQFbE40NHsUuYOKOth/3XbD
	4X27JJlNqKINJ7p2/FREFsubtvY5W0+4s5YOJd6aE+zd2jZyP1/4jBb8vnZGm/sFfyfrwuw/YPS
	m451nLFcP+lv8JKXbPHsiD/uA52ESMVcRaS1j2nV7CHKjJ7t2xZFr1A1nuP4AeBAG4VlS2nLyXN
	VJIsLDcfRqpi54DaOzQ0Z57CEngDJ4ppUNY21MXeI6q5W06xnx0WW7ViKGZQ8qfsfVRM4C6Jh5k
	9g8gWSW3aTIlZOP99c9dqR9QX1kaRFnqIH1nUVY8ZzQLcsX0PUwZQ5vlhV5VHSGQinKEoWMqT4k
	pAhB3oSMZD636WwPpoeNu5zdn1Zq4oewaMLayJ6djkavo3dmb/rhhS5ljUKjPpZeT5ktc1cB1LZ
	lVPp40eAF1zovcbwQ3zNfGFdN0xCr+3TK1rFGzwJn+arx708D8ED+iqDOmcW+B+KOZ06Yezka63
	RFdFYhpAxb+2mkeTl1UFqO0Zm50shn1f8iT2THgE42QuddHuOYdyTPSOvbJP1ER/cF5tjkhnMJt
	l0A==
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr200767375e9.24.1798195295167;
        Fri, 25 Dec 2026 02:41:35 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm57155215e9.9.2026.12.25.02.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:41:34 -0800 (PST)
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
Subject: [PATCH v7 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Fri, 25 Dec 2026 11:41:31 +0100
Message-ID: <20261225104133.1249134-1-mehmet.fide@gmail.com>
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

Changes in v7:
- 1/2: start leaves the state idle and clears I2SR_IIF (Sashiko)
- 2/2: keep the NACK in the state instead of i2csr (Sashiko)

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

v6: https://lore.kernel.org/linux-i2c/20261224153537.321345-1-mehmet.fide@gmail.com/
v5: https://lore.kernel.org/linux-i2c/20261215182952.2883404-1-mehmet.fide@gmail.com/
v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: end a transfer under the lock of the interrupt handler
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 75 +++++++++++++++++++++++++++---------
 1 file changed, 57 insertions(+), 18 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.0

