Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795995781;
	b=GRiUCVaAtsJMOSVp2tJ2m7V3Dyo3/8H5Gal9YFxAnbFMKQCPWpK/PtrqEOJWdCn6gSKe
	 yutb5UrxvTv5pCjtopqKgYbcGE9tpo2vS1fJ9E0n1iItv35u6J8UWt7xQhoiZFsOmsORJ
	 TncCqLfBvosXZ+yXXIRyEKuUN8tW9WlVSzgOj57Mp7KGAgPzuXHusEsS3Q7FgBracjR8e
	 n0UoyvsoB/eXJUheFT9lIpKgNRSubYRncpybZqIO7nVrB+rSz84mySGxZE2T5FfaNponY
	 0cJCcGXWC3AT0fPz33slId9S+H37N2zA9/KC40ch+YbsUL1M2aHlC8tMAkG/pWxBqNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aIpvHnQfFrhdoEufzLSrCVe8KWsaiqmINZl62VHREtg=;
	b=Wvf9LeqOACq4Hz+VK0ssHiMf0v5NS19xQTsCL6T+nGa7GP9QBDR+xGnrMrheVS2YTwDg
	 SfYXeLfD5dkqkBoWymR9wYbzblUf9Rc7ri7axHthszPO8bgfLfy8S7SClv+NsgHlhFyeF
	 zQJBnlfYtLJXC2E+HiIeGkvJG/iwMu+UDbbbzMrwBhAGZ0AchMaVS+TMcs4Jz1lrPJZmj
	 xCx+NOWJ6KvxOUUWUy+0pQuRwqnr8vK8RTDqTiaL7VCkdqUHr7OzX2v0I4Gtt+7x7a/ug
	 2W3nmqJM9QQv47LrBR/ipL12Ywj4j0iqDs2AHIka/AohODIfQWvNnUQtRf8LP1ml1QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnDJf9sN;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54967606A32D
	for <imx@lists.linux.dev>; Sun, 29 Nov 2026 23:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54967606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnDJf9sN
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so5823517f8f.3
        for <imx@lists.linux.dev>; Sun, 29 Nov 2026 15:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795995780; x=1796600580; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIpvHnQfFrhdoEufzLSrCVe8KWsaiqmINZl62VHREtg=;
        b=hnDJf9sNkydpIFSAK6PIv+JMSAO/Ce6UsyjLf6jWUNXZSwK3ghRMzHLDQv19Ob8niN
         X35nzbExV8AUS0+kOA0IsgcG0iKev8jJwLQzMimhnmkM/G1yD8y47GRKePvFE/aXjPiF
         +W7RlAhRFs1xnylT59eyX4H0GTKzO+/eHQ+8d+UCoH3BAAWPMn6+/Qa3jO5fUHq/ldld
         mqgceYskSqEYjbeAZq37NEIdYr86XwDIHJVX+DE9m5nR8KzsH9qthqLeJOuh6hgctc5a
         uHjvzH4uGByFNdtfqSa56urEJyw3qNWlcDNyXWAu23PHvwvCurwholGG50zW6GvcZ+Yx
         3DkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795995780; x=1796600580;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIpvHnQfFrhdoEufzLSrCVe8KWsaiqmINZl62VHREtg=;
        b=oNYAShMktWJBnrGizL98xiSltW9lHWSXEo5K+BtxXjPPUbvYYAKRk5PB3wmK08wTl9
         DZxP7RINz41vA86sdClO4waT1gAPPMMzUy0zdvI9pS5fjz4rGQeGNPsEWCGJit2ZUW8H
         Sp3nAl3NSimU2X/77jCU2iiIS4D0KwTqGywYkzqwv3SScLp2Tp7Esj9PgIof+2n/bxDO
         B4dF2LLw3WRXPsdNgFyjzHLbx14CbKOiQmPrrlW6OaGIzYaTUznc6SSjr1mvpNQfsZCV
         6EzHXnIPXNxIdF+ay/+FLFwp7He9fQBtq/GjphcWcIn3O1TLJlDYG/muHb6DVYOvfG0Z
         Um/w==
X-Forwarded-Encrypted: i=1; AL+hErFl54keta+CVcA1reqAqGrUc3bceeZL+GeEwojAdWCRNprgTj3kc9CsgX6xqbArF3rYDXM=@lists.linux.dev
X-Gm-Message-State: APuU4Z/iBM7smazS173U38/wlyil58k0MyY5y4EA/ooVM+0kfT6IW4oI
	MuXfyN9otvQ+WTCFRMwvlXoW2LyYQ4FjblbG4uNgZGahKvH3p31VXex9
X-Gm-Gg: AZFdTZd+Zgk0tu/u1D7oc9MScvQfBt5k2jHdms1A1/mEuxWYoDDDFPey+GY7slMOybO
	YpEif8jfgJ+/HHxQT9AtzSYTbBzMDPS3Tv+LRsYiy7XxqhEFziwxnPAgupG2JaFNxd9ld5I7mJV
	vEntX+ox/cJk8+tvYhydUhHrgSP3FgTo582zpD+w2cJiinOpwNW9alFQnZbfVRdyPdROqHtgoe6
	tSTKfGC5TCT+FGotJk1GlGSwoDASujhT4VLXeE0zthkpxy3QRDo0VwirOxJxTP8i/RMrjHYBJZ5
	bZvgDWMZm5kiFnO1oKDqKtaF23ioqDIOUCwbaZxDauwlP10w6rY3ZwzyzVNxsCzT3hhVXQb3hkO
	DQyaUUCO8wiTraf83Fuvm345OX3vwlBAIY+olG8y2t+hDjzi3jpj97aVAZYPzwijDDPFZIap11i
	G0+q3fBPGitLcqgoJXKy0zaPD1kWkJ+EayZy34/NWr3iFqvbtbIOp9RJ55JjmioTI3PrjteSE3N
	/dqgtKzLnje3cJDC9gexYQN3eha4qF4RVFV49uGWFlt3JWG6EsT63Q58tAulmlWaO4qel6H58zi
	T9nyn1UKLkcjDS6cKXAn+EjriTbDwxwM8gTo2NjHSg==
X-Received: by 2002:a05:600c:1546:b0:4a1:fc98:1cb1 with SMTP id 5b1f17b1804b1-4bb887c2cb0mr687036085e9.2.1795995779618;
        Sun, 29 Nov 2026 15:42:59 -0800 (PST)
Received: from debian ([185.57.100.179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm446591005e9.3.2026.11.29.15.42.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:42:59 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alistair Francis <alistair@alistair23.me>,
	Andreas Kemnade <andreas@kemnade.info>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-hwmon@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/2] sy7636a: power the panel only during updates
Date: Sun, 29 Nov 2026 23:42:05 +0000
Message-ID: <20261129234207.138115-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The SY7636A hwmon driver keeps VCOM on from probe, so a display driver
can not power the panel only during updates.

Read the temperature only while the rails are on instead, and drop the
MFD option from imx_v6_v7_defconfig.

Both patches depend on 5f828ac25ef9 ("regulator: sy7636a: bind to the
I2C device directly") in regulator for-7.5, so I would like both to go
through the regulator tree.

Tested on a PocketBook Verse (B288).

v6:
- resend v5 and v4 2/2 together, based on regulator for-7.5

v5:
- patch 1 only, rebased on regulator for-7.5
- add Guenter's ack

v4:
- drop the patches applied by Mark and Guenter
- patch 1: keep the hwmon name (Guenter)

Pablo Mazzini (2):
  hwmon: sy7636a: read the temperature only while the rails are on
  ARM: imx_v6_v7_defconfig: drop the SY7636A MFD option

 arch/arm/configs/imx_v6_v7_defconfig |  1 -
 drivers/hwmon/sy7636a-hwmon.c        | 35 +++++++++++++++++++---------
 2 files changed, 24 insertions(+), 12 deletions(-)


base-commit: d23ba232a8fefe909aeb9366e3905a95a429ebfc
-- 
2.52.1

