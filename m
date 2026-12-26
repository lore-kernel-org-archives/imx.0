Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302156;
	b=TBN6sS5a+sXIvwZgjhQbCMlJ6M8hw8c8UafiLuVONNyJZ9cr5X0/Zze1907Hg39KKqf6
	 xTFsBWkQEaMWuM9VVYA9hhmYgNSLLaZHTY1X1xK38GFM8ssT2ByP246xxBKJ7gRNQu8P6
	 11Bqey4yQGXm3tRC4rPIe8wl+DCELuC2jDh2vUOtz6B/sbeINRPXRuGXrhfoxIwxcupl7
	 B8XhNJJr2vPdyDTWHaKjOMwMYRE4j0dKlBXPfbVO6VJRuxIC+ksqxhbHNJL8nSsqhL5pF
	 fLFT3j7E58u1to1AYONn19h7FNS7G1n4o1vdMUtlAN080sKYURSFFQMuZcWCJWuKQgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SZZRNenUkpul6yftS6q456elq/aAxwrrA+Tcj+iEzu8=;
	b=Erqx0d5wVNZ22G9YRum7s3wRZ2JzqEbnCMkJXhgPNUvYGesBzIjXjBRPBzXz0nlr/GWp
	 4nuPLd/n/i8bsvEhJXMXqJX7pfGZfg+WwT8rflo5BCsvIjXRUnf8nBEqUGMa2vj8ddu29
	 gHJAHnPq26n//uPqfDYDbXQtq15nfpXgNpK1cG6P43v0oT30K56Gs1E7UDkAbB9XSnYvy
	 r5VLkuT+Yy62PbermNI5SchLMuR0T9aN3KVvjDxLueteo1s8cLVNgYKEJlYB4JG6AVZ2x
	 Vh94gS/2V6N70oXzlLAU5vIXM8ikz24GsGB8EmOh/lgSh3nA8N5zrdoy2lHFakajooA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ab7Z+6FI;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF71606A31F
	for <imx@lists.linux.dev>; Sat, 26 Dec 2026 16:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FF71606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ab7Z+6FI
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so37611255e9.3
        for <imx@lists.linux.dev>; Sat, 26 Dec 2026 08:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798302154; x=1798906954; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SZZRNenUkpul6yftS6q456elq/aAxwrrA+Tcj+iEzu8=;
        b=Ab7Z+6FI2GLWWluSpNb+T1HNzK32mwGAHid8OguSy3HscFtl2b/vx6K2MufiLm5Yg3
         LNyKP6Q9A04uF17ZoKwzKQvw1h5VkNDuaOkrhXF/A4HXgN1+grguvqjl7Kwy9YKHne3M
         E75JSPZzxhvveV2Ulg7NVOwcHI1d3E1alj1nt3VThEh7MQmcP/bqilhN82rZVViiy1/J
         1vUdz8rjHy5aQBQUi3fi1CyaoC8SC7vZNzeQ9Wn5noYOnoQD1LrjY31zSMViNM0Tnguw
         V/jph2GosH9JEErtqYwGg67aNipsFVHC0jb3D5ac/SiNB+p7MTxM3XFzhBF34bxZm+zE
         MaQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798302154; x=1798906954;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SZZRNenUkpul6yftS6q456elq/aAxwrrA+Tcj+iEzu8=;
        b=mqRJvEY9viZVGmGkpVYneA4FWDJ8N4vA+W+dXNdmY27mkgCgfodDEbJ2WKL4JgWOwk
         Sl+MSskDEgfyen5XpL47gibXLlSxLzx5WrJQm3494iEKbCrkJvZR+yKErEzW2hADwycl
         iallXk4DIG6Xgw+GxBhdr+E8xNb8cJ4Ho5WHJ3DZudbwdFP1rj6HP0phf6yp3xrrOQ9+
         fi8lA+q8OgnsFfgEt6DmqZD1EDl9oXk9NuNM2Uop8dKecZv8H9S3bLjZHDbH1k40nqHA
         L0yVfd6mv+q2REBkw45MPfpplECrgoKi6VmL2WXObKHW0HpMuvWEAj1/rF9g5MJWfprJ
         04Sg==
X-Forwarded-Encrypted: i=1; AL+hErH5euaKqHCLWrUwcZbYXeVdmG6fpO1E+9E9CJ3wc/5RmWj/7DzCM2hi+GbkzNvr0jtd8Xo=@lists.linux.dev
X-Gm-Message-State: AB4q+uFaNFsOC6iW9c5/U1V3UDtFdxrbnGj2CCyM2WrSZClKoR7i0/g0
	c3NeejJCNNhoKZpiNPSKadKUCV8jYGmFUAH5OPdaTI4G37COYYogkH5D
X-Gm-Gg: AZFdTZdhx32JVBHWKxtw99l1aoxIZ8ljj++QaktEZdic8sbDHdzv44JvmgvTkcDoNtV
	IkA5TfMmSH5aCV4Lis9oT72kKIqemiehRE065P9NsLMU6UZHsC9rKlKvGcPJvSZx6jz+G5/f8Zt
	nyL2PqCFGcka0i840DL1EmuEV0sbLvKX0hl5DNItBzgA+ByK8mEHXLpC3EgCu0eEKXsFPHfbOKV
	Aahh2Udn315Dhu50dHvam4TFFvOXmhKg24RVFPd1mkSbNPHxaxflg87gXkbOQsF5tjs7VGg6OE0
	+SWF9tCP6xpGFnrSbuoA5Jocf5uQBYJ9++Nzvf7yC9+NgTlvhqXGNHMj5sdHlhH+f3GS2fJFucn
	vixYdtF2CyS30qDCgnEzOPwuIxPqjE/Ty8yD3JhRi69jtH765sL6QP9Ha6EQ4kUdGg3gomiiKIP
	otia/+3ws0Ky+2T03mnkrCvfd2wwYVshKUCMME56hu2jfUuBO30f4herEgXkF0UOwo1NWT3ihMJ
	OvwvWW70oXvEoAwd8y1laIwQ86oQs/3l/UEBIGB5fW8z7kQqDE0gklU42JmhjzXEwVL0M1CuE9g
	LoI3CHuJJKty6lr0PsRcfsJmyUzrSHLHXu4J8zpqkGUrr0nTD/5UrXzf
X-Received: by 2002:a05:600c:c106:b0:4bd:bb06:c60a with SMTP id 5b1f17b1804b1-4bdcf8b93bemr180913675e9.7.1798302154281;
        Sat, 26 Dec 2026 08:22:34 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm604486795e9.13.2026.12.26.08.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:22:32 -0800 (PST)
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
Subject: [PATCH v8 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Sat, 26 Dec 2026 17:22:29 +0100
Message-ID: <20261226162231.1483233-1-mehmet.fide@gmail.com>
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

Changes in v8:
- 1/2: disable the interrupt in i2c_imx_end_xfer(), Fixes tag (Sashiko)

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

v7: https://lore.kernel.org/linux-i2c/20261225104133.1249134-1-mehmet.fide@gmail.com/
v6: https://lore.kernel.org/linux-i2c/20261224153537.321345-1-mehmet.fide@gmail.com/
v5: https://lore.kernel.org/linux-i2c/20261215182952.2883404-1-mehmet.fide@gmail.com/
v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: end a transfer under the lock of the interrupt handler
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 80 +++++++++++++++++++++++++++---------
 1 file changed, 60 insertions(+), 20 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.0

