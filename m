Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918412;
	b=eDzPdW+APE8W+vo43QNrGcMGRAeDmx0X9wQFwQakoXUagLPn5UuD1ARlKlBP4xolRhHR
	 mj3+qqbk2THPnWMJbrThYgKluIqZgnsCIgg2C4JvxIm/uMva1IMEXpYz/u+xS3C4sHbm5
	 meRh6nEAG2MG4ooeJ2PgBVdSYOY9TQMn3kAVW6cG1wViF4TR85NLUQRB6zbO7xazOy6nz
	 756WgX0PVLeN3i8V/zX0HMyjSAIWKbe11OtJU1Yq+Gw+0M+TVxbhJoEC3r1fJHmKHlx07
	 I+ME4gnLI3Z2wu+Q8geVDSDvr/bHo9sy0llTojgq7pQqXvv01J3kUtli39U0x2QUzfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=vPPNlh9U0UmAsCCH2zaL35gtcuICUSn7DkxipE3bGtY=;
	b=I+HgK/WI+qmLcz7p1cAeEAkEFC9hPbDVC+mpBswKL04GcFYcvqZMVJFgf+RR3oRNghsd
	 rAQ/FcqWM0oyIXmRpCOqKBzlq+W+1Yv+ByKm0G/Sv11xN8BuunlCyYbTblQmiUbwLNlG3
	 Au3gierI4UkPfmwIZbWKTgfEsO7hS3JjyeydxDTOD9qwHcEYx4QgRBlERYLo8vqB4r/mI
	 OjSQan5vw8KAxuGZkCa+Z8r/xC9ci/6/9JJjQOZI6jWuIvLaGEM75ctPaHgATn61k0vBc
	 +fVrkzqaPE0Uw+HvsesdMRaz2gvLzGrj8fOUgP8Wi5kuZ2mA+TOfZoTYbE04TJ7NCAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RaiFUFAX;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D33606A688
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 16:00:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D33606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RaiFUFAX
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so10793615e9.1
        for <imx@lists.linux.dev>; Thu, 10 Dec 2026 08:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918411; x=1797523211; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vPPNlh9U0UmAsCCH2zaL35gtcuICUSn7DkxipE3bGtY=;
        b=RaiFUFAXIt7xmjq83tFpT/E3lZagKYztfBcH/xNHM5aCEOLxSi068sazbEYcM0K3Ez
         MkCnGPz7shBRE04+Hay5ZXzlvHLF8jIHMep4Vp+Hamb2wW0S8euWqIfAWAxIWGiEUOZG
         Ow0Ir5aaK5xHnYXyNiHnJCpoeg7GAHWUKnZr7BLPtnprXV0ZYPrJRKEz2fZOvtu8BSIM
         Rlp9+8JcB8lQLK+JTqMP57RhELEfXuuULSIXah/GOH34VQGWibKjTODvqb07zfdq8NZv
         LqPQ3oXrPTh9Tm0eybBEwad7NlLrA4THqd7G3QTqiHfsjhKLC6O6P41G2hsvqo1Ymj7J
         z+sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918411; x=1797523211;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vPPNlh9U0UmAsCCH2zaL35gtcuICUSn7DkxipE3bGtY=;
        b=AD22OTTHh/q6VDCNmYWDKYoxdNCPTu8WDB2aQ7nupQ1D/I2dtkT2bN3oMyQ12WGA1B
         zTEW0J//Bn1UQVh0ubhaXzDCzHA4cZp4mBrdgvMPdumT5AeqwjlHhX05Mdk/fs/zV99u
         0wHHltLi4sq2n3hzdvcf1t1kHowSZUfUAvWHHGdeN1pHVSHENN9Yt0/FSKMFXauRsUhL
         sCI0zN1uaqzwKiar1mQUaIhDyDoDj1aa+2zLVCj3KV1RUdb0OZ+y86XiOsDteKSs6sOe
         uxDGWuMsUpw0QnUqOcyED2F4aDpwVunAHFAd4yTDJR9IkSxIyufjxgK4yVo4UtBZNMqf
         dVkg==
X-Forwarded-Encrypted: i=1; AL+hErEzzpjBf7+bJllsxlZP8oFWtXjxnEKagAeUo5MflCNDJmaR33HUoKowA1Pz/e7ZVPM39JU=@lists.linux.dev
X-Gm-Message-State: APuU4Z+3brY3/CqMxug4I6QN9RGFA9fSH6fvnWq1tRPxTH1ZSqy6DjLe
	9mlVFBbO/ZqzVRMm/Fd6HRfeg2PnqxuTWShAFXqVeNqMnto1VLjC3XeN
X-Gm-Gg: AZFdTZcqYNdkALSd2ezCeZWllYSNKEfp0IPwxpxsV1AjcbtUbFyB0p3MJEvnwgXJfvr
	+cmbzdNzZZTO9pUrz6ww3lTgOs/qtFyYNMsotsDmXuvk4C34HsfDGktGk/R/1HuWuI3Fq/BJclS
	uxi/pIde+4J9Q2PECBcxr3EKAFUSX2/c/x/vulRtWP8Rls/jadkFdRq3vM7QtR7siB9U+s/epU7
	GwxnLaTE/PLYqlpiNkMxiozv4q2ioE7nBAti4CGm23j44NUjOJ8+jkmohW5Ou9sfzSFh5NKvZrJ
	9cuY5ihG4nE6w0JcPWM2SsYuYR3nbZz0nskghy9bdpmeZF1ST0nuIqbR7don6VBiJCV8ta+OCU/
	1QdYXMGWTDufIdWIrVRJRpTbtWe6H0+Iwsxmk2sFCcy9aygp2OxxwAXXt71Ld5aZhU6ywMwVlA+
	SMp2FQHZFJ0lTX0aSqX9FoGHvbltSfiHfXC844iF5BrF7D5KCmkVU+WMExNINWnP4OUxCiA3W8V
	ZkYRU+m1H2160a2e14Cvb2tCRuuW2n01jowSNZ0gm7fns/FwmSnciOwpWrEkykcdnDKroSGrNoO
	ddWVBtgZbb6Gkm4sqImgte98hxChQRmGapuzUMXxV6qXzbF7OBu+l1XqtpMEvgfeJj9YnDp2bxh
	BkGtI/qhGITo+KhN7HlJkqmGGs2mp
X-Received: by 2002:a05:600c:6c8f:b0:4bc:1cc8:9500 with SMTP id 5b1f17b1804b1-4bc1cf65cc4mr38457825e9.15.1796918410452;
        Thu, 10 Dec 2026 08:00:10 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm13936067f8f.43.2026.12.10.08.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:00:09 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Subject: [PATCH v4 0/4] arm64: dts: Add Verdin iMX8M OV5640 camera overlays
Date: Thu, 10 Dec 2026 16:59:59 +0100
Message-Id: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAH/MGmsC/4XNTQrCMBAF4KtI1kYmk7Y2rryHuIjJ1GbRHxIJF
 endHYuI4qIMb/Fm8b2HSBQDJXHYPESkHFIYei7FdiNca/sryeC5CwSswEAtM0Ufehm6qe5G2XK
 c7ShaGcn6u6zAV7XFBrBAwcgYqQnTMnA6c29Dug3xvuxl9fq+aQVrdFYSpHZGF4acv5jmyJL1N
 O3c0IkXnvEDKgC1CiKDe690oRnk/IP6C0RcBTWDBqyGC58vy19wnucnIj3L6nABAAA=
X-Change-ID: 20260908-verdin-imx8mp-hmp-camera-ready-60d68a2f0242
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0

Add shared OV5640 camera overlays for Verdin iMX8M Mini and Verdin
iMX8M Plus, and overlays for a second camera on the Verdin iMX8M Plus
Mezzanine. This is the follow-up announced in v2 of the Verdin iMX8M
Mini overlay series [1].

The Verdin Development Board, Dahlia, Mallow and Yavia have the same
24-pin Toradex camera connector [2]. Verdin iMX8M Mini and Verdin iMX8M
Plus route its sideband GPIOs to different GPIO controllers and use
different capture pipelines. A binding for the connector's GPIO nexus,
connector nodes in the carrier device trees and stable labels for the
CSI_1 media nodes let one pair of overlays serve both modules on all four
carriers. MIPI CSI-2, I2C, clocks and supplies keep their existing
bindings.

The unsuffixed overlay is for the current camera with a 27 MHz
oscillator, and the -24mhz overlay is for the legacy camera.

The Mezzanine brings the second MIPI CSI-2 receiver to its own camera
connector. Its overlays use the same nexus for both GPIO jumper
configurations. The default positions share the native CSI_1 GPIOs, so
only one camera can be used. The alternate positions allow both cameras
but conflict with the touch reset and backlight enable GPIOs of the
Mezzanine LVDS display.

The 27 MHz overlay was run-tested on Verdin iMX8M Mini and Verdin iMX8M
Plus, and all Mezzanine overlays standalone and with two cameras on
Verdin iMX8M Plus. The shared overlays were built, applied and
schema-checked on the WiFi and non-WiFi variants of all four carriers
with both modules.

At runtime, the camera needs the fw_devlink GPIO nexus support from
[3], which Rob has applied to the devicetree tree. Without it,
fw_devlink waits for the connector node instead of the GPIO controller
behind it:

  i2c 2-003c: deferred probe pending: i2c: supplier regulator-camera not ready

[1] https://lore.kernel.org/r/20260724-v1-verdin-imx8mm-dtbos-v2-0-9d7988bd76f6@toradex.com
[2] https://developer.toradex.com/hardware/hardware-resources/peripherals/toradex-camera-connector/
[3] https://lore.kernel.org/r/20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com/

Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
Changes in v4:
- Label the CSI_1 receiver input port in the SoM dtsi and attach the
  camera endpoint to it (Frank)
- Name the SoM and carrier labels after the Verdin interfaces
- Overlays only include .dtsi files (Frank)
- Mezzanine: name the overlays imx8mp-verdin-dev-mezzanine-*, like the
  applied Mezzanine LVDS overlays, drop the root compatible and keep the
  SoC labels, see https://lore.kernel.org/r/ww6nhvo5agqub65eunynauzwkpi7lr2ntbnqhn7xm4nq4hirtf@yceeas6ulqy3
- dt-bindings: Link the camera connector documentation (Francesco)
- Add the connector to Yavia, which has the same wiring
- Mezzanine: map pin 23 and mention the backlight GPIO conflict
- Collect Conor's Acked-by on the binding
- Note that the fw_devlink nexus series [3] is now applied
- Rebase onto imx/dt64
- Link to v3: https://lore.kernel.org/r/20261022-verdin-imx8mp-hmp-camera-ready-v3-0-90a30b0b0d55@toradex.com

Changes in v3:
- Drop the Cortex-M7 remoteproc and UART_4 overlay patches, which are
  now sent separately (Frank)
- Collect Frank's R-b on the dt-bindings patch
- dt-bindings: Keep the all-ones gpio-map-mask and gpio-map-pass-thru,
  as discussed on v2:
  https://lore.kernel.org/r/20261021-huddling-fabulous-75f0298c2fad@spud
- Point to v3 of the fw_devlink nexus series
- Rebase onto imx/dt64; drop the dependency on the Verdin iMX8M Plus
  display overlay series, which is deferred
- Link to v2: https://lore.kernel.org/r/20261001-verdin-imx8mp-hmp-camera-ready-v2-0-7d1343ecd3ec@toradex.com

Changes in v2:
- dt-bindings: Drop the unrelated GPIO controller node from the example
- dt-bindings: Describe the physical connector (24-pin, 0.5 mm pitch
  FFC/FPC) shared by Toradex carrier boards, following the discussion
  on the compatible name
- Keep the toradex,camera-connector compatible, the all-ones
  gpio-map-mask and the absence of gpio-controller
- Rebase
- Link to v1: https://lore.kernel.org/r/20260910-verdin-imx8mp-hmp-camera-ready-v1-0-3c9349ecdb9f@toradex.com

---
Ernest Van Hoecke (4):
      dt-bindings: connector: Add Toradex camera connector
      arm64: dts: imx8m{m,p}-verdin: Add camera connector nexus
      arm64: dts: imx8m{m,p}-verdin: Add shared OV5640 overlays
      arm64: dts: imx8mp-verdin: Add Mezzanine OV5640 overlays

 .../connector/toradex,camera-connector.yaml        | 81 ++++++++++++++++++++++
 arch/arm64/boot/dts/freescale/Makefile             | 29 ++++++++
 .../dts/freescale/imx8m-verdin-ov5640-24mhz.dtso   | 17 +++++
 .../boot/dts/freescale/imx8m-verdin-ov5640.dtsi    | 71 +++++++++++++++++++
 .../boot/dts/freescale/imx8m-verdin-ov5640.dtso    | 18 +++++
 .../boot/dts/freescale/imx8mm-verdin-dahlia.dtsi   | 17 +++++
 .../boot/dts/freescale/imx8mm-verdin-dev.dtsi      | 17 +++++
 .../boot/dts/freescale/imx8mm-verdin-mallow.dtsi   | 17 +++++
 .../boot/dts/freescale/imx8mm-verdin-yavia.dtsi    | 17 +++++
 arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi   | 12 +++-
 .../boot/dts/freescale/imx8mp-verdin-dahlia.dtsi   | 17 +++++
 ...din-dev-mezzanine-ov5640-24mhz-alt-jumpers.dtso | 21 ++++++
 ...dev-mezzanine-ov5640-24mhz-default-jumpers.dtso | 19 +++++
 ...mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtsi | 28 ++++++++
 ...mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtso | 21 ++++++
 ...erdin-dev-mezzanine-ov5640-default-jumpers.dtsi | 33 +++++++++
 ...erdin-dev-mezzanine-ov5640-default-jumpers.dtso | 20 ++++++
 .../imx8mp-verdin-dev-mezzanine-ov5640.dtsi        | 77 ++++++++++++++++++++
 .../boot/dts/freescale/imx8mp-verdin-dev.dtsi      | 17 +++++
 .../boot/dts/freescale/imx8mp-verdin-mallow.dtsi   | 17 +++++
 .../boot/dts/freescale/imx8mp-verdin-yavia.dtsi    | 17 +++++
 arch/arm64/boot/dts/freescale/imx8mp-verdin.dtsi   | 11 ++-
 22 files changed, 592 insertions(+), 2 deletions(-)
---
base-commit: ee632742ae09863a6c0f2d6b12c3d20fd93fa255
change-id: 20260908-verdin-imx8mp-hmp-camera-ready-60d68a2f0242

Best regards,
--  
Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

