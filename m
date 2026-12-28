Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798462300;
	b=rk1hzL1tOKPRMhS2EmdR4DN+2NkvoQxllQKH45dhMq5Se3Vu2uxgO7tT2jHQkz7/Q8kR
	 KiDUMrLTM0MnQRn/5UU57qfeSQffWsolYxCMtthIEiMoQcDcRslYEOunwZZfYRreiKwHH
	 yHXO8uJpaW7XGlB+2Ir+GOP9IOWnurg1TASSfYxiZwteDWLj9gFpJTMkgpDnvs4MjTMVN
	 Qq6aPZalhzV55KY/0j49ajvkdiW7pPEgnjeoA0xFA+4uhiKVzhEVgFXOH8K3B6OXgKoMX
	 kmOievL43kseL5VhQGuhe1H9KclyCYaDbdtqS/+R8z0c5VVyxVzKKBAchQR6tFmTRFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=UlM1VoKxm2gTuOvoZ7xfH4ppFsGcwEMr9Z/ZgvGgBls=;
	b=SifiLLkGFULzLi6R5BBJCT+K3dKMiFaZetyQYwtz254aAg8HzFX+JSXu0nFfJCUppkqb
	 XXjVILpFZRsHfTPbBhXUtdAnSVdE+sdRjdJ1q9GwUA4npAHByX4dj9fJAy2VwDR0RC5p0
	 Vowg/QgAieexZPLcgoklmxKkYnA0IRZPvsgc/Qxbk+P17fLTVoI6XHPgqEjL/WMQjIoLH
	 leX/YSDXFquR+lvjatFCv252lWZn3f2jPaG5PmYXfzlyszuVaALZ989nVCc1lZ3yst2el
	 ox/VE1Qbbcnw4iXthS9E/sfQ830vDovUNBkISOxeS5WgWD4dYMO0HBDiPZkR6SpHz7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghp40zN8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.66
Received: from mail-lr2-f2.google.com (mail-lr2-f2.google.com [74.125.230.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E710606A683
	for <imx@lists.linux.dev>; Mon, 28 Dec 2026 12:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E710606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghp40zN8
Received: by mail-lr2-f2.google.com with SMTP id 38308e7fff4ca-3b01baa85f2so37284131fa.1
        for <imx@lists.linux.dev>; Mon, 28 Dec 2026 04:51:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798462297; cv=none;
        d=google.com; s=arc-20260327;
        b=mzozZKwWEYdaFBhydztCFZB5GjrPnLJ2Z1RmjCjxJtzVGbdLLSQdc+Ks8pkXxXSkRe
         rijODmhQ3+aa32dvJs07+G3EIFu6MnRg6xaF1odsjqI7HpshA5Lwc+ShsUS5jlbnBGcB
         zQwTGuamt0C8ft4syVRjk9HoyFDE1E1KLj86cOM91lUrG9nx99gbSwAUAF0MAbZJbGyG
         0AtDkch734oaN0XrkurA+x+GwpUo5Gmm4kEcRRrgsyK5yhCfqbXTRgCr4uVZFWaTqEYZ
         pDkAVRcU3AWLEjkMtDEG1XSRItMXvgOTn5kMIgsEKWk0SxRYkHiY0NJltkG8mdTB3jKb
         4vSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=UlM1VoKxm2gTuOvoZ7xfH4ppFsGcwEMr9Z/ZgvGgBls=;
        fh=Opurm4ckXJb9nnzFtzToznQhe8sH/gvgJBovITOx8fQ=;
        b=h20owa3DIIZnqoOiT2dDigbs1QiUOSNXIyD+G0sr8l/XBXVabv/8hYoyTw7448S8zI
         DcAlCxU7PMUn+L484eCYOjnPGXk8iSvYfvM2uy0BP8Hu+iRnl2fx9+fItoYsCKHbycGm
         s/hVRAZ+TiQh71Hjo/8Av8rW6jtLoUM8natid63seJeT54uZaAW6ugudZhGt+d8n84+k
         rTtbQ8BicvQGVUy7xeNOo2QPoVIY7NtZvbw/Cv0qWWVkS6wqiRXYM3xnRLsUUAOiPzoE
         OiAVWvs7hFrR04kEifUQ2HuexELxaMcOaQ4fxZ0YUzkSf8DFXGRoWeZjGVVbL+6bg2Nm
         qjrw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462297; x=1799067097; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UlM1VoKxm2gTuOvoZ7xfH4ppFsGcwEMr9Z/ZgvGgBls=;
        b=ghp40zN84T0ZHYijN3qqWE3w84e6QZhe7oNxhXTdl4Xpd9D1Wmm8y+kpyVPa/8y84t
         SYtdAdMky9ylxGCFT3zBmybWc6dvko3Gte+PU5U9WxbHXuOt0RB3t9RhW9IKDlvvGVcU
         nnPf3/vl/TOnlTH+nlEM6cClV+KauYEeZqQCIu6PrlcQBHqb61ciq6rP6SXaapCX1XgZ
         7EHnrIv6k3mdh8+BsTuqFCMOFkK+GRfRobmz3KTpTRw+KjpVRhwQ1fGKDrNgkUJ8RkOE
         97/sTSOaIXXNF1IHXTUHgY3pMEPeLYlQlNeqvsgDl8fk2o+YhqF/lXv0ODvP4SJqcl4Y
         /sOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462297; x=1799067097;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UlM1VoKxm2gTuOvoZ7xfH4ppFsGcwEMr9Z/ZgvGgBls=;
        b=ihjamFR7tqW3mHu5GKNvI0IjPLXtkLm8IKK1juT4zwjhUC/0etNGoAwYwbN+f3ufc6
         x3ZiGFTYFwmQhXSEWnIm9ipzWJLE9SPs3/QGAjws5LI5ntar2D623GUiqo/8DLjww8Sl
         NA8LpmYz820w71XKctHJQJ/zyTGU+8uN92RszlXuMNBTKeTX65o01eu4kQIB6R5WPS4/
         mln5uYDFcTtEJB1T/pQ/Os0GSJcu9vRGKF6bye8wBq4E05tTPl8gPblx/A4dXOyVMMAH
         hh3vbP4ucDGdxQLuEGvuUsVKtW25Rh1gKNTYYsQoma1PXbVQO3iJfXEzhGxjsvBY8YaC
         G17Q==
X-Forwarded-Encrypted: i=1; AL+hErHUWS/nQgYI5ESc5TZd+nj1nxqGpVeAiP7CiP524uEnP4wQYZOt/7YJW1CYzX5GW3bEIBI=@lists.linux.dev
X-Gm-Message-State: AB4q+uGvdzxFzJhCyh31zH9+IIYA9hwsDbxGzJn7Gi5aMIFnGMiwtKKZ
	JdIYmqrEqYrCu7xHJKazg53FGJTKSjrVFRzL0P8ILBmMZHBx5yN81SE+W/GYzbFVhCr6GwEOf4Q
	Nv5wuslXRqpG0cYsYgYVF75mgMv9TpJY=
X-Gm-Gg: AZFdTZcuAFkWWxRa1wTpsRwW4cCZe570/DRVKpJ09Xmyi+9jGl1QaVpcqvjvV8dyueK
	jkSUW58yVIfbmx7B7TYW8NEJ/Q9FvInNTaTr2W+SJI6oX0gSHoEnLhbKatelalCb7boSuPizndZ
	j1nbLCtDgLRoLYpwSlqeV+3Di7ZboMKUhcc5E5pnDBtL6mo5MudFqpoh6wIWF8bCCXJ7xIT8Yz2
	elc/hOQ+nYVdcV6DNgVxKPHtUd932PoVkrGjMQknzqgfIpStUchVcAw+5/pOus3ueFgr88f+eRt
	ysbYMcILNi/zOjuEFUyQPrk12xKz9Wyfkv0m9/BWYzzff0bMbwMAHkf3CtFu65vITcUCTqToQ4v
	i3rIv2l707XCi8TfxeBz5nkS6zrUGIMjkIwhhjZNKtmS9xnxqByEs5Et9mtyB+Ib67JjGAalm8u
	MQKHK0O8Bw4G2NWg==
X-Received: by 2002:a05:6512:3b08:b0:5c5:76b7:da0c with SMTP id
 2adb3069b0e04-5c5a3d2c499mr4055169e87.47.1798462297371; Mon, 28 Dec 2026
 04:51:37 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 04:51:37 -0800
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
Date: Mon, 28 Dec 2026 04:51:37 -0800
X-Gm-Features: Aa3M54rYHe8PPWyOOPG6uPnH89cxz1saReg9Me5uT6u8Y6Q8GRYTHJv6VBvbdaU
Message-ID: <CAKoTxXN0ms7V5uR1ML8WhAOfX=L2Cz-N8s46pSKa5-pGEnKeZQ@mail.gmail.com>
Subject: [PATCH] drm/lcdif: use clipped framebuffer address
To: Marek Vasut <marex@denx.de>, Stefan Agner <stefan@agner.ch>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, imx@lists.linux.dev, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Use drm_fb_dma_get_gem_clipped_addr() for the initial and subsequent
framebuffer addresses so the address matches the source rectangle clipped
by drm_atomic_helper_check_plane_state().

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/mxsfb/lcdif_kms.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_kms.c
b/drivers/gpu/drm/mxsfb/lcdif_kms.c
index c67f58a408d0..b43049f1697a 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_kms.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_kms.c
@@ -555,7 +555,7 @@ static void lcdif_crtc_atomic_enable(struct drm_crtc *crtc,
 	lcdif_crtc_mode_set_nofb(new_cstate, new_pstate);

 	/* Write cur_buf as well to avoid an initial corrupt frame */
-	paddr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
+	paddr = drm_fb_dma_get_gem_clipped_addr(new_pstate->fb, new_pstate, 0);
 	if (paddr) {
 		writel(lower_32_bits(paddr),
 		       lcdif->base + LCDC_V8_CTRLDESCL_LOW0_4);
@@ -697,7 +697,7 @@ static void
lcdif_plane_primary_atomic_update(struct drm_plane *plane,
 									    plane);
 	dma_addr_t paddr;

-	paddr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
+	paddr = drm_fb_dma_get_gem_clipped_addr(new_pstate->fb, new_pstate, 0);
 	if (paddr) {
 		writel(lower_32_bits(paddr),
 		       lcdif->base + LCDC_V8_CTRLDESCL_LOW0_4);
-- 
2.98.0
