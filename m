Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027932;
	b=ceeIerxYvkctjRVlmRWfJ89nzzY4aWpXaQI3TVgkHOIGFkSLaqw8yHVyph3PfpuMQP4n
	 pgyKJu+H/VN+9E2/2rd8o94tfBzDWIDuX+sOb6JeOUbq1A3FwWnklQx42Y0ja0xD5pk5B
	 Nb3FqczDl8uiq9HuzzzRJIBPoHiiVWEFSr7+ErwqZ0XYj03gQW2ByXG2tY+uGJ8YYhenO
	 GjUn8/eBjy89heLbPAJPeEx+xgx+MZ9ZSxjfLL7b+V8yskUbGxERSv8RnVqad/M8mtFp9
	 9Y6qysa1FYTGim60nywK4k4SjwuFI5Vt1KeL0yD6r0ccMA3VTOxgvJLr+z9s4e9JWCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=q52lyEcwZ5QbollFaTfON3RSizEKj9u+GeA7gWca1+w=;
	b=E2Ri/mrN+DU1k1jprqbV+/gFXdt3aIsm5F01wxhzbJz1Dg/erinL3RMmf8vN9KvElR4l
	 n/7BrNvqPLWAEY0ASTWu1sH8kVi7X0nCyNcEXvqsrdSfFTOpII0CAzeoWHdVhiQZaGVJR
	 M3/LzI+B/FYH2T/nHrpk3izxt88oMoO7wAErFvFgBYtCDqdX1r3Osb8dzAV+52OJAJcH/
	 SEe6A5LLWwRDr/AKvry1h6YTRufhesRVTXJSKYNyt+fyRad52NOrLqMI9vg2fPGt0TQWy
	 6VwIe45SR5RSrbi8A0KHSlHYJyC/wMJbZVQgzHg4wZunDraJlSfP5yUaAKRzpxhr5zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=a2INhbV8;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A27606A32A
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 08:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A27606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=a2INhbV8
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso4895807a91.3
        for <imx@lists.linux.dev>; Mon, 30 Nov 2026 00:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796027931; x=1796632731; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q52lyEcwZ5QbollFaTfON3RSizEKj9u+GeA7gWca1+w=;
        b=a2INhbV80dQEsYqasEztc3vMzGWhX5hoC+pGzo+8h60Xkq+MPOkioFG6jhgpBvUN93
         WHcaSzrffFbOSaTCHKNR94w9pQdB11Cye+OGG0SjlKypVND68SramJGCopTrHrFUNQ9K
         BooeTIBZJTA3xmKg0nOwAAywhi0GVfGwII8Mo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027931; x=1796632731;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q52lyEcwZ5QbollFaTfON3RSizEKj9u+GeA7gWca1+w=;
        b=0SHNbIL5mg4lGhXeRvqChi/HgtZZEdKdjTBlwErqjFZbHvkbBkWpZAfdpW+2SQuKrq
         EKDamoB7x91fh6cSlZuuG+sEUySVBwfyAScq7CEsfkhoqKl62URWjtfTSu78TCq/Fqhd
         DaGC0G5eHLbpFau1RUrkbnji57RSyaPP38QPEfDAa3W48ySVsFP9mfmFn7gQegk2exdw
         eY2OgwZtH9/EPHX4+btZpF1F5xwz5MVXbwt0LgG5QECN1aqvho5Rb8TJXMV8qqjPNSOB
         JJYpPXpmCYelyE9WfUQq7+ZHkChsE+YEtFT+t5KHgheIfWQAU3Zp5UtQcxymJOdY22dw
         GLYw==
X-Forwarded-Encrypted: i=1; AL+hErE22LER+xrXAN11l3M1xxdw0kh3W00HxyQ8IUhkAIYKL36B8sCudnbUwzbpOFEgUeayADI=@lists.linux.dev
X-Gm-Message-State: APuU4Z9M1P7TR3+adzJfCp/o7za1Bkn0Sux1kckK9svaQHWsFO4Kam8S
	rh3HHR9Lx9lsSQ5GZEqWfYaOjOAmSiAazSLJPiU4oQTknlLURzu3FnlPU7pZ3YT0Ig==
X-Gm-Gg: AZFdTZf3mHV/066u8Lh/eIRNDUbbejGb2PZRhphiUkZkQqMzOOmB/aVi/j2dcQTcKU3
	p3U8vTGoz8rhIFT9mtJi89mOueNuWVqUHKQhxriywj1oRa+7DF6W3HgItruZnAa//HQj5ZTqBF1
	zl+ZuZcIFo8Hb1mPDzpgHK8VHOXYGwp4wqHP7eMTvXK+3z5DEUMwxNklgEIJTMmTkeXEtuNOMCy
	QUszDSR67y8srI/8RSJFxS8xjDVKtdLh7Bb0ogiGrx6J6fZANpoOC4clWhoZAp9SheLmuXvcNuV
	G+Twa+0b54dAqxL0v/Tsh9MLfsKKz5jTLvekvktZat48wcQpopzfPt9SaY127/qBPBiJDuL0w0+
	zUPvWlbB9L8F+T5t3QHmnUdgFqd0UPKZUdENepi04hBu1/BRu3BWUGBd3MORlMs5XSkcK33DcpU
	Waf/IUlag6O/oE9Bdy/RNqWiUnKXGuvMYGtujXu+jsNradME6ZBRnB9xtLg0OHnh+irGBAMxTfn
	G3g0zah6wcqUG0zg58lnalxiWkrLn2vNdLU6UDxAAUTDupmK5NquqMD6uUIfjIwkmiuF7b8xC3k
	iCS4SH7jpe3cBt16XQsiBG7o0sPIRCgnczYrWx735xlnkmACXjP9JGKtaZQ=
X-Received: by 2002:a17:90b:3d92:b0:3ac:7842:bd50 with SMTP id 98e67ed59e1d1-3b41c8dd1a2mr32187751a91.15.1796027931344;
        Mon, 30 Nov 2026 00:38:51 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:243f:5342:2e7:954e])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-cde6cea770asm17852585a12.3.2026.11.30.00.38.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:38:51 -0800 (PST)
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
In-Reply-To: <20261126071314.253890-1-wenst@chromium.org>
References: <20261126071314.253890-1-wenst@chromium.org>
Subject: Re: (subset) [PATCH RFT v4 0/5] drm: Add and use
 drm_fb_dma_get_gem_clipped_addr() helper
Message-Id: <179602792598.2912928.2659530476666190290.b4-ty@chromium.org>
Date: Mon, 30 Nov 2026 16:38:45 +0800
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

On Thu, 26 Nov 2026 15:12:48 +0800, Chen-Yu Tsai wrote:
> This is v4 of my drm_fb_dma_get_gem_clipped_addr() series.
> 
> Changes since v3:
> - Expanded drm_fb_dma_get_gem_clipped_addr() kernel-doc to explain clipping
>   and added an inline comment highlighting the clipped source coordinates
>   (Thomas)
> - Collected Reviewed-by tags on patches 1-3 and Tested-by on patch 3
>   (Thomas, Jernej)
> - Link to v3: https://lore.kernel.org/all/20261124074041.115251-1-wenst@chromium.org/
> 
> [...]

Applied to drm-misc-next in drm-misc, thanks!

[1/5] drm: Split framebuffer pixel offset calculation from drm_fb_dma_get_gem_addr()
      commit: cb35769bb8a68c360f4d4be4055410f44321066e
[2/5] drm/fb-dma-helper: Add drm_fb_dma_get_gem_clipped_addr()
      commit: bd97c3c02f8255ae8fa8383228da8804240bfa2e
[3/5] drm/sun4i: layers: Fix VI buffer address for clipped offsets
      commit: a3146757147e62a0385ec22d3b9006a46f9d888a

Best regards,
-- 
Chen-Yu Tsai <wenst@chromium.org>

