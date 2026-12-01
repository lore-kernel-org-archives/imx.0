Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141946;
	b=ehVmJYvORbzwts5sLtp3c2+qFGk8H/gVOvy1BcpFNnr1KCZ53cdgRae01bcfhsd6C40R
	 sckYDilqmWJKVCdCB8VGQyJSmcerZWvvrppIyn0ZG6FfqDbcN/Lj7JPks7EaHgu5bBbPX
	 g4VPA+vsTGyvJ89aH9ClZnvVh36ljVGB9rvJz8TgPYM5EYs0FbLxFXxwQQ/2J8Kbn1+eN
	 GRjoeAeUu/gTm9t/rBT1aiIpq2GseKOpcc5jFdR8priq8TdMEVcoMLsJrH24ncm3DrGGJ
	 vMrfjOy4uGiqRA6ak3bamm9q0uqQTMFCciK59eZSOYEBrrXv9nYjPLwfQ01Z01UXuew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=LuCWJTXKuGjY2wYDjp/APb98HlEkQFU6OBoiqpWv68E=;
	b=ngJCksgClVUdTHpozTWK3ZJtl5cFrTnZVTNf5kjMgM/DLQEIdn2pvlK92VepVmor6UiH
	 KBabq20kbVmdd2m+fuhnXjzoFRlna+dMnHVD2xHM1ylDtwPwmtCz53A9nK6oj92l6IKd1
	 8GBtULvkvR1QXHLNc0aTEukWJHGC/8Uxm2JVxLsM9IuSne7VKkeM96EkwWm/hw9JUec2A
	 DOGv2MC7hDHCEZKwyAYOZqRJcxTg3YevZxaeBRYV9hU7x2H6gwxXF0Mpg8o1Yxsu1yRYY
	 FN/z/JmWhRYtRvm3l93jNxMPBCj6OdvQyMGCxOUCPuNoS3o4lmJK4NzR+Q28lPrUZ1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aar+9Zcg;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B30606A333
	for <imx@lists.linux.dev>; Tue,  1 Dec 2026 16:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B30606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aar+9Zcg
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so97145995e9.3
        for <imx@lists.linux.dev>; Tue, 01 Dec 2026 08:19:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141944; x=1796746744; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LuCWJTXKuGjY2wYDjp/APb98HlEkQFU6OBoiqpWv68E=;
        b=aar+9ZcgpwSX0MFIWOv620FR5aAA/Dswt4ekeIK+KLmSOS+oJv0pBK0JtTUiF7usEK
         xQe90st/QPN9IicW7VXKA6IeVQ8KoDEIPSK/+Ljn860MU15rBhv7hYKEXq5pC865PHFj
         P796VNG7xcIqpxd9tGtHX1QBDmVrERYBL7Lp0teh6oUbh75zrGtkn6Whox7Lu/+hM7oB
         pqNF72aPIm4d9dhYOT1aQT73/aQ8DP5y+E2nWsOhGkdYKoz1Oe6jZlJ9U3e9nXWSimn0
         w5YcgXoPrTGAA7qY7TnL7K0vLVPZoi0ta2Cz/b3siMfgUa2Lcic3tJvvC/qpcHmp/PEi
         nWpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141944; x=1796746744;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LuCWJTXKuGjY2wYDjp/APb98HlEkQFU6OBoiqpWv68E=;
        b=vI5q2MGFLmfHVrcoZylVTmNJnMo9dl+ZsqQ8ldyfdRgftBKW36fH3NwghDzxGDIs+V
         2dm+nUIzROqtH4wRSDsF2B9lKETwapq7Nxh8w5T3ijhfZPcsjgD+054fmfgulAjNknz7
         FbqHOSvYVyO41jYcfkcpnGislShYvlEJEvhPUIX6tSmkzDiE7uvAfAbtRYHysbMGgr4K
         hIg5kddnVF48/j8XOICuli8eJQa9Qrr4CocnEGQCtaujM0DAUoR1mxkAUaXiVxH11ca6
         ap0rMXdqZ5VqGxrYGoVV0bOKaiuVQsC6bHu6OTNvtmR/6K6ztxvY7vPQG7fendNost/X
         TCCg==
X-Forwarded-Encrypted: i=1; AL+hErE0wb3qA8v9DXx1PGECCLVwFeDMkE8mldf5NHt41C7s2bq0TLNfLgksHaPUhzqPCkDfVZI=@lists.linux.dev
X-Gm-Message-State: APuU4Z9MEgZLGg6v9A2NzLF+vKC0VzvDPE4hJ2akLzvL/MAv4Vu88M48
	eNbFqt4eFnv1ihFzPhUels15EAioGop2wVgmf+HReZe4g/liEtlfncJ4gY0+tqIaiQg=
X-Gm-Gg: AZFdTZdhjtLs69ZlLlB659GVY/MgnNTBX6yKUcmT/kFP4QH4ptzYQy1lU2FdGQl9X+q
	liugKdDhioFhhcg/LKvcTEMl3hVAL71RYIURNB/4h5ElIFawdXvpFxwSdsm9vHqvNHcMQIWFsfT
	fn9bh6oDFqitdYxdsmhuBi2K1Iy3GBHY7WwEvWm/9/RA6mKZW9//LhnjV/EnrZ/b7HYOXZWOXkK
	0PWhU/Ljn4uyrR2re9QZWHyo8aGLUj5NIBQHyP6XDsB/mZAGWObqHw3g8w4MxagHpUFnrTS1E09
	qMvZlvZL8e+yaViHIw96V3oWaeBM0xrjxHSazOU1s2b7oGBhDYrf/ZWYmZ7fZvz7m0zy88941uj
	6dBaSdBZxTsXWz8RjB7tc9KBqZ3JRZh1M0hexH+S67YQ9HUMvEl/NHtZsmTd6gJWzu0O2Z5HM40
	6+n/lm3MWv6D9BhNosoxo0idl8HZoRNkuavRM/bCjU6AkXiqbzG40DiCRNWseFBzocJ6zXld5ck
	ph6O++rHYwx4SufJBNdImN1LU7Iz1/3YvBCts+EBzOwS8LTIlHlbmNuWO6sI2C7jOnn9tTQ0kPR
	8rRPdJ11PyhKnTpob+0fJvbn4PjrcKio7Ans5HMVZ1OifaCmqLA2Szk0fs6SVwcCeZtUaD6CHDL
	MgM6i
X-Received: by 2002:a05:600c:470a:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bb8893071fmr723788415e9.24.1796141943794;
        Tue, 01 Dec 2026 08:19:03 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:03 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:47 +0000
Subject: [PATCH v2 01/10] mtd: maps: pismo: Use named initializers for
 i2c_device_id
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-acpi-mtd-v2-1-e3323514e85b@thegoodpenguin.co.uk>
References: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
In-Reply-To: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Vladimir Zapolskiy <vz@mleia.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
 Alexander Usyskin <alexander.usyskin@intel.com>, 
 Joern Engel <joern@lazybastard.org>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Kamal Dasu <kamal.dasu@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 William Zhang <william.zhang@broadcom.com>, 
 Anand Gore <anand.gore@broadcom.com>, 
 Kursad Oney <kursad.oney@broadcom.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, 
 Han Xu <han.xu@nxp.com>, Paul Cercueil <paul@crapouillou.net>, 
 Harvey Hunt <harveyhuntnexus@gmail.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>, 
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
 Liang Yang <liang.yang@amlogic.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, 
 Lucas Stach <dev@lynxeye.de>, Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, 
 Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=911;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=P/I4FyG5cDodw96HqiXIt4Vu15aZo6QqwmTjAPbMRjI=;
 b=ckbuKzD9lcf4Fddd4NZXN3hWLrNx2v0NEAugrIyKiStmYj/H938LpBpQQ0DQuG1zFpn1pNryW
 cfGSHfBrP8OCo6uo8YWBY498pN0xyDVudo/mnLTy6nQBHGDb+bjIDpC
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=

Use a designated initializer for the i2c_device_id fields which makes the
code more readable and consistent with how lists are initialized in the
rest of the kernel code base.

Unify the list terminator to have a single space between the brackets and
no trailing comma.

Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Acked-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/mtd/maps/pismo.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/maps/pismo.c b/drivers/mtd/maps/pismo.c
index b0310fddcaa3..babb6d367623 100644
--- a/drivers/mtd/maps/pismo.c
+++ b/drivers/mtd/maps/pismo.c
@@ -250,8 +250,8 @@ static int pismo_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id pismo_id[] = {
-	{ "pismo" },
-	{ },
+	{ .name = "pismo" },
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, pismo_id);
 

-- 
2.53.0

