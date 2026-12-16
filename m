Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797409976;
	b=ct3LWTE7UmyJ78QalIvPduBvWz8vc8N65FmKXWYMBWbolKjrDHcg3W6AMo7VRqGMLlRY
	 VKqpn2aKPKOpu+cJinxY8Yv8SiL5F5WjlgqH3xC+9C5pXLNU+UR6EPIu3kBhw6AXBiKrE
	 uCInqd8WmtNzpdtKQLIVCO6YHsBLWc0J8QLizFIOO4eZyeqx0vv70DyhsHS3EZRUuxXyX
	 6sJ9Zf+hGRVXxHAVsWUM6dacS6KDbJoFhkv9dLHvEYNgczQ65nL3ZmDDXa42iJLAVzdI3
	 QEqsEQj/tuVAI73pbkh36a3u5UE2KTgpzBZhyWdfXIuJpRHJRINL7CS7C1tBwdA0wBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Y4YFscqmvdjOYspIbT45eatAVBXEbOavO37rHsKDKf0=;
	b=OVKUqylRJsj+qLCWLqpzRrLgoG2kuKkVQRcPUVGkFwLblqqw0z4DYRw6wYm9Ezot9MQ/
	 fKWPgLsW7buBkNObtKfua5O3oHWhskurt9N5RiRb8HUhE9BAJGRn2yD1jj54zKSFVgVBa
	 zHzAP0+fvtYwCkix4aTZF3k0Wv66lKVXxNXPiQV2iC2F3cUoXtuiO2nZGk3ecJHAexg6g
	 AVBRlX1cyAVx3m90T+Gqwx/x+wrA2R+2oX3KwSpWoAfoy2PB4QORKuOmYGei2qzfRkZz1
	 qNID/ROVv7/wscsz2QwnX4tdBvgGNjWIoRYcuyKpH3/FKSemkpSglopaKPh7dYbYjlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mechasystems.com;
	spf=pass smtp.mailfrom=mechasystems.com;
	dkim=pass header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=Ba7qxlIm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FD2606A31F
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 08:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89FD2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=Ba7qxlIm
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2384412c88.1
        for <imx@lists.linux.dev>; Wed, 16 Dec 2026 00:32:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797409975; cv=none;
        d=google.com; s=arc-20260327;
        b=FgVjtwgsrqOvsyyGujzVwgWulCFZXY90ZJZyWnElYmLp1KLPwPqHXMDPVOu9luzWck
         ZQOpHu0VPEahoRKRi/WYIV9rzmZbR1jwG3HWgzpA4coddL0W4ifyBl8hRrQ9fnvfWzhJ
         Kb9QXPtwD8v5Z92KFwl3/U8lm1FeASiz44o/oWysj7MbpILJwRJCoS3Y42iXewkPhvxg
         rCDzrR8dsgfibCQB+D4Q3eKwHvRKs9r4oOmDT7pp5oYdz4SXEC9lyQUyq1vndvono7mB
         3zxLRnSXjXgSciYqZVF3sAp63FXMEyrzR6mbpoUmdXta88AAHHLb0jdMG/ktvkZmbSE/
         b7OA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Y4YFscqmvdjOYspIbT45eatAVBXEbOavO37rHsKDKf0=;
        fh=JdKItWyu7cM5kS3zJwYnEgtru+54K3gAhxa3KTSl9jI=;
        b=Btt9wWW5e7PxlsWMQqT9c+bePtOFLF+mFluJTUvlNzAd5VzvxfHrV68GomFtOAAcC9
         Bnb2+Ih1CzDE4FV+wd6mzTZMujm7Z7K425yP1/gKZb3TnFs+3tnV9x6HBU8wHXfQqt8L
         0WXw/HtfNvHaXDE/t/4gR8fyyLsp3n7+nTpIHu6PgKM6dWKas68w6mnsehwp29KwGEvF
         6DVhdH9HXk4k0wm8tcLBM7DcJ/+X/DZwa8LxmfHHdvJ+IhixfAEy6aJN2pEJOXqOQQ4a
         nes9Wy+e8n+cg5g76iWl4W2sxuUFOH2hyJNm0iHISEXJynHk0nTDUidvdgaH5FjqBw97
         Cg0A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mechasystems.com; s=google; t=1797409975; x=1798014775; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4YFscqmvdjOYspIbT45eatAVBXEbOavO37rHsKDKf0=;
        b=Ba7qxlImxXl1eO1EhCpbvoUhquqaWeYQtMqBMzp6dJaf3A8sLSkToE7Fvm97JMQm3/
         eXhRABzkNtSVCUl3Rmp3YyiTAkqjlCWMe9CiNW5AsF9jg6zNccNtmiDn1jbMDGe5Rajy
         6fARg/NeC0EkoL9egZUz5F1XUV/JS/SDWPcDcP8nv/fBYrD2yi+zAqg/u/OChBGxkNcD
         JCoUYI0keNYOkABPGaDhnMY45dT4Zu9qcRkh0N48O4TBKHbIGdSNxBR8mNxtuNaw2EQ4
         GUdn1IoPS9XG3IVUXWRgan62q8vdhTBXXfCX5eq0FIA651G+MVA01mtHE9QjuvliRkNJ
         FZdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409975; x=1798014775;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y4YFscqmvdjOYspIbT45eatAVBXEbOavO37rHsKDKf0=;
        b=FdVuj4yIdp1d2r7GUTVEMFtA4o/3qg3WCg+4c4q8Z9UzLbLBprBADzJbWdwXRCOUMn
         fBIqe7Eku294VBs0axRkIiY1rktxZyAp9yOhu60Rf4t2oq8aY8x2qQ4KPcCiqeVnaXbq
         5IJ5K4jNdfcCFVgY6oqwGmnd0a7od50WTYfMvOQW9jKJD5nbtD6HUAN5v3m6ulnWmCbk
         Og/hbvtice22DFDNu/DkvITPczpvOr0dVSlDc5mUJSRYYCmVoEMYBlHKjJ8IIqSl4OJe
         xBXQ52mWJUa3o9YwO5+oUrW0brONOEA8is/XdKIzLj+c4nO2RL0LTugllzXafCmxAKd9
         44HA==
X-Forwarded-Encrypted: i=1; AL+hErFFyslDVmfa6OuESbuGgeqQxfhdf5RYVKv+A9/JErpystkIyLQt6l5jy/pGmh/cI57cdTw=@lists.linux.dev
X-Gm-Message-State: AB4q+uErERUU36yioFM8oS0en2hpfvPdka857YuZyeL4BAQ9gx6Nv+r1
	0MBGA9klsA6oLED03pMT5ueoCyjbM6qKwyOsxZG4bRB6ZKqbnPMcJSshGDGB54aQq92RQE2XShg
	529U4SXIMy2OYwPpsAl1bpxCNf/+FXZlDuEHZBrGjNQ==
X-Gm-Gg: AZFdTZc0a2M3mwJI3dIny/YiVcBslm/K6pwYbhQADKlkrPgWPrs3VHKIpvb8s7g8Ohk
	OiLMqcLGcGnrmmY9DVOQBZjeq/DNKaGn/1KXUD903fxbQC5qN05oa1j+0pc8jPzJYejDuTiWA2p
	ZCZ6BpMVBumoF1y8fDH2qg3GAVX6WWOW2gJI61bPkEnrpn3JxZXZgZwZ6MtTAEaqkwPy7zOHT45
	fKd+2OcQ/rHBmA9htn5dXUY/hH+9dqzS6npGtq0hfr24Yuki0KXJwtdIG5daqMZowIJlGIXfpkU
	JMZmp0wwUeHP6aupKX3v8Z73Ul1xuMPbXjoVXLJqQTNrKR2elD7k4hUCfcnsUU1Qi6Ev6fueLSR
	HoR9qlZSUI2TSlK1jJi93sDA/0XYawHAufSt94oKZDA37nWHtoWXo06AwGw==
X-Received: by 2002:a05:701a:cc19:10b0:1b5:e38d:302b with SMTP id
 a92af1059eb24-1b8edfeb2e8mr1414923c88.27.1797409974557; Wed, 16 Dec 2026
 00:32:54 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAAPs2HRD0tdyT8sz2phFUQhkSPQ_nx7+GSA=OimAqV4kxcyoeg@mail.gmail.com>
 <clr2geghoxwnvf3gwzmrhipfoyeaeivkxlzjbmp54v3i3mugpu@cxxack5ijdin>
In-Reply-To: <clr2geghoxwnvf3gwzmrhipfoyeaeivkxlzjbmp54v3i3mugpu@cxxack5ijdin>
From: Advait Dhamorikar <advaitd@mechasystems.com>
Date: Wed, 16 Dec 2026 14:02:43 +0530
X-Gm-Features: Aa3M54oQ2iR1a0ka0_3ZSmX3XWOGYJmlJHH0LWkL271-3njKnsS8nJzTLo3BLqc
Message-ID: <CAAPs2HT39TyaLJZ=iYCc8V8Zz0dabao0VejdhdyPBmj22hBJ9w@mail.gmail.com>
Subject: Re: usb: dwc3: imx8mp: avoiding xHCI reinit on resume without USB wakeup
To: Xu Yang <xu.yang_2@oss.nxp.com>
Cc: linux-usb@vger.kernel.org, linux-pm@vger.kernel.org, imx@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
	Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Xu Yang <xu.yang_2@nxp.com>, jun.li@nxp.com
Content-Type: text/plain; charset="UTF-8"

Hi Xu,

> Could you explain why the resume time matters for you? Just want to understand
> more usecases.

The device Mecha Comet is a consumer device, so ideally we want near
instant wake from
deep sleep (think mobile phones), the USB reinit holds back the wakeup
sequence and causes
significant delay.

I timed some runs and you can observe the delay (in milli-seconds)
run  thaw_ms  xhci_ms  usb1_ms  usb2_ms  hub1-1_ms  hub2-1_ms  ss_fail
1       3226           0.7      136.6         204.9         450.0
   2864.2            1
2       3224           0.8      137.0         205.0         451.0
   2867.0            1
3       3225           0.8      137.1         204.6         452.2
   2865.0            1

```
[   80.208663] xhci-hcd xhci-hcd.1.auto: xHC error in resume, USBSTS
0x401, Reinit
[   80.208680] usb usb1: root hub lost power or was reset
[   80.208684] usb usb2: root hub lost power or was reset
[   80.483189] usb 1-1: reset high-speed USB device number 2 using xhci-hcd
[   83.015586] usb 2-1: reset SuperSpeed USB device number 2 using xhci-hcd
[   83.134731] usb 2-1: reset SuperSpeed USB device number 2 using xhci-hcd
[   83.406141] OOM killer enabled.
[   83.406148] Restarting tasks: Starting
[   83.407259] Restarting tasks: Done
[   83.407336] random: crng reseeded on system resumption
[   83.407520] usb 2-1: USB disconnect, device number 2
[   83.407774] nxpwifi_sdio mmc0:0001:1: bgscan already stopped!
[   83.435375] PM: suspend exit
```

> I'm afraid it's not acceptable, especially for power-sensitive user.

I understand your concern, that's why I propose setting it as an
optional `keep-power-in-suspend`
flag, similar to how mmc subsystem handles it. If the flag is set in
the dt, the user can bypass
suspend for dwc3 core and PHY, otherwise things work normally as they
are currently.

You can have a look at my commit based on 7.3 here:
https://github.com/mecha-org/linux/commit/a59c1f748b1c4d0fc23931129eaffdbc45671b49

> I just post a patchset for SS port resume time issue:
> https://lore.kernel.org/linux-usb/20261215111009.3748103-1-xu.yang_2@oss.nxp.com/T/#m4f60a6e2c8c002bd2ccb5440c5678b61f011e698
>
> Can you try if it works for you?

Yes, it fixes the SuperSpeed problem here. With your v2 series on top
of usb-testing, the SuperSpeed port is reset once right after the USB2
one and it never disconnects:

```
[  252.719582] usb usb1: root hub lost power or was reset
[  252.719595] usb usb2: root hub lost power or was reset
[  252.998286] usb 1-1: reset high-speed USB device number 3 using xhci-hcd
[  253.258639] usb 2-1: reset SuperSpeed USB device number 3 using xhci-hcd
```
So kernel resume goes from ~3.2 s to ~0.8 s on my board. I'll reply
with a Tested-by on the series thread.

Best regards,
Advait
