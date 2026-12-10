Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883056;
	b=eW/+olDfZOpu7BZNikpFtc7X1DundKQaGbF0l9qFPW9DBYwlDcgXUjaCrKu9tn0MqS4R
	 5f0buW/AC/JHpQ4z6HFIvyhqqtC6TYPfWyTbVtkZfOebSpXoE1AF4iU6zKTC4YgJcmjaS
	 7iURR9tSQbQj87ftxnYu8WPZXdq0NB+nA6hHkWssjixUut+pzOO+6Fsoia0cwOF+Tfxvp
	 vGREdCe0odzg9JN7ep/WqHpTSYb78l3fG3NVTBez9Rd7PxGyhJxgpvfncD/DxIFx4/46P
	 rcZBiyib4maIHAs1a4qg2/68naQdxcvtYcaDha9wQZ9MSzTqIrlKQXVHDIVU2vujbfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3E3mX5P0lxWr2/2OIeOX6qcJb4j2lhzIcbOdHnL3hp4=;
	b=pft85Vvu93cQBceg7Tmh30dA1MMWIx89pMnkbxwmueb7gYC/CIUkdFkezFZHKeXUadoX
	 FeaIP0Xw3nWqsN6tx613oU+vylnKMGESDRH/Hk46HDTqoy79FDLbgfDAjxK9BLO0bFACT
	 Kqt6Y1fN6SC+UvSosvsRznq1j4mwYQTDOP/W1CKC56y3LknC6zUuVelEqi8/N0zsw7bSC
	 xdWwT5LMSzaxI7z7CHXxW9YHaNi5E0/LQA1k9o5a7U2WQn/ZCcbn/5K3qp25EncKyorVE
	 P8UiSN73939KozNjJ90hhQ6zYu16o+C28r4NpvEG2265iaTl+IDBUYqkRmx6zCchSmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pzp6prY9;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A727606A323
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 06:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A727606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pzp6prY9
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so849876a91.0
        for <imx@lists.linux.dev>; Wed, 09 Dec 2026 22:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796883055; x=1797487855; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3E3mX5P0lxWr2/2OIeOX6qcJb4j2lhzIcbOdHnL3hp4=;
        b=Pzp6prY9RM5S5SqqKx0Fmz23SO5sLntl9Vrys8/aPPSdo5/PsGRr0U2bcnFS9r5n1t
         gDGl+OT0iRATJktee22B+ODachs59l1JmFI9a0zA6+JBBbn1AuowdyvXEnU2DU1hUovW
         4eJGc3QOLKw+mj258nwXRuyw/5OYsXCdDqhLvgLuJ4faPebEChlJXS0omE9QWd+0D5wJ
         rtKMWUGYICD9FjI+YAgPxqSj0Ovj2TRh9/vdh+PFJK7X6Ni+BQxMrPhVONEc0AN6wzC7
         p8divsl97iDGCICm3tHyoIk0VDV7lX6m0WK8nKpZxzCG2VeUTjgiT2LYfxGOjWBfXKDY
         s04A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796883055; x=1797487855;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3E3mX5P0lxWr2/2OIeOX6qcJb4j2lhzIcbOdHnL3hp4=;
        b=oXzD/Cwwn2Ka6EaOZFxSf83jh0LqF+G0If+UCn2/tbIMtJj94c1TNZTnHtLDCkK89z
         7ChhoTM+OTe5+z9qMd8L3izQyhELA6aR9ozFLUDGYMTVlTCMO08OJZGxe7eDqQiUrdsK
         hVZv4U8iwWYSZskmBrqSYB8F8a8ZAWaq3KYVy5nCO1Lrnn1Ub2TyIWMETV88arm+aYgs
         FF6CVX+/aEO7yYgkcInZxUstnUO8vZw4R0qL6fOQ0KqMRnycnvfmVB+luueHuVqDyawr
         l9Ns8pTOD+n8x1PJbbVvoC8BIGBbD3Eh2WD3cfx7MZyU3qNfOWdoNDF9PnExOBp1KvgN
         TfXw==
X-Forwarded-Encrypted: i=1; AL+hErGGmxa2OmMsnMOaVac4NLFczHdq9rC3JeoRGcyk4UOWCHDatVT1kETjC8/0V5PZ7Zd5H28=@lists.linux.dev
X-Gm-Message-State: AB4q+uEHwpMFJUxJ/oPr0e6GSeupnPS6RMl4f1yCBu6JYAyug1T2q+Kz
	LP9E3NYaoRhsbP8vQZfoVxT1eRTisPKbjrDPXvrw9vR0jdPnRsbSHuGcig++4A==
X-Gm-Gg: AZFdTZdfsSee18kRjFZu3LSX03HqlmzJgEqgvi8v9XF1NKAwAGMtlzdX+t4OmHb8HUn
	cEd7w133hfwJLoPez04jzcVDRMlf/q1Xxfhh7Fn1fUv2m6iTHgCsABgzYiejBXPwEgKGZPX0+h0
	eqL9+wwdorFxUwhdLH75xkrvF0v0zJNkz5SYJsAx+mD7+sOLiaeqU0cAOcwpEEuNQEMeGDsfuQy
	S89NwTcg7Ejx9AlFd8kxXE5xVKm/5PDORTVlxNyR9WzWGW4EhszJou9OZ5eo7jVvhrO3OKJ7udK
	qGuXrlKh8QDyj2+Safzqpg2plej0srsB5u2wXWnZ84UK0ux53b85iBE48U3CiWDep0daqBs9co/
	CeB58yrhBVYdOLD0RZz/AoCgIMipGht+OCRIyZPSOjCpNS9rF6KfatZlWZAbaIXgKLVdZKBPAYn
	4zvbBSrSmXEhNdYd6XdLqt8NVkzG19Fvv4rBr5TO80hfEmsRn/PrwCQJIlJeDGMJLMs0fIwt8Xx
	qP8Hie/MqP5PiPM5m8+24tjuPvLzoQMKaOtoTg8mIbZk6weL00swwircuYPRX9ebNGiv99f3ek9
	eE9SYO0k+HYKKvCJXlmjH0QucKohVI9wOrYf07Qq+w0DSGd1qCkuJl0BDH1qu6dKQo/OrK7bI1d
	jAGJpelc8VmcZBf/5GEZIhdIw
X-Received: by 2002:a17:90b:3c02:b0:3b7:e55b:c579 with SMTP id 98e67ed59e1d1-3b86f7335f4mr3864912a91.63.1796883055231;
        Wed, 09 Dec 2026 22:10:55 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d399203sm2316308a91.7.2026.12.09.22.10.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:10:54 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Wei Fang <wei.fang@nxp.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 1/2] net: fec: ptp: guard PPS enable and adjfine when PTP clock is disabled
Date: Thu, 10 Dec 2026 14:10:48 +0800
Message-ID: <179688304897.3484646.1135672304776450911@gmail.com>
In-Reply-To: <179684288104.3148.2757972105626924328@kernel.org>
References: <20261207070110.2593457-1-shunsheng1218@gmail.com> <20261207070110.2593457-2-shunsheng1218@gmail.com> <179684288104.3148.2757972105626924328@kernel.org>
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

Thank you for the review.  This v1 series has been superseded and all
three points are addressed in v3:

  https://lore.kernel.org/all/20261210060936.3482778-1-shunsheng1218@gmail.com/

Specifically, v3:
- Guards fec_ptp_pps_disable() under fep->tmreg_lock and disarms FEC_TCSR
  before gating clk_ptp.
- Starts fep->perout_timer under fep->tmreg_lock in fec_ptp_enable(),
  cancels it in fec_ptp_clock_off(), and checks both fep->ptp_clk_on and
  fep->perout_enable in fec_ptp_pps_perout().
- Allows PPS disable (on == 0) while the PTP clock is gated by clearing
  fep->pps_enable and fep->ptp_saved_state.pps_enable without touching
  MMIO.

pw-bot: cr
