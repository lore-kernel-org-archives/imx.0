Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777604;
	b=dZ5HYovXsQ72LnIv+yjHPWosYDnfsoVYIUfBj5Ad2bL1ORbEr12lwP9HBkPMGNL7R5UE
	 xhAH4ltEIS5acFP5T6rUkS+JIIXJe8x2JhDl+gk4x7KsilYpaqv/EltAAw4F5S9kJ4SbV
	 8//nW0M2aaahBn9zvYp3n3Uoli3GvKohHQJ8ZWzIUrFzdsVyvMvYJtkmmJ768YHCkJbII
	 fRydCf5T+W7fJDC834VvbmufSzTIH56rp3x4WrB6D6Km+iq9SJK2C1q9FAvFBqfcKcVvP
	 gTKbYrQm6NASdgWigcUzM+U+g21gliMOcQD3dIxJ6SbxLBtTZJPAF7w09F1mLW7sLgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dwxFcKlXysn8qmVFi8ZKMeIn0r8adpdctuAeO8aKdjM=;
	b=t5yrmG2CNKN48wSpY+V9lSNciWIu41/OceBA6pGhH0SaHtbZ8cVQR+mru04MXJziB3S3
	 E8oL5guS838c+cdC5bPUy+NylBMp6I2r9Vrf/4pK7ob2izrB9G85p4m8uc75QTQ0sgTns
	 R58FsoeR6EJaVBxM302QuTvBExoj2e4TBR6QjI2+3Ak3caf3aaD/jhVNMzG+fxxohBFa+
	 zmqt08mbu4v3QbRDh9ZbJC6nQ0GMmGQosTVbRF8GCpZj41M0WsqrgC9ylGPcoRxnYJiL0
	 EkJ1LK/sF1COve/pIBzwhCKXtkp/fQ1lAyCF+G0d/HkOtgUuuRJQUReO1p5QZwTGDXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eHDFriFz;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981F7606A33C
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 14:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 981F7606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eHDFriFz
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f0339ec561so1202319e0c.3
        for <imx@lists.linux.dev>; Sun, 20 Dec 2026 06:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777603; x=1798382403; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwxFcKlXysn8qmVFi8ZKMeIn0r8adpdctuAeO8aKdjM=;
        b=eHDFriFz8ERi/8yfGfXvFh+c6pceHRpnqfO15OGO4T2XH6EexnJdhvVoaMn1vRDETy
         O1TNJWjRQkIXPNJUbiW/r/e2jC/p9nIS+/eC1cBN0fP2iDxm+WlMLgaeZ1Knk3nLhLAx
         r4vuWO88kt+ylANDpC0PvS0aA88jyEVHy6dxSZyvSL39bjCpBomRKH2ttwWRIBLeHcaf
         k6THpLgXNYmUaDJuqahiGsjwMjaNKQnYPlUlHoL/ljg1232PIKNMj8pEqyPDsY58f1Y5
         dNmwGbjXg5ivm/pfK7oBdYp7HuZ0U0yVPwp8a+qeOl+goq+X+4+evFCLLFQ97/Qo9pTK
         kbbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777603; x=1798382403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dwxFcKlXysn8qmVFi8ZKMeIn0r8adpdctuAeO8aKdjM=;
        b=havGDSyC1uoC7ODco4Qedf7l6hGSjeH0Jbv0473m5nGvskd/1KlLV3UwVSWHHONCVy
         c/dKY2kwKBXFKjNv/2mbhipqn6mUxAxwLWsLEmBPD7L2IYCPJxUOn0/seuMQW93zRDxK
         mzncU2AAg9rBB09p5yqY5LiLdFk24jClBbEYwTCnIlrH0zCUuizDRi8aG7GdmqyVJfRr
         EenNgbWmvE7I/DI+qWR23Sib3w4E236KkR9X6MjXAHnEmJcc4Zf/8UdD7WOiM1mxtC96
         3+RYY4tzdY2SFhU2XRBbU0F7fNvFDHY74BoWpq4nxNHorstMGUMNBFjdVlbautPnS3zT
         urtQ==
X-Forwarded-Encrypted: i=1; AL+hErEpEMW511bvnzUemcsNYZ1SZBWjxmCyJAhacXhIV31b5Rwn2Xfi68b3aU1/VC7qtj7T2YQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uEspY8x2YKIT3CxmdNjsoIg2vaDAohpLY0m6xeAC9ScBfC26BDm
	4PIRuch2aOt4rZk+N6pYODCtYpOZ3E9cNqrk+azV6c6EhM4M80hTb4rc
X-Gm-Gg: AZFdTZeFxDvsKawqi4AYIeWzBfVryQQxdfuWeoE8MkGodEKz3/Gcpj0IRoWzrdbRlI6
	pJ/lb8FzsUNbEwB/KtcXVYmE6zXGXz1gsmkOcNl2P/yqVS+WdrjAoFMZgmy9AHZfRX1i5EspIjc
	HetRUU5rz5PiBzNQzv6wsQadGvR7tMkU8o2Gsyahhfl+C9x+tBqrNUk9qkfOqvWN8hBBr99jXIU
	5Xw/6yXuudPh7FkU+gr2SyJJCXW7SjZjdOixL2DNsOEym/ffENfJjbV8KBtT3b9Ihm7oYhRfgHm
	ufThxan992lGLAltp76aqOlVGR83mOO/0eR/Cuvy2EtcW5cDJQJhig638+FV+6qj9Le+e6yXciR
	BiDSpkabjM5mMu8MbLuQcQRpGh3PwdYpkoPJXEVnmpLLle1eb5MJDg8xSRlB+blzV+aaBrm7j+W
	ZzwxqkZ/GJ1RjRAN1inNBI7psodOXcMsV5hSsljXIyH78cpVIr9kq71DXeVs65RyKxGgOes3AO/
	FAdFJItOgi+dyolAFYnTUkyKk9BvKfDIMJEbD3tW44KoI6EqoG6vkcSXKxjoKpHa7kgQChNaSPw
	xNboNdPc9DSaTOzCtlytafYVbbSbLTux7hRl0sLR/ji2HI5M9FvtEAGB1cBZy/0Kv7OLBV46q50
	efCW4aOSU9pv2WiNNK0/Jcg0fpvL6ucIS4GAgVrxzVQ3p7W8nXdcwSdcc+eEDq3W7ZjUo39LC9B
	7UNDbheazsHbQ36dnRLbuFLA==
X-Received: by 2002:a05:6122:1d9f:b0:5f1:cff0:7f94 with SMTP id 71dfb90a1353d-5f1d8943d04mr1126601e0c.10.1797777603496;
        Sun, 20 Dec 2026 06:40:03 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:40:03 -0800 (PST)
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
Subject: [PATCH 6/6] ARM: imx: tzic: return -ENOMEM if of_iomap() fails
Date: Sun, 20 Dec 2026 14:39:26 +0000
Message-ID: <20261220143926.15706-7-davemadmaxxx@gmail.com>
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

In tzic_init_dt(), if of_iomap() fails and returns NULL,
WARN_ON(!tzic_base) only logs a warning and execution continues directly
into imx_readl(tzic_base + TZIC_INTCNTL), causing a NULL pointer
dereference.

Return -ENOMEM if of_iomap() fails.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-imx/tzic.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/tzic.c b/arch/arm/mach-imx/tzic.c
index 50a5668e6..36516c3dc 100644
--- a/arch/arm/mach-imx/tzic.c
+++ b/arch/arm/mach-imx/tzic.c
@@ -152,7 +152,8 @@ static int __init tzic_init_dt(struct device_node *np, struct device_node *p)
 	int i;
 
 	tzic_base = of_iomap(np, 0);
-	WARN_ON(!tzic_base);
+	if (WARN_ON(!tzic_base))
+		return -ENOMEM;
 
 	/* put the TZIC into the reset value with
 	 * all interrupts disabled
-- 
2.43.0

