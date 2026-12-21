Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838394;
	b=kN2CfelIpPxPDDaLb7aIDU3xol07bixQNkBUY1Looe9beW97GBVTnPGxMlF/IwL5+dU4
	 pWf/kmMW2YAUKPWwGNbrb5JqPS5VJcFo8JSwjSS1CibR4qNBF98Af5gATtIIcHN5Bg6Qa
	 Y3PENWbWxhh9YGzdeTCbSPL9rMJT96t+hfgcVVGzeUTZgWYcGu0Uqk2SGNxZFVr79uPkF
	 Ju/OeygkEKt74eSIEEIcV8b2JUepzbfIaHb6IcE9Lrj/1WPZqZwkwLo4WQV2G5ZnWUaBl
	 dvgHVU+STXsmg9e1fmn6dV1w0WkOdxsX2gHnyYD8ars7E5vlQeOISfQtWj6WPUuJgNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838394;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JvYIvZ9kg3awxGvHvhNtSYD+tfvsaRdt9ikd4SFwyOE=;
	b=WF8jXrMDFvN8W8UUxc1O7TYTsSxcMuSw2IBqlfsZdW2T1lrc7LAlvCxKNx/0Xmq6Hw2w
	 WWu59KSzQ6yUkZZ2MY/J4GiKO6k9h3F/Xu/HNGmI8SGKZxI8ly1ePjOLiaTn0mnkAkE/u
	 HtQFi9E+phPJGJj1Ah93KHoGuhxl2PjTcgpjP09nBchr8opvLMdmKLKSalRIiuLDC6Zv+
	 vqaoWVKsoSrQhnE7M5hktak9R83YIm6CmjST1xaSkY79o6unYA+Y8iJo65zU8pso4FDb6
	 FrHzY+KFhuhciKV/ii19WQu7NLc8BtK1rL4dyF56/x2czCt+w/EpQKACTVldRZ63V9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGZ2Po1w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E05606A33D;
	Mon, 21 Dec 2026 07:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGZ2Po1w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD21B1F000DD;
	Mon, 21 Dec 2026 07:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838394;
	bh=JvYIvZ9kg3awxGvHvhNtSYD+tfvsaRdt9ikd4SFwyOE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MGZ2Po1wOfJZHy+MIHXW+HSMLf9pusEJiS+UbyNW8d45r+aUohgqatDqft/aDVPpm
	 1a4hJnD0Z672ElV/caSyuOD6/5EFv0hoJQ+vFlQ7k5/pSI1E8cfccw/f5xnO+krOAF
	 5q26gp6z7J8eFTBPJw5Zp+r2EZf9RE7dOE8xSNpnnOXFMJ+I1yhXUeNHO8NOzi+EbV
	 eEpQpV0fU0hZnaTIKG1I/AeUBusfCPm4yu1TOvAAvmoJK9T1L/Get8Icz2JMbIxALI
	 L4Yf26O2bTRDKsUijh8cZXHNBQHOpY61yvpxkiy8ggGu8tybJ114ZfgJki+MgD/Q+r
	 iNZdN5cnNUvkw==
Message-ID: <sashiko-outbox-281107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] usb: dwc3: wait for the port to leave RxDetect
 before xHCI reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xu Yang" <xu.yang_2@oss.nxp.com>
Cc: linux-usb@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261221072544.4187664-1-xu.yang_2@oss.nxp.com>
References: <20261221072544.4187664-1-xu.yang_2@oss.nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 07:33:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: dwc3: num_usb3_ports guard always true on USB2-only DRD
  controllers
--

commit 49d5ed266b94388900297c3df9450f3158d24bac
Author: Xu Yang <xu.yang_2@nxp.com>

usb: dwc3: wait for the port to leave RxDetect before xHCI reset

This commit adds a 2 ms delay in dwc3_resume_common() after restoring
PRTCAPDIR to host mode so a USB3 port can leave RxDetect before xHCI
issues HCRST.

> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> index 46d793d20576c..6b8c3d35bbc94 100644
> --- a/drivers/usb/dwc3/core.c
> +++ b/drivers/usb/dwc3/core.c
> @@ -2713,6 +2713,14 @@ static int dwc3_resume_common(struct dwc3 *dwc, pm=
_message_t msg)
>  			if (ret)
>  				return ret;
>  			dwc3_set_prtcap(dwc, DWC3_GCTL_PRTCAP_HOST, true);
> +
> +			/*
> +			 * Give the usb3 port some time to leave RxDetect before
> +			 * the xhci driver issues HCRST so a connected device in
> +			 * U3 can receive a warm reset.
> +			 */
> +			if (dwc->num_usb3_ports)
> +				fsleep(2000);

[Severity: Low]
As reported by Thinh Nguyen on v3 [1], does checking dwc->num_usb3_ports
alone actually skip this delay on USB2-only DRD controllers?

In dwc3_core_probe(), dwc3_get_num_ports() is only called when hw_mode is
DWC3_GHWPARAMS0_MODE_HOST; for DRD controllers, dwc->num_usb3_ports is
hardcoded to 1 even when DWC3_GHWPARAMS3_SSPHY_IFC_DIS causes
dwc3_check_params() to cap dwc->maximum_speed to USB_SPEED_HIGH.  Those
controllers will still incur an unnecessary 2 ms sleep on every power-lost
system resume unless dwc->maximum_speed >=3D USB_SPEED_SUPER is also checke=
d.

[1] https://lore.kernel.org/r/aySaHgoSU8lkr-cz@vbox

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221072544.4187=
664-1-xu.yang_2@oss.nxp.com?part=3D1
