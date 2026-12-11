Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997426;
	b=clqcQcPPKwaDOJ9Zz2A2uFb3UpOjaVfu6ny6HmGca5mifjjDxkSPVImsI1WOUxVREfcf
	 xDwIivfAaJroCAbOIG5fPmSyXTrSsMYmiBmuaEibxIU8sm14VpDn1C1rCORzrqBNQbN/1
	 Ymggo1s6GAykI89TvvGMCRmd24gpHHSBjrpDguqOVl2SNKVaAhAagAasGhB9cKzfKV+AD
	 WuwwOFWMlXzh8gVIxt52xA9YGKIb0iQqgHAdHXHW3nCUJECXL+B/0w3YVVuy05x405Wm4
	 inPwy555SCEclnK6TdcqLwQT0sTBulg3HM0ti15SMHPHSBMV64SSpMnotlh4lyBciTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LW9lifzYPsn2LEU/FyElbfcNWK/PdDMs0W9qBvFmM8Q=;
	b=e55SZ7qBbvbNR3Xwz/1JNALW57xzDb/GcDq20OVz+iQ8Wp91F/2U1tihgrXhe0E+sFlo
	 yOnBjYpvbaP0qMrtq98IhlzvaWxzEsaf60YjydRQ2Bn8xLJxM0UB38JTsAUph/m1Xkb5m
	 59sKeh9My1WDH/cQ9Jk8hl6n7DGisrqASh7spMWoMKGQfDcJKkIuXwy1S1Y61kIwIDjmn
	 NI0fP1BD7+hQ7hrapt9AlBgIG/TMgKXjmAcHjw6mvIEyfWfEK30IQC4F/7hGsoYLj3+9e
	 G6JckJan3V/3X5MrBqabAwe6tpB1b9F6CrYZ7zwD74jXfsZbUG1HOUiJbN0QPOHd7qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ls35sepC;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E44606A32E
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 13:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E44606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ls35sepC
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55410acdb0so145992666b.1
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 05:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796997424; x=1797602224; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LW9lifzYPsn2LEU/FyElbfcNWK/PdDMs0W9qBvFmM8Q=;
        b=ls35sepCDCmG6eTQCi8j+JebseaUFqtByFeItt2U2AEXmEg2ocuB6bLE4dZzycV5bV
         Ikq2qfcS+TZS8LEycgLAeeusW1SQjNXkqWXDnnjVrsbNf42SMrpvgzmcHuI4KP5KZgnW
         s58f9D5a05sAzp3cefB5mTqlhKIROQw3GXiG0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997424; x=1797602224;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LW9lifzYPsn2LEU/FyElbfcNWK/PdDMs0W9qBvFmM8Q=;
        b=nxcMkmCZJCzTvo6C7G+BOPQjm2gDlE7dR9mMCVwGtCtWcgYnCWZ92M+qUQoL7wgJ57
         av0N0o2V/b1RiS3IM+z0dq84YIpzgh6YVNfxXrJiGNdWL5qTdJpShL3DoghXGeGdUjze
         qsrDzHXGBw8ZuVD0m8v292Ufngpsh3xm7c4NNQcHOlQ+R9SZiCl3O2KMTVmFpAOVER6S
         fxstlsqwZu3Ez7K6T37XnJxlAJKDilXCiWbiUqM8/PvV4Gj9LOHUvuTZBUvkWSMvf1bk
         NA297ZGc0gspJE6n+FdnIxcDYvowEj8s2sSMv8NL7vSRIUeqdDcsL5FQ9yoQlDzT4Glx
         eUqg==
X-Forwarded-Encrypted: i=1; AL+hErE37OiCF2tuzNpVG9rkbCdH5DHm1g984e7Ay4TQFSF1APmzr6Gttzx0CAAigdbwHbH1SvA=@lists.linux.dev
X-Gm-Message-State: AB4q+uGWg+i8Ic3Dm2YBZ8zPWh5UMYJIWZmE5AYgn1DGIKZEz204+Ytc
	IWNUHHTUlSHbzxkDD5Da9DCk/yTzESjJNS5WOotvOssRrjQhNkt2PrEFg3+xt7THui0=
X-Gm-Gg: AZFdTZe0nHqWwpkUpWov5BcyGJ4piDHiLArU/fqDRdcJGqUUhPUtedlzM3IMuZ5kSTp
	otgajE5WjgaxFoZ5EbtH5EIGH+y/oGNrbmaXqZU7zL6g1a2pamyQHSEGEPHFC6nG55f22YqdN+1
	KlnI0JWm8XThRml1LNYvHwyIv0WB9VF8gIMAsZDG0DMb/loFyivOgXuUAQVLK7D54lXVOQxknqe
	UeomiDsckHgiNgoz2zP2EGT0IWXwfPZpLNsxfa0ImAbAm8KFlV++s5hise9mHG/ViykdsXpa4Bf
	/3ZEN/aYlFMGrBLlAQiGnNUoyyIsA+l5ZQ27L46xc/xAFMZkVfyGfhppU3fA7PI9tJoY5jv1qOF
	eIsPvCm8KDcgckQGtcKawrHsTyHvE+zQ7THzZk4lp6t7CUT4vqAQQ0J3jWXfuz/S7k3JG+LjJkF
	kXOrICqCgGwKY+cA7AP5cqrJ1s1EC78HeKpw6IJXtkhnBP07180dobx6YNQVgowV0lybvevO7g3
	KWfW/kgT5lTvveInBEYDcvBYyqoZTPIsbM/bLB6Epgwjjh5m5UFlT8/83TlQWyQfWXOvNBatXDL
	lmKfJDPr3qZIdlztoJQjkStDCTy2V0G6mtl7zhTPuhrmCRgUxvjex7CBQjS3hajxKqRL/+ySSfh
	37fIWWvsAu3Kssr0Efwuu6pXxRqgKa0HkrLMUpK4NmB/8awYeAk7rX7LHaSeP/CHAuwGDVoc7ut
	gnEhytnO6ezRnfvivgxkLkmIJNl9lIi4KUzp7T4LvsHqptBEE=
X-Received: by 2002:a17:907:3d44:b0:c55:9359:ee5a with SMTP id a640c23a62f3a-c55d0cc1ec5mr201824666b.4.1796997424055;
        Fri, 11 Dec 2026 05:57:04 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm5867247f8f.33.2026.12.11.05.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:03 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] drm/panel: synaptics-r63353: Fix the reset polarity
Date: Fri, 11 Dec 2026 14:56:52 +0100
Message-ID: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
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

The reset line of the Synaptics R63353 panel is active low, as in the
example of the binding, but the driver drives it with inverted values
and the only board using it declares the line as active high.

Fix both. The driver patch adds a polarity quirk, so that it keeps
working with the existing device trees. The DT patch must be applied
after it.

The issue was pointed out by Maxime Ripard while reviewing the hw
state readout RFC [1].

Tested on the BSH SMM S2 PRO board, with the old and the new device
tree.

[1] https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/

Changes in v2:
- Add the polarity quirk for the existing device trees
- Drop the Fixes tag. The patch must not be applied without the
  driver fix
- Add the polarity quirk for the existing device trees

Dario Binacchi (2):
  drm/panel: synaptics-r63353: Fix the reset GPIO polarity
  arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset polarity

 .../boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi     | 2 +-
 drivers/gpio/gpiolib-of.c                                 | 8 ++++++++
 drivers/gpu/drm/panel/panel-synaptics-r63353.c            | 8 ++++----
 3 files changed, 13 insertions(+), 5 deletions(-)

---
base-commit: b95aec41b479cc5e22b450e4fd516e6cb64ee9aa
branch: r63353-reset-polarity

-- 
2.43.0

