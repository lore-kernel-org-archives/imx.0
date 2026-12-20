Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779001;
	b=1lK5PN87rP5WCt7tDrMwbEzeeZenxYafqyK+957HeHsyhUREFF54/kZEi35RY8+phDc6
	 PWgr1Fgw+bW9y0XY7GfTPJAbqY5HmF0PNbB3snzXhz3pe9yvmH8dLCFT3+cEijqv+5mvq
	 8W1BzN7vF0iICv5wN4OmP+8hXO/k5F9iQ7aJJAjaTKXT3yR41aZ+7d3sv3HWh0k3xuPwB
	 NYZ5j6uLIS2Z9eDsrqRD/+0KZrm3vZT0BIqPPnxzId1SI8a598WpQ8iR6h2EqY5LbjosR
	 6IuW/GWL00N3AT9nZaVkUbBiKQB2ZvyfQvuBzVJf8xsSXfDgWVXjcuxDa5UhLkN7QyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JFVvYqglRMFaP/6WSl+H1fL/wvBfiTwArMpuZQRsL9w=;
	b=tlu8RwMeODHxnTb6Jx6ksw9qcQQMFWsTFoM0CGGXH8+PdIcMalI/zxnFMvsvyj9Md8ST
	 byPLEd9pZwtPoc24fue4sD7B8oQshFnU8d6o+kqsvf6ANeClHOzzlTztzxiy8872ihCOc
	 t11vD2BVhKPqQNx0Wudplg49+IunWlYsTDzDfvD9KpFb9ZH4VCAuCIc+YLBiQFEEEMBYi
	 82SaVfjxejMoFy8FwF7Tdk7Eq+6ooZ6UJZFmOuVOaZb121e1Zvgyb2iU93FNYk6dfc/Q2
	 5Lt/xo8Z+xVIuU3ZkM1lX8mPSUSHgQT/fPHglb6BVMUdlGDAEavhdNmYzV5jFC6tSZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IxGJkFlB;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480C9606A325
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 15:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480C9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IxGJkFlB
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f03f54a003so2443885e0c.1
        for <imx@lists.linux.dev>; Sun, 20 Dec 2026 07:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797779000; x=1798383800; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFVvYqglRMFaP/6WSl+H1fL/wvBfiTwArMpuZQRsL9w=;
        b=IxGJkFlBPBfVydLP36ioJfMWhUSaUgy91dRiB2ZlGlNeurbWpR9eZ+5n6dIgPtYC33
         ixe3O2zlOGV/9B0h0eVjCpIjE3DbJIuVC2roIQ6sskvlj2Z8vgeCsLW+2PgCRbbL6Up+
         9zWkkcA6y4LZSzC+DP+Wr1HEaodR6mm+6UIf3tm05WmDzaJJcmKqYtUBw4Ts94uD0uz0
         t21Hveni+rM2nzh1j4o9giUiYVuyvluarzGGZVRVKiuudHzznhpGdVIlrk5vVOXt5T2a
         gretldTF7e6IzkDqBszfByWo/7t3JtsR3jdjCiwWL/vxtE5Gd0BqOdNf9UIY5/sTTrUl
         kNeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797779000; x=1798383800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JFVvYqglRMFaP/6WSl+H1fL/wvBfiTwArMpuZQRsL9w=;
        b=B9rpYJksUUCoWK89AtvWX0EmNwh+i2IXyBICROFYK34CDIEtye7eh0/i65m/g1BzpF
         X92hFZ+JbljhjLGmPdwMcCFD4VVaKz0mDREE68Jc5DplcOt9xPRDcW7k6oiZfvKF8663
         tE8tnUFviEhxPqp2eAzrkpOu/RhXqTqOLxaieaU+jVOkKsfRU+MUvICpa5s3cI/Lmxj9
         rSsCJzFQng5UsfOyVvGWEA/CaYHagJJ/h9rOWBws8mOLzcgn1Zgf/sBEl3JvSY7FMWpD
         iELJ9/fuqg7UrKpWT2AEfMBGsxIAcQyKlLricVDKlcU103683P386vBxyCevOTF5uXGS
         b7zQ==
X-Forwarded-Encrypted: i=1; AL+hErF47W9tKAE6dkiwQF4Y1TAunnq5RcFktkBXeBMupLCcTLfawvklO1CJqLzipTUNZN0SxMY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHcNHDo7XbQd77eazhUjp+TXS0ri/Jm3PZAFk5Sg90jMqIr6Jkp
	rhOyZTji9qZetoqmo584hvzDwsg3E5oRgZ1a8UwWS2lBi/S9BVWs51t3
X-Gm-Gg: AZFdTZeapGISRLN5KADw/ky47U13YUvoQ6o52ShgJsmyaMgQfR4Y5BreaUKsnxKF5yb
	Do/K6Q8bh9uF2rx/ua/kbc18r4Y26xGDPs6zlEMERr+2cFImTr1KS6+GAgENHK+YSD7+p44lCNl
	3I5iV3urw5jvtAHQNzzCc/wwiyWWD6cWyiOySMryNqUVDgqQEo0YISdD3ldmveoWpFMyRwK/xxJ
	IIyVOthFYBuExplxykicXQ838wbDDIbWfnG9GofRjmCYeHnAi3e8ZNHvSH4Vgu5b+hg9+UYFtJx
	Gl6vX3/Jge5d0l7j29Pi1i355MpAd5eBNquMVksP7NtLMs/pyaPqbuuB4o9WOfiPy5Q6WC/HiCS
	zDVEj72PTz7nm7+BBPMopEZ1Ge2r5reLF4JHSTaoF2tvkXp+oaTLLtmPQqcTZWX+ADvjtqepBvD
	K2XP7DjhEJoh0GkENi21J+0Kmy4zmjTyKIMI3EoorZKju+n3O9W2dRbkXAEa8oBMjChSPFXiC/8
	FxXgLCQ13l90+1p/Tu7nEo2Kot8OrQG+MS6cAZboDMWfatVJv8sElGPkezk6QM8LHqWqA4QL5pA
	vJoy7KVbpDguioQV5B+m+6T3wLT98VlfLSWKSjXdzYgyd1rIqu8pCmpbzSmwMaDQQATQt8BIuma
	/PvsJfGiogMc1zcZ5lcaONdJASd9n1qCpaNwpNk0pTMrZRgY1ioRZTbAuk9JZL3+IZ/naLFHTw2
	CglK4mPCAAEAgoee653oe1Hg==
X-Received: by 2002:a05:6122:7c7:b0:5f0:433b:6ee4 with SMTP id 71dfb90a1353d-5f1d89bf104mr1422211e0c.12.1797779000183;
        Sun, 20 Dec 2026 07:03:20 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:03:19 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de
Cc: linux@armlinux.org.uk,
	kernel@pengutronix.de,
	festevam@gmail.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 6/6] ARM: imx: tzic: return -ENOMEM if of_iomap() fails
Date: Sun, 20 Dec 2026 15:01:10 +0000
Message-ID: <20261220150110.17055-7-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220150110.17055-1-davemadmaxxx@gmail.com>
References: <20261220150110.17055-1-davemadmaxxx@gmail.com>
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

Return -ENOMEM if of_iomap() fails. Because of_irq_init() treats a
non-zero return as non-fatal and imx5_cpu_do_idle() calls
tzic_enable_wake() unconditionally, also return -ENODEV in
tzic_enable_wake() if tzic_base is NULL.

Fixes: fffa051281f7 ("ARM: imx5: tzic_init_irq() can directly be .init_irq hook")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tag.
- Return -ENODEV in tzic_enable_wake() when tzic_base is NULL (Sashiko review).

 arch/arm/mach-imx/tzic.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/tzic.c b/arch/arm/mach-imx/tzic.c
index 50a5668e6..000000000 100644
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
@@ -209,6 +210,9 @@ int tzic_enable_wake(void)
 {
 	unsigned int i;
 
+	if (!tzic_base)
+		return -ENODEV;
+
 	imx_writel(1, tzic_base + TZIC_DSMINT);
 	if (unlikely(imx_readl(tzic_base + TZIC_DSMINT) == 0))
 		return -EAGAIN;
-- 
2.43.0
