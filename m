Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798461922;
	b=o662fIRxVfP9zxYATHPOT6XWFuugj643/nPGjezhTNoDw6xjb7iNDf6hJ8/9CD+HltUb
	 uWVN5VrfifVDJZE1Zp8VGbM2MgTrkDSgQPCtP5eE0X4d6KlodTj+xBYXX9Ca/JGBFfjVw
	 lU8uw8lkcIns4z0HJuDGj9ERPT29EaZe4JBBaVsuda9vERVs5IzKogUU9yYS/h9lX4YPm
	 176AL0SjX0n6QXoc2oztkBv5TNDd/mXQ7p2mK4fGpvFLtsFxF6f3bl01STbcuTfQW+gZh
	 nCRC5zEM+KpGJmgIZ5c/ZdC/dmDq7WViPlD6wM1kjnQSiZbzBq7Th45j3kFBYSkoC8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=6SE8BO0qRh63yWDKU51glI2ctDvWb5v9CBoJJySs0KQ=;
	b=Zt8OikyBAEqkvbHH8BM2Xd4Rb8E58AsW9kGNKHgCfvzMyN07tIpyTY6lSolV8UPMuf9W
	 GCvdG9FSHgQzjlk4eVIEO5OCXYBJ5dlnf/rMIDhX2VPRNDIIEfWfZM15yBq639+Tc42wq
	 SchRLB+BuIa2Cu82KLE8w3jGm1V5wpeUCAprPGHyrm2uGXt5tErNuR6RdVh1BV7jGbpkt
	 eREbfcdbMERKsDsYuXCs3Ex1/qbtSKKbvEWHjVbkyoLky6GaGX2za6wPRBnxrsMbCreRg
	 CIbxBmDxJkZkhf6Vo7ItjFMUK2Hsx+ip34pyHXrpM8eXXxnB8ELpxHG8SaJF+JsJ0SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7CoOLrW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.70
Received: from mail-lr2-f6.google.com (mail-lr2-f6.google.com [74.125.230.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8801B606A682
	for <imx@lists.linux.dev>; Mon, 28 Dec 2026 12:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8801B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7CoOLrW
Received: by mail-lr2-f6.google.com with SMTP id 38308e7fff4ca-3c2b628d437so32416061fa.0
        for <imx@lists.linux.dev>; Mon, 28 Dec 2026 04:45:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798461920; cv=none;
        d=google.com; s=arc-20260327;
        b=eQaFII0GzSrPTZCU+eXu3AysAr9O/Tbjgw7QHUFmhYvgZAyMoZ41SonBNN0/FTvHab
         QsIat6zelLnkfPcGjW3ADaWNwL1cfjZM5EQyOfwHbBlziwGeHNURw9uPS8e3LTr2PDTn
         J9s6g3WVFoHhdCxf7Zsjd/fa7ieGJs/JyUYlph4014/aGjbjA+b0t11mUPrLw4NucxfZ
         I+nVmTsQ6XJfc21v/8vGo+ctTRtwZPfPJmdGVS5umCvoh61w9Ipzb9feur/LrHkn+zw0
         +3+g2UdGNg7ycvhnDdJnCWNJQWW6E0jS9DS54hb1BZ3Ijunh+Yb3M7QrXRmz6MzHE3u6
         ndKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=6SE8BO0qRh63yWDKU51glI2ctDvWb5v9CBoJJySs0KQ=;
        fh=zPhDsT1W0wcmR23Wo29AqLcZSO489jMnFOZe4x7ndCk=;
        b=i9v4WXLwLqv+T1cuYUQv+N8fZQGZovMsUo4Dmls+QNfnZpjnpjUZewDXivvjMtCKTF
         S640eDG9/idJWBTvxYDTnsUdHShvbAqsWxkWw4EBkA3dQEUkQXo58pvlHKcQhrJ4W6Yy
         PxvBvbSNK4LnW+7ktTpoSk1AFnvSZXxCp1yT0gI9a7OhIYhUsWUo6DxvsLJmoIJCxsa2
         +hrg8iQYV6nkfeK7gujZ7QxUMx6+91iAK/FeH2tgXSSOFU9t3mv1+TnvwX1lQ/jH2UM/
         Ok8yKzkNJyo5kFQmnrJfd6Yj1NpHf21JYoQ8De2VUl5Ej6GXF5hpMdaF8+4b1pGCmwx6
         bvKA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798461920; x=1799066720; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6SE8BO0qRh63yWDKU51glI2ctDvWb5v9CBoJJySs0KQ=;
        b=v7CoOLrWm+rwZJRpLJ/FroBJRMjXm0GWuDJhgQNPnFOw7OWz+qTc2jB+N/M44EiBEF
         +GUfhNVYP//+tlR3eU3TMZ4n9phMqLCmGyluavvf/3wMH7oo5gk5C/cXf+5YngzXmuKQ
         pnU92ocefBwsd1QpToEpPvhkaNNlhSp2vED/jsrxyllKz/shmMyJpIyXhFu+Eu6Z3yJj
         og0IW66YMj2Wv2tkvpUFO6zLtvrA/hV+jZ9AvFsY5vF2QIrvuAvwpXYI7puCWjoBVnfm
         l7rI37AdkIHWV03s8H89zYen/7kupCcxPZwJYfEsuAhBtJrzPtX3nW3039Bxm3HzEjH7
         +y+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461920; x=1799066720;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6SE8BO0qRh63yWDKU51glI2ctDvWb5v9CBoJJySs0KQ=;
        b=asW2hOt/VmB7Jg/S6c79XWwSzzZUN6ulfWPzrhKKZ4s9EB4jhECL3+g/g6ginVHd52
         0TwdedYX0eBBH1GZub8YaRU2eY9wkly0L/LLkjQp8Wo3RVygdkiJ0Z6m+t69aK3zOogy
         PK3QEBadFOAeSpzvvuRmee9agwBjcw/FZmmaTVQ6JHgt/xfxlXHvz9sklQ874aidWa0M
         VQIJ/On8njFz8ln6y2jHsWdlh55sbZJlqXUls2yDN3NkwpEDKsMJLRLd9hqxQWceARF1
         0CB5KiOPqUk6y+XFuQ3Rl1dk5m8axF2xGuqvBX2gIEvuZZ2aPBcJhGgIF3yGBm9swuDi
         RoqA==
X-Forwarded-Encrypted: i=1; AL+hErGnIk5LUeevn+nv5hgT0Sy6CMP0fDaqhikXFT+irLT43UOg8zZXEfEaX4BRWeT6TRbHmNo=@lists.linux.dev
X-Gm-Message-State: AB4q+uFK4vOqKNBGYQCxG+OCdTGy1JvR1q7bbPqHt7KZGkQENmgc17MJ
	MQqfdsE0FZY+2uk1bON8RCsOlUnzTQ6MM0Aj4UIf80U0e+deeXcgMsXuJNWxwUj5VsLVk7ttBXF
	sXZlseWVXYjr5VFxU3T/AzbfdzC/imC0=
X-Gm-Gg: AZFdTZcxqc4UwGqTCiITJ4VNcDLLchIEzBU7YcnG+Iy7qhZtLMbA8zAEMTe0h2bC/7D
	YcAL7d3Um9ppKav+i/dIv6GJaT9hssIajemkcwet6uecK4oqXn6gI6igl/X8lZRP0SO3bM/Doq3
	7N1QeCm1SUnLx5dty5bLHuI68fg0hQdcsR/R0I0DjahS6EE4GB1pUJuUDGMWfvyjXqE0HeDQ5Ak
	/8z0wTDWKZFsv0zcxkVPE4JsiML62t1h55GHsJDePNmAoekt4U1mS7Yik9mAflK7BoK2nuvx+Ad
	a6wD6skrCLQJUQx7xs5hPpcVMfxhUoQecAcb1EVhtqDn6uTzNOqnS1Ljiqcl6SJT/rnGrEBIqhA
	MVUcPZ9cz9I+jcLfu6uIWRc7PSaH9NzzYXAy8gW4iQiEju/5mLwkfdWKdvqtl8bPMDjBXtGeCLI
	bYaDCiu9+SaBozLA==
X-Received: by 2002:a05:6512:3c95:b0:5c5:cf8a:b0f3 with SMTP id
 2adb3069b0e04-5c5cf8ab3d2mr3040049e87.14.1798461919413; Mon, 28 Dec 2026
 04:45:19 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 04:45:18 -0800
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 04:45:18 -0800
X-Gm-Features: Aa3M54o-ga_6tnQIMdvMcMvsZ4Cp3sjPUKUHDeHN9muVJoz_NABec4iKqYDuXLo
Message-ID: <CAKoTxXOkhDHZgTfMztvfJcKLcTLKRoMmpPOKeWThp79WXTg+Yg@mail.gmail.com>
Subject: [PATCH] drm/imx/lcdc: use clipped framebuffer address
To: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>
Cc: Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The plane check calls drm_atomic_helper_check_plane_state(), which clips
the source rectangle when the requested plane extends outside the CRTC.
The update path still uses the unclipped framebuffer address, so scanout
starts from the wrong pixels in that case.

Switch to drm_fb_dma_get_gem_clipped_addr().

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/imx/lcdc/imx-lcdc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/imx/lcdc/imx-lcdc.c
b/drivers/gpu/drm/imx/lcdc/imx-lcdc.c
index 30469f98acd1..1edb77bed8c9 100644
--- a/drivers/gpu/drm/imx/lcdc/imx-lcdc.c
+++ b/drivers/gpu/drm/imx/lcdc/imx-lcdc.c
@@ -151,7 +151,7 @@ static void imx_lcdc_update_hw_registers(struct
drm_crtc *crtc,
 	u32 framesize;
 	dma_addr_t addr;

-	addr = drm_fb_dma_get_gem_addr(fb, new_state, 0);
+	addr = drm_fb_dma_get_gem_clipped_addr(fb, new_state, 0);
 	/* The LSSAR register specifies the LCD screen start address (SSA). */
 	writel(addr, lcdc->base + IMX21LCDC_LSSAR);

-- 
2.98.0
