Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626879;
	b=gXL0YHlreOqYRx6YVKN4WDh2kLGA6UT24kqvLtv0lq2lKrX4sfwxVpiIDE3ieLKOaF4u
	 mq1kyEAvLiFTYCygSZ1u7WQkSdJWteVFw8X0eqAOmlGWm5Z9+wREJYRxp6EdaynVejR/I
	 gDIh5bBu68MH4ywy6I5+tXPRhZVtt+hzINyTfvCUdA+6Zub4G3txRmukKi9hvPV+zxSvv
	 RaT+NL/3NFFBeS92/cxwfPwLpAZutMwSU0JHsgDLxy/3vqfjqZ8VcQzDmoIduHPGwTO4d
	 2WlZiMrfsdDebqq8OlPFtAg2icg5l1zoE7tQrAonC4JMyOTF7s4t83RV6uXvKAm70OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=abNo4ja4urfRNVmWN4HHFXisfHXqMn9Lj5UIZlbUsYA=;
	b=XYZ1rbbPm9sC84bW5+Ot5z+kS127loWyU2mmiFNAAVXmRhH/1VNlVuV7nJU+z/VRdrVL
	 Va6tP4lktDlihDiepAUOQYWDj2DuZMbJ8SIQS/sXfXX4NxwBNMUnOmYkz3sOX2S6NTwhz
	 TRcZfJy5FD7t579yD+N9foSxGcPW15vRXhoGvjvArvNwgSvNS0/bSrDF/8tihu6/v+IWq
	 tV1agx1mx/Kv8rnAeOYh8RwRtR8MRD9XEP42RxVfqkADquP1Ts39LKQA/rYCBDAAZy4Ym
	 jI4wWKqoOKkgap6IwqGdfacO44eGej1s95CVbcYzGTgcLoFX6CVI44x2L1YVdE6r41g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yJq4s2TK;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84C1606A32F
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 07:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C84C1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yJq4s2TK
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1244249b3a.3
        for <imx@lists.linux.dev>; Sun, 06 Dec 2026 23:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626878; x=1797231678; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=abNo4ja4urfRNVmWN4HHFXisfHXqMn9Lj5UIZlbUsYA=;
        b=yJq4s2TK17U5U3hR87OeP7PofuRMwhox6y6vQ8yG99aCQwMOFlESEbD1F0Fbi1j0Mn
         hUs01HlKom0kkgoMNYJ5V1YfR9o7pueLM6vj5jj8cHSjXXg20KVXT+3CSn+Luey/50ic
         pL+C2chx5M021sECXxx2yvXk/UysUuzwwGoTTgWRGlLxHgFQK22eGKMxkyYgXTFPbM8H
         XG+r5dPC3XktmTF5gNJbflUmjyL8jWQENVE/7oejzNvaAwp2DfqIuZRrEbxt6xgt8cew
         DjBk50+LE8GWfiilK0Pp1DX/U92nYw7tKOpYmueZXnKq43vksIkoNzqnPWjo9apgsBsl
         JThg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626878; x=1797231678;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=abNo4ja4urfRNVmWN4HHFXisfHXqMn9Lj5UIZlbUsYA=;
        b=o290hGrMDwCUzXxGUkS6XW0O2d6/MCod5r9DuUUJf76Cd2UYaYlIa9DNmuzQBsy8x+
         zToxekRW0c05PXSl+3kJkBE6x9U2bBjRomW8B1cAGmaLzMkcC8mGl6lS7VYaIBPdOiwk
         jBafQ2N6NraARrzcgRTaDCSTljKH5ZRoLucu8AaeZG8HvK4/NX3WturJyE43DVpU4sIQ
         fY5hKknqXFljH7BOhBKA3Pue6rykzr0r+ZJ1r+GTaGS2DGGdyJjgqIlFwQkEgwCxMY83
         luoKS7yvXey2j0FG7fjk61DbGe5Ysd5mACBijTmjGGj+u98AQQLe1JDwJZ0eaOlQnFzN
         zWCg==
X-Forwarded-Encrypted: i=1; AL+hErHQGXSxcgm0IP3nnde/vrc5CMDskr0bJxHXmu1pjTSF2xz9y5vtBg5LziHfqn1gAbWie5A=@lists.linux.dev
X-Gm-Message-State: APuU4Z9Z9bgnDYxpRUddpUn4HwpTN2cYVHTRygZVxgkbXOTIDS+WfSxU
	7x8iMdMj/HkREGu6MK+xhRZnYpsrNYu6PVdDtttsiRGU350mYwqfnWfOswx2WqHH8cD4Ew==
X-Gm-Gg: AZFdTZd9aIKK+YKMr1Hfyis+7tUF0cFbS9yvgzQoT83smvqX0fNiWdI0jLTVIijp8eh
	IwT6vPxXldz/Kmtug1P6VPhYiLzcbQmp+3YsDPP+9SCIXQtUnHneGDWZkoFWhk0sP4rWwXSTuBX
	2N0eHuZEWrLPdXL5SNxNbGVIaQIczbIh717NuC6p475rvo9sOLvGrd9bp8/6W7glHMN+HKxhn4H
	qwr/jIjMXAM1lVkVJ4VALti/PzknHEJ2O1xoG6Jsstv3Zk/cTzL8EiIvwvITRWfpHUlDIjUSzxe
	ooKXHp/H3Y8LcDUDvH4hgvAvBF0I7jFKJF0Yq4VXgiG9q6EIRsEsY4dFn4zJBApUDcQaB2B+yTh
	GnWLvbif28HwaCw+ur5jXpZ/SunQnKEQEfMMKR51Yg3pzfdIHY79rgh1xEAASzeD6EPAApIFP5D
	K7KRM7hwinH26Hs0Bn4L4Hne6oBbNO/AlB862CT8ON7nhjlWNbpT2rR9CLcqWFYG3xzN0JEbpom
	ZCkR+3v/TOX/um7/j/RpJ/3KVn64s5/yIu9uAmqqSwjxpo2FIvewzLUIcxE6t5velrPN4ASY69M
	TnwaNwuTUDCoZlP1Qja3uOmIimnhl6HNSYLiMcS2OFozVgMd+pls7q+pZ1UNLodrYaVwZQpEova
	pWPlLKIqNFgSO9uzJUQU2oWEx/szo6/mDZLZuhKjkh0xG35U=
X-Received: by 2002:a05:6a00:ad88:b0:8e2:80ca:5329 with SMTP id d2e1a72fcca58-8e280ca5562mr868582b3a.52.1796626877903;
        Sun, 06 Dec 2026 23:01:17 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm5301464b3a.23.2026.12.06.23.01.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:01:17 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Richard Cochran <richardcochran@gmail.com>,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 0/2] net: fec: ptp: guard disabled PTP clock and preserve PEROUT reload_period
Date: Mon,  7 Dec 2026 15:01:08 +0800
Message-Id: <20261207070110.2593457-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Two small fixes for the FEC PTP clock callbacks:

1. Take fep->ptp_clk_mutex and check fep->ptp_clk_on in fec_ptp_adjfine()
   and the PTP_CLK_REQ_PPS branch of fec_ptp_enable() so ENET/PTP
   registers are not touched while the interface is down.
2. Move fep->reload_period = PPS_OUPUT_RELOAD_PERIOD into
   fec_ptp_enable_pps() after the perout_enable check under
   fep->tmreg_lock, so a rejected PPS request (-EBUSY) does not
   overwrite an active PEROUT period.

No physical i.MX FEC hardware is available; both patches were built with
W=1 against net (x86_64 and arm64) and tested in x86_64 QEMU (KASAN +
lockdep) using fec_ptp.c with a mock MMIO buffer and /dev/ptp0 ioctls.
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

Yaohan Li (2):
  net: fec: ptp: guard PPS enable and adjfine when PTP clock is disabled
  net: fec: ptp: do not overwrite reload_period when PEROUT is active

 drivers/net/ethernet/freescale/fec_ptp.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

-- 
2.34.1

