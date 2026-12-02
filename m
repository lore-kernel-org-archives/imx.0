Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226433;
	b=0FJx3U8m/LVLbOhIXDT2ZaWN3VQL8RdpfIHDyYCB2m3aDU7VNHMBnzrCcCFYcoaunOrz
	 GYC3afRKNi2bBeoQ7uoyvrVuKQU21TDl9e9zsilpFC4o5bD5Cqy9bNc8FvFLHe7M5jiPd
	 oyiFFu8CgPwH6kRx14v1LUA2bH9aEttqAOMMCW8UaL+aQ7Y3qUnCHMnW1LtCM0fGRi0pD
	 o0Mw+X7zhPtPmgy+FV0Ug7g4OMQfXUUnw0pGHKlqyz1Me7sGsom6qs/6V5Tw8NFPXq66C
	 vI9f8ysf4KPoXTEoiN+/15mXkBomdvg6HuW24qBMHXzn+9Zt/UwFXR1WxFlNsE08b6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226433;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=RWr55VI1izHLpz8WxT8Wx2UgBULvi9wDfK2FK81Iby4=;
	b=wwBASrniBW6zM/0jMbs+n8aEyKoRQDqajSsYZ42CEFBFyUgIVVUM0K4vN818XzgIq5Xq
	 SRzoxOApoC9528SqPIVnlVNCsSnZ7mWhk3q4cD9ZtTr+OViKP7gFzx2VVFRj5Dua0Ig1/
	 EQyKHzMZKTVRZFlIVz3xBPSYcgxAz799todUI8KhsY1ula4BVYBcwDwMSDF1xhY4Rp7zF
	 jQIy7MGbQ4XP7fmbd7hOivDsJQE9uznFxNNI7ghY7M4zGQRdyf9TZ8lCQws8JsUOzqLsk
	 OYR/yZp73JM00RG8nkCLX6JyBccsyfaXEZs32W3gUdRMnjU1e58B7BZOhJfbLVasK7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G2Q/vyGs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF85606A31A
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 15:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2Q/vyGs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 999591F00897
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 15:47:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796226432;
	bh=RWr55VI1izHLpz8WxT8Wx2UgBULvi9wDfK2FK81Iby4=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=G2Q/vyGs3Io23AAeWwobsZRNWcjiJkGdbn94niHEIMDc5wJCFvFBsjwhOrzhM3amT
	 TPCxgxw5u59EGLA7Tj+zit/uhwjA4QkVslhbULe0gj2CQgqDRQNa7inEdHtdT5S1tg
	 6379gC8MkCbAP3dUhu5tLw8Bn3YXANxNzaLBt+3gSUr/0IiWTYsFq/OL3Yc1NENBQw
	 etGvEzjpmesGeE8oozq/+1EdW2ZhYTHe7u1lsiJVaUVOOizb7BLjmGuDNf8Z9nMC0w
	 VJPWLnvAqNj/cRv+eumjt93kVdbsr/Gc7NsLuCsRuFWBnXFKs3LVEq9y1CsrDSyu2j
	 20yjzitkT8ibw==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id EF43A198003A;
	Wed,  2 Dec 2026 10:47:10 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 10:47:10 -0500
X-ME-Sender: <xms:fT0QawaQMKyic2qrwD-Y-eMplvwA2jXW3U_S4k7IFS4MPW5nm1yUmA>
    <xme:fT0Qa2OKKcc_gzq7vR3jXG2TSNzJc3ecfHD3PYldwrZure9K6mMwQFKTMddciAIWe
    6OKvz0S7HNlDxcHEXNSIh-jVTG8e_UPKM3CUDCHihG8UaK9NGvFE-hr>
X-ME-Proxy-Cause: dmFkZTEQFsbdtzEOmHtMwTvE8bnS9yPk1SIBi64KvglDOAOMksbMTmCM0+v2oc/g2d+Mk0
    RRBmmo2u1AG1X72/610EVoRso84dHh3m2KyyDVm73F0r3DCU3rDwwkd4Tbrr0++QTBds+V
    qyNQcz+ZcNOJV4AWRn1AwEcMxlXR9g1zLklUql2MMFUMCnIyT0SAESa6uS1EMVdfFHeZVI
    8zf8A4HTYg/CIgbqcI6WDPs/piZtjHvRUnJu7HcE0X/Bxk/3ZSohX/Zn9xK3cR64Aoi5z5
    xIcTNyZU/NSkT6Lj4APpc7RGqu2EmeuMUfH5rzQ2eAKLtLSW2PpOPTctYaUhW3Vg8CYiO+
    emL/HpldcB9T12ButyrJj7w6xl9MBv3H/ZMJtFhvFe9AInbdmfVgIO56D7C9ii3KBTPcEB
    OcPfC9TLU8MKURn2s2thkNlyjTWF07Op/PAXUkCr1L1QIoJrE5EpwSbogEKtMvRDO13sda
    AaRYwP5ZYNjuWzcWGYumcJZ8O7xYPGSlsGnAsAa/Li8p7XXqeHiZ2AWqHTyE7NwNQ7mK2t
    24K5uuZr3cK6TYLF8f9XVo3PPf8yxAdd/ZTTr+MbiiiSN+QFwLviMphrcbyUalLt0t6vsQ
    WQ4XM2Wh31uuLpdueblZ6M88ExnvJMBwV7K3lHn0q4Nw5ze54gm2jPGLzXVg
X-ME-Proxy: <xmx:fj0Qa7AoewH0HwE-SXZSQCavYcrj5KAoGYEXZHONfbCS4eoovdhRiA>
    <xmx:fj0Qa8_A1LhHhI07oorJ94LdqJV-O-hS1m_F3wCMmWfFywaiwa2XMQ>
    <xmx:fj0Qa6Elj6AmsvRob7kwjMYP2IIMJA-NlHjrAUAKvGWioXxJpONeaw>
    <xmx:fj0QayOSWmKjQQgOItUmzrLM1UetwsmY3HSyCbVGDQfxy2tnQydPeA>
    <xmx:fj0Qa8c9MvXhh_icobHx5rbekdaICaJxpHBAYiPLkY-c8Z8EIVyfcfUx>
Feedback-ID: i36794607:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id DACCE32A0099; Wed,  2 Dec 2026 10:47:09 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AB9Ldk-cy9c7
Date: Wed, 02 Dec 2026 16:46:49 +0100
From: "Arnd Bergmann" <arnd@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: imx@lists.linux.dev, "Frank Li" <Frank.Li@kernel.org>,
 "Ulf Hansson" <ulfh@kernel.org>
Message-Id: <d3c87d3b-3b1e-49fb-9da8-b39508c3949c@app.fastmail.com>
In-Reply-To: <sashiko-outbox-246105@kernel.org>
References: <20261202152437.664948-1-arnd@kernel.org>
 <20261202152437.664948-2-arnd@kernel.org> <sashiko-outbox-246105@kernel.org>
Subject: Re: [PATCH 2/2] mmc: convert sg_miter user to SG_MITER_LOCAL
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 2, 2026, at 16:30, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mmc: mxcmmc: operator precedence bug in
>   mxcmci_transfer_data() flags
> --
>
>
> [Severity: Medium]
> Does the flags expression here need parentheses around the ternary
> operator?  Because '|' has higher precedence than '?:', the condition is
> evaluated as (SG_MITER_LOCAL | (data->flags & MMC_DATA_READ)), which is
> always true and passes only SG_MITER_TO_SG to sg_miter_start() (dropping
> SG_MITER_LOCAL and using SG_MITER_TO_SG even on PIO writes).

Hi Ulf,

I've fixed it up locally. Will send a fixed v2 after you've had a chance
to look at v1. Feel free to apply patch 1/2, which addressed another
bug found by Sashiko in the earlier patch.

    Arnd
