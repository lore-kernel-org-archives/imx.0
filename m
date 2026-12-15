Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359396;
	b=ZHa4s+58i/uSvQKWBqw5E17tQ10LLz2utnpCQmuBH+CfzyQNJ6dtx+mBDQvv1KTkjeIM
	 rNWozhX4pTZif+uucnfg0Ulx19Cq+fixLAf1SJE9uKjFwhxCq5i31/bMC8mKJ+crOq7KI
	 1IyRLQXfSSBD0a7EAxQrYdLpqViUsnOg1F6tE03xM+2SPpddsrqsJFeGb4bO06LlNJcdO
	 HKUbIe4oU+BL56SzHgNV6CRbhiLe8mufyAJKzlXWjWM9k92HR/KW4Z7gjV+VlnnRx+O9o
	 PAKT+XYC1OKoocen0qURENX1tqrX6svXNcsIyaxgYtU54b3Pfr58kACdwGlYmutfWYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KW+SMFEJd4+19L3LPIuSmosGf9A6D0+F+0aoC2/oWPs=;
	b=tmCbE+dksg6h7lsSn5JEwDO4H5V6vslPEl5n21raF2WtJWl6KkBAv+U1RZqHDQwNSSXF
	 7uzBTsW+7RB7mmQZT4YbJ7n4tpyEbGCHB5LBlzJFhQgHomXowS//jjbRs0pUYW0bZIcGK
	 3Bm3Bh4cVv5UXyjuLr1r6jwpyFW/0Ht0jWoxThQMajNlDzWMp5mIp43Edu8i/Hr00wtQU
	 YtgST0aSiEL7yMWzFakwMryHBEXT784X+i9w0ggrdon3i+pkQWbKxuWtTy8R6pyahSfs3
	 SuT/8jddRkjE87r7ua9wX+l68vqKWJPqjhCdlNljOgrgkQSjt4iYkJt4h7JjLaAyJbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sntzIaQq;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BFB2606A321
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 18:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BFB2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sntzIaQq
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so10118615e9.0
        for <imx@lists.linux.dev>; Tue, 15 Dec 2026 10:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359394; x=1797964194; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KW+SMFEJd4+19L3LPIuSmosGf9A6D0+F+0aoC2/oWPs=;
        b=sntzIaQqJ+CJsTX1YvWlbh8hlh0Yx0vER72w8Cf0IOWfiSfW2WerFnC3pATFDh0kL8
         Atr9LRJNFQcLjtG++mTC1otPBa/EMUbuT6Vm7K3zd61NlpMBc72AEBSDf3b6JpTJJzZ4
         M+V70vlEUXnYfgP5gYgGW8Sq62QofJfKjIH7k9vHh27DiQqWIuNNRxGgOP7it8KQ+won
         BD20BxgKBl48P+9WGPnA00NFRGy6zfa8VFjb7Z6+h0opyIW+qKddKSGFx5QEmUBzykt/
         2PFiiFwdL2/Gc3ZXJSn20DBAPfCb3F5jlSUqvwAhY2JclwuUu9v88r0BFjeZW/0H5OHo
         QB9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359394; x=1797964194;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KW+SMFEJd4+19L3LPIuSmosGf9A6D0+F+0aoC2/oWPs=;
        b=1zkgLlcueOLX5diz7Skjz2T7iuuEObmWOIK8d0rbt31BvoxePSL6DOolp0cdcR5Np9
         i/7y3UEjeR0l0ezRflWC7W3Bx6TVwXHy3AKqwr7fH7ldQErt/g/24JhC79lTt7LmzH2L
         wEOT86cE9qw0PuNgYKQkRdgHhYisPIGBSuCYXwh3IrTk9+p0kk7jUVgXQkjGRosT7Yvp
         bPtxF5LjhQP3ZxJNJaXsfjPQPWcnOuF6+8vvg/jrlEheUEbnY/PrJIH9ARawApCNPlOg
         h64D/Kq9ZksVMbAynI6Ly65AKWHjQ7guYA21Vh2SNOiW+O4QXNtjFQkH++Q/qhOP1jh+
         3XSQ==
X-Forwarded-Encrypted: i=1; AL+hErFBtgqC0v69RpNgF7ymhzMsr6AcwLacXGYA6jQMCg2iqyGFcviEHbRVms34p/OA/CgIXHY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHUYe9pkEjW0mcz/amcgqL31B82q0ThYL3Tzkk6MxLfdhzuDgxd
	BofgnfBtacTXP4GOjsOL1BH4rR4xG+aB9SohDHt9xrJZlnyXTNuukmgw
X-Gm-Gg: AZFdTZcHFEk3crlOmFcNAIJhzfkiECDfzHGIMz7GbxK3CBPTaefsMO1vvKDpVju77QC
	L2YkS37ht19M3J/vWWItPI3Ne/lEq9RifnWKs3r4HNJ455UpICaIApSf6W7IjMXjpQY26VJeMii
	UuBuYBkQdxTPT14m9N/HxWR03SplTjpUlR+2VEIQ5gWIGrtl1ws0AmI8mO78uZiNpr6ybKU+xWP
	DAuzSDqZVd1uo5ux8yUs9fVdJDsBp0pxFQnJIYmEdiIhuCxtlOVfFKQSvt3yckZUHNwWKRV2Zn+
	YxHKAcR6LQX53sKomswYdShlfCIZ6n9VXA3LdGggLoF4TnfLZQe330J6PwIGhT0rfReaXQbXkdQ
	NfSlasT3RptoQmBSdgdwLrqfQQQt1uDfkDp13cno5vukW7XKhZL76FKqoeOelH65lz2au+ddX6l
	dQEPNwr+Q0GeS+/YSD7IgqYIhWvzxFGjwa2ppkIIF3pAKDv4v5fkpVvmTHlVpkbG8XtoBXMm/d5
	gV/rVON5LC1bI4Nyy/N+zIn8IS1qmei4LtRCxPWEvrBwAHNh8EJWc5BbMEziMqCWPqU/jXgsrT4
	olmmxm5IvpvVpjIQyKvDYtkVWgFcQ4xIZ0Q=
X-Received: by 2002:a05:600c:8b28:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bd92d0b145mr1878135e9.18.1797359394500;
        Tue, 15 Dec 2026 10:29:54 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm119337f8f.32.2026.12.15.10.29.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:29:53 -0800 (PST)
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
Subject: [PATCH v5 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Tue, 15 Dec 2026 19:29:50 +0100
Message-ID: <20261215182952.2883404-1-mehmet.fide@gmail.com>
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
-ETIMEDOUT after DMA_TIMEOUT. Patch 1 makes i2c_imx_stop() wait for a
late interrupt handler, which could otherwise end the DMA wait of the
next transfer.

Tested on a Colibri VF50 with PREEMPT_RT: 500 NACKed DMA writes failed
with -ENXIO within 31 ms. A handler delayed by fault injection after a
NACK failed the next write 300 of 300 times with v4 and never with v5.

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

v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: wait for the interrupt handler when a transfer stops
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)


base-commit: b707db9a2cb2c808f7012ad068941184eb4383e0
-- 
2.56.0

