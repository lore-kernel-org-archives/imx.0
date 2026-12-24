Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075873;
	b=FM1MPUkJRZt5hE6DizQUAEcxKE+83rwYU+Levi5kb2hIqRCO5GpLsu4oUfpTqogdYPko
	 PNDwMEIuur+PSqzEio4HlCl4mHV6p3HzRGzkJfDymChjqUxJTdi5NNgnNVOS0IBU97NRN
	 Qo7920u16ysXRiIxZ4lRyjNY3xmFgbM2s2/EMoW3qzsh1rknORX4zLdJrZrm60PdJBNbJ
	 fngdF0V7aagIqK2dJyPhJ2qS9PHiYdZL631hB4b+bf3ZtwQdN44n6Z5GFVnWLIMFSowAD
	 0M0i6I5hoS0ikBPmEGKkVFPgvy1GcBwav2C6b5YAoQRrDM2H71tEo0B6bGbHtEWBDMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dd2GfcY7tv2wy55xMbmLfU7HC9QxPvo0aC2BazPgSf0=;
	b=kDMShOFGSdrEcBpym/gIE8PsKzrEu5EL4iZSDCJSSv6cf4JYvkQp4grIGNBmmcXPjzw5
	 0uWFuSzyPPvQooLj1yvHFlpOZk7pEM9mK3YNYc+SeJDdSKupWLzeNNN5vgAAYFtAJWyp1
	 hiI9ZWRN8zUQzmeIPhz90Ck1tf0oO5eETd8FBZKaHsaZpxD5F1RKsr3LHEtTBrr5RjCKD
	 jXhzXUjvCMQdEhOLIZji24Ig5SGyhtGQmEB0RbdvPJouqK2fnDmburHMuSKbUR7WRSsrj
	 nDGXgkOhyeDkpkJ+5HNcy0TvRCHmhckNuS7ZDDbsGaVcqQbd26CUYhzqlcPIw735eiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0MCNH8W;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96101606A339
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 01:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96101606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0MCNH8W
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86649c36fa0so2141630a34.0
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 17:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075871; x=1798680671; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dd2GfcY7tv2wy55xMbmLfU7HC9QxPvo0aC2BazPgSf0=;
        b=s0MCNH8WFDqnhErpsHrfrXAwE4K3HVteQoCFz5dIbdx8mbptvyIlHozrdEg1aiX9d+
         JB5NhmETZqzNEP5mXnxJwMa8YzY25mfNxztC5rw5XaeStXpWsdmmedQbLzGV5Fh+gSXf
         bJCwXoBcry1dRtuegerAC6qT8I93gTCJlOzM98tk/GvAy5PbQ2DkBAEQDVu4ZMNcR6ov
         OssQZirRhmpci0/Qtey6DHoIHhyuIVlcBdpJvLcg3SJZilS331z+w5r/zPs2bQvaRsVu
         CNE18RaiOTuuXVCD3e4zXPX3s0Kfyac2fgQ7L2g2t/IjNzpg5kln8+wXoAsWs8KdWKxd
         Iqow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075871; x=1798680671;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dd2GfcY7tv2wy55xMbmLfU7HC9QxPvo0aC2BazPgSf0=;
        b=S6ZrslXc+EIKWu1tSjPEegkq08SHgARfNSI7qFrgn8HcEqDI+gN/GrJ4UJz2XO12mB
         nMG2RjhOSpxw+J5PaXvDAGmatdl0yiIq+BHGq139ivCV8ALsqdKj9YZbfVAs44PZNnyD
         +bUHTDOGiWyhj8LJaPzv7TOzFbiyKDMaAow83n4Cf+/l3PAYGUQq3v58i8xinwlgrfWO
         zbdQzo/Y3816ECPt0Hffn/mqsA56BdZsFnVz8NLvSQwID95TL8ROwrcg6XkAO840xFau
         hvVFvp9UzSQITCkw88qEoxzKwCfyVkFiBeeGIuG32fYgpoSCwZXR9uoRT8K9uouUvhla
         CsUw==
X-Forwarded-Encrypted: i=1; AL+hErHS4ivJSkLAk6t0GLZ58v/rFyrLrPtBr82KwP+E8sk17RXtMqzuPtZotYJS6t0ZkIw43rg=@lists.linux.dev
X-Gm-Message-State: AB4q+uF+xB5KCyz8usvOn7Ftjn1t29YfANF62bVbFQowZ5ZDyCh+xrM4
	oB8s4q063KfGx3WOpm0amSq8jVpLEgZfdgzssz0olvdptReG/MH6huHJ
X-Gm-Gg: AZFdTZfUiNT7uJvtGNPw3j92TywtoKrkDd3sCk+q66YSNuEB4JujOjFixec9meso0C+
	6sCrvWebBomGpqOZPhW1ZapvuCr7N/L1nP0ouXkQam35+KkRQ6trO0c2W6PKxC7Cy7PkEgLXe3D
	aGXwojm/nDx6VfuGj4/bgrPy33rBm757Er1kJl6JgQZuzXTZm4xbG712PBBqCCOv+M54ww8T9zy
	jga5gbdq0LqynYkwhBTZvxmSK5whoy1vciGRCvU/yc16HCN/jzHs/GuI+Oay7rMUO+lbRjwZlyD
	+4iJ39spzsiwK1J6gdhEGd0CMucgD7Ic9Trcmcvu5Fv3bRDsVo6ANVDRK1f+QzWBA4YsqPqvYYu
	wNOs9EB625S5+PY/58fTALYIEkN6CiVmFMOqTr0I5eMYZ86wvOQyDaC2ITnDRlZMJniI+lJ7RW6
	XhsD2rTtuLjjvkzt/+dkQFKuu4LB9W10Gvl/Uiz9bwEfMml6uE2t7q4YSwVCd9Lax2kp17Qgcmw
	yI0HyQVT78FqNP85iuQDIYFa1Dgxc21RcuU8aU0KQUoNO+FDryh5alF7JSFNTAujAYADAUkY0La
	Cjx8i/VvLE14Ve2dGAPShjceML/prK1w0hvCFJ3t8u7pi2zyDkDGS69yiuhF2lTJyQ7XaRTY9w/
	MSHR+pVse+vvqt9DYf75/2DDzUBuvXMVrhCIqjZ0HqYLdhp4Z3aFoQ6qZJ9fsv2LtEJxm+4Rx+i
	iupx/BruKJ2T2t
X-Received: by 2002:a05:6830:4414:b0:866:1c56:2e3b with SMTP id 46e09a7af769-8667b3eff94mr6333829a34.17.1798075871514;
        Wed, 23 Dec 2026 17:31:11 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:10 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 00/12] clocksource/drivers: Release clocks and mappings on init errors
Date: Thu, 24 Dec 2026 01:30:16 +0000
Message-ID: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Several timer drivers return from their init function without releasing
a clock or a mapping that they got before.

The first three patches fix leaks that happen on every boot: the tick
clock of the Exynos MCT and the unused third timer of Integrator/CP and
Integrator/AP. The others are about the error paths. The boards have
other timers and go on booting there, with the clock left enabled or
referenced.

The patches do not depend on each other.

An LLM helped write this letter and the reproduction tests, and run
the tests.

All patches except the one for arc_timer were tested on next-20261221,
on the QEMU arm "virt" machine with test-only device tree nodes whose
registers are plain RAM, and exynos_mct on QEMU's smdkc210 board.
Before, clk_summary in debugfs still lists the consumer handle, or
/proc/vmallocinfo the mapping, after boot; with the patches they are
gone. For the error paths a test-only kprobe or an incomplete node makes
the init function fail. arc_timer is compile-tested only. Nothing was
tested on real hardware.

Yuho Choi (12):
  clocksource/drivers/exynos_mct: Put the tick clock after reading its
    rate
  clocksource/drivers/timer-sp804: Release the clocks of unused timers
  clocksource/drivers/integrator-ap: Put the clock of the unused timer
  clocksource/drivers/imx-tpm: Release the clock when timer_of_init()
    fails
  clocksource/drivers/orion: Put the clock on init errors
  clocksource/drivers/pistachio: Put the clocks on init errors
  clocksource/drivers/qcom: Unmap the event registers on errors as well
  clocksource/drivers/rockchip: Put the clocks on init errors
  clocksource/drivers/timer-ti-32k: Put a clock that cannot be enabled
  clocksource/drivers/timer-ti-dm: Release the systimer clocks on errors
  clocksource/drivers/arc_timer: Put a clock that cannot be enabled
  clocksource/drivers/arm_global_timer: Put the clock on init errors

 drivers/clocksource/arc_timer.c            |  1 +
 drivers/clocksource/arm_global_timer.c     |  4 +++-
 drivers/clocksource/exynos_mct.c           |  1 +
 drivers/clocksource/timer-imx-tpm.c        |  5 ++++-
 drivers/clocksource/timer-integrator-ap.c  |  1 +
 drivers/clocksource/timer-orion.c          |  4 +++-
 drivers/clocksource/timer-pistachio.c      | 16 ++++++++++++----
 drivers/clocksource/timer-qcom.c           | 15 +++++++++++----
 drivers/clocksource/timer-rockchip.c       | 10 ++++++++--
 drivers/clocksource/timer-sp804.c          | 15 +++++++++++----
 drivers/clocksource/timer-ti-32k.c         |  1 +
 drivers/clocksource/timer-ti-dm-systimer.c | 15 ++++++++++++---
 12 files changed, 68 insertions(+), 20 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1

