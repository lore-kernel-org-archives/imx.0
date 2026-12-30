Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630622;
	b=XnJtQiuXuloYEmticoNjtBGhAMcqvtZarAFbxoIHkiTCy1a/ygGQUxhTcTseWfTNc5+1
	 8ecsHnSYCQWIgNc4ehVs++wejd17r1vPetbC+oHZmQFVjIqSzxPfENezhUSmbP4qoeyTu
	 5zdiQ8OtJ9+SJQPw79EshNle08j3UEfic0G5xj8A+/ukd2ni9dYI7b4R+7zJLde9sSalu
	 gLUPEHhzAnPsX4Pm17yI4BFgRxTuaDxh5qLTNAHEzlyDTGUEdElR/gq/ecVHWHvQlfvIA
	 robkHBAT9xYQ9Fdj/yAS1WblraWrWPz4TsEJuuNsf+8l6exrPG/MDWE68YjpzWUEFRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4U1aiW4CS2oUgBYZ7jhh5xhKf1hY4Awl9Uufz6+hvQU=;
	b=me3g0DdnChnURazn474rxsEHTyQLVjt4t5NZp+rzEibql94fwlCBe3Aigzv7lYQyas0R
	 Ok05IrdMJQhQRrEg+5Ksjl10HamvK1jnXOF89O4c/pzj4Q+5UHWMxzIcTj3YtOYnEIB3P
	 +Ptx9eH1EFiu3TtIslKSxB8WjdJa0cV87DYgp9ogQcS4oen735DEQt2GQ4Yb3GV+NQoJ2
	 fPRXEJEFzJ2LkW5U6JsLiHRp2YYL+Rzdc51Lzh4cI9pgVQxLHLXRhw9SqyjXEJ+2gqSRQ
	 6Pet0VF/kHs3lqVNF2IjqrGEbnlJjBQFdymr1RQNrHtnQGPiDGSucuKoaSB3kZrSj4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1ReV75t;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD6A60A260D
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 11:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FD6A60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1ReV75t
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so46472385e9.1
        for <imx@lists.linux.dev>; Wed, 30 Dec 2026 03:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630621; x=1799235421; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4U1aiW4CS2oUgBYZ7jhh5xhKf1hY4Awl9Uufz6+hvQU=;
        b=s1ReV75t6l3O8YS/bNfbTd2M9467HsJQe+NFa6O1xnfLAdi5IUww9nwrE7K4yCu0W4
         1U4LDZsAc7kbsWhKOqVfspwWUR37MOaZdMuae8vkgIZjzF+3+YHrcB9V+nTBj2kTcvkc
         fp3EZfsb2dTzaSQkDnA1bH4HRu0cWzHj2f7nmUmVBYzNU5nhHuvnHXyjRFex5k9Y2X2D
         BMWMxkJhMvDNf9VHqZm5BP4zr7IgE4IYU8G+vYY4iIJGIuAHmf1uzTzO2SUNrn5vKYvY
         nJxEg5FX8eDWqchlBTYvHIOSWx1lDEd32a39xDzM6OuwteJ9SMFdK+n+Wx6Uf3noWMs7
         6j+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630621; x=1799235421;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4U1aiW4CS2oUgBYZ7jhh5xhKf1hY4Awl9Uufz6+hvQU=;
        b=XryS+fj0ZFKnjJNALLYIVL5yX96YQvmdsrT89z1yhHB5vfjZRq8JuIs7iAI3QwpiWn
         32YOzRCFFOgfOi8MG3+qbr/qvxpg7IOM20ug5ySM5UQBJspPZ9wmS4weGVvyNcocZfUq
         F1dPXG/tXsjrxON0QOVCDqy6gpVmNqx2NV4H/0K4SxqwliuRm9RaArBN83BE1BCxyqhU
         CIzqAxtVD7qMnleOIxLtyl1d7pMSifgUilWwdnf5vuk1eW/un6CHqlbTIGcWHs8PJKjw
         XD2G0dRebGNPYKG9qgDrwpx7FRsvLRExHCEwG/DpcKxeWFLTScSR+9ZXxGoq+L2bHiuj
         p2wA==
X-Forwarded-Encrypted: i=1; AL+hErGkC2eClPirrso9u6MFUmkgL3py/FkNNd0vR+OoTv22ArBg5/r8AcC66lxv/TlfrJ37OFM=@lists.linux.dev
X-Gm-Message-State: AB4q+uHUvJcg+yK1/Itj5Yl1rbnoz6Uewr3mpyXfJN5kQaER7Bbvi2rP
	tSSXbWVePTOZNQxDeAW7c2yqAvOfJVXDsR2ISU7AY/sK/D+zUgXID9VP
X-Gm-Gg: AZFdTZdZ+urL89OPhUXJ84t5D8JOInH+YcGwOsRatcx/pJUwLWnz0wDTNGety0aDGEO
	eeZibHJdgFtkQdR7oqmfJc487zx0vE0jbGFQMeAHQ0GqiO/3InqdWvanCIT8GGmeEbTWTN6+04E
	UzdyeL+bu12kOvF/gsrsys5/bu2YWMIzc/7bq/6Fm4WFdeOvWXoj/wO6Rsr3Arc5HkocMpPgTGh
	HbjLCPj4jRmc3KOP0ejaj42Yb9/7O/W8Vf6y6Nq8or1SZT7BRZY1AbKXQ3ExhQSVdkKwMkKfdRO
	W05g6gzEtVMAa6YR3dxRzAkaAKv9sP0YGjxCIlMMTL9wBb2rKw09LK2m4qiZkCNDf1F5BckiTiy
	fKgB+cLfcNqFjwl3i3JYc+fD2M7KT0+3U9x+J+hGgdhP3JAhyn+8pnIzb6IDjFGZOrvjygX4TYg
	I8ZNcDGxsR1T1kpehSyweS8l5/yIVjdygg08q9kZk5ipCVpLMxkUpGCaWSuXqNOcnO6fLbNAqrV
	2Tc/UmD9vp/oi9Ht+T1C2MsNz2IRMU/mAXWgxUJRjNW3jPKs04zxxJc+klz2Tq37p4IOKwKFnBc
	iNjqVO7if/ox0j06hId8lfiNV6+u6O+xBnp0nhfGceXLGgzuL+bJz5AgQ/iyzlHXNRGNUZ6ZCsI
	EBlJVC/34DbOFRbvEeUem7+wkHgZX1BOQz3YTumU8Et0ut5EB28C2
X-Received: by 2002:a05:600c:8709:b0:4bd:cf90:1525 with SMTP id 5b1f17b1804b1-4bdcf9018eamr415829155e9.13.1798630620724;
        Wed, 30 Dec 2026 03:37:00 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm43038996f8f.43.2026.12.30.03.36.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:36:59 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Michael Riesch <michael.riesch@collabora.com>,
	"Bryan O'Donoghue" <bod@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	imx@lists.linux.dev
Subject: [PATCH 3/3] media: tc358743: Report the link frequency
Date: Wed, 30 Dec 2026 12:36:54 +0100
Message-ID: <20261230113654.1816893-4-b2rancourt@gmail.com>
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

Receivers obtain the link frequency from v4l2_get_link_freq(). The
TC358743 driver provides neither the link_freq field of struct
v4l2_mbus_config nor the V4L2_CID_LINK_FREQ control, so receivers that
depend on it cannot start. With dw-mipi-csi2rx, VIDIOC_STREAMON fails with
-ENOENT.

The link frequency is not configurable by the user, so report it through
the .get_mbus_config() pad operation, as documented in
Documentation/driver-api/media/tx-rx.rst. Compute it from the PLL settings,
as done for the number of lanes.

Tested on an RK3566 with the dw-mipi-csi2rx and rkcif drivers.
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 drivers/media/i2c/tc358743.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/i2c/tc358743.c b/drivers/media/i2c/tc358743.c
index 8c33212c0..bf63f752c 100644
--- a/drivers/media/i2c/tc358743.c
+++ b/drivers/media/i2c/tc358743.c
@@ -1777,6 +1777,8 @@ static int tc358743_get_mbus_config(struct v4l2_subdev *sd,
 	/* Support for non-continuous CSI-2 clock is missing in the driver */
 	cfg->bus.mipi_csi2.flags = 0;
 	cfg->bus.mipi_csi2.num_data_lanes = state->csi_lanes_in_use;
+	cfg->link_freq = state->pdata.refclk_hz / state->pdata.pll_prd *
+			 state->pdata.pll_fbd / 2;
 
 	return 0;
 }
-- 
2.98.0

