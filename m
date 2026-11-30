Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027932;
	b=fhulF/qGSIKD4qZwH9GOijDqEYh7hsuWtJzVmzI1W67rBO+JoqGCrpeT7IY1B53FQwjy
	 BBTnWAgdkVQuegf6MFIop3kVHSKs1dQUcIqWiO0HGImoUg9t+ACnhNGhpqfCHtPdKxQun
	 idXrFPa5RK+1iuFDAKCevvBH//ZzgAex1AAPVbUhnZKrJ57GNq+kJYp39h7BeVqHqLbyJ
	 q0ZaDYkzvTvhaB9L51Mrn7Oo7+1EytcsNQaU7NsyHmEHt3+HLBNMlDN517sqxva40UdP3
	 FzZNvuIYi5lH9xIVEH+vPgawuE4tcy7pFnUv/RGlABcdIWl4MlqbO+hP1Rx7pJd/zDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=M3wmQX6W3ggklxeQaCZJI+Vm2y+X3346jIWkmnUtM7A=;
	b=P0z7RRf6TLEMoBpXWPTt4wwPQBG4s7wYg4ZRK252MhU3gN+dLEBYsWcH+Rfm7R+HYnp7
	 tX9f/VufmNqB7UV2gygPrnwBCharsTjrRGXhkqnHwpuPukuezgVTgNO6CqbtC1FYtr3ch
	 PDLO0GBBbRvrDNzoOSqpRLWsJrUwEkFpZ3Q48X5M6YBY/YQDQz51E+mbJmZ3Nm/879tV0
	 x9PjR1yfh92Z48Gb93IpPczDiDn3pcuu9QTT0Vf6pXrEDT6E0aC6m6obYLggNRmzWd+oy
	 1oUicOuzk/XAIbhE6Ak2zX/kPVWDHAbhylHT3yhphT5yWhi6bl9S/Cz4qcQZfcU6MLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4138A606A327
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 08:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4138A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cde5a7d79b0so5181906a12.2
        for <imx@lists.linux.dev>; Mon, 30 Nov 2026 00:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796027925; x=1796632725; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3wmQX6W3ggklxeQaCZJI+Vm2y+X3346jIWkmnUtM7A=;
        b=lZ+5HC1y0nd39/JeGNkIXo7XvuVas81ji3pYHN2A4ZSD00MdW8HesKG3uMHi5xscrY
         r6Wu9KjQHuhuFydv4O2UFIt+KHZtN+XVQXLNJVQzSHqTJQQkNSJ/cI99dJhl1bhCc9TN
         TqWaG5t8+KV+GfnpAAFHFmnCmPM/PfMYfAwj0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027925; x=1796632725;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M3wmQX6W3ggklxeQaCZJI+Vm2y+X3346jIWkmnUtM7A=;
        b=W/BEnON4Gc4qHpwHbhJhAtsVzhNi3GWhAeHizXkNSz6TgSye8KLdqe+QoJyuCHmPXP
         qfXwzgpoDoUarLM8Pkntap7o1NYh0h4SVeB2UeoTdvLLN5rSFK4Tx0wIovzw8PeFGxfo
         yRQxmVzj/llWwiQc/L/fCS60DXIdsWrsKJ6HiH9LvLYhYXPejCG8kileic08DZSZk23k
         lLoU1obcIzTdDg7XhZMx8irruVFeCT91/fbup4tM5VjJGCf5ojAkBV459fWt+KTIeMy9
         l+tKT1HZR4BFgB+KbIN0XExNSdLDJnhm348U9r9vIrBzEyJJ2PC5DxrYd/nH1Jbr0uRo
         pxSA==
X-Forwarded-Encrypted: i=1; AL+hErGb7c4TZ8XEFylw6xoG5D882mkVVnrMulG7Vqlp2jEWknpQZ3Q4tPjwxec6yuyjOqU+yjM=@lists.linux.dev
X-Gm-Message-State: APuU4Z/ZQHM1c+bGt/BrTtHvg5yf/IWZHZHMYZE09Lu4nxUMkipeyUAR
	rzg+E8DwETufeLU2qyU4ul7J9w/crgSl17A9pcjPcUAW2HWr4TTvoiSeCgihpFfceg==
X-Gm-Gg: AZFdTZdpKg4URq03bNoOmIUiSxlFuHal0L5PxdQh+FvmL4o7LBHl9WB5KmZPsRrVDWs
	0uFJ4hsNIdq2Av2xxWcYeh5DRlFrzXzwk/GFwUQ4ifcq8izR0esIGXpBPvDL6hok0xk6bS9MNoq
	/1m6i1f3ZcekVRCtUTJC019SkdtxMpYXyoipbpJxD8jK81nGC7MOSvScJiHOIdzoieu7OpEOGrz
	zaGaeiUgoxXdhQmjStdRHE+eSIePlncVvOOyT0aKwTIKZ8WHqPqq42/p5bf+1fXj0zpe6eXfgQA
	7HhfVazzsFaTvowOY5r7lJQgXWqUobuZbmh/E9WrsvkSviT3eTdXezuyxIdmlxxiu9skokHJz3J
	IkSb+KRnNPjLotj37/rklqRM5IcqX/kXFzwHL3feWK8CtS271GpyES4DK2Nzi4ahS8ADGOR9Avh
	WW03Q49NEv1BR7grWq01blfe6ieh5UYKmEoP2iQqWYN6D7X9jPE64Af/LAUL1NsTggV+aeuUW/m
	6zjDfOJFpjdsvyT3vLcxVCCSIoBMhcVwB1lbYwHX00obdM/7KY09lI9qNKEpjywb1EV1OLk2O7Z
	tDlbYN81mZZBv83cL6b9mC+q1amEiPMVarr486/0P4tLXALKcl60b3buHsw=
X-Received: by 2002:a17:90a:ec88:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b41c8d9275mr32150891a91.13.1796027925630;
        Mon, 30 Nov 2026 00:38:45 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:243f:5342:2e7:954e])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-cde6cfebdbasm17436353a12.13.2026.11.30.00.38.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:38:45 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Liu Ying <victor.liu@nxp.com>, 
 Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>, 
 Lucas Stach <l.stach@pengutronix.de>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Chen-Yu Tsai <wenst@chromium.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-sunxi@lists.linux.dev, imx@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20260916033327.3054126-1-wenst@chromium.org>
References: <20260916033327.3054126-1-wenst@chromium.org>
Subject: Re: [PATCH RFT v2 0/5] drm: Add and use
 drm_fb_dma_get_gem_clipped_addr() helper
Message-Id: <179602792025.2912928.9665601046842881869.b4-ty@chromium.org>
Date: Mon, 30 Nov 2026 16:38:40 +0800
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3

On Wed, 16 Sep 2026 11:33:21 +0800, Chen-Yu Tsai wrote:
> This is v2 of my drm_fb_dma_get_gem_clipped_addr() series.
> 
> Changes since v1:
> - Add and use new drm_framebuffer_get_block_offset() helper (Thomas)
> 
> 
> This series adds a helper to retrieve the buffer starting address of a
> "clipped" framebuffer. This contrasts with drm_fb_dma_get_gem_addr(),
> which gives the address of the full buffer.
> 
> [...]

Applied to drm-misc-next in drm-misc, thanks!

[1/5] drm: Split framebuffer pixel offset calculation from drm_fb_dma_get_gem_addr()
      commit: cb35769bb8a68c360f4d4be4055410f44321066e
[2/5] drm/fb-dma-helper: Add drm_fb_dma_get_gem_clipped_addr()
      commit: bd97c3c02f8255ae8fa8383228da8804240bfa2e
[3/5] drm/sun4i: layers: Fix VI buffer address for clipped offsets
      commit: a3146757147e62a0385ec22d3b9006a46f9d888a
[4/5] drm/imx/dc: plane: Switch to drm_fb_dma_get_gem_clipped_addr()
      (no commit info)
[5/5] drm/imx/dcss: plane: Switch to drm_fb_dma_get_gem_clipped_addr()
      (no commit info)

Best regards,
-- 
Chen-Yu Tsai <wenst@chromium.org>

