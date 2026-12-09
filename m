Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834650;
	b=HpkodJWG+s8ztnBy9yd883l2NqzXdwhrcRQznFYXKcrcbJ6yi7csTYxgssc7jopY2iJY
	 QbzaqZyvwRz4wnS8wGZBTUuBdsMbQh7xtK5+A7I/Kevy/UDI/i+P6fdIetOZKEEtx1Ahk
	 R8osQ6CpeG8jsWGbNiwnbvLV1uvzzmjUCbyR5DnH5JlEIsTIypdIHUaKoNxIf39/H9mZy
	 +pGQNCZu9O2bahGykXS44jVr9GHxvrd/Y3TKVYnEmgaC+L55HVr7tuyBWCBQQVv9td4ib
	 SRp84ndNk80tdTZHq9v/SPvdvwVnDah1VeDENk/kDxPg8XYNlCPJx7zxliJhneDAs5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834650;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=KCiibxwiDSzuDPEm58zS/ClrQa4upze3JIWcSKJ3ZAQ=;
	b=SG4MkrBDYDnY0zwU3u6KpNi1WMV/rjKXBWt0bKY//NgCOBO4Fv1w+XXNFFrbLGOkhFG3
	 28u4thu7xFQWqQHxt+EyJlvX3oyHHR0072MjbxK4tgul0yrdY6Gmm76QZaRkCEXHbQW3U
	 EzXw9wl++uFJHS0SJPY/0zxrHkK//xcAJJ/JmTRbN1zfR0QtF5/jobXG2fEku02KnAb3y
	 CRAdg/GUhmNKrMmrmxZOxszIOV+ciXzK6Ww7NDF/qALWCLsbNeRN7yome8dfJyBKaz3lQ
	 fqKaZgh2AtzyC0eswNvQnks8zPUfIXdse2TQGK0v4Pna7FmyX66wjb58iF7kaeqfS4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="IeXRcZe/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CBCC606A684
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 16:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CBCC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IeXRcZe/
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id B19672016E8;
	Wed, 09 Dec 2026 17:44:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796834644;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KCiibxwiDSzuDPEm58zS/ClrQa4upze3JIWcSKJ3ZAQ=;
	b=IeXRcZe/pmRVpYak3t6zmNwNBjgA6nT5GaHVtyimxO+N10NnXjyHXTuVql5LW/Gd/TVyZi
	lhoAIu7+BfqpTwdQL3yH0K7vZmxa65mrKfh3QEleQkdGohtoFRQgmdYGDdfLUcipYZDKRs
	tc5f2P1QAWA1yw1eISuckSZQjC44wrXz+j+OdKi2sBMNz3PZfNH3ZH/JtCLTcdD+y17oHh
	sUAQHsRV4ls6yVhcEsLodihG/Cqo6j57TaZagelq5jPzIGgBM4ax14GWSNqkAYEjMzgxrm
	ptSXIMBz0+W9LKzE36sBKKQPGGFZKyHpe3VjySuoIwl/hmN92pqe0eXl48UhKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796834644;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KCiibxwiDSzuDPEm58zS/ClrQa4upze3JIWcSKJ3ZAQ=;
	b=K/lkKnDMkpnhj4DOuIY4nmAvUOVjRX1HIV1S3P3tJP9CVnbKInwl7MefaBWUl3OKcuicux
	gdgU0c3kHZRJsNydWCAMLkOxWWn0wIDKWR4ZSl5rvyD6O7lh7HrhtM6d8uAvSZSpYdtrmS
	zbBYD6zzTojaG1ajOuWywdFGtHgDArIML10QYsNvcZkPuJfBa5nyOjlqRtw/lCwqBX82uT
	92tle8IfrXmijahI1Xo0bsq1r888uSVBSkk9jmU1ZHeFSJ6v8Pgw4iZtiFBDXOCjdd0pl7
	vmB5PAi7MWtz57ODeKYRWmsKxu2EwwGILfThtVWpuPXQ3jFlVBDXcehdraCBjw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796834644; a=rsa-sha256;
	cv=none;
	b=XjLFhX3S648Bc79/c8jV1q3Ah3XILXjt9cw+tTuVRqDVwsy9ZqFlBqXh2aLEuhX1mQvYaB
	UukEyLrbq3kuzfJyITvz6yCdk6tbI25rhyioJIxkOWng5cC/NtiyPvC5fw76JgojuiRbM0
	9J74Xwu06INhsi8Xg1ECjyXEAIN0A3qZnLlLVxND9nKlKFf80bs0lPo4yRJ/KFSwHaEsFS
	yd87ognH9+V076SoWpYg6A+IApg1vJsA+g1JNUqRZI/k2dkagKUUysqTNnnkHJaVgeVkCg
	OHyT+44QFhJzJxy/LBcW3mhSfnOaRUzdRmdNf/s/a4aqPBtgjDWcsBzo7GJa6g==
Message-ID: <850158539cd1e821eba4dd093516aa632138f94b.camel@pengutronix.de>
Subject: Re: [PATCH] reset: imx8mp-audiomix: select REGMAP_MMIO
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Frank.Li@nxp.com, s.hauer@pengutronix.de, kernel@pengutronix.de, 
	festevam@gmail.com, linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Date: Wed, 09 Dec 2026 17:44:02 +0100
In-Reply-To: <20261130131906.82444-1-hppiscas@163.com>
References: <20261130131906.82444-1-hppiscas@163.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Mo, 2026-11-30 at 21:19 +0800, Pengpeng Hou wrote:
> reset-imx8mp-audiomix.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but RESET_IMX8MP_AUDIOMIX does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
>=20
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>=20
> [...]

Applied to reset/next, thanks!

[1/1] reset: imx8mp-audiomix: select REGMAP_MMIO
      https://git.kernel.org/pub/scm/linux/kernel/git/pza/linux.git/commit/=
?id=3Db2098946f4c3

regards
Philipp
