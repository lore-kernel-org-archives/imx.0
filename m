Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798463052;
	b=jwfPSzJaVU8vs/B8zklG6z2VIWS4sxtLKGVTo4hCZJk5YkF/k63Lgk6uXGQzgdFiOpTQ
	 ldiMLq8ZiTqL9g1FhLDzux79QPfIgDtzdaKhJP4QgmQUKYLexDKUwCWlnoUokklSmQGMg
	 RiTJN8hxUvxQiUklN+47gHqfipzyi9bYB8+fut/gqFISgmtkbBpBKObjl0sgLe+z3Kt2R
	 z2ZD7TSsG7qXRcIqYYNp4Y3Zja+vYmuI3FQGEtc813s0La+ZCcUa2Z6Uyqc0MT5bDMwao
	 dMOzgOW69ePbvok9wjljUfrf1q7FZT2FZ+53wjcdb8lWrDUoxboYejuw1UhBHF4OlgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=7xYZAN8+Dgp7rPAz1wvMxghyZmCWhYN3+8D0rMiOQJg=;
	b=w1YfmHwLC/glxIqb8kOPbMcCDOfc/cWqJEbaxxLu80Cq5GvP5u3+D1S+BlcIeTBKQa+S
	 Sv/LTqnWZooQNjxsu3ms9WVGop3iZUIIaZiBFcukHknqc7N6Dl+ilYOg2LIwLaRpfkqyZ
	 7M06CJLkXMOv1o66Q1RkDZ0p0BDJYrShLIG26biSmD/aEuJ9kLYlVsS+qf4Yz+fx5cLUy
	 kyKNIdXq1B9/hAwAUCV+8x9etw9REDbfyqSOmSSSNMsUQ7EK90OrsSIvrJtHMb4zlvQ+Y
	 sM2V2CXMpHld4L4n2ixw0gsLlH7EYrom9Dro6U1orPAPZ5nUKNF/HXP45aZkq/89KPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MFCLdvkx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.69
Received: from mail-lr2-f5.google.com (mail-lr2-f5.google.com [74.125.230.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D72606A31F
	for <imx@lists.linux.dev>; Mon, 28 Dec 2026 13:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MFCLdvkx
Received: by mail-lr2-f5.google.com with SMTP id 38308e7fff4ca-3c424a73a45so21558061fa.1
        for <imx@lists.linux.dev>; Mon, 28 Dec 2026 05:04:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798463050; cv=none;
        d=google.com; s=arc-20260327;
        b=D68MudK1YY5Rg4eIP6HzEcEFZf4MkgB+2y6Lncf0+6KwHIQjzi1+uAEqIyJ7KnCb0o
         FfahUQAzN0h9LBcM/lPUX0FM372yYkfoNIbfGpYP1rFABRB9FBu9476FhiqId742NzOM
         tAt1i+dvDFHGBPspC6euzKWYTDE5YKHtYCS0Msf3qSeFVyaWksiaiPB/hYD8SduqcwhC
         E/GWvcQhX3mthxmtVnq3OAwu3ik7mhjfDowcBJNMG2IE6TGq9F12D7rrI/n7H51Cm8fz
         1gmqpQbjZD04e86+64wWewYusgZA7HFovPSf9vwPu1BOsRJDsEiqtLHQBPGi3/8nKevd
         GPEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=7xYZAN8+Dgp7rPAz1wvMxghyZmCWhYN3+8D0rMiOQJg=;
        fh=2ADi9qJQwyFfOFg4q822jsPIJyvu7k1Y37G2+89zCGc=;
        b=W/TdwiPpd1h/liWerWzMazOq0GTKD1vWtuDFlZlCqxsjNMEuGQJVIY9Y+pimq3wF8d
         BQXg/0sFNkcdPjNXdcCQHKtCiexEvZcN6AlNfbT4vSpc9GGhe2BV+p6SOP1J+JhuTtnW
         SM7Okmd6hTGKgvt04GK1lDJlQT0NP5m7uVlynKga6ZuZXco239XnNFfadygaZ3cI4bgk
         Q7Bb0tLoZQxSoznmgp3ToJHSgozucrdZOVPDEV1998MUeYJWkbDUgtOQtpID4P37XS99
         a2/QBH0ysLfhxWCJSSrmrYCguEwYeFi7ygs5KBpNL0AdifRq/CsIEgFkTRbjiVb4FLIi
         uvvQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798463050; x=1799067850; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7xYZAN8+Dgp7rPAz1wvMxghyZmCWhYN3+8D0rMiOQJg=;
        b=MFCLdvkxV4eCzKzkwLXNWjHmafEHeCnTcfcj67mBJdy2VUcOnCQAt7O+gkXq+htR3y
         ETyQRxSFsM+CGLhY48Qx1Ejv//W+/OpYgb8voxg1ZXGA8yIxjcCHudHgkj10ZjiXpPBz
         0a1KBJ3QH+nfsanCpU/AUMfNKcRa/22RyDKhOmbaEUtun/3IngX2UYtkYBWJtxxtrW1s
         ytYZ2JuGCKNP6CXFP8NYA1/ans92x5k0jtle7zUaYvGZLiL417blphBvvQA49ktwzpGK
         WY09erzJqQmW8dFAx7WhEYG1YP7u7uhmqERRBNTRk8oyTvPCLtmt5IWzICnIGp/FzBGK
         N1pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463050; x=1799067850;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7xYZAN8+Dgp7rPAz1wvMxghyZmCWhYN3+8D0rMiOQJg=;
        b=UhTw6nUQifUHOPb4Xx8C9iQxFHzCOg+nVyuhebynczo4G8UBM9MX6Gdb+zubGo0Gxo
         D5COf6nAIKjy30MIFeaCsB4m3XWPb2k4xLQpBRtLMDXF8pqOgNfu0/H6IVAlPtRqP/mZ
         z/WLlRwRSbnBpN8xowpZ1yXiNjLNjziTYNu+7c2Q49D+1MvEyNLaFAiSGp5fxtNqOHk3
         IxT52MGBKnyyDe13CTZhcbi+6Hb22btQUAgV10cGeKJdkTUYX5KlQgjZ+vLOmwFaRO6c
         XDDDCT8lt9fAxpQSpz6RDuW0DMdzcjoAVAvXb8ZWuyCewtWwzhIKmcMFROFi7B0w5IrA
         268w==
X-Forwarded-Encrypted: i=1; AL+hErFon8M+lF7LZClhuLbS6rLY8Uf5XutD7YxYbKrcUVbgIIqe+uNv1Yk3a9fNrm6FwXXfV0s=@lists.linux.dev
X-Gm-Message-State: AB4q+uEowGM/ik4Aap+GkCfVkNh0Z8/QfY7uaE5VkEHfeduWi+SyaCOL
	VjVLYbBHTRRIPOUU2LYG3mHIrTGFjoQIjvALlEn6LFrGEQW4pXWFbo7XVMrDxd2TlBEILJVbyfl
	sXGxoj2NW5GNxrHegw4fJghVPKAP61BQ=
X-Gm-Gg: AZFdTZcqDy5au/BCDO3Yrymkuw1lWU5Wjnv6D4A2q0f03TzAV18yRVvdk3OAKc58vI5
	EoYeRtOI072zqmqfvyXp8qdVh0qarxE06psDrILRg+eRbWqv8TJ+gcDa+M+cFscBnl2z1GZky7m
	8xk7rWpkAawzCgmzGjmagk3HuqFkO+DyJ7FF/SRdtMma/C8dhjCz9wPfRZpcrl7RojmobMjQ9q1
	DRV9VQN0HXhmHrNdTi3AdLehVKDObROk6haXeyHdJkzjUjOhBwu+KRlMH8FgUGmA/dPA+ElFIFb
	vh2v1NaCeACk59ba+v0fkRn5W2fGxgRmshn6YhC2KnKX5qHFdWO3SdwmCC8sJmH8LfIs46wKBys
	uh1tHfqE4il2dKLGKq5Eqg7qhHaz4BEWjXPKJ6/2D1lbt7VNaXrXJbl5eljSjvP/B4pOwGtapSb
	XqFAJI0Lvr9wmmzkjRcre/HcDrzzzWTLWrTWg=
X-Received: by 2002:a05:6512:10d1:b0:5c1:7da5:7171 with SMTP id
 2adb3069b0e04-5c5a40135b5mr5113080e87.56.1798463049373; Mon, 28 Dec 2026
 05:04:09 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 05:04:07 -0800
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
Date: Mon, 28 Dec 2026 05:04:07 -0800
X-Gm-Features: Aa3M54pcHb4-V6rttI9ApcBQbZUFJ8ORbWlL06S4FCbjvDab3nIyPIablqXFe34
Message-ID: <CAKoTxXOsAVPh6jnQ47y80PZJzS4-PxOos+NWfPuzf-OFsfSHPw@mail.gmail.com>
Subject: [PATCH] drm/mxsfb: use clipped framebuffer address
To: Marek Vasut <marex@denx.de>, Stefan Agner <stefan@agner.ch>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, imx@lists.linux.dev, 
	dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Use drm_fb_dma_get_gem_clipped_addr() for the primary and overlay planes,
so scanout starts at the clipped source rectangle when the requested
plane extends beyond the CRTC.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/mxsfb/mxsfb_kms.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/mxsfb_kms.c
b/drivers/gpu/drm/mxsfb/mxsfb_kms.c
index bbc2a2df9f16..166d873419ec 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_kms.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_kms.c
@@ -401,7 +401,7 @@ static void mxsfb_crtc_atomic_enable(struct drm_crtc *crtc,
 	mxsfb_crtc_mode_set_nofb(mxsfb, bridge_state, bus_format);

 	/* Write cur_buf as well to avoid an initial corrupt frame */
-	dma_addr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
+	dma_addr = drm_fb_dma_get_gem_clipped_addr(new_pstate->fb, new_pstate, 0);
 	if (dma_addr) {
 		writel(dma_addr, mxsfb->base + mxsfb->devdata->cur_buf);
 		writel(dma_addr, mxsfb->base + mxsfb->devdata->next_buf);
@@ -556,7 +556,7 @@ static void
mxsfb_plane_primary_atomic_update(struct drm_plane *plane,
 									    plane);
 	dma_addr_t dma_addr;

-	dma_addr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
+	dma_addr = drm_fb_dma_get_gem_clipped_addr(new_pstate->fb, new_pstate, 0);
 	if (dma_addr)
 		writel(dma_addr, mxsfb->base + mxsfb->devdata->next_buf);
 }
@@ -572,7 +572,7 @@ static void
mxsfb_plane_overlay_atomic_update(struct drm_plane *plane,
 	dma_addr_t dma_addr;
 	u32 ctrl;

-	dma_addr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
+	dma_addr = drm_fb_dma_get_gem_clipped_addr(new_pstate->fb, new_pstate, 0);
 	if (!dma_addr) {
 		writel(0, mxsfb->base + LCDC_AS_CTRL);
 		return;
-- 
2.98.0
