Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798461725;
	b=CL26gflSRE+eydkyt9+aWMVC+tmAjb0y+JvmhwMAObhRO+b39AjXEpVyGzjqSLm0ww8L
	 djD381gTYPrjtpv9Sa/Mb8mh1MKEU1gYuZURtxB0hgj4g1oV6xjnAkDoaK1moT4x2sVxE
	 3IGKrVcOM+edMfEtXkkGh5rfK7S665a8pJTl03GEAdwrZ+B+PYBDF0jWyAeisN7rU1Tjg
	 VK/tUHk4RG+Q69QW4+sMFQKw5rqQBwcxiI2IMNfVmSAiUcKKc+kodGvflcVCLowgN9PRk
	 xhHV9o96NLbEVMofz0714sWId1FYFa74l8ifu4vOmygq99pNRiRZx0fbEfZmQrUg5EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=eef4i340wJyUs6DxTuq8YtjbIB3HGdLUPRmF0RrXsO4=;
	b=Gi/idD+TmKuy1WVrpvGRVoTOG4rwtB/iFCVhWMj0iCb93H6WIatX0yRyXLDZj4e6AY8N
	 fcaY8zLZTnF/4XsQSfiv6k/sHwJZZ+fFe1HQciBiV5yKO2fVJEFth7Q2QCsuGA2AyhXEJ
	 cl9fV9GYqxXBnLp4LwBqtMjGjVf1HVP4W+FFi7m7zX/xEnlbWSpEUQRjCpLiohnlXsZ5B
	 8oS+1ZKBDX3VbVmYQz5hgjxxrIf0XVQOhKq36E8brWmEz2njxqu5SvvzfiUi/IzGfHkHj
	 3m/8XMkJVRx93sfSezj8k8nlHCo4tdeMTHBjNBk4npEcndeIjYR9OEw4kF0owcqrDCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zieNDmtl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.67
Received: from mail-lf1-f67.google.com (mail-lf1-f67.google.com [209.85.167.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9507C606A31F
	for <imx@lists.linux.dev>; Mon, 28 Dec 2026 12:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9507C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zieNDmtl
Received: by mail-lf1-f67.google.com with SMTP id 2adb3069b0e04-5c74124660bso344311e87.0
        for <imx@lists.linux.dev>; Mon, 28 Dec 2026 04:42:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798461723; cv=none;
        d=google.com; s=arc-20260327;
        b=fLJz+ZoVfBMDfymOmtIhX7l7HWYE+8wxn8JjcP9nGEoN6AMfODYQ/HKPbOmZwrVlnB
         870YsjHY4A7bGMGvsT9f8LQSeRxyRbep09dzydkudFkETqN+Xpro7qE1AFSRHEkM9+he
         4anMcPqWnTP0px9pU1in9oXkBUCV37HJYOjLIq8xpEsmaU4Xp8xfSw/1FGpcMBOTbtnu
         hlsnNOC3Sbe7m3qE0rQfsG91kQbvFvEWhhUvFwSV5QPcO54SfF3hNfy0fqKi4WHf3p75
         4whmnkTzZDEVzX8ZoIXlZzlVG4l88BBKzAff32iJwRqMlZsJDQCX6xs4VTLvjUSpKmEj
         4ApA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=eef4i340wJyUs6DxTuq8YtjbIB3HGdLUPRmF0RrXsO4=;
        fh=bFgMFhcsvG4gCscztE7+VpVv0xHWYJ2p586v0oSLtYg=;
        b=kXEOEq1D21C7WXhN8SJ3+SJpwp1/hvg1QAUXT2iNho+a03UiSAD1qwdG0mLZ9/n4Gl
         wq+jyVJU27Myfwe8mt5eVCEhqQ6RcWA8lBUO29c2Mj40mwLo+qN87/lqK7O6qNTV0OP6
         u+Q5IdFGL8zJhqR4WKeGKYBeL+kXY5YuE4QgvDFYVmrUqWt3osnUe51vorRQ2Xi+RUv/
         olIKMngfmzsPBu/rvwRdFdj7KA49OyP0+l6iXFKmm5RxA3JnnC4Cwf7A2GE/UgKhRTcB
         DkyiND9ZpbNfHRNVWg9iih4s/CmsmxHLXvFjkJn4IEaEcUGkyVxz5E6XswKaF5zKL6up
         KljA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798461723; x=1799066523; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eef4i340wJyUs6DxTuq8YtjbIB3HGdLUPRmF0RrXsO4=;
        b=zieNDmtl73idE9H45VjQSsaEozK15/rxClCAH4zkzL2Jwxm6q+qyBoEWNfDX0pR41Z
         zgy6rmZ3Hd31XJK+lCkdtG/s7FO4nF+hueEnj7Ys8FgJNjlNQeDJvQEi7doZROzAeqRh
         nZmo2TKMb01znVB0PEWfU0tNtWAmfmwiSy2a6CNeibYikzCCiChv8+cpS7bBg8eh3yA/
         FWJdC5OwicVM+MQCg4Y2hdAco/8ZHlIi7wmd0PkLA0iDmFKoqY5Q7Jc5CYtWAgUM+kxl
         iIBwe9EW3EPV7ijn8r2vSb6c5EjHjI51Q1SMnceeNBQ4lv9v2KAATWespoLJUUKYGYNr
         mcGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461723; x=1799066523;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eef4i340wJyUs6DxTuq8YtjbIB3HGdLUPRmF0RrXsO4=;
        b=CjXclVNE1GtddcOKh6CTdlAM7uir7+lzL2fgOv8YgHZkvXumHu6yapzSj2ZpoYdr2J
         OO/wVmY50NNvAg9N4fm3DZHEZUkwxXqNBYPpCJNrR1GSjE7i2cA+eSc5BKQWBKxC55th
         GzMgJYTGKenx0fjvrwxMlYdIV/1cPZXLLt5t0twms8gcp756qqr1cJ+C7QygRpjXBNQ0
         DoLYxZeMLWJ8JqEBLpQ4v38SyFdOHIxLBJisR5NzOVqF9IOf9t9VcVzrXhxTCjTMOrU5
         yB1B9AgVHqt+33ttgZEkUMXJijeX0g8/L1oUvv/O67aqf2R6F047utAonrmNhqdH7/z0
         jwbQ==
X-Forwarded-Encrypted: i=1; AL+hErHM+ZirPUv2XYvZA0PLkjtNJKrqIkrvXuOBsCJT9znFl+XLtOvl+enpAMyfpMgcKkqUx5Q=@lists.linux.dev
X-Gm-Message-State: AB4q+uGIr6ikAWT1a8DHbSxhXLqQ4vZuXcnPL/cAlrGE37c9Cdio/Szq
	VFJjHGtteBlr3fNm5TeDqwNpOmub7wUy3yxNXTzZqGKfNcOjNZX0WB/ooQxxUn4UwmoJyh8Vmso
	wZDAn7Vsq/rgG0AQViI6l4n3jStRx7Ts=
X-Gm-Gg: AZFdTZcbmV5lTTelRCCiczAIXMWqASfUz3K0O3D4iB6kWb9ZDyqrpm0ZBsQC73XESAY
	ie9ld+CzEHKYdgPWigdK7yoNJj+enIpDIfbg4B8m54GX6PJudfMij6HFFzNfCpbv0i+idd8Wcqe
	FAfCVPYgCAL2dEKE1iOG2O5Vf+0AKv3ovTpBj5QyiNZjs3boP5bJHYKBtxbVchMhTTeSkPjOeCZ
	dyZyRJDe0adgVu6NzSsqjB2kaKbKaFOGA+NcP0/8S/K2JNB4meYIeiJm/d2+YeJRnHwB5okjtf+
	M47VENjv7Q1hOyg1EpIit++FAitmo9X6ilUczclQhoKTFqiqPQWMuyKa1kp9h6xgkaD4v5lCdpW
	g2a3hlRC08eXWyQigwxlmbi91XU0vglfw8VFNclNHZ/imAk+5UNueWFIvSEN7h7UWGItz4mgwzy
	z8jPwTV821jCBnww==
X-Received: by 2002:a05:6512:1106:b0:5c5:9f56:dd99 with SMTP id
 2adb3069b0e04-5c59f56de8cmr4516603e87.3.1798461722727; Mon, 28 Dec 2026
 04:42:02 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 04:42:01 -0800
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
Date: Mon, 28 Dec 2026 04:42:01 -0800
X-Gm-Features: Aa3M54rfOO8SBj6kEgqU30bRxKTd9Saei0bEEjil1E4zOB-fQQnQTtYYi4oko1Y
Message-ID: <CAKoTxXMOZPVn=-gfwvQ8Qh9eTG=1F0yrXmUmqBWkW6qFG91QYA@mail.gmail.com>
Subject: [PATCH] drm/imx/dc: use clipped framebuffer address
To: Liu Ying <victor.liu@nxp.com>, Frank Li <Frank.Li@nxp.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

dc_plane_atomic_check() calls drm_atomic_helper_check_plane_state(), and
the update path already uses the clipped source width and height.  The
framebuffer address is still calculated from the unclipped source
position, so the alignment check and the programmed base address do not
match the visible rectangle.

Use drm_fb_dma_get_gem_clipped_addr() in both places.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/imx/dc/dc-plane.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/imx/dc/dc-plane.c
b/drivers/gpu/drm/imx/dc/dc-plane.c
index 62dd0576fadc..35eb5039f5ac 100644
--- a/drivers/gpu/drm/imx/dc/dc-plane.c
+++ b/drivers/gpu/drm/imx/dc/dc-plane.c
@@ -65,7 +65,7 @@ static int
dc_plane_check_max_source_resolution(struct drm_plane_state *state)
 static int dc_plane_check_fb(struct drm_plane_state *state)
 {
 	struct drm_framebuffer *fb = state->fb;
-	dma_addr_t baseaddr = drm_fb_dma_get_gem_addr(fb, state, 0);
+	dma_addr_t baseaddr = drm_fb_dma_get_gem_clipped_addr(fb, state, 0);

 	/* base address alignment */
 	if (baseaddr & 0x3) {
@@ -146,7 +146,7 @@ dc_plane_atomic_update(struct drm_plane *plane,
struct drm_atomic_commit *state)
 	src_w = drm_rect_width(&new_state->src) >> 16;
 	src_h = drm_rect_height(&new_state->src) >> 16;

-	baseaddr = drm_fb_dma_get_gem_addr(fb, new_state, 0);
+	baseaddr = drm_fb_dma_get_gem_clipped_addr(fb, new_state, 0);

 	fu_ops = dc_fu_get_ops(dplane->fu);

-- 
2.98.0
