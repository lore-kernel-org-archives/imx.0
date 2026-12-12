Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797056363;
	b=pj32cp3oJz2EwVGQjfNKhl0x/T1OeeV13wIrGZOlbld1LbCKH1KXxzYbCp1JAisyHvmn
	 jdJOQNjO4D38Os5RU1nvlZbKhACIkChfPquGJLw/xEdeghdNd0+mPRltQnEm5t+ZLKyeQ
	 YLhpybLDMSx5Jmed0Kh/0sh3pk9RaiUlAeJbkz0ndjTHnBabJ7G5JQOXfj6x1ah6dEWOg
	 wAlvnlKG+FVrGAJSHb9nAseC/xopcSsyONQxvft3phpuVlFeSFYwXeahHNWE5DXWaal4b
	 WQSUTkTrAdYH50EsM2VlRNEWPxiqhnrf8vqP8aEl0Y5PFg9FUKonHua9zwQWu+HebYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797056363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=KcfOpTA43M1BvpW76BZvWUgSEhrmAY/n+KN4C+F4eDQ=;
	b=jAqakdyfEitFGk41fek0tqL6ffvXVV0w/UgRxFXaa6Yv2GwBCDgJioOTtpdfpBNO3nGQ
	 6aByXGDLVtQvfgpinJQKsBCSERcfGed7f+6TGwT7er39m9Nb8BCEp8zs4BTw9cvdtZnB9
	 5SXXKZwRJybwldzicDEV79Vq8NreYC/MH/WN9U62gKWbOGHl4GL62tn7uwCv8BcfR23EH
	 6anXtZONTmvuDPvY6+EZ9Zb1Xasv0Z8bWBTAwLJbTzPfKTtIz993mftYzotokUXH7aYx8
	 iqejRNidKwW9lqb4sJQw4gsvAjXoZojc8t7natAb+mSw1RsFFxMBSMNJgE1JXbKoIIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b35A1ufz;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95989606A325
	for <imx@lists.linux.dev>; Sat, 12 Dec 2026 06:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95989606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b35A1ufz
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f045b921caso10176805ad.3
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 22:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797056363; x=1797661163; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KcfOpTA43M1BvpW76BZvWUgSEhrmAY/n+KN4C+F4eDQ=;
        b=b35A1ufzAXGxb/0usRHY4hhwgGH0QAoTNga3YIUclQU+dsKnu+yaLcczKD2HRD+IQn
         DUzLwcc0sM6HDyAF87gHYNhTHJQDgb0yYe7Z/LUsk2gpifaZ4ZIkeW58Om1oTu9pUvuD
         C5NYOFTenrNrNZm8CCeZwHB0hRCfq7gwYvlab17Ftbqc7Hi69RJTH10SCwa1ecU+wGZ5
         6WpAWlYNM7YT0nMF1XXgWP4YwIsAPVUEaQHG6mnYjLbdR3Swczrht1MylCxogxjJzEV2
         sFZl1pRJiDSKCsQ359ddpRgPKBM0moo38qKvdMbiENc37JS8zzT4sVLFuWfBfo5/+Xse
         5rVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797056363; x=1797661163;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KcfOpTA43M1BvpW76BZvWUgSEhrmAY/n+KN4C+F4eDQ=;
        b=uDqadBcBDmo2g5ef9ynxYt2HpC54g1dN79+N70aqQcRgbPKj1bhFqvR5YfoMLrMlcF
         Y20kV9N8Wfwr/U0bocdTy7nz7Hv8osRtrtHW0IJEvx67Unm7T37HepSRTaGOe3fAdnpw
         jAjvKs2ahrwmv+X99mC7FFCRTAtrxLnypd3cV2/BgbKRAP1dW0TkFHvoPlRQ/RBDvpnL
         +DB2CZ6JqyVYTcZMcKuTQmzRZwM/YyB/FJZll8TRQY8qIudXLSP6iXaIBhycBFn5I++6
         ctvwau7IBCtsB+uTi/rpSsysBHLlFc5+mx6Es+xxJKxQOM/UZM3wpAmkxEoNmKc6c6fx
         JERA==
X-Forwarded-Encrypted: i=1; AL+hErFvUnGK9vcvGqNgUUmR4wMbIahmCzxy4exBFvCRV/XlJRm45o/9U4111+Y5efarBZ0ZLDA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFqusln/wekhMW+xKcYg+qQCosaknc6XpxqfMuZvxP7teK1GYhc
	t7fXy41AABKZG7q/D13Cjamj3QSH2WTS1ZXpJapEmzhmjfATxeSuG1D9
X-Gm-Gg: AZFdTZcB25Ggo2K02aIGUkBLnLsTasCdBMvJo1cil9aWRspdSEbh31N4vNLgJegojxi
	rz0x6aEzWCFkcwOuA/lgzCp550IS3zjIaoE5MavUY9djQOoTpNkamwd4Si5JpiT+p1qJ6zbsn5s
	ZuKRKn2mHw3VWWa9dcdFjngD4C5tjB6gULvfFZBf0faY7s6d6Qrs3is6KcKkatW259xBoRrqZTs
	ko/ylp7NfsrFaGR9sID3S8r52S9tKuUkUgCz/koid4Zfz634meGB/XPI06+E1Rq6gyetQmAMtOX
	m/HXxzPbJ3JycWD/0wpQPW9Day9aGYd6veOuQmxwwpXJF16P7Ak6NogJS/7VZ9ZZWPGeGPM3Ggc
	RHnqTmM65tq1meoQAqB5bswBP08uklbLzI1bYpZK1lmRb+DZO9zgNzOI5GGHKmauf8S5ww/jV46
	MR0dtnGUvFrcl3g4mAveIdq9CgEFa9UduPU4d4xzfK+qmrEsDKLOykxv+xIj2u1BLbZki0HMaLJ
	s64ghHCb9Yf8BukxB+ht//sKqCHJBz02NT+hMWI9RkYpa4DW1J6weAP9UW5llCR8M+TBeOPVUqK
	qfHVEjK8/+9OpUVu1yYKiYIlczLk60eKURWcpZQXId5+DMB4YPYXZlOyzP4E9J4DdZ7AjiMgnOe
	YMgEWL6B6ASv5i+1aIa3Qk84g
X-Received: by 2002:a17:90b:398b:b0:39e:21a7:5df5 with SMTP id 98e67ed59e1d1-3b8ba6b834dmr4291084a91.24.1797056362963;
        Fri, 11 Dec 2026 22:19:22 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05aa10sm6727860a91.10.2026.12.11.22.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:19:22 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Wei Fang <wei.fang@nxp.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Sat, 12 Dec 2026 14:19:10 +0800
Message-ID: <179705635065.412186.6167219179164990146@gmail.com>
In-Reply-To: <179690356036.3148.13891591782729937713@kernel.org>
References: <20261207114906.2893788-1-shunsheng1218@gmail.com> <20261207114906.2893788-3-shunsheng1218@gmail.com> <179690356036.3148.13891591782729937713@kernel.org>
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

Thanks for the review.

The stable dependency concern is valid: in v3, the prerequisite patch 1/3
still lacks Cc: stable and the dependency note in patch 2/3 is below the
"---" separator.  I will add Cc: stable to patch 1/3 and move the
dependency note into the commit message above "---" in patch 2/3 in v4.

The other v2 code points were addressed in v3
(https://lore.kernel.org/all/20261210060936.3482778-1-shunsheng1218@gmail.com/),
and a subsequent Sashiko review on v3 (<sashiko-outbox-262634@kernel.org>)
identified additional remove, WoL suspend, and FEC_TCSR polling issues.
I will address the stable tags together with those v3 fixes in v4 rather
than reposting solely for metadata.

The broader PTP-core enable/disable serialization remains outside the
scope of this series.

Thanks,
Yaohan
