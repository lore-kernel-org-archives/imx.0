Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664228;
	b=Xk5rhpcYM5tYgpYkVRuXTX5uBKtjNghehzKyxQUwy04G7QGtahFZCAx0XX9XqJl2wykV
	 qRHqy5is67BIc9YLWVn9OzPxEEzVYy55RA3cYWkdbqsfyh5b8Hbvf4IfcbB/1cDAuzV+N
	 BBRqMsypM7+ApWwhRAmnTB8DH2c52oTHjxcv0AoiuWke+Ni/iiBHziDbHys8LAxFpN9wb
	 KKilFbAaR2FhZbyneZl09m8bKAQ4Aavt19EJBnnk31oyqBSvqyH53FHv2llqRD+iwkByT
	 dlqzbFWl86FLm39tp/NTGHH511bZiKxWdwCJeKwiwFkxtX8Q8ORSg1Twt05NBlyNM+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uSB4MWCbD7aV8wO2mbtlSM4Dsfo4ab/nzwcF/xsJSww=;
	b=3uOzVQH+T6wHCXS4xCp/MsFhmGt5vQbcrhRLIDFlK+bqmcj1W9lELcwwcz1BMDdxOyWl
	 bZx/lbWwlMtNED6YSmtfp7vm+JgP45i2U/HbwrofixvLD0y7jq0zXaGWEftSQZG+38X9B
	 rN1pTB09GJSReh61u1Sns2GOJEyxGlOOFxCk5IYURrcB7uvD5b/x/XKaodzb4FrQkjtJb
	 5BCrfllvvvttsoE0MBiG7ucH8BwYCsy53KxHbv2un1hxQlCI6tMP3NdQE2nx4agAM+uKZ
	 EmqUa8fM/1qQ9Qtij7iFrZf4/UTOTHYo0JOA6Qynca6A7ibkJLSOG9uZVV5mdmQFMMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGjl8xBM;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03575606A321
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 17:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03575606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGjl8xBM
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso3722345f8f.0
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 09:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664226; x=1797269026; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uSB4MWCbD7aV8wO2mbtlSM4Dsfo4ab/nzwcF/xsJSww=;
        b=PGjl8xBMa1vh+JTE9ufK9e+r/6fgLjzAgHeYIfJPOVgVuNb07SjokgudH5ZaY1uxhW
         Q4larocXG6Yt0pu0NDIGHfSfVX1qTEXh4m/Dyh/erfAqrNM21CU0ab/C5IC+yeWLcLdg
         8ocK5Xc1UTZNQFbA9A+6oFQCSsXB3SaFRO6Cs36Ku4B/enUJDuSdAC+F0rzwbfSsHWkx
         6doYaQbk41Y/AnF9dcMnUa/hJIVY04Dp29VuXvzZIftD9AMmM9KC5+pUt74mepGS5Arj
         CXuvsuH7lP3LC0kOJuDdci1dxFVJTLqjS3QuwGONf99XHK9yajdFzkbCkxNEnF3ekMoz
         rQbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664226; x=1797269026;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uSB4MWCbD7aV8wO2mbtlSM4Dsfo4ab/nzwcF/xsJSww=;
        b=AqDjCHemu7YAtaIT5yes3cfqx9/8NrMER1rXExrl03IL1IHtDOzvdwldYnbjfJkKWb
         OvBCzHmujTAikqKYeWkTOfa1WmDV/wasDyymahda6aCQur+8SyQSWzf3AMwq8helfcys
         Tw877VAstrCQIzZ1MGLTrc09EAbu1CZMLlITjNW8mJzpR8kS/jT6uQdq2mxQO1vmeQ91
         RBPnqBpwalw1VUEV6MlnoCLWZiH2BG6P4nveyGO0Fsg8I46QXo0hbnPKCXMtKT5On7dJ
         XUODOBTb0n+xL1DsbiJ4yl30e1b8UEdjJ0nA2kD7OduRyr2LpCV8NBAM2ybCUPuf3L6L
         mENg==
X-Forwarded-Encrypted: i=1; AL+hErHtWSASu0cja07a9w2HJHzdu8WDJHPh7rI+N0zfyfOVY6wzs9hGItue7+P4GaEaO9VOpAU=@lists.linux.dev
X-Gm-Message-State: AB4q+uH+/TGShEzwpAhReCFMIFMxbDmRdEJeQ31BbkChVKlg2SJLDv0S
	b8jB/korW33494iYLmC3/WTR6ElslGE6N7D4LonFmSr3MXrWdgiuq21d
X-Gm-Gg: AZFdTZcCC0GjPgDIBGs5ncLVCuG7g0Fb56Oz4sqyqtZh+81b+Do8m3xKuWjc1pYljIx
	ZJ4J6z+gM7YaMogtQ2+flpPQ9zWci7luPOHWFBLSnfmwx2KxsmQpi6XEsLdnLn91jJ2AVKd5Krb
	hi9MSChB/CZl6ETVr0LFuSyJdC7cWQ2ymHQtaFepkrPa4tO0Sta4GW+1jYe52ueJ3NxNAMs9EQN
	/AC0BetT0pGeVbfg0DvAKJQVZZwJDhNG+BiX25wPrvYyxOY5GLN2/iiD0UPdEX/p6NkeQGYQKkr
	kFJx860TeME408x1LdraBPji49DzIg5H1kIAHdV6snm1LCvMtFOlBfJCY8R9Q5vYbTmnjNNUlxu
	qpcCOmEalpcmJUoY6KzJnAw8M4gIlwWSBDOgadVav6dsBDyXPQy6cAypC/4V5fZ13pON05pvpMs
	NquHWn8SDMqtWvXwize9xql/5jE6Knh4NDrg0jZ+q6ZsK/NePt3i7N8AUXs5AeNuo7xjym/gEnU
	nIwQM5toyQT37P61BwB+/S9WgdQEtUQVvXzBhnw3i+v4O+TvCJ96wKlJXeGgrVVslA+04BYMGNl
	ytb7vI5iAAn3HIzCrs+apgSXKW+y/pz8jC4=
X-Received: by 2002:a05:6000:2484:b0:4dc:87ee:2aa8 with SMTP id ffacd0b85a97d-4dc87ee2b03mr3684562f8f.21.1796664226220;
        Mon, 07 Dec 2026 09:23:46 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:45 -0800 (PST)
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
Subject: [PATCH v3 0/4] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Mon,  7 Dec 2026 18:23:40 +0100
Message-ID: <20261207172344.3616028-1-mehmet.fide@gmail.com>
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
status behind, so that the next DMA read returns 0xff for every byte
without an error (patch 1). It also leaves its DMA buffer mapped, as
every terminated DMA transfer does (patches 2 and 3), and it blocks for
DMA_TIMEOUT before it fails with -ETIMEDOUT instead of -ENXIO (patch 4).

Tested as v2 on a Colibri VF50 (i2c0 with DMA, M41T0 RTC at 0x68), each
round a 20 byte write to an unused address and a 16 byte read of the
RTC. Without the series 124 of 200 writes timed out after up to 1.08 s
and 163 reads failed; with it every write of 500 failed with -ENXIO
within 10 ms and every read was right. v3 does not change the code.

Changes in v3:
- 2/3 split into a helper (2/4) and the unmap (3/4) (Frank)
- Reviewed-by from Frank on 1/4 and 4/4, rebased on v7.4-rc6

Changes in v2:
- 2/3: new, unmap the DMA buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last byte the DMA writes (Sashiko)

v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (4):
  i2c: imx: do not carry the interrupt status over to the next transfer
  i2c: imx: wait for a DMA transfer in one helper
  i2c: imx: unmap the DMA buffer when a transfer is terminated
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 52 +++++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 18 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.0

