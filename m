Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667133;
	b=NeNgDxDxhcTqMxe63PoT8W7+fMrrU8hClFjvPQD11/0dDmnO4a23JNFOsc80g39M0SVR
	 p/NP02J8uEesW2Zyd1YlYMxaW37mBuPH3nYu0B9+ZjKR6IdaCe67NJThPvsYdf+XWOuwZ
	 60au0M6+rxMcyXFiF/i2g2OLKyVqm+0YYGSKdx6g6zFe53xHUqlwWSwDETY2rQhQlQJY0
	 /88l/ycobX7D/6IUw5gbapwILxp20XNIeHXZaWyg4nDd4EEMxlg8KgRVOS2o6cgzQfWZs
	 AfBhTAnzcfyvRM4CYrykkWx4jr5GtaEYNQbMV+tt3S0yEsFBlZkxbD9/m2s1AB7nUtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UOILuQUJtXgJ+p5DwiuqZYfDT1M/LG5zX2S0L71N1g4=;
	b=zjkCOlJfKEq1hjlghWkK/qSsRCSmGK6zg6gG/lW5MBUAaaWBGNqLZV6nvJneQpvDs/7I
	 oieAUg6zgLvNTdiHYvzft5VM9XpLOhgtb5PJB4/cerDP3u42pWbvsW1CpM/DrHJJClAnU
	 CCv0JRMpk5gT585if369x04y1E3YbYtBHhwVopzXiSIsRMecoE1KNiLMP1lIJIlgHZHdX
	 2Z/ZFacc/Amkj0hdUy+E783ccNlbYVWYOVCMvv5GiS1yiwpXWIicrKttzCnu9XYhWs15L
	 US99vZ8vA0TQ5l275ZXUHGabUDfki40C3e9ZcMGZVJhGd3OEhxXuQ+e2PqIYYyBtpVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htg1d0VV;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DD3606A332
	for <imx@lists.linux.dev>; Sat, 19 Dec 2026 07:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19DD3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htg1d0VV
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b546061d58so6664461c88.1
        for <imx@lists.linux.dev>; Fri, 18 Dec 2026 23:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797667132; x=1798271932; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UOILuQUJtXgJ+p5DwiuqZYfDT1M/LG5zX2S0L71N1g4=;
        b=htg1d0VV+mOYrUDHs1Sm61Tsu02a9A6ZXAE0mj1jLfihJ2DDycUHo8xBInQ7akw08H
         m3e0MtZfGQsS5sTEZoWesYbeKy4jeHtWDU0W2HUsMvnyEoKWkI44plYeLozdSDu7XGPa
         x1xeAWnTKJdxZdf8K21te152zcVFdHBPrLPOKS+ptfgpJQn1iO6irjCrxU+6xQ5841tv
         XEVqL0Q5RQ9PAt3IwiV/jn2B0KAOlRN0AvISfVDXMRgGoFXxRdxBfxbdTCRo6/fnnqyT
         jAHhxnJVoXp7xNAm8bWChl62OjDNrT7RX3WiLDxI/GyfVABLYYAcTdZa6eEgTsYPEyH5
         +h+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797667132; x=1798271932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UOILuQUJtXgJ+p5DwiuqZYfDT1M/LG5zX2S0L71N1g4=;
        b=M+aNiOJ1LC44qabk3ySk3/Leerzax4femfoJ0F++nmIXQGAParj05GetSFGCltwdBB
         n12vChlWjl3oPwdfMB4U4VuUs9BsAWW88y+lC7mN/AOIXHEUx2319+X4OQVf7hAi3TWP
         MhAOPHL57ii03TG74T2KrihY6l2qRvPYCs7Fnc2eShD4siapAIUzy9TfpfR2GB/dSWig
         pp3/A8lRsihBRnSzzoUPExb1r0RfsmqWckweo96t+fDKMZODT3cSvqmqR0q7V+Ru2AFm
         AtIfWGxBWvX71ll4Nn78anw6RXpQEMWrar36+feJGsoM5Wdrx0WdbwFEwI53lNykLflX
         D5/A==
X-Forwarded-Encrypted: i=1; AL+hErHoLp0fzZC4pj/ibYAJgPILGTqyUpX7Hv0WwmJZCepwQzh07hTS8ju0SMuhxcy1dwuJzuY=@lists.linux.dev
X-Gm-Message-State: AB4q+uELYtqUGi6dUhBM7mLTXO+4N8PpqPE3n2wiZA8S36DoHleo6/EH
	biT5WYw/tVRSMRSTTWDr34Pc58raj8GjaRojo0lJa3bCqinngY6t/5Um
X-Gm-Gg: AZFdTZf2B32CLZsHDXh6tZKFAaxd1hOKYU7/Cxg3OoT1W/KHZAyNNDqC9y+dYh0clXi
	5HsGE6tXZ20tpJgkx4UHSqDFiVvwDjXoNmxLfA/amsh6wHnXRhXbhxjwEEps4ViiRFNpnKCIeuG
	pg4mX0BZm+u+d8eDoIZ7vm3DdPCa9C5qkHe+xkPFSCnmklG5BGmzSYMI95lQNokqyLaA6jwtqZq
	/dqLuq0iGpEOXuK1KKXxrg4645HiBdOr3AXMr6rnVASvSMbevQbjNpL0d1t2zNDw09V79WZ4utM
	pCqExZZyaXxtPtZ0m1AffLqN2prDAlog8NxON7vgrLQ2OAv9jfuW/0sHG9ZMqNJuuposcrvY0Jh
	tyUBWW/gWgI7yYNVFrE45uCyVHR/u5mcjDo/L8WGGEDaVEgownvihFszjonzDdL3njYCqNdf5pO
	+4bRu1nODC6qGNZsu+TU+lgpjxaqhyHelMy2TAIqH/xdyNCza60WP4PFScap9uzB6LPo/1NKMZ3
	xackmEXzW3qIGIbHNNUYyWtL09OfPDO2HUEbk1O8hISzxoDWQTMQ+ue6ZIalYf9ZkrLfLzbuVDq
	d+nAirOqd1260AWENkEfe1w/vsMzsxCUiaWhCz4tBs0A+1PGd+RZ+GVgQ8JGKE0WjsznhEYBFZd
	4CCswfek9jfodZ5XYasRhfW6Id5pCVJPNzs3B6MzCArjlZYb1cm0lnuVja2wSVw==
X-Received: by 2002:a05:701a:cc03:10b0:1b7:7637:2500 with SMTP id a92af1059eb24-1c1c25a561emr732244c88.13.1797667132091;
        Fri, 18 Dec 2026 23:58:52 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm4947167c88.11.2026.12.18.23.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:58:51 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: stefan.ghetu@nxp.com
Cc: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Jyri Sarha <jyri.sarha@linux.intel.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	sound-open-firmware@alsa-project.org,
	linux-sound@vger.kernel.org,
	imx@lists.linux.dev,
	LnxRevLi@nxp.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] ASoC: SOF: sof-client-probes: Fix probe_points debugfs leak on unbind
Date: Sat, 19 Dec 2026 16:58:46 +0900
Message-ID: <20261219075846.4154712-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218074006.2955435-1-stefan.ghetu@nxp.com>
References: <20261218074006.2955435-1-stefan.ghetu@nxp.com>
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

On Fri, Dec 18, 2026 at 09:40:06AM +0200, Stefan Ghetu wrote:
> The probe_points_available entry was stored in dfs_points, which
> overwrote the probe_points entry. Only the last dentry was removed on
> unbind, so probe_points was left behind and re-creating it on bind
> logged 'already exists'.

Hello Stefan,

I tested this on a Dell Latitude 9420 (Tiger Lake, SOF IPC3,
sof-soundwire card), on v7.4-rc6 with the patch applied to the
snd-sof-probes module.

I loaded snd_sof_probes with enable=1, unbound and rebound
snd_sof.hda-probes.0 three times, then unbound it once more and
unloaded the module.

Without the patch, probe_points stayed in /sys/kernel/debug/sof after
every unbind and after the unload, and each rebind logged "debugfs:
'probe_points' already exists in 'sof'". With the patch, the three
probe entries were created on every bind and all removed on every
unbind, and the message did not appear. Neither run logged a warning.

I did not test the error paths in the probe function, or probe
streaming itself.

Tested-by: HyeongJun An <sammiee5311@gmail.com>

Tested with Claude Code.

Best regards,
HyeongJun An
