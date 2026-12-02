Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218983;
	b=UrLFIwtfGG88qBiumcvIGQEIaZXGfavx4TyrDqKjRUsKcpnVvHaq0u8g0E9ELJxWdb/Z
	 +7w6yiX2pXw03h81zocCXBztZZ949f3+KQp+jsRpD3x+CEf2wLvRz/+uKqSUt4jPMtXly
	 JZ6YTb35v1a+CEFzJuT28VN02bYmro/yQ1YtkGnOFevFuxuTo7JfXEryeBym67E4rRiRj
	 CRelUaOToy3mv37tjbJqZW3NsESZ5G5dl03pYAWZf5tHimApQbFq6zaKhuInsnOE9DrAL
	 RvqtJ4CXDxZgPMdhp4xamsYqnt3naJDwqylrQG3xR4IftguvKhzeBMOcUuDiRCAXwAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218983;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KEGlzHsgm4bp6uXcqlDEUutQB5EsHioLLsyYJpHPEbk=;
	b=1CeDHmwqB658DtVtsS/HEY/VeFiN8ChHKN/ja9iDcve3wBEBrxJryh0elMcg1/OORmYr
	 2s+Sf0gmoL+FiAe199TyRiKCzhJnyBQKxSf4ARXKuYiYTkQ+p+wIfObeFusaIsTyU0I9M
	 hvDRU1pjA+J05hVSEEQkVZhtCdikbDAbRt9S5LzLnuw9qYmlujwcwKubQuwAxWOsNatgS
	 itoj7QCoIpDCteXNIK7KA1QQo3lyr6cCr1ajO1xKqArHD6faE9otBE9lL1xXV35OOeIHn
	 6ESWZMLfuIIC5rL8tbCi3kyXJO/0ws/Om1eqJpMYaqm7aabwi6a14+MMIDMImDLz+BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=na39v0OF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1076C606A323
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 13:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=na39v0OF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF5881F00896;
	Wed,  2 Dec 2026 13:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796218982;
	bh=KEGlzHsgm4bp6uXcqlDEUutQB5EsHioLLsyYJpHPEbk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=na39v0OF4W/l8Nfw4pGCmYXQ6o0o54pw5/S7yqW0duWCHwgwCdObFpXZRL0eYErYQ
	 9ZXPk6OL4Qrx9xcLUxoVwzGnXEueKU+zxdlmGIIwiDaZ5fdlzU7XwrO9IbzsFTYHhs
	 worY1mLe22KENRmaYLRXJgleQPcsZudljupnjrTvZH3nehFeI8DfgYH8m1RvQwNWuL
	 65+Biw83vWsXg08oD7Q5n+SChb2D9DVfstu1BtxfNV3eB/Wt1CyfanLyf6kdGOXUx6
	 /voDiMULPVrBeJwl/VuFbd8g0NFxb7VXSD0uv6rz9CfWJ8EpRFCLRpylQGdbLZyUU0
	 0QqUKkfcwGzgA==
Date: Wed, 2 Dec 2026 14:42:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Frank.Li@oss.nxp.com
Cc: soc@kernel.org, Frank.Li@nxp.com, kernel@pengutronix.de, 
	imx@lists.linux.dev, hemanth.selam@gmail.com, hkallweit1@gmail.com
Subject: Re: [GIT PULL] ARM: soc: imx: cleanup for v7.5
Message-ID: <20261202-unbiased-raptor-of-awe-b6ebbe@quoll>
References: <20261126153054.1022080-1-Frank.Li@oss.nxp.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261126153054.1022080-1-Frank.Li@oss.nxp.com>

On Thu, Nov 26, 2026 at 10:30:51AM -0500, Frank.Li@oss.nxp.com wrote:
> From: Frank.Li@nxp.com
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/frank.li/linux.git tags/imx-soc-7.5
> 
> for you to fetch changes up to 8cb3211effba221890c15adc80d1d49da5c0947f:
> 
>   ARM: imx: fix typo "interupt" in comment (2026-11-25 12:21:07 -0500)
> 
> ----------------------------------------------------------------
> ARM: imx: cleanup for v7.5
> 
> Cleanup:
> - ARM: imx6q: remove unused header includes after KSZ9021 PHY fixup removal
> - ARM: imx: fix typo "interupt" in comment
> 

Thanks, applied

Best regards,
Krzysztof

