Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984194;
	b=QK1U9oLeJqxvcvWCiU1Br2l2/Vri6V5YJSsKp2bO/kQuQHDiIiFsaEe2+EokP+1WVSuv
	 q3na9Ih8HNFcvLeoPXestNX6gt9D2QVVGggnhsjOC3Goxk4C1fRL33LumKkVrLJcLLZ5f
	 S0f1aMuBMAZyutwfeVyghCW3KcBoAf4qw7SrFf3q1r1qYHy+qfv74dG/awxgETk+5K5qS
	 KVjhKdLVay4jtbpFMiM8SDiCVt7Yv1sQW4HS8TIQwnsAY+u1VKaqNgKOnV53jL2NlGhTx
	 hQZf1SE7V0hUxr+y0eyYGyzkrV/Q1PwQnRNyvWcn9t4mxit4Lc0Mwd7ecb1OrcwT42g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=90AVnZXi4C1BtXxy/SjNPpOMI7IEbVDNQHYgCAAXoCs=;
	b=GcRm1OWGakZx3hMW6wWe6GjPa40UBqOA3c0wbKAjMsiBV5sB6ApIdammUK4s8oy42K8L
	 B2PosRLTy+tNHEa0qFAsnJe1HpYKK7b2kOCzjI4KXN5pabKqIKy4D4ovu3heq4xuAtX53
	 A8eTvOac68x2Qqb7IAX3ppvDjTBy8Pl+NA6zRISqVe/N4fazbuY4sfM0fJmLnmJHP6j0b
	 ul2EQ7PnN2SeMIfP/T7+BUO8WCaJ2Lw87dSR8mDu9O9Px6tF6gmqD6MmhtV/HN/KTZ15L
	 A1p/rwpsZUsKnROuHrp80SR1bYGvVgOvG3xu69Nyr7Z5R4u/IILoAFIJI1pIO6N/vSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=MCpI6vs9;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC62606A31D
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 10:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFC62606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=MCpI6vs9
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso6184015e9.0
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 02:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796984192; x=1797588992; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=90AVnZXi4C1BtXxy/SjNPpOMI7IEbVDNQHYgCAAXoCs=;
        b=MCpI6vs9X8OcDLlpGINniXeNIvfVdUd3j7IYwRAo29STYGeWY7ohgYwV0/L81kcJga
         feJsnETllGmSe80MjjbCUTR6TXtkuNePkTv1aCm8hnCnNyZE5mQoPJ4J3PMBkDpwAunQ
         0qNBsdJMZ5dsLJbaylOSMOz7n0C+BrOQ9ZMQE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984192; x=1797588992;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=90AVnZXi4C1BtXxy/SjNPpOMI7IEbVDNQHYgCAAXoCs=;
        b=C3oNPejBecIByZHq0ZDi6LQtc1YBmVRHlsDTYChlf2eTZeSuPoNAww3TmTfvIOeXJ9
         ruQOtjas63IjABR8nh17rTyreZek316pJ9Ay006TnaBMaC5diSRTfZZHaoZaaZikSnjX
         9KbX4X7YW/mM57XhERM7jLQTmEWLwHtaOcypP0bqxpsfR31RIY1inGmPaMLISUAKEkIy
         Etl3jkYa91loQxU3qFxJLpJJSUwDs+fBzYTFrEIQZaNCu79aZQfxiTI5Yv9sUKL8SM96
         xSnkEBxE5Ee7aYPGtxJfK8sOubzXIPPpCzIL2lq2IipZchO9Uby91XedG2calby+WX/k
         rcSw==
X-Forwarded-Encrypted: i=1; AL+hErG1yCMuS+9sH00cbYS1LPJyozJ0x+OcZ5K1lS2s3AxbUJZ5/eTZAKoOQD5PPwO61Qlmn1g=@lists.linux.dev
X-Gm-Message-State: APuU4Z/+pgyuEHPPkQXuSBKySvzY91w2GGAWOACPtv7mpw3e8S77C+yK
	CeJFWLI6eMbYtEyK5xpxIqUC70u2W9zb16pCAvKPRJ74xa93mJ3oJfggFfXDK77bD+XP7/yYSKa
	3Myzm
X-Gm-Gg: AZFdTZeX7kUMand9nyN6RqpbieX+kBF9/WL6JLHk3qqgdR4GDIcZEXEalzW8lcw8YXG
	ibK7TBMjdHN4eVsydCL8OM5yCMvbgec50oXWnqfakiLN/tXE01Lp3pLQTGzW+ErH4tmYuLlCHTF
	kyJOmcVfQ57aIHslr3AcrFpMuHCsYJiZ9HHDgwlZ4kj8FX4fzxTzSNGLxJc4X1XfYpR+HggZD+B
	ewFvcBqG4OxwK9nFo29S3reCXtdb80ncOzcXS8e/STRHr9t6h/vf98SgnX4zmajlvqeoRZGruVg
	7g0Xv6ozmvjZ7FbDvRgtSuOKfa9tRTwOxIYOdmAIwrDwsFsAlWrZSk83gZR1JR1eN7RTXeJ54HU
	BtdcV4m3Moveg1vFQ+qvYjuGOw/OxQgu3AmEFIf1xf3XpjPUrCG7Zhtj6dk/pWSvw1veZ9jWKGk
	qD8iTRfUQ0HlFijj9/l0PJa+n/HJ851TPM9tUqhjWklQyPN1Vghm4kb5iJe/C2AB0BqKqcubDN2
	Te47cBhzztEqRXJ52CuAMMbKCztYx4N4DO1BiAC/+Hv/1fPflX1SHEmjZXpoasmQVYak3Oz9/LX
	uz4bjZJ3AmEs/AAmYRTyWQUv06TvdHpqSpTZHQpUAQSJfhJNb8eneyCknSg6/8xvwnK4uPZT2C4
	ZLumdv3QYIQEXiqsfzrU8n8APgQdpoUhJPQWTP5igo6PH0FmjX9g=
X-Received: by 2002:a05:600c:3f18:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bc27b7486dmr33876785e9.16.1796984192029;
        Fri, 11 Dec 2026 02:16:32 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.amarulasolutions.com ([2.196.40.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm28907785e9.10.2026.12.11.02.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:16:31 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: simon.holesch@bshg.com,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawnguo@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] drm/panel: synaptics-r63353: Fix the reset polarity
Date: Fri, 11 Dec 2026 11:16:13 +0100
Message-ID: <20261211101618.1473593-1-dario.binacchi@amarulasolutions.com>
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

Fix both. The two patches depend on each other, since the panel stays
in reset when only one of them is applied. The board is the only user
of the driver in mainline.

The issue was pointed out by Maxime Ripard while reviewing the hw
state readout RFC [1].

Tested on the BSH SMM S2 PRO board.

[1] https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/


Dario Binacchi (2):
  drm/panel: synaptics-r63353: Fix the reset GPIO polarity
  arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset polarity

 .../boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi     | 2 +-
 drivers/gpu/drm/panel/panel-synaptics-r63353.c            | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

---
base-commit: b95aec41b479cc5e22b450e4fd516e6cb64ee9aa
branch: r63353-reset-polarity-misc

-- 
2.43.0

