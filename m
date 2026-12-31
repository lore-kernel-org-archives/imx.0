Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693391;
	b=ByD/SWHYMI/flgsA8FATIzaJO+fXucgkeyQHdwER4TQdk3OMa/GMRSD0XqhypTWFbPbr
	 QPu5ONMvastPTVsor9wNY8K4O6AuIfdZUsmhqdags0lHzmCkgVRFQYqCT09HY9vxz5Koz
	 g+UPj1QAmntB5w1Pm/VIO0rud2rVDGe2UE1YyHxYVqs8f20DKLB2HWyYa5NYA8aQn1AL4
	 e93+tvfR0FYBqUYANk/QNV6r24ehdQ9VBIyg16o5h/hsse9alpnCAMU0ZZ6dABB2enL+y
	 qoacbDCcKgTqplk7J1wwW0ydRYTI7w3ijQmPITDcoNN8snO5DGPZW4h9Nx3j1TNg/Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fc3l+wq6yvrnORgLic91O3S1gyQwYDrkoYldWfV9M10=;
	b=JRFa1/a4spPKz6WRDfWhGCteSOOWzxqQt2PQ/jH4pZlD8qLzB9GQRZqCEh4o3RX6r8tR
	 tWCcEVyB6dIWpaCMS82UxxYmlNoDmtU/0krN0EmHKCHY8aGwOHG/l9SF5pbeZIBkJVUkY
	 o5A6PLD7H/cGGas4mX77MunMcI4JlM+kmTk5pj04yGgNcC/1U1qGwrtOb7VDpEHgXxv/4
	 WNT1nekYkUiYA497oiGsjb6S7JXFgpcUpU2Clx8hA8I6dMhfpwcAMEwP8q7m31wxEMWeZ
	 OZKdlDatvvf+ClZs113TFDen24DLlyznxRaw/FGGTayJHLXIhmHSBrpHROMUo8gs2ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enH4yIFF;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE7BA606A31F
	for <imx@lists.linux.dev>; Thu, 31 Dec 2026 05:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE7BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enH4yIFF
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bbada0ffb8so2805141a91.2
        for <imx@lists.linux.dev>; Wed, 30 Dec 2026 21:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798693390; x=1799298190; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fc3l+wq6yvrnORgLic91O3S1gyQwYDrkoYldWfV9M10=;
        b=enH4yIFFF/FRdnydhckatwXkhUcv9LlA3Pl9yJk1lSVlqVxNUo7lTaYIYHmBMSsLNh
         6zcy6gMf+wra47a958OJA2PdNzjKP+g9YOLaKsymI2fAGQNDMIjeEEh2oRI6tlUomTyt
         KNqU956nQF/nvhmq4rqvoJGcAePLmgknTznrf1JzJUGv4BWh0d2xIgQWO6FbXwhnqgEY
         VayNTGv/KBBbudtHEpcm2sZ4Lc0lqQ/k7Z9hF5vS+g9xFpoxW9J6CGsBMOH0vbbT6j5I
         q//tj16rAIqfmevWoHD7mLzQ5enDBbACvdY7JFB5Vurxw2yfPu18oJW75AwUHjulLv3G
         fEfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693390; x=1799298190;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fc3l+wq6yvrnORgLic91O3S1gyQwYDrkoYldWfV9M10=;
        b=QmipSijRqr/2sijdopyq3hZKIlvWkcpp3hSe+mUxM2qb7fWJbqz5z5onug0ASaPNGd
         nDrOLkdWNNRHS9u8MqbJCfoTasC6uHeLC09PpqGRiivie899I+dsQuIGhptAhJsq679u
         2/thPuA10G7i8TapqU7RQu4F04RY5CVI0EnpUZQxdU2B42E5/aJ7M1/0AchOd3vh8LAo
         Hzx4OnJLM6k0Jk8nP6zN1NRjiCj/fPl6Dve0PKOfxGKXjXRufRK/0Yj+47ZozGycdkCs
         To3UawUvIIDBszNNlV0AtjVlRmmJ3G2x0UAlRJj16mAOwfEhgZZUAbH6gNBtBg9FKbtZ
         AQ9g==
X-Forwarded-Encrypted: i=1; AL+hErHFvc/pXPCFJf6JHZ68jjNfj8iLia06+A+npXrpewysp7DUVtyQc11zI4wumwZrcVtdIbk=@lists.linux.dev
X-Gm-Message-State: AB4q+uGLZbo52YJwMCgKOlTlnnebO1nBoTf3muL0Gy08U0ZCJlZAZQgr
	G0x7eYIlYPCEmP8tByigop4fckiLHXGBe4jVRwHGAZnvJ7UF2i+I9f8k
X-Gm-Gg: AZFdTZcjGPpvSdU1hcLHW3l/LWZG2qWrEzq5zUgsnNJSawLEA8IEReX2jHPyhD+7UVh
	SX0pFtiFv5IOI5WeY4c6SgO/0315Bt2v1OfWibu5aEM050BL77HhW87EbpRSBAQu+d04bkwD6KJ
	Vfs7N5UdAMRZVMBlQMO1aEO4+Rmc4x03pSsaRWCqOVjiWfaLZlDGmEuH7odXs55fGFv0+lYyVm8
	LzQpBDhZA9X7gMZhZkOL17gGYb4VTw/cLV7uOKODSk6oWOkZYjt20sIzRRFMsgz9St+mUXAnRfR
	pl+g/71GPGK2hXr/peFrhDQULSbSymAUgBxAo16J9Q0Yj0ynSuX+wWI7w8xkcVsaFXA1Y6Rv4gf
	/9Vmj8o4XYsAQ1t1dP9suZwJoFSvX48JykAUVebBM7DhocExsY8fOhvUOdZKT+yzCmaCnvwAGYw
	rxz39PrM61jgxzIH+4/CYoVvViXfy+xor9ElqB+6dqB61JTp45AUayMWWeoACOAVE/x9V11Hlg8
	x6Ed9eEKzI4kQuxZSChIc71N9PN3NR5sb7uNsWIQREJCMqySI34h5jg81zVptXO9vhiOj6tTqIh
	+tbxK5VzVFi5bZ8EFaYkaf5pZ5FcxelHu2L4wAHLPU4WvpeQtTB+BWU=
X-Received: by 2002:a17:90b:2812:b0:3b9:7d35:41fc with SMTP id 98e67ed59e1d1-3bbbb4a1e23mr21305084a91.48.1798693390020;
        Wed, 30 Dec 2026 21:03:10 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm25007164a91.1.2026.12.30.21.03.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:03:09 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Oleksij Rempel <o.rempel@pengutronix.de>,
	Andi Shyti <andi.shyti@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] i2c: imx: Clear the slave under slave_lock when it is unregistered
Date: Thu, 31 Dec 2026 13:03:04 +0800
Message-Id: <20261231050304.744859-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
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

i2c_imx_unreg_slave() cancels slave_timer and clears i2c_imx->slave
without slave_lock, yet its counterpart, i2c_imx_reg_slave() holds
the lock while changing the fields. The interrupt handler checks 
the pointer under that lock, but this does not help if the pointer
changes without it:

  CPU0 i2c_imx_isr()                CPU1 i2c_imx_unreg_slave()
  scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
  if (i2c_imx->slave)
                                    hrtimer_cancel(&i2c_imx->slave_timer)
                                    i2c_imx->slave = NULL
    i2c_imx_slave_handle()
      i2c_slave_event(i2c_imx->slave, ..)
        -> NULL pointer dereference
      hrtimer_restart(&i2c_imx->slave_timer)
        -> no i2c_imx->slave present

Clear the pointer under the lock and cancel the timer after that, because
from then on nothing can start it. Let the existing timer recheck the
pointer under the lock as well.

Found by an experimental static analyzer for concurrency bugs. The
bug was further examined through source-code inspection.

Fixes: f7414cd6923f ("i2c: imx: support slave mode for imx I2C driver")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/i2c/busses/i2c-imx.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -895,6 +895,9 @@ static enum hrtimer_restart i2c_imx_slave_timeout(struct hrtimer *t)
 
 	guard(spinlock_irqsave)(&i2c_imx->slave_lock);
 
+	if (!i2c_imx->slave)
+		return HRTIMER_NORESTART;
+
 	status = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR);
 	ctl = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 	i2c_imx_slave_handle(i2c_imx, status, ctl);
@@ -960,8 +963,10 @@ static int i2c_imx_unreg_slave(struct i2c_client *client)
 
 	i2c_imx_reset_regs(i2c_imx);
 
+	/* Without a slave, the interrupt handler does not start the timer */
+	scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
+		i2c_imx->slave = NULL;
 	hrtimer_cancel(&i2c_imx->slave_timer);
-	i2c_imx->slave = NULL;
 
 	/* Suspend */
 	ret = pm_runtime_put_sync(i2c_imx->adapter.dev.parent);
--
2.46.0
