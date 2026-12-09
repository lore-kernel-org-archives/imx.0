Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850993;
	b=tElPlULIWSpy9Ybiu1aCtusJr+W4gda1LKmYMV6f+MBlGENx2quGS85UbNPCUUiANH/n
	 uYsh0x3c2MmL0SHtUlVn3FJi81rN73vVQqPO9UeX2q0i7YEcPH5OLSnsrpCp5uwwhDC1/
	 z5zvt4WRqj3sVD3rsYX+TNFwonWvhHjnqayResOA1lIr2Gl8CYd0RpVKcAKFHXtn8mSnS
	 PSKStZw4eOWSiQUL7fsEhOKRTxTqwGYRmDAIb/n84E/dghAKbLU1VCN8pLlC/cofLcyr2
	 gSWHWnesvmKuom+8lUKye4r8zwzrwvrgqk4GZ+12W0aBB4q5gWZu7WK/ce4+YqKdBLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850993;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Yn0lShZjap1X00g452UpzeCQWo3u1e0qpYsJrAQHPoU=;
	b=iEWyFQ377m9HOJ3TMtxyaVY4fnsKN7/5IdPs3EEsLMS/5mnj+n/wfvwkvZ1DKBkMvjiK
	 8vIkE7KNTfR8oE72so94DH2ZpBrBOMdt54li1yAof6qh3BtUlRTCMYerEJYF0FghrI6rq
	 U9QQwdBRCPbjy5jq1xbetPjc+4i9LAPZiHeHd+0DkencRYe05TDVA9+9YbXSE8+Q4SWOQ
	 sWMYuC4ckW4ftwsv4RSqsTxobsBZ6tQfuhscmMdF4dh6nMNrW0OlzNzzixXgMpedo0m5y
	 sKjJRz/t6k7/xGc0x+EHmHP+/xyp24P9qypUAlwt/3FeXONIyAxvjTR3WOfBjCFM5+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XO9Pd1DO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 535CA606A338;
	Wed,  9 Dec 2026 21:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XO9Pd1DO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9A751F00A04;
	Wed,  9 Dec 2026 21:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850993;
	bh=Yn0lShZjap1X00g452UpzeCQWo3u1e0qpYsJrAQHPoU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XO9Pd1DOunBWg0xOKTcFrcWWqFfdh0aaNqnrDFAVvSlBOb5bOig0kXrSnHAiR+7FT
	 KlIkGyDTMh5N7ogCKONayjIycRWZwwgaDYOkqirSqVzG9pYOJHQL2ASRnTVfS1Hww1
	 rJ8vOT/q62qXu12PBG/Zajc4HrzKmHREvxNIqE4eejW6vv0Pb5Nt/iEXDnz8mq24CF
	 brF5oQky6PSVwxnHZFXzOa1KeG8fALkOl90Kh68j+8GshJKkboaCWLRB2wpoBBt689
	 MZTUxwz1xONbUtAENHAa/5+/v8kq7ELsbkFzLjCzZJfIzF8rJU0qdB5hnKEmYcM+3S
	 tkw1jqUTDGt1g==
Message-ID: <sashiko-outbox-259703@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/5] ARM: imx: enable STOP-ON mode in idle if wakeup
 requirements permit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261209-imx6-idlestop-v3-2-802ae284208c@kemnade.info>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
 <20261209-imx6-idlestop-v3-2-802ae284208c@kemnade.info>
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
Date: Wed, 09 Dec 2026 21:16:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ARM: imx: undisclosed CPUIDLE_FLAG_OFF and i.MX6SLL limit for
  STOP ON
- [Medium] ARM: imx: imx6sx_enter_wait() returns -EBUSY without WFI
  fallback
--

commit fbdefef46009e03369356dd0f8012adbee864487
Author: Andreas Kemnade <andreas@kemnade.info>

ARM: imx: enable STOP-ON mode in idle if wakeup requirements permit

This commit adds a STOP ON cpuidle state to imx6sx_cpuidle_driver for
i.MX6SLL that enters STOP_POWER_ON when no PLL-dependent peripheral
clocks are active, and falls back to shallower enabled states otherwise.

> diff --git a/arch/arm/mach-imx/cpuidle-imx6sx.c b/arch/arm/mach-imx/cpuid=
le-imx6sx.c
> index 83c5cbd3748e1..ce09452c2ca56 100644
> --- a/arch/arm/mach-imx/cpuidle-imx6sx.c
> +++ b/arch/arm/mach-imx/cpuidle-imx6sx.c
> @@ -33,13 +33,38 @@ static int imx6sx_idle_finish(unsigned long val)
>  static __cpuidle int imx6sx_enter_wait(struct cpuidle_device *dev,
>  				       struct cpuidle_driver *drv, int index)
>  {
> -	imx6_set_lpm(WAIT_UNCLOCKED);
> +	int ret;
> +
> +	if (index =3D=3D 3) {
> +		if (imx6sll_check_pll_are_used()) {
> +			for (index--; index >=3D 0; index--)
> +				if (!dev->states_usage[index].disable) {
> +					if (!(drv->states[index].flags & CPUIDLE_FLAG_RCU_IDLE))
> +						ct_cpuidle_enter();
> +
> +					ret =3D drv->states[index].enter(dev, drv, index);
> +
> +					if (!(drv->states[index].flags & CPUIDLE_FLAG_RCU_IDLE))
> +						ct_cpuidle_exit();
> +
> +					return ret;
> +			}
> +
> +			return -EBUSY;
> +		}

[Severity: Medium]
Can returning -EBUSY here cause do_idle() to busy-spin at 100% CPU?

If states 0 through 2 are disabled via sysfs while state 3 is enabled and
a PLL-backed clock is active, the governor keeps selecting state 3.
cpuidle_enter_state() records the rejection without idling,
cpuidle_reflect() ignores negative returns, and do_idle() loops without WFI.

Falling back to drv->safe_state_index (state 0) instead of returning -EBUSY
would avoid the busy-wait.

[ ... ]

> @@ -95,8 +120,20 @@ static struct cpuidle_driver imx6sx_cpuidle_driver =
=3D {
>  			.name =3D "LOW-POWER-IDLE",
>  			.desc =3D "ARM power off",
>  		},
> +		/* STOP ON */
> +		{
> +			/* times not measured, just hopefully safe values */
> +			.exit_latency =3D 500,
> +			.target_residency =3D 800,
> +			.flags =3D CPUIDLE_FLAG_TIMER_STOP |
> +				 CPUIDLE_FLAG_RCU_IDLE |
> +				 CPUIDLE_FLAG_OFF,
> +			.enter =3D imx6sx_enter_wait,
> +			.name =3D "STOP ON",
> +			.desc =3D "ARM power off + PLL off",
> +		},
>  	},
> -	.state_count =3D 3,
> +	.state_count =3D 4,
>  	.safe_state_index =3D 0,
>  };
> =20
> @@ -114,5 +151,12 @@ int __init imx6sx_cpuidle_init(void)
>  	imx_gpc_set_arm_power_up_timing(cpu_is_imx6sx() ? 0xf : 0x2, 1);
>  	imx_gpc_set_arm_power_down_timing(1, 1);
> =20
> +	/*
> +	 * play safe for now and try to avoid spurios false thermal readouts
> +	 * and unexpected actions on that
> +	 */
> +	if (!cpu_is_imx6sll() || IS_ENABLED(CONFIG_IMX_THERMAL))
> +		imx6sx_cpuidle_driver.state_count--;
> +
>  	return cpuidle_register(&imx6sx_cpuidle_driver, NULL);
>  }

[Severity: Medium]
Is CPUIDLE_FLAG_OFF intentional on the new STOP ON state?

__cpuidle_register_device() sets CPUIDLE_STATE_DISABLED_BY_USER for any
state with CPUIDLE_FLAG_OFF, so even on i.MX6SLL without CONFIG_IMX_THERMAL
the state stays disabled until userspace enables it via sysfs.  This
contradicts the commit message.

Also, imx6sx_cpuidle_init() restricts STOP ON to i.MX6SLL, which is not
mentioned in the commit message.  If both restrictions are intended, the
commit message should document them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-imx6-idles=
top-v3-0-802ae284208c@kemnade.info?part=3D2
