Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630621;
	b=QJFuWTRGWrYeU5J6nWy+R25QrdNpRrduBEVGxhXP8WIeBgMe94B8yZ7f9i5Ch2OwQvyF
	 TXTqG26SP+36Hcc2IrfKJc1gL1dmTNaMpkOa0MY3YoKZetr4JDzEVdwyxYN17ctPc11qs
	 DBwEFqGRuQKbZQhj4PcvKsUDp8XxodMtFqonBZa7N8WGUirQ/YiV7H/MjBpSwDKMzptTz
	 fxjeNgfoKR+yqtS1cZC/q76QVkHeNUUXrKkZguPOEyXPtcMQtZmMqWKiQvnzovUPeB0vv
	 FlTD9CXqKZj2I5raXvxVW3MddalNSTUFLmDB7MoWi22coIT5Y8q1Z66JZGQgnVQRx+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O6tWmOOrN0nYN1P2g041gm63hq/IoHzxzRlmyhmsfio=;
	b=VPWDbAYpVkUu6NrOgzFX/xo96eFAZ2KmafysuDkBmcjwNyDfRdBX7VWFjd9842h2SXXm
	 zrUXAWA+/msHFBdvG+1ulir4b6g/FBjSXwjI1VTPWCV0kmOSxuBBhrkRiC1sW3mJrNZsE
	 UtNWYqAV3njp5cRbfq1mDbnwf3WvOu03ZVgLk2Jvxj6Cycz6U7kzx8+Oiwf3t1K6deafn
	 TWBKSj7vacfIuWMwXN2b0kHTjrxbnI2GxSONC2OCmAyrHdSPE3jlSYDCEx8Cs18mGHDHp
	 MZVyPD4MRFGzz0eighSoDdCPkS/LCzxAStUnup0L3egI3dGpdgkqTrlxXZr81owNUeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aXxFWG48;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2F9606A6A9
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 11:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A2F9606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aXxFWG48
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so3262949f8f.3
        for <imx@lists.linux.dev>; Wed, 30 Dec 2026 03:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630619; x=1799235419; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O6tWmOOrN0nYN1P2g041gm63hq/IoHzxzRlmyhmsfio=;
        b=aXxFWG484yV/fvKG9ftg9W3spIs1LTHHuuUzRRiOY4oxay+oiXNjoWwyIJ0iN8QSPF
         NEVi+IfsLrU1c4dUypx8ImHdjVLC0DNGBC+m+gYa43QvfA5Su9vJxKis2f4S+7JjsbjI
         9PMw/HpQKelkjYL5Z1ifgs/jxzh/UEuqvJR08T0OHPv/hJKEUh97R526GeTgVygNvzEm
         Y1Dvf+2X69eGjxcWtQcDBI++g+u4nCuUoIObbefq6GcyRq8KBddZNjCLnPNO8txw5Wet
         MfLgLG0m18jPl68h4tiqQRjDirTAiyuDD3avWs8edFPEJVBOFXW26IHdZbO6dFglhal/
         /9PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630619; x=1799235419;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O6tWmOOrN0nYN1P2g041gm63hq/IoHzxzRlmyhmsfio=;
        b=0pZSpTptHe++I99/SS+zCoUAbHKF6KVm27I0KdZdkNsJwvfvbLhecnjc9QXfTz02Xz
         oTsBMwUHxI3RTiLlzGHRhKA6E+WvYznMOZMl4nUyVkDtvmm1F71L3zlFqsfT++MdaM2m
         nNx0a4jStSFa32NddJhty5HZA0+Lez3VHpjXstoHAg9h31DrBgkPlG9roflY01EeE7D4
         25olYNZklejTQ40IyApvyVM8EUQ8jl++t30bShNqAPZlO0EDN6VxzsupwtpHdxlI/mG9
         r/Ml/et2o6ar2uHlExrQLLFbpYsZgVpNpyVXMhxQCsfGg1lWgZMow1sG3gwVPHONbVL7
         dcJA==
X-Forwarded-Encrypted: i=1; AL+hErFCQLbG/xP78FOCsVQW132TBDPvRuAjVSQfQI0xUAljerVUMVzYXAUZy9n5SG9ohOCQw0E=@lists.linux.dev
X-Gm-Message-State: AB4q+uEQx5XPIVVFmFdotxdIPCRpBYUSrAxEIKEtAVCaOLYLlXTaPgb7
	mvYhBBXtxIbPPwvJG0vyMwt+g53v9Wh7hrxilhv/z2CcZNuuOfh5WMwZPZdidT3wDJw=
X-Gm-Gg: AZFdTZcyQBke18/k9mRwUZgixAuCVgRBgN5IDpmDZ+XsuT5td6MfnU2pLQ06ytVEngc
	HvoKFjMxQxgOUn4MW5+j0xoBvQXfjeoVKAIxSsIfIBvuaKh4YBABbz8e7NtWuhTWnbhtItRBbDu
	kLnZShCQl88EHokESoDY1MVPigJPy27Fr/wa9PenXg+HDHTUYdZMR7FEsyfnow8gvPzoSvlkcNO
	q1v/0ASMqhqv7+kH92FWM6kCwECXZdtc5gKRrVzUXPgbI6uFtt4+ymkWfe2765wbh2CXkqEUzfU
	Z8ICVvJyooOr5tHvaaqE/3rXBp13qSvRPsN0rgi11CKsl5RFiUZM/KCe8SKZuv4hp2NzYmQ8XXC
	TxiU/VY2AcxigG0As9WgYEwnCNnEZG0/SpHIXhmv1wjFsgYqvcKjtgXZKyPKQsXM/cBiKjkX8d4
	mzT6F8zxzh5rdYLfOY1STgB/2ma57sNMQcvyY2lVFVPVFUswnxSBmI8OOhysLQzcrOjZOxt+ShA
	GpR6mWE2j97YFsaeYREkZT7v0djhjsOuuHSLKe6khMYnLNPfKUWrUkmUCcF8EeKUf9OxxLTYE69
	xm0qZ5P3nckmzx07kpQ89rMZeQQX4s319rWGF96Gci4z+v+cwPveZwi9fRR5L7c/RLYPAjbc1d+
	6tLb7tKLU+T47Ix3aD25cxdns8D6cmQS6mJaeLq3iEyXrYnMIP84=
X-Received: by 2002:a5d:5345:0:b0:4ef:8e1d:4cda with SMTP id ffacd0b85a97d-4f00e1e65efmr28198256f8f.51.1798630618775;
        Wed, 30 Dec 2026 03:36:58 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm43038996f8f.43.2026.12.30.03.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:36:57 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Michael Riesch <michael.riesch@collabora.com>,
	"Bryan O'Donoghue" <bod@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	imx@lists.linux.dev
Subject: [PATCH 2/3] media: synopsys: dw-mipi-csi2rx: Use the active number of data lanes
Date: Wed, 30 Dec 2026 12:36:53 +0100
Message-ID: <20261230113654.1816893-3-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113654.1816893-1-b2rancourt@gmail.com>
References: <20261230113654.1816893-1-b2rancourt@gmail.com>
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

The driver configures the receiver and the PHY for all the data lanes
described in the device tree. A source may use fewer of them: the
TC358743 HDMI bridge picks the number of lanes from the video timings, and
reports it through the .get_mbus_config() pad operation. When the numbers
differ, no frame is received.

Get the number of lanes in use with v4l2_get_active_data_lanes(). It
returns the number of wired lanes for the sources that do not report it,
so nothing changes for them.

On i.MX93 and i.MX95, wait for the stop state of the lanes in use only, as
a source may leave the other ones unpowered.

Tested on an RK3566 with a TC358743 wired with two lanes. At 1280x720p60,
the bridge uses a single lane: no frame was received, and capture now
works. 1920x1080p50, which uses both lanes, works as well. The i.MX part
is only compile-tested.

Fixes: 355a11004066 ("media: synopsys: add driver for the designware mipi csi-2 receiver")
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 drivers/media/platform/synopsys/dw-mipi-csi2rx.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/synopsys/dw-mipi-csi2rx.c b/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
index 745a180a1..6f877e1a6 100644
--- a/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
+++ b/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
@@ -118,6 +118,7 @@ struct dw_mipi_csi2rx_device {
 
 	enum v4l2_mbus_type bus_type;
 	u32 lanes_num;
+	u32 active_lanes;
 	u64 enabled_streams;
 
 	const struct dw_mipi_csi2rx_drvdata *drvdata;
@@ -372,12 +373,12 @@ static int dw_mipi_csi2rx_start(struct dw_mipi_csi2rx_device *csi2)
 {
 	struct media_pad *source_pad;
 	union phy_configure_opts opts;
-	u32 lanes = csi2->lanes_num;
 	u32 control = 0;
 	s64 link_freq;
+	int lanes;
 	int ret;
 
-	if (lanes < 1 || lanes > 4)
+	if (csi2->lanes_num < 1 || csi2->lanes_num > 4)
 		return -EINVAL;
 
 	source_pad = media_pad_remote_pad_unique(
@@ -385,6 +386,13 @@ static int dw_mipi_csi2rx_start(struct dw_mipi_csi2rx_device *csi2)
 	if (IS_ERR(source_pad))
 		return PTR_ERR(source_pad);
 
+	/* The source may use fewer lanes than are wired. */
+	lanes = v4l2_get_active_data_lanes(source_pad, csi2->lanes_num);
+	if (lanes < 0)
+		return lanes;
+
+	csi2->active_lanes = lanes;
+
 	/* set mult and div to 0, thus completely rely on V4L2_CID_LINK_FREQ */
 	link_freq = v4l2_get_link_freq(source_pad, 0, 0);
 	if (link_freq < 0)
@@ -919,7 +927,8 @@ static int imx93_csi2rx_wait_for_phy_stopstate(struct dw_mipi_csi2rx_device *csi
 	u32 val;
 	int ret;
 
-	stopstate_mask = DPHY_STOPSTATE_CLK_LANE | GENMASK(csi2->lanes_num - 1, 0);
+	stopstate_mask = DPHY_STOPSTATE_CLK_LANE |
+			 GENMASK(csi2->active_lanes - 1, 0);
 
 	ret = read_poll_timeout(dw_mipi_csi2rx_read, val,
 				(val & stopstate_mask) == stopstate_mask,
-- 
2.98.0

