Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786169;
	b=vgmxio15HPWkp484nuOZuRxvmtrgLINgitPgpS9eJRFQShLDIVwcH9mC7r1Th46sFGD6
	 gBwb2FiDpoZ9aTbtbfitWl7EieSCgThT+dDs8kHG/p3KgF7NccEtvhusa85grs7Uq36W2
	 pCmpynIeX3f+Z7T++hVzZk2fht85aibFi3TxTku1+1aAL4z0V+hV9TTbC3mPj7JCflwfk
	 Unf6GnAdPAxjr0jkLmpCCyv9vdyzmDqvs5MTg2Gxl3YwZr3Y6OLmOfO9fxi0gS5J/9SHm
	 MjssjOmXlzssABL4yI6MiHxHWUmfkVqEVtnSDq9zz7rBrjEMg5bCnMZT2+yKaBLT34Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=vxVjwnxHlQbpRrOnuqXJYRe0v2ib6hUCcyvFZHbB7S0=;
	b=TcnOTy/qkdEI4CpPK3vKIyRwNA8ebgiMdWcot43ZfHX8BpgEmod6b5nphZogTUZCuStw
	 JjNvNPgFvYGNinORpEQOCP3Vbao4gVjMrxrlReQ1ZRcBhV+MtaeXeGScuzlCtI5imBvhX
	 6vbLTSYnEHpF4lEPBknYrfyNf3oHGrvYUMmv9+6NIW5IbH7qsOA/dkDPchnqVfeqLo+8z
	 dVG21iKmJuNlw7MrkXoizF5JLMAhe1Mpyj484cjtqbXYW21YSc6uh9zYIkrl2DyWzykVP
	 5IdLKtnohESiXV+Jkm87UetLufoX58NzOYjLwR2Twq6qs2AAxzoEE2zLGAd4gY9XDZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mn82zMHX;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0D2606A320
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 03:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB0D2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mn82zMHX
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38190551625so732756eec.1
        for <imx@lists.linux.dev>; Tue, 08 Dec 2026 19:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796786168; x=1797390968; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vxVjwnxHlQbpRrOnuqXJYRe0v2ib6hUCcyvFZHbB7S0=;
        b=mn82zMHXP2ecHfbxc3iM2XfKlbuaUTo88oMWohRSNoQbBaH80suIsp7MhhK03Ntc7Q
         dGEhrpiAl2FlfcGCJ2GiUDZs5AIJiz7t3NcpCWNVa+T/XWrWs+/SOJ9Xw1HudsChPa4a
         fVxkjmiB/tyfzGR+S7ghKCKAqfzJQY8N9l42bJyM1xhO+s3mofFBBKQcVWApUPVpKAuK
         hCj0XtGwj2UH/XpwhrJ2kDRHB3YmSrGsZ8CNRII/ACD8AAICyQLZpxs52JdP2MQOrl6V
         MCHdgHBVjQxP7vdzd8e07XDue9UgKZak+Y4+TYzOx6LC6Aza7AHi15gU5mFoKrJ6TGvb
         krFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786168; x=1797390968;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vxVjwnxHlQbpRrOnuqXJYRe0v2ib6hUCcyvFZHbB7S0=;
        b=Ydjaa6HvkLOBti1Hr4R/XSd4QKwIamWxCNUohaaFOmaOYnEhpxllwMu6rUFL7e0eIc
         sfauNamxPjqPpzQ/1bmiaXwHz5sjs6cqoli8MuEMi7M3F0tWwfZITzcn7TMFOUTIVtUn
         iSu+LasK2DeGdShYQsZml97r7hnP0CD11kcokvfjwpuYyxjVgJ6vZpU7j6QN6p58FQk0
         j/kn3is9sYjsO1WsloC+StOVv0MBM7d9ubw/xMiNLn9Hi/LFtUtYx2dvzQi1Iaq4Tgdk
         uHIY1Zgy8hvk9aRdlEy2fON9ko3n69IPOzYfpUl5+ou+QJsYjO/xEAisFTnkY8Pexkja
         faPA==
X-Forwarded-Encrypted: i=1; AL+hErGuvSNMKfegvpIn9+OcPVlkBuhZDM1nROdSohBz0tefmExrJuqGL5CxPcSKuCPJsvS8Egc=@lists.linux.dev
X-Gm-Message-State: AB4q+uFdsmS36r4s6q78hiFX5cSJmk4KZ9GKG+0KLU6B9oQ37qC/KAiv
	BeoCXS7KN9z1KA40bAQQjaRGePtJhiaafrLyKsYVh8M3gKiQMZg6MbvH
X-Gm-Gg: AZFdTZcFyW0h5Redig/70LCauDu8kT2H+s1J/FFKvy0AOD5beoJ9RWU6AsrCQq308OK
	ldVkbx/UAHMjIyMf7MRcnt+TBgjMVj8M6q1eXDTQUmLAXDFTZQSDA79Qc0zz886MYTOcWtjILRz
	QVUesTJnZ2HadGltc9cCvJW+O6Biov1axbNjVDtPRcOo/uoMMVuGC42pxYL7C3IpwmbEFFXdELC
	/j+7pzZ0wjqrDamHku1IMdDHvlrZquPXArhqEm9lz6kGeqYnVq3BRys/AdkAlgMrxyl+PtDShYA
	QcNBf1+QqB/NnPKqalM4JTqCDUtpY2fcFFCZMuF6Aj1QG6d+MMswi/fy9vxSG0sHwCGSPcU3/S3
	m2Wq2cGrv9zxhn6m/U8MmiwjH/SCoY2xGhw7odepoYESjbP1RBFksbqD5OTf9NtTOu0Ylu3x7fS
	+KDKGIHMJAAgx/uKyA88X79nsK9BfAJBMMlaR0KrHZZosWqqYUVN2bajPfdZ9NbMNJlR/RFddNE
	rGcIUi0igYublvMbVvN/jkwPpPM6tIpxdGN4CLRHoxmqU4i2Qwpe91VB9M9WWkQnbAyPkHDaR/c
	MVod7nXCNDZdPsyXloVd/y7TxasFP+RCQMjUI32Lu/uBAvkTlTvCySo0d+rRb8kSNV8ZhhK9jGG
	Z0icA9Nc6CglK8/Xju4PaEeFW
X-Received: by 2002:a05:693c:8942:20b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-389bc5b8a46mr1342802eec.27.1796786167691;
        Tue, 08 Dec 2026 19:16:07 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm2533591eec.19.2026.12.08.19.16.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:16:07 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>,
 Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Date: Wed, 09 Dec 2026 11:15:56 +0800
Message-ID: <179678615615.1325423.16450675304608741878@gmail.com>
In-Reply-To: =?utf-8?q?=3CAS4PR04MB9338FAA812F9E34DE6F4266588562=40AS4PR04MB?=
 =?utf-8?q?9338=2Eeurprd04=2Eprod=2Eoutlook=2Ecom=3E?=
References: <20261207114906.2893788-1-shunsheng1218@gmail.com>
 <20261207114906.2893788-3-shunsheng1218@gmail.com> =?utf-8?q?=3CAS4PR04MB93?=
 =?utf-8?q?38FAA812F9E34DE6F4266588562=40AS4PR04MB9338=2Eeurprd04=2Eprod=2Eo?=
 =?utf-8?q?utlook=2Ecom=3E?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi Wei,

Thank you for the review and for the reminder about the netdev 24-hour
reposting rule.

In v3 I will use the existing unlock label in fec_ptp_enable() (patch 1/3)
and switch fec_pps_interrupt() to spin_lock()/spin_unlock() (patch 2/3).
Regarding the IRQ_HANDLED return in fec_pps_interrupt(), v2 already
releases tmreg_lock right before "if (pps_enable)" (and before returning
IRQ_NONE); I'll make that unlock flow clearer in v3.

For fec_ptp_pps_disable(), the first check avoids canceling perout_timer
when the request is already disallowed, while the second handles clock or
PPS state changes during hrtimer_cancel().  Before changing clock-off
PEROUT disable to always return 0, could you confirm whether writing 0 to
FEC_ECNTRL on FEC_QUIRK_HAS_MULTI_QUEUES parts (e.g. i.MX6SX/i.MX8MQ)
guarantees that the FEC_TCSR compare-channel configuration is cleared or
disabled?  If so, skipping the MMIO write and returning 0 makes complete
sense.

Separately, Sashiko's review on 2/3 (<sashiko-outbox-256326@kernel.org>,
https://lore.kernel.org/all/sashiko-outbox-256326@kernel.org/) raised a
level-triggered PPS IRQ storm concern: during fec_enet_close() (and
fec_suspend()), fec_stop() can re-arm FEC_TCSR via fec_ptp_restore_state()
right before fec_enet_clk_enable(ndev, false) clears fep->ptp_clk_on.  On
dual-FEC SoCs sharing clk_ptp (such as i.MX6SX), the closed interface's
compare timer may still assert FEC_TCSR.TF if the shared PTP clock remains
running and the channel is not fully disarmed, leaving the level-high PPS
IRQ line active while fec_pps_interrupt() returns IRQ_NONE.

Before preparing v3 and extending my QEMU tests to model a persistently
asserted level-triggered IRQ, which direction would you prefer:
1) Managing the PPS IRQ lifecycle across PTP clock gating and restore
   (handling probe, open/close, and suspend/resume balance), or
2) Explicitly disarming FEC_TCSR before clearing fep->ptp_clk_on while
   preserving the requested PPS state in ptp_saved_state for restore on
   reopen/resume?

I will hold v3 until we align on these two points.

Thanks,
Yaohan

