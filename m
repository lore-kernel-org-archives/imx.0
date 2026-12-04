Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424338;
	b=13XQbJvMZyHZxiQ0BXUR3PogdfqVU05BnGMZNQBNsDyqVoijZf3uDJuOKDFI+7PDSw05
	 XnH06L5tMrAgIoYknaFS20lYdPMXKHNOnPEcJFQjKTO8c/RmJPdpsUpJWhlVdqZDmfybB
	 4lpw2rblbw3YVtZME+MFgSdhCXIqtBMvVR0bIWgi4toSKqNayAFCnr2qCozvfWl+5R81P
	 3UE6I0eOsZBAZwrKvmXnhUBCxZCenU8Y4yHL4DxnbK4kuWxL9M0t7PhsNKU010TZF7E69
	 3FXfkrKONrBRJlCQEmm/4yfUy93+H8fNeY3VXF4QeecK4WuCtjZbTYWLnoXHdnWmlgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424338;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9Pe0GffSsSptuf4xFOpihJU9r0tqHjlji5Q+4YN53GM=;
	b=JVJcDEe0jzQsZE2EZBgrEGHzBvZaHcCJJRdZAgvYqB+GF42yEiOCfro3GGy9/n8VqSN+
	 xc3jERyZ5Q72AE9cDniiXsHYLsdFZKMnDso5ifUlufpHEKluVYe9lIgYlwtXl7nz27W1U
	 HTrxYTX3zOlaSOxhqpeVLXItCly6Tj3Fo77HZniF4j5Ij/KodbMy9gBdRv28Q5JE5Vcap
	 Sr7oSCQw+sJD3SaOFpsW8SBEfIH0j/UUWrp6IZ/NJqK7e8rbT3HFXpE+J0HDeBxnKLGou
	 Xf/xOIXEP7nJ7gPndXViA9oaZTRu/Y++OiD8nMRpx89XygaPTeld68+EEqWxVtwl9Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foobox.net;
	spf=pass smtp.mailfrom=foobox.net;
	dkim=pass header.d=foobox.net header.i=@foobox.net header.a=rsa-sha256 header.s=fm1 header.b=RtK+vg2m;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ehrBD44i;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07AE606A32D
	for <imx@lists.linux.dev>; Fri,  4 Dec 2026 22:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B07AE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foobox.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foobox.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foobox.net header.i=@foobox.net header.a=rsa-sha256 header.s=fm1 header.b=RtK+vg2m;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ehrBD44i
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id C62351D00118
	for <imx@lists.linux.dev>; Fri,  4 Dec 2026 17:45:36 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Fri, 04 Dec 2026 17:45:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foobox.net; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1796424336; x=1796510736; bh=9Pe0GffSsSptuf4xFOpih
	JU9r0tqHjlji5Q+4YN53GM=; b=RtK+vg2mqMepRS1rhx/0ee4CIqhybw4dUdRTk
	FusfK/Coyz7iqtkuwzGMhk1d8/PCe1ZyI0puuRoAsNNoxRq5x8Y2ZPX3sFTepbQE
	lNYZl8rGHs6GQSHG2qcda9DzvpnBVS/ZG9Y9ufzVGVWUZZkZsbMbAwFhdbBUHJ7A
	mIl4t9jA+Q71dEpWMt/HmRtyEH+E/x4EQwcaiHM+iPY+oFdw7ALdq9oIqlHtjkbU
	I3J2UW/M/oHnksJNmCUY4rKp5T6AAyV0l3N+4h3jqTXcu8Eps1Af12gsW21yb8cV
	v8zY38WQxFZJ/t0opl2Q0rnb2d9FLExdVUTveUT5d/01X1Baw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796424336; x=1796510736; bh=9Pe0GffSsSptuf4xFOpihJU9r0tqHjlji5Q
	+4YN53GM=; b=ehrBD44iG9iYYR/fC1exbLjmOvS6rQYAG2fiOb9m53kk7Q9ECjq
	o1tdQun7XK/k9Nk+bR1gBqkKNOTO9mdCFn5i+0J6Q5gIcFHM0knGelIaqOjawuzI
	fuTgJMlfEMCmRyBZzhMcw8liAcDn7RM2RwIYH1dbmqRS7Xq7Dt7O/3o2tUV7h5wN
	SmQkizMiAFK2ltYowB2EPzBNPn812A5Po7jGSWgqH+BHDXko9z7CD9Ikr9P74bK+
	1961l+A5HhYo8xdJ66t+NW5WPAyorNygvPjCVO2a2d9gRVw7SBaqdYnSrd4wgayI
	vRyfG920PGXaULRRqSaqdxMv37tqIEonIRA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=foobox.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796424336; d=foobox.net;
	mf=PGlob3IubWF0dXNoY2hha0Bmb29ib3gubmV0Pg==;
	rt=PGlteEBsaXN0cy5saW51eC5kZXY+;
	s=fm1:rsa-sha256:blGBVtfODdquBU5XoKJBxL4rsIwjYW9o44pyOrXRWWjjBPg
	WlAb5xb6pMVi3f9iTRh93+vPhvG8/0B3wHncDr2PlF2zWq16OQZpcE8k05O6UJ5j
	p9X1/q2T3LCzQnOFITRauLBUuEzwhx3Q9bWR6OJNv+D1JwWJMHdUnE/Vw6EEnoki
	qZLmIjx7z/s8JTuOsK/TSSwvms5jl2/EGSgSAWGLuoOel7mlHYs/JsCnahQ+i8qE
	hlWRYo7JS4DVTBrHEowuK/GPRVNqxAeyRVTber+Qc8Zj+zWlOvz4nY2kZGFPZCva
	bK3EBrrVNaFDemY8uAIL8W6I3IOUL4HvdWevGfw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:ap3QdOk4RCAcVf4W7MixzwUxWEb9HwpALy/fDOEuSJA=:biZdJfzO1dqFv5l1ckuuR6CDO3GWMHPyo1kkARnXlrM=;
X-ME-Sender: <xms:j0ITa1-luSz65r_ctWT_s-81Bh_2C8dY4Q_Vc3SS04aiDWhuKFQDAQ>
    <xme:j0ITa_s6NYTdL0UPOazkh6VPOKpELJm2EMA_N195-5qpcNsoUXVW6E6R_WDF8epR6
    x86ClNnYhOnuVFscyrxGFlXR4w3j87snR6bF-WYVoUVl0tu4mON46KZqg>
X-ME-Received: <xmr:j0ITa90HzLrND20s7x5yJJgbWOTcCyT76ApznLlVa-hVbxSdbbIqdCQVAg-Lzkq0X-7V9LewdYabU1y7baPP-uBM3eIW4pkmqivWFh6jKjKHnA>
X-ME-Proxy-Cause: dmFkZTG3gHBwF/1HfeOb1sRvKAVvpshOwF7i7lq16WuUwp8A9lhm6GDA23tWjs49pwrBuL
    hIwuoTx0YMBemF0KMo/NIcDumnlXOl2ZEFcOkIBvDSMp9dDNnKA5vwjcyu6nyAWFrYP2eY
    bG5OGyrI0a99rhq2mVXUWBJe2W57/ZzrF4ua1alJ+RYBK42V+z8LWY83u/+LpjbBi5JDH7
    pxqHaF7DArjGmLpEGMb+IixjS/SJ0zliNVyG0TmHbF/nw+Qj8Z+/T+yOBE6r17HGQXaWKa
    giqiCZASVTnoTkrmjqOI9EjG5Irtlz/Na+Ghiz9zN5byiRqMu4s2CmkGMm8/U8QyGLzgkH
    lPXb1ZqGdY9lBikEQXu1HsJ0rfk2wHZMNhemDumVQ0xpO1lY+t6oPCg4B4xq1r9A24HR6P
    /EqkyXy6dcrKyfuJXSZtBtlRqAIldWuTfsAqC3J0btuViBltEQGvDRrBVMS0V/WlSYT0Uz
    fuDrs/ED32pn9lV9uPSmcMtRejQ+n6ey4L721MHDT0hmtYGt2061ubEcEi6QXM5/it3DPx
    kVbOV3iEIb39Ju3ZogY3+uR/U2CWhS1PFQLL65XKZcpw3cvKe9GhEutuU6CdHCq0+UpLoi
    10AuJIxmrelMhopTcFFxUmsJ18gICkdxEXSUjWI4Fh6YtSX5AI6iG5SMV6fA
X-ME-Proxy: <xmx:j0ITa8T3HYDpE_X1aSngJ5hnLlyUivh_TQXFGM_yktFpmaVA48jjRg>
    <xmx:j0ITa5dYh2MXGaFiH6ZmJYTRva4lZ1W6XIUVViXZeXR6tMxPpbs2xw>
    <xmx:j0ITa1fo5Pnh4jfAkXQSyPsC298zn1xPkZpwnHlpsruWpk5eb49dkw>
    <xmx:j0ITa71at6i_OYbkBW1Y85E97eOT2n5WwoFvTLcIVJ0m__q2Za5Z6g>
    <xmx:kEITa2N0V--9Eut2rSMecp0GcQuT6PbvWxSFLakY7IX-FJtcrKImBCVB>
Feedback-ID: i7f494978:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 17:45:33 -0500 (EST)
From: Ihor Matushchak <ihor.matushchak@foobox.net>
To: laurent.pinchart@ideasonboard.com,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	Ihor Matushchak <ihor.matushchak@foobox.net>
Subject: [PATCH] media: nxp: imx8-isi: avoid duplicate media device on rebind
Date: Fri,  4 Dec 2026 23:45:02 +0100
Message-ID: <20261204224502.16170-1-ihor.matushchak@foobox.net>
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

The async notifier completes every time when a remote subdev is unbound and
bound back. Skip media device registration if it's already registered to
avoid creating an additional /dev/media* node on each rebind.

Signed-off-by: Ihor Matushchak <ihor.matushchak@foobox.net>
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
index 2005584a1215..7c22413b1be7 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
@@ -90,6 +90,9 @@ static int mxc_isi_async_notifier_complete(struct v4l2_async_notifier *notifier)
 		return ret;
 	}
 
+	if (media_devnode_is_registered(isi->media_dev.devnode))
+		return 0;
+
 	return media_device_register(&isi->media_dev);
 }
 
-- 
2.53.0

