Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652379;
	b=cHRwwPzMpV9x8cfVRInWGXt2wdZ1neKSBQjpCkMI4/qXe/924ZFnX5vjq72WwvI8IXFB
	 aeCQgWlSqiyp3Zyk8PnL9aA2Clbanv5aas+8LK+7pOC/G4UVSoX4W1Nztk1O6BCDzbtAc
	 L4EGxBip5IegrlbZMH8jQQX7aePveXLevSa7EjjTv0LdMu45DQC06L2Yio6jqU2MQ+75Z
	 GOGfiai3n0calUwkPDyKqNE0cu8A88ANXHYwrYMe5H7jQhAJ5+j7WNMMeDXcMvjdxaqaN
	 fx5KMep/SntTwmquTwm2zHzSyIdWGq2SvHEYxVh17wahRntHWSCdpLTyI5KXHvm/7Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652379;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Reply-To:Message-ID:Subject:X-Mailer:MIME-Version:
	 x-aliyun-im-through:References:x-aliyun-mail-creator:In-Reply-To:
	 x-aliyun-mailtrack:Content-Type:Content-Transfer-Encoding;
	bh=pOHTx8YTVdUkVrIrgmpBFdIe3a+LYumaGCUB054Ahjc=;
	b=w7dfwnKBwvvqpN2OG8cyV7whQu67WgeHYk4BlS0/YbrKMwfCmjcMBNpNn3Qjuj9PRctq
	 mi7b+oQxSY/6hMKWpiMvLLr4T2ltJ5hG6t3OhOztH+l3RHJuuQr7d1fDLmRITrzuO7Pph
	 khEWwJuRc1L8QNPdX+0Ii572wMmHKSGSxui7l6b27AU6pjacw2mavAdeVmEegqx2FA31z
	 yGLRp/piJTqPOz5/TRrDj3HQPPETgjzijXDVQxieAWizL422ZVGgo1pV5q9FwmlqjLUI5
	 o9MKJR4iaNTNeVad8Q51UOb6ufWASltnri5cZOIxdhvPv29oKVzfnNJ9z/nDdZ+y4Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yinhe.ht;
	spf=pass smtp.mailfrom=yinhe.ht;
	dkim=pass header.d=yinhe.ht header.i=@yinhe.ht header.a=rsa-sha256 header.s=default header.b=rLitpNJs;
	arc=none smtp.remote-ip=115.124.28.218
Received: from out28-218.mail.aliyun.com (out28-218.mail.aliyun.com [115.124.28.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7881F606A33E
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 14:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7881F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yinhe.ht
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yinhe.ht
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yinhe.ht header.i=@yinhe.ht header.a=rsa-sha256 header.s=default header.b=rLitpNJs
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=yinhe.ht; s=default;
	t=1796652368; h=Date:From:To:Message-ID:Subject:MIME-Version:Content-Type;
	bh=pOHTx8YTVdUkVrIrgmpBFdIe3a+LYumaGCUB054Ahjc=;
	b=rLitpNJseANudDSoMeIrWt6CcecPOPGd37NPHQBPhBlg9f3z2oev2c2Lk7wWDYd69XhQEVbyViGxjrQrO4dGuDKIPqYPeT8cKmecMSHSnR2Hy8GvQjjkfmc8HeIsMt5VT5DJ6YzkpC+HBUZajZQIm1ooJRz8gla6AP/VrZ812Z3e89snNPbb1i/uZapOC0pjhduNzB7y0+RuscJtG8JXEOlHCEQusCtXgCz0c99aEm5neDtxQQipVwb/rE7dUMzJKlQH8TmD4aLo0Ra91H2+hHLSeYWhh2xfrWPrULuOn/7h7MmjTzaMa3E5TJ8IPzFL6joi/lx7e8Ts8fQ/n4gBpw==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2294387|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_social|0.00666372-0.000385044-0.992951;FP=10230697395560687515|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=chunyuzhiqiang@yinhe.ht;NM=1;PH=DW;RN=6;RT=6;SR=0;TI=W4_0.2.3_21251927_1796652367639_o7001c288;
Received: from WS-web (chunyuzhiqiang@yinhe.ht[W4_0.2.3_21251927_1796652367639_o7001c288] cluster:ay29) at Mon, 07 Dec 2026 22:06:07 +0800
Date: Mon, 07 Dec 2026 22:06:07 +0800
From: "chunyuzhiqiang" <chunyuzhiqiang@yinhe.ht>
To: "Mark Brown" <broonie@kernel.org>
Cc: "Frank Li" <Frank.Li@nxp.com>,
  "linux-spi" <linux-spi@vger.kernel.org>,
  "imx" <imx@lists.linux.dev>,
  "linux-kernel" <linux-kernel@vger.kernel.org>,
  "=?UTF-8?B?SGVpa28gU3TDvGJuZXI=?=" <heiko@sntech.de>
Reply-To: "chunyuzhiqiang" <chunyuzhiqiang@yinhe.ht>
Message-ID: <117d5053-f3a1-404d-b000-18d32c79b8d0.chunyuzhiqiang@yinhe.ht>
Subject: =?UTF-8?B?UkXvvJpbUkZDIFBBVENIIHY1XSBzcGk6IGZzbC1scHNwaTogYWRkIGF0b21pYyB0cmFuc2Zl?=
  =?UTF-8?B?ciBzdXBwb3J0?=
X-Mailer: [Alimail-Mailagent revision 34][W4_0.2.3][null][Chrome]
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
x-aliyun-im-through: {"version":"v1.0"}
References: <20261128042018.344919-1-chunyuzhiqiang@yinhe.ht>,<179641068450.164407.16800548290432956416.b4-ty@b4>
x-aliyun-mail-creator: W4_0.2.3_null_QuNTW96aWxsYS81LjAgKFdpbmRvd3MgTlQgNi4xOyBXT1c2NCkgQXBwbGVXZWJLaXQvNTM3LjM2IChLSFRNTCwgbGlrZSBHZWNrbykgQ2hyb21lLzEwOS4wLjU0MTQuMTIwIFNhZmFyaS81MzcuMzYgZGluZ3RhbGstd2luLzEuMC4wIG53KDAuMTQuNykgRGluZ1RhbGsoOC4xLjAtUmVsZWFzZS42MDIxMTAxKSBNb2pvLzEuMC4wIE5hdGl2ZSBBcHBUeXBlKHJlbGVhc2UpIENoYW5uZWwvMjAyMTAwIChMaW51eDYuMTIuMTAwK2RlYjEzLWFtZDY0OC4xLjAtUmVsZWFzZS42MDIxMTAxKQ==uM
In-Reply-To: <179641068450.164407.16800548290432956416.b4-ty@b4>
x-aliyun-mailtrack: {"foreign-track":"0"}
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: base64

SGkgTWFyaywKClRoYW5rcyBmb3IgYXBwbHlpbmcgdGhlIHBhdGNoIGFuZCBmb3IgdGhlIG5vdGlm
aWNhdGlvbi4KCkkgdW5kZXJzdGFuZCBpdCBoYXMgYmVlbiBhcHBsaWVkIHRvIHRoZSBmb3ItNy41
IGJyYW5jaCBhbmQgd2lsbCBnbyB0aHJvdWdoIGxpbnV4LW5leHQgYmVmb3JlIGJlaW5nIHNlbnQg
dXBzdHJlYW0uIEnigJlsbCBrZWVwIGFuIGV5ZSBvdXQgZm9yIGFueSBhdXRvbWF0ZWQgb3IgbWFu
dWFsIHRlc3QvcmV2aWV3IGZlZWRiYWNrLCBhbmQgSeKAmWxsIGVuZ2FnZSB3aXRoIGFueW9uZSBy
ZXBvcnRpbmcgaXNzdWVzLiBJZiBhbnkgY2hhbmdlcyBhcmUgbmVlZGVkLCBJ4oCZbGwgc2VuZCBp
bmNyZW1lbnRhbCBmb2xsb3ctdXAgcGF0Y2hlcyBhZ2FpbnN0IGN1cnJlbnQgZ2l0LCB3aXRoIHRo
ZSByZWxldmFudCBsaXN0cyBhbmQgbWFpbnRhaW5lcnMgQ0NlZC4KClRoYW5rcywKQ2h1bll1Wmhp
UWlhbmc=
