Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630618;
	b=H/PsP8keP+/N7a1rsS276YZTBeWsj5h8DnIknAeb+IeNS4uTNy5+njno/zeXzYLibsCg
	 LYMDdKLLGUTlOApPDOGIH/dPnUA8YjcZRoYxkPS5O4tfs6xcNi+jgLaxIFE22VWqWAMXx
	 rdeZgAVr+5CvmNK1tMnzOZzEKJnV37pEPebUe4nbGfWa7x29NiQXnCUffQml3HKM0qKK+
	 56X/2ZwX8oPxOiawoPXcoP/Z+z9H3gE9PdHRZJHmLLL7pA9VsRmn4h47g1tKeJW5eMfGt
	 T/mWx0QQwrwVYk3CJGTNaq4F1mFiVVspawTWC/fxGuC617Q1Tt76fMwWZGZhRxRQRAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3YYLTTKLHfWUxkptYISmIf/IuKFDhyNF222nVrn/9/Y=;
	b=vxGmfZ4q3HkXH6bSF/fgXVw9qkjZW3L6wdEYGtV7OM3pks22FGP6FRi3cAK/CRw1L4VY
	 JXXC4EuDsGSgyeI6qt0IlgGhERXKtLwuqOcosN5/ZJIGeM+cmtUvgqG/MsabsAON3XF9G
	 d3WLz8BoYzBDMGNVj2O/F/4w1wBdIK3odeTRwRHmGVuCjYPsEblujpq7zZdzr16oWObde
	 Plx7u8xDmZ6PzzS9wSXilxWmGfyzu/emdodA4ry6uPkvUv3YcInr8hCZtwiFd4t/qfV9Q
	 7mxcWBZFFntsm76wz1T6dzNaOqfcZdv7DAEf4vt0FjNujZueahETtUtzAAK6XJ8qRdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FchHs0JF;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 229EA606A335
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 11:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 229EA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FchHs0JF
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so4582642f8f.0
        for <imx@lists.linux.dev>; Wed, 30 Dec 2026 03:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630616; x=1799235416; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3YYLTTKLHfWUxkptYISmIf/IuKFDhyNF222nVrn/9/Y=;
        b=FchHs0JFdrvRQXCMf0YPxv491bF8K4ODhVzqQGOrrqLnW56ZPpPGXySCyFqKYcLlQ/
         CNf686Q90gCZ31ElqK8XZENFcS+AKMn99syTlacdhcQpxrxRZvjFJH07dl1lCaSvax4a
         7Fh1ZBUAWswfn1jBEwTB8w+s4bRCcTyAm7k9G7Mv6EF+/lXp2XuP+a3ikIQXZoa2NnbL
         wl+wsAGloONVO0yDhrb1ThOCtsBkYdLzWHEweKFztOJ0XNBol/WSR9Cu01d0mHyiUyLr
         3XcswMO5+Sni2VKZywg2oH9BoFejSgmY1MyHGC5uBENRvKMlUxQcj2Uptnt/+GyoDnUV
         08cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630616; x=1799235416;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3YYLTTKLHfWUxkptYISmIf/IuKFDhyNF222nVrn/9/Y=;
        b=0UDIm4VxwvceFr72lNIW6sLg2AEiOdMrHiIpTnkeCS2EKhF8vtPiTbbaI4uKznTPkv
         lhiMZ/ugvZ3Sjc4Ac+jgRnDowCjftKKvkUapio0P6DuyMbvxpZzaLX1iHO9lVSvyak5z
         nWg7RdQuBLmkKzkHcoHX8ynZB2+aTb4dxry8mWCmYkV24Hp6CHVE+QKvVcRtvzQ0olAg
         Iihkw/J7a5ut4FHOiCfijWKKscrWNL1lpKQDqXAnp8+jXLCvjh4jNi1dRKvZ9Unz0ncK
         aFo2XTRgfN87y3SOkbndLpplKaolj7kthLN2VdoBTpTwBeWJdit6guY/1iYw8Cx4wEjX
         Z/VQ==
X-Forwarded-Encrypted: i=1; AL+hErHSgqRX+egfQ3olyBmnD9xAqVV6WYqAw9mvVvcTjPnkAtZTA8vh3N69h/raSF1ZdF1nqBQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uF+jlflTZWtHv/dd6cvTecKCRwqRlVGSjm3ft5KhnRTZNQ8i+KW
	Ty5hHgCQtjdyjYqx7ChvBMOcKj34w5xEVNXDLOqWUBj0pP5QUFTl2SVt
X-Gm-Gg: AZFdTZeKYzeZLvLsxwCGPFXiyW2z1ZdAwZiTNH+h9qjJDfrqNGC0Dro2G5Hop2jbkzf
	IvRRHkFw7Itq2EdKpepGZlek1SY2bpseLZXCH9cEstmSTei/AH0ibQD1O5qQMFIy0FhLhsCuVXs
	YuU0zeFfHP+gillq+oUQpXcutdBi85J5h/a4NK5lTE1QGHYoRxaiyQQIlIEImpVXEOJGES0dUGp
	QrHn0n9A4ovtunsiNxcHy7nZr1iyvXDDfEOpuZOHicKHwlk56wlr+YH1WWHY0r1efVhEfe/nJoW
	oJgNapGKiObyaWbuLQXuHZbPCHZRDIWFP6u5NJYoywQSVIyTGfQbUHTidQLqpvY/DCMd/R4Qoz1
	T7C1wdpR+yOMxn1qFgFZ8h/X3FOLHZBWhULiRbLhgyc/JBMhAQh/VoNBF4psed13s63SUnMLxvL
	wm+oPndDHHKLSdARR3U9YvBC8xL2mKJoWeipxaBXfVzcaxVCLUanat3LPVmTmS1h8wdwtXhh+6Z
	fUmGjhEFC6Uk9uHGP4jaPIcCnv8te3c8lSRgu0dNuML3PPJMsdIIBdE9CSfLO7dkwmVav2qMlPl
	zJTMesmRJXRlCYJPjWFIufGoxQNOT3apajXW+fLwhweu4+vOsGzn9xgv9Fi2Olm+4G1TCYd6QXM
	ASXxyy8asgAVmtzEVSa8dxcJJBtXgBLlzKgLv53nZYzBib2fsjmM=
X-Received: by 2002:a5d:588d:0:b0:4ef:c756:a418 with SMTP id ffacd0b85a97d-4effe8ba4a6mr40318132f8f.19.1798630616354;
        Wed, 30 Dec 2026 03:36:56 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm43038996f8f.43.2026.12.30.03.36.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:36:55 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Michael Riesch <michael.riesch@collabora.com>,
	"Bryan O'Donoghue" <bod@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	imx@lists.linux.dev
Subject: [PATCH 0/3] media: Fix HDMI capture with the TC358743 and dw-mipi-csi2rx
Date: Wed, 30 Dec 2026 12:36:51 +0100
Message-ID: <20261230113654.1816893-1-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series fixes three problems found when capturing HDMI with a Toshiba
TC358743 bridge on a Rockchip RK3566, through the dw-mipi-csi2rx and rkcif
drivers:

- the bridge loses one line per frame at low resolutions (patch 1);
- no frame is received when the bridge uses fewer data lanes than are
  wired, as with 1280x720p60 in UYVY, for which it uses only one of the two
  wired lanes (patch 2);
- streaming does not start, as the receiver cannot get the link frequency
  (patch 3).

The patches do not depend on each other to build, but patch 3 is needed to
see the effect of patch 2 with this bridge.

Hardware: BigTreeTech CB2 (RK3566) with a Geekworm X630 HDMI to CSI-2
board, two data lanes at 972 Mbps per lane.

Tested on this base (7.4.0-rc1) with an out-of-tree device tree, and with
local fixes for two rkcif problems on the RK3568: the width of packed YUV422
and the vertical alignment of the first frame. At 640x480, 800x600, 1024x768
and 1280x720 at 60 Hz, and at 1920x1080 at 50 Hz, the captured frames match
the source pattern. Removing any one of the patches brings its fault back.
The scrolling fixed by patch 1 was also checked with the unmodified rkcif
driver.

With the same changes on Linux 7.4, all 36 modes offered by the source PC,
from 640x480 to 1920x1080p50, gave a picture identical to the source
pattern. The fault fixed by patch 1 was also seen on a Raspberry Pi Zero 2 W
with the Raspberry Pi 6.12 kernel.

Not tested: i.MX93 and i.MX95, which share the code changed by patch 2,
links at 594 Mbps per lane, and links with more than two lanes.

This work was done with AI coding assistants: Claude Opus 5.6 and
GPT-6.3-Astra.

Benoit DE RANCOURT (3):
  media: tc358743: Limit the FIFO trigger level to one line
  media: synopsys: dw-mipi-csi2rx: Use the active number of data lanes
  media: tc358743: Report the link frequency

 drivers/media/i2c/tc358743.c                  | 20 +++++++++++++++++--
 .../media/platform/synopsys/dw-mipi-csi2rx.c  | 15 +++++++++++---
 2 files changed, 30 insertions(+), 5 deletions(-)


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.98.0

