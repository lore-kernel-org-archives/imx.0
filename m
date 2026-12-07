Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645184;
	b=gqTisZY0tHvEmG1Ehw8D/G+EC2C4VDM3cbnCfX1lPMEk0zFDbqsjJAColUXPNP2m3EhP
	 CTh9iI+Mqj1B49rVnu9KqFSx47n0FVBaWt+WlmPpjILJZ0Ha12mz6u77zICjJIlHxgR5v
	 QV430q2iVV5sxJVy0Ya5s2b4UIEclWSxAf3ktvbihiElqW50bCRFI52kXarq5xK6hX3w5
	 FJiutc5c1AUIvLmW/GVL5ALYqbJFiML/bfreqLvjfv47QoC+cE+jIJwxCWmaBiXCpFCvl
	 Moy6LmqqfqHcBPOxYYMa0VR4/HDGYSvcXT0aZRBQGdq60gKIgFedywNcGBE/rAzjkEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=lNdowUjq5OzhLZU4n1yL5cb0Vv0Dtm7LMIdnTaD8frM=;
	b=aG0vxguG74PyGEOC1B2FT44mgIRhqAtU21H40WYI5nt+FUa8w5czL8sCiQ7DX+Jf3CM1
	 4OLTAABEZH4HN/S9hsS3mGTFVd4DC17Xkh41PFG8VoiDaw1o9JVWQeUxvpTInD/wYNDMq
	 HSBZW7kxw4910fzdvNljAwTIrr88hJpkrhrsDgE9F2diR+BQsADI59ZfcEKmDdClCbfyT
	 K5TausJMDqZy3sb6yqeV/8vVVzYrUh7WiydoDYKWeR60lOEs21aKZ4Osi2UoXf+bqa449
	 FLY7AT2a2UHZGZ98NlvUwWbJgI526PP76EJVQAYM144DHf6ZylWyIZk87JzlFPdRujw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBZGewwC;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF430606A31D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 12:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF430606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBZGewwC
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso37016915e9.0
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 04:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796645182; x=1797249982; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lNdowUjq5OzhLZU4n1yL5cb0Vv0Dtm7LMIdnTaD8frM=;
        b=TBZGewwCxpDsRfuM54ez5HxDv9QablvB2hiRGJT1MWT+fsh6NgrDbKy/R2z0ZidjTR
         +tkHiIT4kdeSiOivh3mGOVAK9Gba/jC0ZrJrFPOi9IeI931etVM4Rp7hHjPRsBRCCGcX
         jRLpv/HyhQmG40oP845TSDP9O5I9UBVZycCTaoxg6MR+zTfdxO+OMI0vKOOLhiiiFBTF
         kXfAt6iJbsVYTACQeCEbzTcm7t+DKV9NTnGIT13fgquiVC+FGlafJW98Adcd74gsKDJK
         zBU2U4YY8zWlDcO08/ke1w1xqNo0J2zlJ70SR/Bh3muCWnbl2or+Egk/UHElQy+qiEPl
         3niQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645182; x=1797249982;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lNdowUjq5OzhLZU4n1yL5cb0Vv0Dtm7LMIdnTaD8frM=;
        b=C5QZcIb5UxMxkfW63i3CgXurzZE0cwetRX1WS6na5/LSjThRL8ij7qHF9JC242h7kZ
         YwrsGcot6lKbx1biPhUnuUKKUoxM8HBeCS/QTKKzB8j5YHoFFxOHho5iTrkan5GIheDz
         FZlVpCCJPpAn0C4Kvtvff7xL13Pf/NLnFqRN+hJhtzg21qU4ZYrYbkJm1FO9i1obtk7m
         7Jl18zBZ6TdaimDOA8f0s0tGSsFSmB33KS3hFK/8tVsvGs3NdvjxGjpKVvEzhDjL1Yjq
         f+BK+z9ylDjoaJcDvIDQyg6LbaGmXfa19zitL4ySBoyZkHVXbLLNufihau5gp0QsJryx
         B5Aw==
X-Gm-Message-State: APuU4Z+efLVEnq1yEWZ5ICR5zKUwLjnZ5SXf5hISqeeAje1U/0yUQDS2
	rbAJFSZPnLsvyjZVLf9COPggZ3BHYFzm2XVA+qB8C55xDNdxtNyZbGZM
X-Gm-Gg: AZFdTZdLMKTsDeeleAISZisrhRoajcXMgH5BGXfjEPzHezII5do1Doe+RuPFxlIDUg4
	R3oVtLKewIOLpyR7zbcbBgkutgiL79qUEpzhNgK4TpIk4lZFXo0INlbgEgmNXvQdJNTSBv9Hr45
	OVAD95THBrQ/E1EWJ8CYGzV4e3ysiTPM7wfM/vcCVCG/xrTJPHjF4ulC/UNQ/6ah657GRI6RJa+
	BvIJU2qGtwxfkew7v1obPLJ+BPqWsHecN5AAYqjDoV5XK/zHqsjwG0csW6JXt+nfrrPB9jreA6K
	musXAmN1WPqL69cjEk5eJZe9e2GmZf6hF3An4g6ALtYrAF3X0ChSrY8G0s/3XOOT1ETk9fZBLRI
	H22fNdZS6W5CyweE/Gx/lfxiw37WYB3JlFAvBeVAkHdEw+eiUZcTwz50JwzvGcujjwGZw3alz00
	aPdKZYOU9/u08icHGdi871f6o8QAMLxAfoE0pPgdnFQDw/N5AW601GhpWhn9uqFViE22RPAr4V7
	VLluutIuZF00hWbKLOLeVjgbdua7YdGiSLgfVKHnQIYnsQecdlJytn+R03Qz0lyWeKk6GXZF72W
	Iiya/sIeRwvUNKQJDhhzQLcPnv2KshxVM5dCTCy4hrJtX2D0qZulLeZ5Crold69rEsKyPfccW7j
	yweQKI2zKcBg4vqTmjdhMqXSwqtkK
X-Received: by 2002:a05:600c:4e52:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bbeb8512bemr220204205e9.3.1796645182066;
        Mon, 07 Dec 2026 04:06:22 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm413161715e9.3.2026.12.07.04.06.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:06:21 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Subject: [PATCH v2 0/3] arm64: dts: Add Verdin iMX8M Plus display overlays
Date: Mon, 07 Dec 2026 13:06:16 +0100
Message-Id: <20261207-verdin-imx8mp-non-camera-overlays-ready-v2-0-2b083c472ba6@toradex.com>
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
X-B4-Tracking: v=1; b=H4sIADihFmsC/42NQQqDMBBFryJZd0qMYk1X3qO4CMlYB5pEkhIU8
 e6dCt13+f6H93aRMRFmca92kbBQphgY1KUSdjbhiUCOWSipOqllAwWTowDk194vEGIAazwmA5G
 fl9kyJDRuA6u7Vk7OqrpvBNuWhBOtZ+kxMs+U3zFtZ7jU3/XXuP3dKDVIvqTtGqu0bqeBlcbhe
 rXRi/E4jg+mvetz4AAAAA==
X-Change-ID: 20260903-verdin-imx8mp-non-camera-overlays-ready-c9640fdc2183
To: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
X-Mailer: b4 0.16.0

This series adds device tree overlays for display accessories on the
Toradex Verdin iMX8M Plus SoM, matching the overlays merged for the
Verdin iMX8M Mini:
- DSI-to-HDMI adapter based on the Lontium LT8912B bridge
- Toradex Capacitive Touch Display 7" and 10.1" DSI

The Makefile entries build the standalone overlays as DTBOs and add
ready-to-use composed DTBs for selected carrier board and accessory
combinations.

The 10.1" DSI display shows an unstable image since commit
4af021a97773 ("drm: bridge: ti-sn65dsi83: Remove NO_HFP and NO_HBP
mode flags for LVDS stability"). With that commit reverted, the overlay
works as is. The revert is posted at:
https://lore.kernel.org/r/20261204-sn65dsi83-revert-v1-1-8c20f86fa254@toradex.com

Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
Changes in v2:
- Rename the overlays to the same tdx-panel-cap-touch-* scheme as
  applied for the Verdin iMX8M Mini and SMARC iMX8M Plus
- Drop the NAU8822 BTL patch, replaced by the shared imx-tdx-nau8822-btl
  overlay:
  https://lore.kernel.org/r/20261022-imx-nau8822-btl-v2-0-b4221ed43650@toradex.com
- 10.1" DSI: correct the timing comment, the timing is unchanged
- Describe the 7" and 10.1" DSI display backlights in the overlays,
  without the module-level backlight node and its enable GPIO on
  SODIMM 46, which the Verdin DSI Display Adapter does not connect
- Rebase onto imx/dt64
- Link to v1: https://lore.kernel.org/r/20260907-verdin-imx8mp-non-camera-overlays-ready-v1-0-ca0c63c2994f@toradex.com

---
Ernest Van Hoecke (3):
      arm64: dts: imx8mp-verdin: Add DSI to HDMI adapter overlay
      arm64: dts: imx8mp-verdin: Add Toradex Capacitive Touch Display 10.1" DSI
      arm64: dts: imx8mp-verdin: Add Toradex Capacitive Touch Display 7" DSI

 arch/arm64/boot/dts/freescale/Makefile             |  24 ++++
 .../dts/freescale/imx8mp-verdin-dsi-to-hdmi.dtso   | 102 ++++++++++++++++
 ...x8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtso | 133 ++++++++++++++++++++
 ...mx8mp-verdin-tdx-panel-cap-touch-7inch-dsi.dtso | 134 +++++++++++++++++++++
 4 files changed, 393 insertions(+)
---
base-commit: f6962059b46e1d39e868407306a18b44170c2267
change-id: 20260903-verdin-imx8mp-non-camera-overlays-ready-c9640fdc2183

Best regards,
--  
Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

