Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063435;
	b=O8DWvmn/5N53zbdU9dETH17SY1RFNTHwnLW1A8qJWQbN6R/E6L/XpKstcLHYfApkYAHR
	 D48mnT/CHlnMtLKWGo+QAxhrhpV//O3J4jkM/+5bsMF3xyJTjyQme3El/Jh4FWxwLd8lQ
	 QmIXd/krPr8n9Y/l9zpqSZPKxbc3vyec3X4+njWWgk9sUgIaOewJZD4lQUskT9niUtx3w
	 GNWLl6v2GonajiKyakn1cdlxNiIIAXdU/q2uwVQ9ma1VHtp+9qeZXZRbiDNUfc4z2s9hF
	 xSAcgiDe40yrXB0yXZ48+GjuWngD9hDYjnLtP5BcEwXZnmn0HATA4Kg89i7zSRyiBfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063435;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=y30x6b8KMDTofCF/cJKClDKNoGN7octOqm32JLM25Hc=;
	b=k72m9DuLxL3GO9tC8aavlGKgNlijc5zJszwvsU9BV2ODZfHlYHNc7qNhcwgEuPIaG+YD
	 RzX1RLY4YXL9NMoNVMoyKv7aTnE4QtuSkT7n6g9wPBKsRFegtRLjCA3ysafxxHgiNL7Qv
	 SuW+Nyg2/77nJMUEl1boWDbMB0sAsEp+OIHNXevlxsbzTzEyVHQ0jkwX1SInb33aON97n
	 u1+mBkr3Xw+/IgqHPl0IgnDjdHf4eaxZesuktmrRefSjN5vhWgtjaV5B0WzrZfNNQfTV6
	 4Nt2KT2XiQLb5x1x5i/iOX0fNY6idP0XO/vONXHuLrvJ/IM4zxym9MpYl29Hs2CsMng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=X8HpqyGH;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB96606A6BB
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 18:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EB96606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=X8HpqyGH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063433;
	bh=95BM9BMUFqHRUER81wT5jxZ80zFQbpw4B2ou+FuKekw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=X8HpqyGHkpGy+jlK9y7oxVkdE3WtKYKbCfhLIinWiEoT6YLP/NkpJ2399XXRl7AAx
	 QwkPPRTbUBamO4K6DKWmkk6Q4ZN9Jyl0Jyhp1WkONDQmPRzKb98eINRgQ+Gd+qIG7t
	 00XFudq3eQEITZa7tmjAxr9+il6FYIknXSuD2dhf7iAh0IHUl/qL5a79A7HkuLUnXZ
	 DBucTNOy47TNU+Pug9QRk5Fr/2k9n8K+rKKIaF6FgCTKWTQvO0MdC6sbMEfWfZwBzY
	 NUrxp5qGeVcsk84/IjF07ch6ZXcUMvMGepNLbae8Br1HmbOtLYEcN1C0iEWiUXWUcQ
	 4zkZ1TEZZzERg==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C082117E0E34;
	Mon, 30 Nov 2026 19:30:30 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: p.zabel@pengutronix.de,
	mchehab@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	conor@kernel.org,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kernel@collabora.com
Subject: Re: [PATCH v6 0/3] media: verisilicon: remove unused variant and code clean up
Date: Mon, 30 Nov 2026 13:29:30 -0500
Message-ID: <179606297689.348956.13164210369115973770.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260930151241.58233-1-benjamin.gaignard@collabora.com>
References: <20260930151241.58233-1-benjamin.gaignard@collabora.com>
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
Content-Transfer-Encoding: 8bit


On Wed, 30 Sep 2026 17:12:38 +0200, Benjamin Gaignard wrote:
> "nxp,imx8mq-vpu" variant has been tagged as deprecated since 4 years
> now. This series remove it and make some context's fields useless so
> remove them too.
> 
> changes in v6:
> - rework patch 1 commit message
> - remove pw-bot tag from commit messsage 2
> 
> [...]

Applied, thanks!

[1/3] media: verisilicon: Remove deprecated nxp,imx8mp-vpu variant
      commit: c2860fc0edcd999990564464b518fbada705967d
[2/3] media: dt-bindings: media: nxp, imx8mq-vpu: Remove nxp,imx8mq-vpu
      commit: bc38ad1e92786ca21bb26d6d774521184881dc05
[3/3] media: verisilicon: Remove useless internal fields
      commit: de3be265186f52f0e3abd8de87b579fa4286731c

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
