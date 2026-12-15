Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346539;
	b=egUewowGlpZyX9rFH7+5UdqG85zycENltT5ySpB36BCUvk0ubCcCnYjO5srgoMx7nRo4
	 v7ISGZPxVDuH88wM0oKpOSg4/F56Kqr/9v0cjJeiwF2ZqGRVXGGzIdTAbbnKsRJINhmXJ
	 BvJW/QH00otktudp/Y/PeDVzBKNRvzwFEDxFJOTL/QOkQDlsdXmKoQRsj3pS+F+I94Af0
	 Tcv9bwCuYk2+Vf1kQm1CDhZdorn9RM/hZFOvJ7L1hCPYP3yjMnKdmYGYo1WoKE9a6b61u
	 cZhMoCN3PAJFIFGRBnf4hSNOIubaaG8ykfqR15Gi8BVhW6b3BhVC7q5LTl9NprQKjsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=uKBuKEVEw7EmA6eFzVJTfXZKXvrbTmZEm4dMoOOzodA=;
	b=mh7TZNCyRs7ERpVj+tpw4++eE7SxVEHpccEwuSlHrE50XqhR0k8rOPijIBDUvS7QqzWs
	 7LRnAf7RQ4WV+UQypTcqqHThMDc+r4/jXe1D461m5EJwixvFFxp3biXmCth0OX8qP+91R
	 FKuEJI0wd4od6Qcyl5aYSbIW0r0U0P/KeD+PZFnV9dXsrNp+F/DILhPycaz/v9LFgdZUM
	 bXogHII7Ymw3revoQzNJypo2MkeHATrQkI/ZoPW+Xft2zr3xsbRovqkSfzpia+ZU8gkoY
	 vNM0WA25505F20NWecwa0HSwnT/WsEsKWpBx2uaAqZiqUPwAcihU2c8ZOiwRGLgO/Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mechasystems.com;
	spf=pass smtp.mailfrom=mechasystems.com;
	dkim=pass header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=S4u9ZGe6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DA7606A69A
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 14:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78DA7606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=S4u9ZGe6
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f9938cso855828c88.1
        for <imx@lists.linux.dev>; Tue, 15 Dec 2026 06:55:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797346538; cv=none;
        d=google.com; s=arc-20260327;
        b=fm/vrkxDt6EqN7uMvYFhUNzpyBRhArCMk9QY06y05q1QmYUffAfC5biTA0lF1KN+mU
         KxKDExRwu9x7LsxRHFaXcMuUbd1EHWIB+4yNfWr+nGJXjvbHQCMg6TEJRJW+kjqdINYW
         ZFLZj+AzY3iFwW4gPKNRUTqr40cjeKjEenr/mv9x6XZmTS/osbrBuFIf71411JbBQFkD
         xp7fDX/U3I/4rVJSgvWENKRkGEhHh4FXOX/09oaQrKisxjutj3p7pifPHAHO5qxSeyO5
         PZlEZ8XCQJ7MQzPhsWgaUq9ZJdy5NGeA6gdrclVkGCPPyI95Cg3FSB5Afp6fdKUQbvli
         ZL/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=uKBuKEVEw7EmA6eFzVJTfXZKXvrbTmZEm4dMoOOzodA=;
        fh=CaopG135jVASjN5rzE3aJPDZLnjiWhR8+tj6K0yf1dw=;
        b=icNv26riKBwKW5Hn7HVN5auJrhYmch7xk63bfbTWVs7srTCKGiautk8xQsNkaO0I7O
         zuVTLbLUV7ZWMggniLuVDTTePndQUG2vFoJjWoaAh+xlNkC+JXbmWsqSRFE7RSjC4bNe
         kfQIQEv45DpV80A2kSYgUuqz/RYI6PEgvCcjcfohRy9LQ46GvwP1470cnHgL0sgAYA1w
         j+z+MfINhWJsm0rXum5bumCjAU8FLew6wQR95S4H8WG3Tw5PMuQk03A3NPPrDqZj02QA
         Okr3azFpfL73Py8FVFKo2xi1UbR+QK82MJCYHOLrwDNTqLj8WTlDFGzI4aHR+2sKLu7C
         FuUw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mechasystems.com; s=google; t=1797346538; x=1797951338; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uKBuKEVEw7EmA6eFzVJTfXZKXvrbTmZEm4dMoOOzodA=;
        b=S4u9ZGe6fm+ESO2nGnBTJJfqztvSQV4ZCBj7e8Mboa7wd397/syaNf5Iwi1tsQxX06
         snrx6sNQIAHA7UTkEyLiKXCspxFzuFNTskkj7DCcwNVQOIa6l56V2Bja5r+0IxiJk8Ne
         fECXVH/YfLei+cVJlu4V5KtlqCsrQh4kzNoWinBahIh9KNkyPZJug5tV2MO3365ThaYr
         HpBX2KN4o2+doyVLoG5ZMIpzR3am/Dl3l2wlyQnbGoSxw+OnoEmbgkRgQWB3qy0yHNV3
         vzUstbpp/epFjcFXdBHe5UAD+WhrtzBC7TzP6XnIj7p2WpjdwOoZFcN6DpbNc5tN0bmN
         DSuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346538; x=1797951338;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uKBuKEVEw7EmA6eFzVJTfXZKXvrbTmZEm4dMoOOzodA=;
        b=yhasjvmf7X0sn2cP/k7Zz494RW/rZg887MER0//2sPSqD27GwXPLeQQvS9KSV65Xm1
         2G3vVpNX0tRiLoVQI+0u9eBGVHIzI6k198S7344EkBxhe0r4UakPda7z0g1fNpf0g3Ka
         ZT/Fm5Ye24nGhdexU8Hcj9YrtHPNUHoMyf7NUe2Is3mnuCxoBUHbFfITk2U0/DzqQoIV
         BdQXcRb3jZ9HpZORfa2pHdBItuRvEfYMyPc4F5uq6ki5YCDP6z4lOqlu3iDHKxzp9fkz
         iFORnri3HoRyEkgSU4aPdBcnfrGCFIBiKBmDujyMdiIQj5ZqZnRnQpGVziTamKjt+zIK
         /1EA==
X-Forwarded-Encrypted: i=1; AL+hErFohHn7yTJpXVShYrny5zvdbDb/CPY6sT/6nWVMmtpXOtn9Q+QZHALe9VfNjq2RIFHeh58=@lists.linux.dev
X-Gm-Message-State: AB4q+uFzjFnWcAQIq05Qd2x0txAKLXW1IHbHHlYVvKIkuEU0VflpZQD2
	ssubO9IAzxySzb0b8wcwYtQX06ERGIdBnkn6LjICQMlKXIZnoY8RS32jkJ5sFpTSd/5ArNNWRGt
	Xxhm/WWMT+x4ILkQpPFpWKti1bGPXoPPYRkJ0E7bfaA==
X-Gm-Gg: AZFdTZdVQzGt2Ga8OTxTWusPvaNd/1uI2cNoK79m9IfVDs3zp67wtkpflLKbdvZeMX6
	PHwFbnvyX8EUOfwIas6NgkuLNt45+VD4IpYQUeFiZEZE2CkyhR+e+9QLl7sGektxmD7h1LPLPIw
	lAYV4BfK0x7+rpCtsJfdOeAkxcJ6fK1KBalY1f6SDFBuACXNbaGUtWtW6w4v1id6ODfSO1HixOD
	mPvU2hvpvVT1ChCypsJfPgbF9Z4fcRJhkTx4ILJ8SGdOsPrKzaYsYenPh9c7uvNO1tg2tbyFfle
	t98DXZ+OM6eVT03sjLaI7mAtATA/b5035t/Gjd3ldCdo+NmmQ0L5HV9nb1qPjh1pEuZpw3m4e4J
	YATwdcl7gFwTnczbUT1JL70a1bu66PVCMAzGc2VqC/M+pIxlnm3ixqhIJJYoGW8G9MaYxLaQL8a
	jvIxA=
X-Received: by 2002:a05:701a:cbd2:10b0:1b7:7922:68b8 with SMTP id
 a92af1059eb24-1b783b10614mr1935027c88.5.1797346538277; Tue, 15 Dec 2026
 06:55:38 -0800 (PST)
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
Date: Tue, 15 Dec 2026 20:25:27 +0530
X-Gm-Features: Aa3M54oL0as73XoxVugcYbrBzq7RUzSORc-K7BED7Jiqp9sJfaXCj4PpRyJGxKA
Message-ID: <CAAPs2HRD0tdyT8sz2phFUQhkSPQ_nx7+GSA=OimAqV4kxcyoeg@mail.gmail.com>
Subject: usb: dwc3: imx8mp: avoiding xHCI reinit on resume without USB wakeup
To: linux-usb@vger.kernel.org, linux-pm@vger.kernel.org, imx@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Ulf Hansson <ulfh@kernel.org>, 
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Xu Yang <xu.yang_2@nxp.com>
Content-Type: text/plain; charset="UTF-8"

Hi all,

On i.MX8MP (Mecha Comet, dwc3-imx8mp in host mode with an onboard
GL3523 hub), USB is not configured as a wakeup source (explained later).
So, the glue's power/wakeup is disabled, and the dwc3 core child is never made
wakeup capable, dwc3_suspend_common() always takes the dwc3_core_exit()
path in system suspend, and genpd then powers off the HSIO USB domain.
Every resume ends with "xHC error in resume, USBSTS 0x411, Reinit", "root hub
lost power", and port resets on both halves of the hub, costing about
~2 s on device resume due to the reinit. I am trying to bring total resume time
down and this seems to be the largest cost.

Making USB a wakeup source doesn't seem to be an option: with wakeup
enabled on the glue, dwc3-imx8mp arms USB_WAKEUP_DPDM_EN and the
wakeup IRQ, and the system wakes up immediately after entering suspend.
I don't need USB wakeup, only for the controller to keep its state.

To avoid the reinit, I kept the controller and PHYs powered:
- set GENPD_FLAG_ACTIVE_WAKEUP on the HSIO USB domain in
  imx8mp-blk-ctrl (the USB PHY domains already have it);
- in dwc3-imx8mp, behind a `keep-power-in-suspend` DT property, enabled
  wakeup on the dwc3 core child only (so the core is kept instead of
  dwc3_core_exit(), with no wakeup armed on the glue), kept the
  suspend clock on, and set the awake path on the glue and PHY providers.

With this, xHCI resumes with its state intact, the USB2 side of the
hub no longer resets, and device resume drops to ~0.5 s. The
SuperSpeed side still resets, which I am investigating. Suspend
current goes from 0.029 A to 0.036 A.

How should I upstream this cleanly?
- Would dwc3 accept keeping the core powered when USB is not a wakeup
  source?
- Is a DT property acceptable for this, or should it be runtime policy?

Happy to send a series once I have some clarity.

Best regards,
Advait
