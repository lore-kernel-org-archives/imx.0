Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753441;
	b=VB9dFtybj7ytXUwEecXvXM0mxfOto1NIUPVFjGrgyIOyynvpeoKrBS/P3NrWOcaH5N0g
	 tagc+xZE158zIy8dsqkLbsTlg6O3e8+bVBmnRekTkb0lZNYLqQN7wW92cObt3cdN+3BpI
	 S01Ip9dyuBHpZNcYlAautx84cpfyVbKKcS2FglWtY82zYbjd5KHe/Y6liSp8kga++8QZc
	 nFSgO63NUibN7bCkh3oIeW+ejb4Qwl0DPKQO0WcOELur8iI01HVRd+gdYu2VoM+hPdaSo
	 fzMerDjDyPVoD40L4DEBazgT8UB5Q6/c6MaFnDprNAnPAQyKYkH7KfLEwr6TjR13uSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NXxas2puShyRC5cLcNXs1HhblJuFeee3PLdc0KlOwME=;
	b=kNJop1if1lx6rZbRLfvosx1PqeP19Nm7jmB2aDYRFTssQxnSscyhMKPiQ820VNFD2OrR
	 KPlOJ6TC9fGIMUQXDyAYCOvjzzOfkeAzZRga5uCYKv/uuhoN7dYXCuCA58IFbo0fp05CD
	 XjJGBA9B0xfG1gxguFLKGuVaU+8Vm7wQRD8AuBm1wc7LpG1gS2V1CbthiuT7HuyKv5o11
	 MYW+RJcUllbBTXBVekJAhZ00AFE/v2Is1N8qSKXfyET7oz7hfGLkqLI6K0o6Ky4lKHfxl
	 7/XfJ9zya+oVvOynOHA6BFXgDmLKIeSKlBZUeQSxbFLBQG0fe4s+JQK2TgrYW/zFKOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kgHw5Unu;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B494C606A32D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 18:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B494C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kgHw5Unu
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so39975e9.2
        for <imx@lists.linux.dev>; Tue, 08 Dec 2026 10:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753439; x=1797358239; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NXxas2puShyRC5cLcNXs1HhblJuFeee3PLdc0KlOwME=;
        b=kgHw5Unuvo3VxkRh/VYp8GyopDY3mFmjVMPhjJApTrHibXhKgQ0mLu6uwzOMoY+VCp
         88DXkV3X2V7EXQNz87uILUl9APp5BZ//bdL+SZvr9MILCiOIYL0UA7uWcEWml4kBAQ9U
         emxT22c539sJkWuWa1eClO7vRQw0ObnhbOCxb57APbEWyMSaFDsjlSegp83jz/GStiV+
         0tXRnvh5EQs2n5DpC0/iafrQjgTgFB4kI9LUfbpBnVzoiEBPWR16La5qanYFNfwjO2jw
         JTetiiwm054p97eeBJrcHO5Vu9apjsCtChqAA6Bl9P4NtWMspXEauKy0htpZBLqG1t1p
         J2hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753439; x=1797358239;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXxas2puShyRC5cLcNXs1HhblJuFeee3PLdc0KlOwME=;
        b=V8ip83Jf1v22BimZgi4X72RiCZhagG7apakupRW6TS/H09tq/a9tynXBkN718/al39
         qXBxMXTg7o2LWlodW8991bPxAduGj2SC7iIegJUWxu6b2SdpocZ3t9CN8rg2XpQaR6vq
         4mILghORBCXPxPsaysjRowhSU09HtnsHiWYKWtp5hDIsZcKmQ03SHkadmhiNXk0K5g52
         ROMO9OZnLyQJmQ/AbFk850zxsrrdc3PAo50+RJVkl/Z8HkRlVbZNyOkLiPMwkpfG+REh
         L59wF6XRhzwx4nF0XL2ikj6OKuUJex8uzRFJZYAxrHSyiaAAhAB6e3G30cw8iouLDzNS
         cg+g==
X-Forwarded-Encrypted: i=1; AL+hErEYo0389oinuRWWU2aD92GcgaJFdcOzo9s5OchBaTmT4s8lLFkixDz83/SLAo/J7G3uXnU=@lists.linux.dev
X-Gm-Message-State: APuU4Z9CetZqzjjI8VWNVGKHC7ou2IvYFkOUkmZALdc2C7FroCF2J+xD
	VU6TSs6Bd7/+jJCl5lD7pb6EX4Yn299WWj9WTsYycrhwQeWNdaINZZQd
X-Gm-Gg: AZFdTZcnM6RE6uyPBdB2RkeKAFVqm+JKaQH4JTbHysfLlniZtXZFhJH90B+VKmIxf9P
	XI4MCALR7QaiO/B9f22puDTyZPIYsFf9rmXgCH2EKp46zuTOku3jEKl/Yug3oolIEYx15KkPvJt
	F8KtUBHZZbTzOky23U6FLNO96Xnuebn2cLf7CDE6xil3MRrhzc+gmFngXOW9PoOXbW1Oyxuko9d
	KHljEfEtCyNnpieefV3BRyPPQDZOHA0dLPsaMsH3CeAoA7a6l9Zj8fz0o0DpOv4IPb9jpzQEyL8
	0DxH7BY2VWF46jpYd6eDkbwaats0FAylvF1G28mE1JSpJGKsJ2LGi4ftTf8kwNePMJbBtJw16OS
	4cpdsFrVVKdUyV7lGBXar+X5o8+4XQNKqTvqW+IEolqfHaXiazbp26tK9NrdBLeA73IClXbKu1Y
	TA+9pGqrTe1lSG12M1y0JDrhYZ9LVRdKGDoMtXvOvRXqIDoDrKShVK3VbnXbNgA+DEmWwzhxBBC
	5+CzbG9uBt4Vq9Rx4bLAuXTc7CKkPXAxoBHFgFRXlZTsbps34lQhmYwqwkeZ7vWS7YBGbX9yByz
	aDL7I/h8PGXcTYq7gCddFhCJLW0Rup4KVnY=
X-Received: by 2002:a05:600c:8116:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bc0ed39842mr2871125e9.27.1796753438878;
        Tue, 08 Dec 2026 10:10:38 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:37 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v4 0/4] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Tue,  8 Dec 2026 19:10:32 +0100
Message-ID: <20261208181036.1795541-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

A DMA write to an address that does not answer leaves the interrupt
status behind (patch 1) and its buffer mapped (patches 2 and 3), and it
fails with -ETIMEDOUT after DMA_TIMEOUT instead of -ENXIO (patch 4).

Tested on a Colibri VF50, also with threadirqs: 500 NACKed DMA writes
all failed with -ENXIO within 25 ms and every following read was right;
without the series 124 of 200 writes timed out and 163 reads failed.

Changes in v4:
- 4/4: end the wait only while I2CR_DMAEN is set (Sashiko)
- 2/4: no Cc stable (Frank)

Changes in v3:
- 2/3 split into 2/4 and 3/4 (Frank)

Changes in v2:
- 2/3: new, unmap the buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last DMA byte (Sashiko)

v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (4):
  i2c: imx: do not carry the interrupt status over to the next transfer
  i2c: imx: wait for a DMA transfer in one helper
  i2c: imx: unmap the DMA buffer when a transfer is terminated
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 57 +++++++++++++++++++++++-------------
 1 file changed, 37 insertions(+), 20 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.0

