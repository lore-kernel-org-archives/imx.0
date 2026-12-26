Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798311540;
	b=IcD9yYO81gMqSHO64Npcfev7/Q440frl7yqrktkgN+hbMOokQlNF2xLuZ0yt6MrvK3Ag
	 xutdXP/CJM4fdzKLU/z9QPuOCfHzm01AflduUByHV8OmG3K54lN2O5tAqiSrmBrCsRq7p
	 eMykfwHV7/Ksfpvf266C5/61HL5upWRqyNL2BQSp01xQtBFFhyIs26GxD0N0s/YrtAWAt
	 Tnhv2Dywuadu0kHn/k1owhObUk4sjJ6Qrwo22RtRMg2g/yqcxlkFzvP/h3OMJsDgQPknN
	 YKeLYpgEuR08qfKfDvKFdPFgwJrEFdvYzv6dsSexGBK3eozqHD67i+yNs3g5rPU+EFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KPyTBTx0/OJRNWvVcTzyDGAp4GpAjz83fchwkRVIwXc=;
	b=IuiGqiHiHjYr5OlmJ1TvneWb30GXgNqUi9ys0y+XP6voELevAWtoKQwpj1tEFKPRqwMY
	 q4kT6nCxuY3h3vfAOIQAseKrsECYkSyLusHFtDoDDP7IDVgVDaZjtLN5T3hT5HXwmo1RY
	 RUOSYCxKHqqzyHF2cf3YO/HakWOrGZzSTrbmf0q/QYM2Kkjyht9VuSc8bgUAbWfK6mbjz
	 aogqvSOJOt/kq/iIyhPnd7zwnuldfMR+sT70pkEmI/LzICvvjthTQf3b57aKitvGE9Gcd
	 TPiTrLS/y1cdhzkbWsEHpjHgkphlIVxafHInpMo56/Hj9YMXYUWCx1C2ncb20DMwIIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX33hoUY;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8E2606A320
	for <imx@lists.linux.dev>; Sat, 26 Dec 2026 18:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A8E2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX33hoUY
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so2446965f8f.3
        for <imx@lists.linux.dev>; Sat, 26 Dec 2026 10:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798311538; x=1798916338; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KPyTBTx0/OJRNWvVcTzyDGAp4GpAjz83fchwkRVIwXc=;
        b=rX33hoUYOX+6yOvtNu1LB2CUTeivJluQ+K9B1uIOlcyg6Cs1cytxDDCBewHTCtl/fu
         ZlQ4kmZQJlmNqsMorO+nnrZeWmKnrJp7aS9HNf8f2KdUvcTvYUEvlDsyJ4T4oPHVAihn
         eDWWpXiLew1QDetiF23XXTt0NBwU1kY9uHgprkzuof0NQO/svezzxX2MWXk/IAEO7bWJ
         nDPm7X0UJrijhmDOGqXAb2W9YJQW0KEPf8JJ+bHAfjvHtS9/xcfIVxcH1v90JIcFgAx4
         PkVJjNygxnovZNVAxfG7xpZpqn7vj2143ZpN5igDqif3u0LgV4qfA1ThgMyCgIa0Y26Y
         DU1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798311538; x=1798916338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KPyTBTx0/OJRNWvVcTzyDGAp4GpAjz83fchwkRVIwXc=;
        b=vpxXD8yjSEQ1UeOze5l+w/STUaKVZsBldEZc5ikIf19zAzTixzUS+c9pA7NOKEWKIt
         wIOLJYIGOuoPlsRU/mFpPfVHjn6a5vWxTCRVf9rbAPotlJUZw81V9lw4U3OkHLzu5oxf
         5IICDfQSreHZjXirUgrp/Vz3nL3M92k6jyru/m5PMoe03KaE0GWM96LXIvdez4oLclEa
         0//jcTzLGcUr0gnS6x+9K0065Qun+64DF2azRCUm+Tbl6+x8zNteWIqQmt3LxMNayzwA
         tEH15ipb+vC19+WcZdOL1zwtkYWpE5yMLaKVlCbMn/ok9DMPZgVscAp+144xOSZn5eoK
         saog==
X-Forwarded-Encrypted: i=1; AL+hErEZ+V4dWSzIEq5G/bCEJ7FxrgtpoA5qkJXPxmaG2ZfHfSu+eH8PeO2uksL16ubzSSo3wqc=@lists.linux.dev
X-Gm-Message-State: AB4q+uHIAoe2g3asrUPES2yZ5uuz0AZv+uvDboBkAQlM6xjT5tWrI5Kn
	UbWQliLbnKElQ247nTPLmCwDOvZa1WhAc0loeRTIZ88/UcEZoyLLNez9
X-Gm-Gg: AZFdTZcU83UutVDsiap5qTVup30NJ9E4617ezaCWbcGQVdwU2s7axsXdUNPkpyz1qXp
	2hbW3117B64Uwew0xWtiQ/noWq0WyebEEkUwKdcpZdTcG+CHLCGyVRuY+UWNq9N83j8W/sOF0Hy
	ClAhWEPCyMeA6t8IoiWUXbdw0m67fv/Snl8mbTHZwJkNMU3YG+egLdtaLNEkpfIVW8AAl7CJWqm
	tuHMIM5EO6uZIUXg5V4b/4xzn88kXk//atbs/TnDyBDlZnu24qtz13FB+DNKAjK4HZnGBt9Thvb
	jen/9kDYVPmYI20B4oQFwikSDQKKE1ZqOuq2hWUNaKuelSVlC5TbwKL9GOcvMGdF4hpIlN30nP1
	ZybMRD2XiRuAenaZUZihMLAJuAyvNYpUJ/ivL7VgSZb9xuXt3swTYq38HuzPlYm8CmC59BoEPM/
	l/vc1luj+9sF6AU+MwqgkWv+qsCRArp/TzY5WxLIp77SbEngUtJAK4rhNasPOQO8KS7beP4vD8F
	3eG7TufVab9NP34xHvIth2LG9JG1cgQAhsCQSZFS28nvMNLMlBbSSdhkHa5ouYH+XFi4Tkcs+DQ
	trSnBYAuSwc+TxeaKTyPPJPpQsxilcaVna3kW/v/GVzScQMpqB9cmYGY
X-Received: by 2002:a05:600c:a086:b0:4bd:c0fe:1d5d with SMTP id 5b1f17b1804b1-4bdcf8b06f4mr258036985e9.20.1798311538271;
        Sat, 26 Dec 2026 10:58:58 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm52854443f8f.53.2026.12.26.10.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:58:57 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v8 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Sat, 26 Dec 2026 19:58:56 +0100
Message-ID: <20261226185856.1602498-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-289093@kernel.org>
References: <20261226162231.1483233-1-mehmet.fide@gmail.com> <20261226162231.1483233-3-mehmet.fide@gmail.com> <sashiko-outbox-289093@kernel.org>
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

> Can this check read a stale dma->dma_transfer_dir from an earlier DMA
> write during a DMA read?

Yes, between the dummy read and the assignment in i2c_imx_dma_read(). v9
tests I2CR_MTX instead.

Mehmet
