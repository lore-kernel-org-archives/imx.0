Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797412197;
	b=euXxSNmIcLWTEb4K8x96M+b9tXYzIbqPk/rH5PHgH31h/Q3eiSLLB/oqK9w9A5SxQNzq
	 gHph747nhtWXZth5fo8UcWeK5wYMs3BGE9veF6nkA7gCgQ5IFfv/DAJ+B5OaG6DAl3/KB
	 46+XVVxdlhJYKuTgoIW13VjoRFIUYI8biPpHdRQjvzlQVLthB2wrCgBZQ7pMRPwEscoxz
	 deqRd3BgnwxOBccLMZKAWruqgfWlt+U/7U2UuFqd0+lEyYUZLQ43LNo+xw1gpkFzTKquE
	 n2jdgcx7i8nOVOLCmAok/UPSZaLf/sAHK5m7XDySjyDItNeNimoO/H1CcwA81qE2E7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=RN9H2l18fXq0NWHfrv0hzET315yC2ZvbEmMhJ8dN7jc=;
	b=uPEFDxNpGbSnGf/OMrD4U7rwUVDBS0OMqgkl3X9d7uqlcJHne+y7aF5YAPaE8hfIf9pB
	 TCxdlCUIsAs+06yiExW+H7smkvJAzNt4DK89OvP2qV/od+sTB0K1k5n7znGbFArx2iIos
	 +2JzpRgnK5CWQxAUIFBjMGp5ugvBPJ2ZNoWUsKE7Fxlyim4FQHp2X7qcx/j4u9BlS1tsC
	 nrMwOOjYQfPcPbbHJC2IlMT/S64SPSelA8zETWNJU3jiN+wlXE6zq1CM8gGuGfuC+GZ0s
	 3blzKY3Xvru3Uamu+rsUmbJJDvtwUigFgfYjs6u97tCtxOxvi+Lxmcn78TJ89rcEhiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mechasystems.com;
	spf=pass smtp.mailfrom=mechasystems.com;
	dkim=pass header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=v9x1PKRi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B1D606A31F
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 09:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B1D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=v9x1PKRi
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so2640598c88.0
        for <imx@lists.linux.dev>; Wed, 16 Dec 2026 01:09:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797412196; cv=none;
        d=google.com; s=arc-20260327;
        b=LBu2D2h3vHNlU6b95U84qnIc3jWO6c9GoBZMP9p36j5sk95PR0wVzw5xyZE8eO/jyT
         x3VCQTSLepIxA9CJmR9HJFeKm5EDLHOVOFC/8g2ZSgNAI34S2DJv6pE9moSR08SdQ0HB
         M6HSaMoeJ4PsTBRnZsZA9TX7tzcZWSkQ9m5XJFFMJBSN8sDVGdPL93YLIULyxUr5n5xF
         +cJRytn5lkSXxFLoMZKpRhWO2r9ZWifsiwy1GLHcOGpS9gnChWAl5deFWAfKkM49rBrx
         KcQfEqZpC+G0ky7ynGFzgBHMJg9dGEmc5cEkPYM5slMnzZFLtITmqaEJWN0M4vqD/uza
         IeWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=RN9H2l18fXq0NWHfrv0hzET315yC2ZvbEmMhJ8dN7jc=;
        fh=UqHh4yq2oW8sJSuNSIIyW4+dCemia3rgevBTzPeNKCY=;
        b=KiD+sKQGtPSTnzReJRrx5rK3Wlth7smCEswOtstb9XhUYPpOYP72F+DfOyk55xrcjU
         p1LUniORZQnl6jo7wFyet6JzMnks5WPoE9MyEfxXNqPpbH0b7wenrgZL/F2ogmosmvDf
         UyRfRbBd/m7xW5ZSCUvdH9o5cDnHnETOoYAYtnY0jTCdRiRmw6ifOkWNC1xS1dBN2rh0
         wAjyPBb+CCw0cVaEjvJ4BXazS16th6uxIsjGBF8X8NSn/1kCfdBlrlkblzP/ZY/vmddM
         N3ONQhhasmsz+va+hH9FeayMzfUOUN5SZ4sEZaHF+riwpAzxmIKqgX2PyepWC3+mqUu6
         aUQA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mechasystems.com; s=google; t=1797412196; x=1798016996; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RN9H2l18fXq0NWHfrv0hzET315yC2ZvbEmMhJ8dN7jc=;
        b=v9x1PKRiYD/zDynnGwDZ6yc98mJrKYrw2/wS3K3Dl/G+2bNKUEBMhn2lJLq3ArKQKX
         HI9fgS3yKgqxSNVafwslJClcmSXkL9OTQnYsyDtMg7oqJAwsaM09NW58Vp5kgRbNBvOB
         K4NoEk6eXp9A7Q8/Gxi2KE9aRc2HxkgB2FMfpa8A5FMxQjeqnLwuPT4x+YtnBsmlNDsa
         CE4yjmk/ErAXsJjw39bMrmXOpi8BGVQmN+DCm/huAc+6RQEpcDB66Qrp1Jqm2sl2Vy57
         843YTFSXMlBhTI994uTsotZ+EDSsP3+QGoyfMDgOItGwmMu4HUb05aO7YN8XCHdllEyo
         QW+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412196; x=1798016996;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RN9H2l18fXq0NWHfrv0hzET315yC2ZvbEmMhJ8dN7jc=;
        b=0OMS4KrjNUQHd1h9yhcavWZFn7/jq97/2cGCvD/rFufOfStzmR4h0tiPHCx7zeWStt
         OD3LBDjXHrOOCK3xN1eL/pau4cYE+BFj6geNjVPBGTU5G9uvuhIwXDxMv/vu+j0mB9cU
         cCTGUxOgljgsbSvva4UqxqXz+PwL5yZ5Lg5WGg91gza5TYCGg1z2rkEQo91uEGjNNGf6
         0+6TmUzA6Gx4bri8+Q3ODoa9ii/p3JVeWu1W1XnPMgh4PHZ/O48XpVgBbzZz5kVQCqsM
         dg+w9LbDAWEh5Quf7zr8aTK1UugOm8ubVhSaRW/2S5R2bTeQHdpI46PpmgbepHq0UyCd
         m8lQ==
X-Forwarded-Encrypted: i=1; AL+hErFHQy0A4es+6JIO34wdEdy9n3qPgn4TaBGDOxkQ3XavS7JpJFVn57AW26XJNMfileE0iFc=@lists.linux.dev
X-Gm-Message-State: AB4q+uHVrFgZ+XItqGd+vLSIkJKGlblHZJZy9N6MzzZdJ0NtRLdEfqfl
	qJnzQpHx2Zt4WaZ/TjV6bryMvf9UDsGBdRMadaMUXxtaqyjLzk8Re4/7lFE6T6zSVCzbTSeKdiM
	zG1QkgVC2zrPacbmYsOsRwTWa2H+uh4jE11SjrT4JGA==
X-Gm-Gg: AZFdTZc7rjpLeNbmgjhjkbV3O8nIP2nKCN8ibP3FDTiIn7ky5oSZCgNGi7tyXj3jXcr
	MrZKQLXgEa90OeUeoNYlzvL/iAn6sYuhg1upwFLqng6grFw3RJPy9zPsEj5Cbjcl1ZWkMC1Co/z
	ndb9LiWxkLDUZV3A3ysVRjmr0qVUGc4t2WbwDSWkoVbffG+XlmfZYamJVATBUkL4MqbyZeWDDId
	GVWyPnb9bRyQPsM28z1VCLqUsAeJbQOoKwlU7fb8SUujKanaoFcRl/CQYSWd0cKucd+7p991ldO
	eaUA77Ha4lZjkfpcYev3lzJCtgEybanVjrcoY8wmJLHqCYdQls8NJp9NecAMligJSme/D7aSSvT
	1IAvK+QTuvuJhVLzncjFxTGAbtFaKqro8HakRUEyp5LLiPVZJBtx2nOIbqhSwneSjxm6eDqnGdS
	6Ovs0=
X-Received: by 2002:a05:7022:7f0c:b0:1b7:7922:68b8 with SMTP id
 a92af1059eb24-1b858b7267cmr1869105c88.5.1797412195873; Wed, 16 Dec 2026
 01:09:55 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Advait Dhamorikar <advaitd@mechasystems.com>
Date: Wed, 16 Dec 2026 14:39:43 +0530
X-Gm-Features: Aa3M54qqD895d2JF-Kd5FJUHYHiqSMYrmd0UHA9hoIjVyhKivC7sVa44kWkcyAc
Message-ID: <CAAPs2HQ+nqWL6a0htVK1qfFNhsdfTmPPrLW_zYRNANgaM6fBiw@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] usb: dwc3: recover USB3 link after controller
 power loss
To: Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>, Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
	Fabio Estevam <festevam@gmail.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, imx@lists.linux.dev, 
	jun.li@nxp.com, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-usb@vger.kernel.org, Sascha Hauer <s.hauer@pengutronix.de>
Content-Type: text/plain; charset="UTF-8"

Tested on i.MX8MP (Mecha Comet, onboard GL3523 hub) on top of
usb-testing. Without the series, the hub's SuperSpeed port stalled for
~2.5 s on every resume. With it, the SuperSpeed port resets once and never
disconnects. Kernel resume time goes from ~3 s to ~0.8 s.

Tested-by: Advait Dhamorikar <advaitd@mechasystems.com>
