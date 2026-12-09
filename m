Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784660;
	b=w6V9njoveS0W8U2+9wvrIAe/JnRaboUFgaVd8zfrjbMHJA///TXAwOkuwyo0GPm5vhOb
	 7dDOeGfiPn8EdD/bUMznzrBcjNtNqL3xBqBS19w/RkBJNHQR+hw5g+rCCCR6JNUMSOf4N
	 lMrq7M73uinTMJr0FGDcL06fWu9x5yeme6oRAC0RFsD2VoWBuf019OwX5k8qKDW2Lz64a
	 hHOOUWYDMijW9DadR6DfWmrpJH8dvTJh/Ch3VnMskloB7XYCT8xU3HQKA++KWOVbeXA3g
	 kCKWQF7jkZEyouDFC+3gRw5sXCBsSusASqBQ7xyRjUjl6yLErYDmZeSQt7mORo33SaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lp8S/7AAEn//zr9/EXv4nd1NBE8uVjCmH4mRTMZN9wY=;
	b=DrIMuLRMlchYtWMkV4EC2nRmM80SJeutv37VJc6IrEcGmYo8PhBTOYOUCiLJsUvXoYjT
	 70FlylXus+RXll2iQHuIYMiKiPWdAsVP3O+vj2w0s1bKZuYMXZk3lTPHiWWl+RFlIQhF3
	 XEV7e0HImGmrKBjUEch5OoapCYdKtAfpGkg9FB6GqqsM1sDUMYbYCbhEub0A+0nslYrTm
	 8tYw9DKHZC3VISU8XnnrFTrHkv2g9ldzQuKkmECDl/FDwSyxKwhSsJj20Zn06BBr2jKlZ
	 bB6vstUan1WOAca51mdDIFqITI3NNWpI+A5JcCkgscUD93um550eHr4xCee2pSb00qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hoEqcvO3;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C6DC606A335
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 02:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C6DC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hoEqcvO3
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0458cc9easo4823905ad.3
        for <imx@lists.linux.dev>; Tue, 08 Dec 2026 18:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784659; x=1797389459; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lp8S/7AAEn//zr9/EXv4nd1NBE8uVjCmH4mRTMZN9wY=;
        b=hoEqcvO3gjgc8tZe45ABLoXmVyw2qIZtvV5Z6MB38MDzbBhCd8hdqR9QT5AEb7Znt9
         /ixIJzpUiYgwWGdVkKBIaU2gad0OlNdwBrAA5V/VJubjs5rXcRMUyzYNQR49r/5sxTaa
         cMTS7o0FWSLfCu3XTYImDn/rRuzKYS0G8/VPDuoTMWTTjcDKjZ3lAiPgjBz1akYYJshd
         2/JIDWuHOdUH0mAs2Bu9ToMtbQ7lakWPhSsSQyFQKaTWEKJQIEuk3juBDAlR5ZWBWPfb
         ggS6likqKTq/aj0MwYp0Wq7c+E3n7hHuaDMf3CyNTI43ljnVzhyhXgIsc+syfegbGDZp
         ElBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784659; x=1797389459;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lp8S/7AAEn//zr9/EXv4nd1NBE8uVjCmH4mRTMZN9wY=;
        b=wD2JThkYwYoc/Q0vi2e1VasIE9t7ReynjQhPRIsVLVfT7tmJYAlIZYk3StWDJbFWRo
         gzELsORncUA7YH8+HPEOkfXsnd/6CGT9ajICIl6zMgLUPzpAxDY6DR/7NigJnRBiXV/G
         JwtbLgJs9OvWM2wRJC6+AKfTbQBimjlqC2/gUHk33NXuVoyKF+I3TKQfK4QSzRtFfSNs
         mJGSpo/fVEkbrIUvrzoCbkM1bvMAIiebyXAkBitNvIinNcDpYdlN5Yn4/uz0Cs7+OE4b
         tiCBxhEbQvlRq/fK/FJOdGVhVWWrE4rEqmDQb7+fttlaDrJpSs0kBCIWOgkZ5DWaNDvq
         tbxw==
X-Forwarded-Encrypted: i=1; AL+hErG14fC9nh2O639kC7pMeqPgB4hS6nMbC8DxkpTYHsOdSmriSyziSV/Q6TJYnosIaoy5KKA=@lists.linux.dev
X-Gm-Message-State: AB4q+uGrDdUBL9nnBX7KZvd5oxs4HgQmPt3txi2Itb6uQwYtWXGenqkQ
	4XEZ7wxPVKZOUIY/cSv1JgdMrfgv6QwtI6nXqbIB/z4duMpwpuRAv3zk
X-Gm-Gg: AZFdTZfDTEjbKdI0W33vOmxzQlB+nT20BrdcrVQNeiuoj7kTBZbYtbVWMB3s93Mw3L6
	ckmtOjjiLqOrWJZBa6gi5oo5iqcyQnlMqNfifTx4y5Du51SA8ne+1Rs9o44piD2bbG5NIPAbUBX
	NrxMGiCsNjx6qZt9WVA3rwAunVBgxVH/pSJDgDiBUo0/Vqq9+3BcbC1voGB2bDqo9m5dWItEHLx
	5Z+HKyxWe3lgjbojRhqF4/7NiYtYuFYW2H9LJlNBK23r2iUsOWvns6FWoatrpawnQMNBuCCGiS7
	tTpNe6CAjrsCNCz3Vfoosb3vFK2J2Hau2TBZz5TK3HcC1P4WOoBqXWjmjEJ3BaNJfNqUg9/gFO1
	kFpOtrAMXrLBP8Jo8mwriXUya7otf+Kh4Pv/23CVt57vsf4XkoOu2MJSP1VIWZvYNOV69UTR3uK
	RKwTZMJLpUsq2OT8yiyxuuU4GYvqzir3zHLMJQirYubNLWLhQekpRM5HB7ALbmOYqh7lNbBZz03
	Nyqm9D475UWonsQyW5xdLxvZY++KwfOMhMuZYOt+JXHppuKuuy3s0NpJebVhiYL+p0q5YyFAiyM
	m9UnkA1qf2S7AekUc2b9Uy8NxiTgEGn4DGz1WPva
X-Received: by 2002:a17:90b:5383:b0:3b5:3606:510d with SMTP id 98e67ed59e1d1-3b86f0ef678mr1770353a91.4.1796784658815;
        Tue, 08 Dec 2026 18:50:58 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.160.121])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b870ade415sm1541566a91.14.2026.12.08.18.50.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:50:58 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Liu Ying <victor.liu@nxp.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH] drm/imx/dc: use raw spinlock for interrupt regmap
Date: Wed,  9 Dec 2026 10:50:46 +0800
Message-ID: <20261209025046.221514-1-shanshanzhang711@gmail.com>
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

dc_ic_irq_handler() is installed as a chained interrupt handler with
irq_set_chained_handler_and_data(). Chained handlers run in hardirq
context. It reads interrupt status and enable registers through a
fast_io regmap.

Regmap implements fast_io with spinlock_t by default. On PREEMPT_RT,
spinlock_t is sleeping, so regmap_read() can sleep in this atomic
context.

Set .use_raw_spinlock so regmap uses a raw spinlock. The protected
accesses are MMIO register reads and are atomic-safe. Behavior is
unchanged without PREEMPT_RT.

Fixes: 37571feb6c08 ("drm/imx: Add i.MX8qxp Display Controller interrupt controller")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/gpu/drm/imx/dc/dc-ic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/imx/dc/dc-ic.c b/drivers/gpu/drm/imx/dc/dc-ic.c
index 64f058a466e4..5357eed4cf3d 100644
--- a/drivers/gpu/drm/imx/dc/dc-ic.c
+++ b/drivers/gpu/drm/imx/dc/dc-ic.c
@@ -79,6 +79,7 @@ static const struct regmap_config dc_ic_regmap_config = {
 	.reg_stride = 4,
 	.val_bits = 32,
 	.fast_io = true,
+	.use_raw_spinlock = true,
 	.wr_table = &dc_ic_regmap_write_table,
 	.rd_table = &dc_ic_regmap_read_table,
 	.volatile_table = &dc_ic_regmap_volatile_table,
-- 
2.43.0

