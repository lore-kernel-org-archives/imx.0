Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435297;
	b=LL4iPwfE7IIgewrwcSLAWAAQCglJ3nhYMSe7yTraY+vepVylpSR19pXlDWtcoa/U1WP6
	 Jb13ELhAcyl0hsvl+8xB2PUWbxwCK0FJCHQ+N55DQyv/Gkhu8e0Y6zd3K6me2LAU4jSPz
	 BtC48OA0cvp0d+z9usKgJmmuXOlAL++XLt0bz5pZu/nF50ZDbFa6Pdy17tKH6Qf/T5lqJ
	 tQKHg559rcbci31rJ4XaCABf6O/rfanNwmDmYYDBkybmRLlSVxa6EyaD2LqM8FFMLIb69
	 A5BEe0S89aUM2mqU3762B3BkT+6ociaP3j/bNB7t5KBCbJv9QeOvm8RkjrF92qEnK9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/h2Z6+hXT2N4V/8VHSd9OClLPwxgU6AhOtv8nlB9x1Q=;
	b=AGnRUtlCuqGHDgdod3ZWgb64lz4y0SmgiWHzEl1nW575DLHVu1gtqlcIJNCJo2TxGcnZ
	 TyNir2yfSUXHKomsVR5IRVMABIzB0AEUbPfQS8012eLccCFoicKH4aGuUWtMOG2FSONNP
	 akHETWEnUiVTNLPO+5MVJQk+LYj55wP2SunsEouK05lSEBSDhJw/nRtQqG9a4J921jg8+
	 4+ZnnD1jWs0lUiOmHOZXNTeTb4hyHzpe8Xku4eqaGcqmzU1q8eZgZ6igL+qg5DJEjw+U7
	 zv0ZPI5cYgeTsTWROZ6pcuUFkRF5qjUeXKOmA336oI5K0+wrM2XqpY1+CFXaj0Y/p6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZHyzWgB;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14022606A332
	for <imx@lists.linux.dev>; Sat,  5 Dec 2026 01:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14022606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZHyzWgB
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3008564c88.1
        for <imx@lists.linux.dev>; Fri, 04 Dec 2026 17:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796435296; x=1797040096; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/h2Z6+hXT2N4V/8VHSd9OClLPwxgU6AhOtv8nlB9x1Q=;
        b=vZHyzWgBKqXIxhDUxATkorDniOGNWW72kJUlYmKl9H85rnnjv/yk5mk7xydz3atddt
         Bf9CFWyrvfIOZPIYb9gkpGLJWoQaCSZeyJjPZuql964Ow5ZdYhpb0JeknybB7kh1L3fI
         I1+y3DXfSKnk9lKdZEfE7fFFHiNHCnwUkHjvjkKl6n0+tIn8ITiAfql4wrE4dIlsLLNp
         T2QkisdLM10dSOx5XUFENikq+kjN2xRBaZBoWyJpMFrDhHuw5LDE557DRejgqbt8p7US
         roOfVYR/m8ik0nB+N06bMGukHf6n+TMsCjJvagNOS+yhCuPnZpH1d0HG27UfLs9DpmuR
         0yGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796435296; x=1797040096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/h2Z6+hXT2N4V/8VHSd9OClLPwxgU6AhOtv8nlB9x1Q=;
        b=ae+gXOZw0LbuV5hoZQSSJFw4yNQyG4k8vYiPJinLZp8uzugvv2TnKSZjHgmNH2fqVS
         EJWGecx2YxEiBWGRH4NbY7HdtntwGVwpciXkWMc+uU+Pa1Bh7qcmlLRdcvP6DTgV1Hdn
         iHYsVth3XV8CjycXWCA/5XuCB3I4OzW2WkcE4vbZol5Ac1qP2jmPO4XjqNiYgbsjdFeJ
         Hr6Vjaub5eIoHZmXXG5kmPvfGHNFn5Z88WjareWzOzpIKyNqJHCrJa4BVkjjnAHbzTyb
         zIAxSoDIpNavhEUxB5iYRDvuGGFbYqvCr+zzaHrrrFwtmsTJ7mnrPrMZNvgHsAhBEGRg
         nkKQ==
X-Forwarded-Encrypted: i=1; AL+hErF0TdUzra+M3sJCFuu6Is1X5xuB0SXEzrT6HtVOXYkrXqVKZXGEHCnVPIJGbRLBFd7S83Y=@lists.linux.dev
X-Gm-Message-State: APuU4Z8bNfxU6GnuVcXpHuIvciDR/jGeX0SF9kznSIJfCDdnwZNy1dyK
	uZFKyTrwWAQJxcSoyR1//kWxlwKbRpJhRag5IQ8Qgvqzr1xM2haNLOUg
X-Gm-Gg: AZFdTZeFWConhgxyVFarjMWba7AIjMUeqL5FnrVu3ot8HklaJNi5E71djf7gcvXrr15
	ObP8hyysOTrtcb3vTqLBEmNQLARBcKyeqklMEwzPw8+RYdPZI/zPp8m7+cs0I6gdW/vr+Wfpjrw
	kKt976kIPRw3Ava9YTG/V7pMZ3nX6DHKFXIb5Qhe2j6ekKRdBqqms07m84QlOjmnwDox2tGCpEO
	1FBMUgVgqjFZ1LTkn54OGJFzsRts9QGaPZvafz3TEMDacUrIYbPtLIFfv470Ed4VMA9KVijJ57K
	ZHCYcKeByRCbl3rV2DBGhAsIeOAIMNiS2k891HqNXHL1UIUVAfmQpcXsk/0XTiMpDuTIkq662tJ
	kiMAMzQ0u8ZB++jx6K8wa2iLtgz9ifNjz/h3HdHwYFkaMtCHmJChj5cJCax9YcDb3e8VBBUxh6B
	abQ6zQnUIs6uxhHGGPOCkwY+7kVr0Xo1L55Nv+L5YeIKL3ZNXYKqJmixwhU/HwuACEJHF//yCDp
	/NfMSQe1W77pIKU+WZbXXs7sIiG/g5anFuWrAri9rSiQ0Vrz7fC4qtiFf315FM+UU9NIJT6snC8
	9AzvG567jor34znNVk85s/6cW7ZFGuNW5JsADhLTL1KpOlDdAX5fWcM=
X-Received: by 2002:a05:701b:2203:b0:1b5:c1c7:6a4a with SMTP id a92af1059eb24-1b5d70ed213mr3292295c88.25.1796435296131;
        Fri, 04 Dec 2026 17:48:16 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:ebce])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm11495992c88.4.2026.12.04.17.48.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:48:15 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alistair Francis <alistair@alistair23.me>,
	Andreas Kemnade <andreas@kemnade.info>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 2/2] ARM: imx_v6_v7_defconfig: drop the SY7636A MFD option
Date: Sat,  5 Dec 2026 01:47:12 +0000
Message-ID: <20261205014712.44844-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129234207.138115-3-pmazzini@gmail.com>
References: <20261129234207.138115-1-pmazzini@gmail.com> <20261129234207.138115-3-pmazzini@gmail.com>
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

On Sun, Nov 29, 2026 at 11:42:07PM +0000, Pablo Mazzini wrote:
> The SY7636A is no longer bound through an MFD.

Hi Frank,

Could you ack this, so Mark can take both patches? 1/2 is acked by
Guenter, and both depend on 5f828ac25ef9 in regulator for-7.5.

Thanks,
Pablo
