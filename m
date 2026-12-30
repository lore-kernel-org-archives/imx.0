Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630619;
	b=moob3CgrQtYczjPG/TkAtsT6TdcK7frIwT0TinGUKP4MrMa4R6Ye7v+fm8IvAkManm2K
	 wqZg/hggdaDc8DsM5tW1yOe+KvAhqL7kFQFM9/To6yJKt8ax9YgmuLvEvCqbxPVFP/qK9
	 R6THRO78/TSAhVso7IKnPQD4tqpQZj3JN+1QLI5/h/5hZg9xxx6XiwNAJeiYVcz6bCz8x
	 yPa6IiwIJhpM8mXcnhTVvITc7dJmk7JmWR8OwiCUo2d+gOC82HhIYR3uHpLYJda6Khrsf
	 TgDStXmtceULtrNPO0yJ3K8ylr/78sF87EGv6vKi2B359G5X6C87VCWH0xIF+fPLwHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fvrUfP8JunZzuziY7nBUEwqkeACwYaWtBAJ/evzXjAE=;
	b=LggpBNHAah7tZ4j2VpOHsoYtuA/rWMrUcDczm4cwsJhbmQM+BCfUd3/deiReCtGF63eZ
	 3QUedRR4RODxbpXOza9EMCOuU0gxCxsDNTka4o28mkJFUb8uqipcefAhE/sYKSgiHHnI0
	 VzyE5gCkRZF9Is4FTHNzRGizt8aL2OLH5/O6uMuwtmwjjQYIWTIMEM/IoZJIzIUIqYZFR
	 FRegvwcih6Gt4Ug/ncaRpNty5tquL94veLH0K2HQKtC4kSunA8UMti2yyVkPUtX10kmVq
	 xypejxrD67cE4yP6ZE5H9YoEigkbnmBB7+QnMdo+HyRFDuFhHoJQtdevZm3OEgtpcaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYsqoEaq;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A90606A686
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 11:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A90606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYsqoEaq
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso5138925f8f.3
        for <imx@lists.linux.dev>; Wed, 30 Dec 2026 03:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630617; x=1799235417; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fvrUfP8JunZzuziY7nBUEwqkeACwYaWtBAJ/evzXjAE=;
        b=cYsqoEaqBbQsTGfUm7yr+Lohfcp4ciB6S5YIjkVsLrIv91RT14uj/QYfIj+Pa7oAHf
         e9pIqlGpRWPJ6Uovxmi2Au/BzYF2cO7uoxo4rcI6K3YQxTO96cPSSID9P+/RSIL7jLQ3
         oWdWVZZRwWFzFct1k2b0sw+uRBhoIZavqQrtSoWbRb8soreQ405mjvlsA8o9BeTD+XPM
         5TEPqkbbpDd45IsORcK3SoRJ8HvUrm/dBF7GocHI5VucWnJZMb7ashMIT1orDVpvf7Wd
         DiMHEMxW9IK9te19f4nZ0uw622ZiyEW+/orM3VgrxU5WXl6Sp7s9flJMSaR6VBY1gRBW
         NlDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630617; x=1799235417;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fvrUfP8JunZzuziY7nBUEwqkeACwYaWtBAJ/evzXjAE=;
        b=lLKcVodxr2XM90EmDiq0Tm/3yRqyFb6IOdUy7+th5jlH9Hb6AhhhO+8CVttIkOytW2
         mgtjvFh7Dp7v2X8UcxxneF0a6voD/aW1EU1D5smJ+mqypHAFXkdmSivZSdAUUlKoc3oi
         IKL5yH8jXYdBlqk6z/LZbrbaBcZk6oZ3KMTCfanXdNn9AwZ7AU0xAQmWSZJp/lE72Vx8
         LCim/rcpI0G5R5pLjLIpXY2gP/Hag10o6kxV0qfuvCGKCt6MuWlBmt2/ivrDaruYzgP/
         v2RgQt2aO55ORiaaPEBBX5onEHVEhU+RhV06Cdx85/MyNE6X8MOpmNs5gCa82M6IuvdR
         FXrA==
X-Forwarded-Encrypted: i=1; AL+hErFxWn/3GSUIhbZze4xSOfmXp4zJPvgUeaoBlIdNPOm0WBk8I93kbh/bTbj7Gmbzc93hQv4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEDxJxv5tU+kCvA6VgBI+K9H4muAPh2FSMGWxQyzy97zM7jwyxd
	VRsIo3m8bZ1myrmsuMVCAmBMCSfOI+a6kpv5akB+fklK+v6fyyOnKo+l
X-Gm-Gg: AZFdTZfOuQhTtMY1CjJxbATHww6LkeAZN6TjNNm1ck6NdtcXpVkRaghkdDq+/q9uTmV
	vlGvzf/L9tJTDrIQvQx95ZGn+L7bqsoVDlpsv4WPHECbTdezETfKU8KxAnOly4LEMgAzW2OPSBi
	5WK3xomKGdnSIzW764JVD2c93ZhNysnBRz+jdG3w4VgkWd7Vx/Baf3KClw58uiG4IYyyjTxS5Uq
	QkunIKvqOASf7/NtkP+Thf+b6VttPYUbOFFHATHJYt63Okpu81rLN0mm0DJrNp5Aq/DRaO/fiqd
	wsBf69Ncuofw9sTaE5pIiZ7c5z0x3vRD5EhWnLbELzRExZXD1VgmUJUte3GkA8vCtOVUbyPZj08
	TX2rQP6+uObsJPrjxl2WL30jmvkMfjLlfP7rAMXxkXVEt3yBvNJ50O4XPb2XOzkECPEPPuxBt2A
	gK8jJlhlof2iRUoaZnjNhauP/l2E9tkV0Z/5rjhdWtgyWIRnus3J8JoHtTA6afKmnVSTsLBtuJ+
	N1Pt4kXTYeGUuXwy63o63tGXb5LHBuMsxiqFTc41c8xAzFjnHyCoWBxye2NSJL8VOnTIgnuKxej
	28+vbRxfRgB1MQywxqiAwoFQJc9tlj8kP8oGrdvfaFUe7nBasPa6Z2y46aDrvhgZqwsTUGAxF70
	09g3jMa8KWYDXXlVU7V2VDJutlRuwckKIbiRfFqmgTCj1oTKgznECHBTrKvisdEvkkcxULGpv
X-Received: by 2002:a05:6000:25c8:b0:4f1:6f40:960a with SMTP id ffacd0b85a97d-4f16f409753mr12665460f8f.6.1798630617218;
        Wed, 30 Dec 2026 03:36:57 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm43038996f8f.43.2026.12.30.03.36.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:36:56 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Michael Riesch <michael.riesch@collabora.com>,
	"Bryan O'Donoghue" <bod@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	imx@lists.linux.dev
Subject: [PATCH 1/3] media: tc358743: Limit the FIFO trigger level to one line
Date: Wed, 30 Dec 2026 12:36:52 +0100
Message-ID: <20261230113654.1816893-2-b2rancourt@gmail.com>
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

Since the FIFO trigger level was raised to 374, the bridge loses one line
per frame at 640x480 in UYVY. FIFOCTL counts 32-bit words, and a line of
640 UYVY pixels is only 320 words long.

With a receiver that counts lines to delimit the frames, such as the
RK3568 VICAP, the picture then scrolls by one line per frame. On a
Raspberry Pi Zero 2 W, the last line of the picture is not updated.

The limit was measured at 972 Mbps per lane by changing the level while
streaming. The picture is stable with a level equal to the line length,
and breaks with one more word:

  640x480  UYVY   320 good, 321 bad
  800x600  UYVY   400 good, 401 bad
  832x624  UYVY   416 good, 417 bad
  640x480  RGB24  480 good, 481 bad

Cap the level at the length of one line. As this depends on the timings and
on the media bus format, program it with the rest of the CSI-2
transmitter configuration, which is redone when either changes. The level
is unchanged for UYVY lines of 748 pixels or more, and for RGB24 lines of
499 pixels or more.

Fixes: 86addd25314a ("media: tc358743: Increase FIFO trigger level to 374")
Cc: stable@vger.kernel.org
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 drivers/media/i2c/tc358743.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/tc358743.c b/drivers/media/i2c/tc358743.c
index a3adb0898..8c33212c0 100644
--- a/drivers/media/i2c/tc358743.c
+++ b/drivers/media/i2c/tc358743.c
@@ -812,6 +812,20 @@ static unsigned tc358743_num_csi_lanes_needed(struct v4l2_subdev *sd)
 	return DIV_ROUND_UP(bps, bps_pr_lane);
 }
 
+static u16 tc358743_fifo_level(struct v4l2_subdev *sd)
+{
+	struct tc358743_state *state = to_state(sd);
+	u32 bits_pr_pixel =
+		(state->mbus_fmt_code == MEDIA_BUS_FMT_UYVY8_1X16) ? 16 : 24;
+
+	/*
+	 * FIFOCTL counts 32-bit words. The bridge loses one line per frame
+	 * when the trigger level is larger than a line.
+	 */
+	return min(state->pdata.fifo_level,
+		   state->timings.bt.width * bits_pr_pixel / 32);
+}
+
 static void tc358743_set_csi(struct v4l2_subdev *sd)
 {
 	struct tc358743_state *state = to_state(sd);
@@ -824,6 +838,8 @@ static void tc358743_set_csi(struct v4l2_subdev *sd)
 
 	tc358743_reset(sd, MASK_CTXRST);
 
+	i2c_wr16(sd, FIFOCTL, tc358743_fifo_level(sd));
+
 	if (lanes < 1)
 		i2c_wr32(sd, CLW_CNTRL, MASK_CLW_LANEDISABLE);
 	if (lanes < 1)
@@ -964,8 +980,6 @@ static void tc358743_initial_setup(struct v4l2_subdev *sd)
 #endif
 	tc358743_sleep_mode(sd, false);
 
-	i2c_wr16(sd, FIFOCTL, pdata->fifo_level);
-
 	tc358743_set_ref_clk(sd);
 
 	i2c_wr8_and_or(sd, DDC_CTL, ~MASK_DDC5V_MODE,
-- 
2.98.0

