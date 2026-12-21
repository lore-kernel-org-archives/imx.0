Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797863210;
	b=Sr/urEgocUWJHoJiKITVbLpIQopIBL66YnhdU3VHw7ffxLqwSf5yiIjtVU98Sr6O+F08
	 SJtkiWqTxVU+XAoktDUbJlqp0lxaRNhU/x7LwGnR7tNRpJ4/b/jPd4DdR5oeTLhoo2VvU
	 R9JV7J31SuL+Tp5c/LeTOCk5eB902zYRCpLYlVYubFr2k+anyE7PbCrvYOg6/I+m1OYZz
	 G1ggq8zRiAUi8Ql8b68JzF7noZnQGZL0gTch0W4DI62BgBjjlbbnHJV9IQwa3LHAEYWBW
	 RiPJgMK0oX60y69e82CItHbJ9v0mzn4OIIK5UVGtSWbl88pN3L1WNUVDU0/yQ7bOcLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jpK1hbowkt3E98cSarHw1/CUX95mE2FlJcM3AfiBk/4=;
	b=BADMMzdpCvZWWhs9qGnZz8mM/dcns/4v5wd9AXp7ordkjjpCm7a4h1vc2mNxUDdUW68w
	 FC7tvl/9PkFcMegzbFMfEqhNXdbZ3AXLZ6PDtgOgbs1pVmsI9755wZqXXZ9jUEnN+Ta6G
	 Qe6wcOjTSj+6WfhHndtxnD8y+rTWG1FctXNtoNFckGcmOg1Bvol4Fq8AnVhPlb4PFvqqC
	 2GnvWBFsF2YlIHii/niAiAE99UFhyq3XSchoA6pQ46Dz3GKq6QY4gXhp6pN77CwBv6G9M
	 MuyOdvJws8tW5H4hNGzqWe69iejnvlLbT4vhCPMquttrZz9cCgf8o1YsGSXHCkxD1jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=KiAP5mq5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FF4606A336
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 14:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0FF4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=KiAP5mq5
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-681db4ba033so221258d50.1
        for <imx@lists.linux.dev>; Mon, 21 Dec 2026 06:26:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797863208; cv=none;
        d=google.com; s=arc-20260327;
        b=nty8E3gcFaygHGc3jIVzKSVbx0zBMVFaMW3NTT37panHjiraSC6dTSxftDYAyoa8tK
         FqUjx/oGExbOUmGX8k3k0RfCAD6KRvWWuOEC2v57NumaRDkyW+ptVsvArtPsv2tlUKiw
         edcfTq7XyhvTaIAuVbwA+9H6OB/VbEook1YzYHnQr3D/b7MyBWT31nds8lenjHU1xXKj
         ELnTjpKtwfIv9hQostPAxSM+VEwbk3dScSc4qabMGzYD1mNaC0+glX8BrdZO9c8d3xSQ
         KA9VJzaM/hFVLTYQGuJM4k0Fg6TZcRVRgjLdE+UJVuKbmMeCImxeFyDEVpapUXvsnuJv
         PxFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jpK1hbowkt3E98cSarHw1/CUX95mE2FlJcM3AfiBk/4=;
        fh=peByRPNTLWOJE5nmpjuTQzEaaQ7Au78gRYQTLZn5pAg=;
        b=S0VboDVNraDU4Jxcovpa4o09/3ebIvlA4aWEF/ouFcHLki0+z/sfVezbjUylIAylbk
         SBVm53SqS+z0kkRa62iICg6g+5tUQJyIsIPHF4Zod9JDoL3t2XNSm9x3lvIhygMFnhjY
         FJi3hiJH9B829+ZWIg7X+N074QGHIiLDR6iCdhxgKlw/XDCKRxuotjUNb+8BGQVfOCnq
         fUmTeqelSaBoX7TPWwoO2oG/W52PUYpLS05KIhJAU3bw/yaxm30Kd6GHC5TwbBorSFDU
         K1K65oyTq2xuk4uYvY0N5tnq32FQLbmtExzQc/lm6ltIJoIbZLaNxL25L3FFBOV9xSs2
         vTKg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797863208; x=1798468008; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jpK1hbowkt3E98cSarHw1/CUX95mE2FlJcM3AfiBk/4=;
        b=KiAP5mq5v8+daIYAb5H8uk5tM8F141ik3WWNBYRvyDGOWu4ZN3JQLD1o6r1LhVGXNX
         X1BGyucd1zrTZydqzZRvZKvSWYrCHm/JYowXbwk0tI0acB8HC3WQo+Q+fDslQ/+RkwFi
         5QN29PQEMij608tByCX/+X0ngCtd+cTwyc9m8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863208; x=1798468008;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jpK1hbowkt3E98cSarHw1/CUX95mE2FlJcM3AfiBk/4=;
        b=zqkXf5wq+Yo4i4n+inX+9Lx30+Semhpj+pyKUYW5Ujtt0eKEkNlqy9LEGOCEEXhHId
         TSlu7uVH+j0O393jVG21f7P3gIkhu3EGrKffZdPNr0iWPN9daevHhRaBSZGswesCx3xD
         6oXIyMC0AWJHmNChRFeAGGyRBNQxeyB/ePxp39Vx1mXDM7BfnUo9oK3+sOvEzH1vYIRa
         IclsTsRucTt4r1Wi1IUTquYPTf3mLf0BLD156Az+nCA41gaQAc9BKHBk2XpxAzuuyupi
         3tDUBuLzLjBqn2a5WjsZ5HOy/uf8mFgZlcegbRz6PuOqBJOtpUeUX7xGX/ronw/kxpXD
         RhKw==
X-Forwarded-Encrypted: i=1; AL+hErGpADkJ5x1bcXTEK44tPBqmoXfUubT9gOPpVkhK0orKofRo9owjorSJe65et5pcU8RnUtA=@lists.linux.dev
X-Gm-Message-State: AB4q+uE5w3PN5ujT8TglWsMDVmt2KiOkcpTEzCrkHypzuc5PbqaiNU90
	CLppk2gSKV/WtOD5op+D3giMIOpzPJpiA2p14w9t0DaUcctepD0uBBbdy5LlhCmTWBancDQj9+p
	ohRXi/MzhgjsWvLTN5UUxMBdFQL1W9PyJ1p70GoIsNw==
X-Gm-Gg: AZFdTZedfXpnkawzGWs67yo5l/4a5NPzMBhAA016k7w+rG5wp5pqr2kUFkCFMe3tl4P
	R+T3ghh3cOevxFQAx/RjIV4lH8LepHwDEo/PDBLl55tTmrwX8373W7Q/tTPUrlBH0bFZBjPiMy/
	LUJP3xka4o34vkOdjfsFWr+vE6rWXsKiIK2E9chSXEx5w4owB8xc+4kSw97nIMAkfpWyFVexfmS
	MCi7lRcS1ly6jJ6eLEToiYvZzRFqTfxQ3GtQ6Bam99rAh/82l+0H0LgjugBauqKFNC4nqA0/zbo
	7ppOvMyaS+zpiec1gpS7VUpS0wB2Q0ljcH3tLH4z+DV/xCigGzsu0/BWxzBuWo5ajSTYMi66pCZ
	SFJfC4piuuShEEfk7V2k0qRKfG7lJa582krgggPb82J5ahIUGCnls/GdQZ9r6lysnG2yb2Bggq2
	3ZWT+ExAsQEiBLL0RgoZC9OJIfzC/pevFmRW4=
X-Received: by 2002:a05:690e:47c9:20b0:681:fd6e:6aeb with SMTP id
 956f58d0204a3-68208ae21e1mr27098d50.21.1797863207917; Mon, 21 Dec 2026
 06:26:47 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com> <20261221101846.GO7232@e132581.arm.com>
In-Reply-To: <20261221101846.GO7232@e132581.arm.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 21 Dec 2026 15:26:36 +0100
X-Gm-Features: Aa3M54qHvdMTHym4V-z66_jgXjhl3m9LS0tuG2NCSFc2eFD6TKCfJomE3IshLFE
Message-ID: <CABGWkvq4CjD=6aZK5kfc8-RoWXAFmHBF3OAykeZB5_NLyAYqwQ@mail.gmail.com>
Subject: Re: [PATCH v2] arm64: dts: imx8mp: Set arm,primecell-periphid in the
 ETM nodes
To: Leo Yan <leo.yan@arm.com>
Cc: Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org, 
	regressions@lists.linux.dev, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, Sudeep Holla <sudeep.holla@kernel.org>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	James Clark <james.clark@linaro.org>, linux-pm@vger.kernel.org, 
	Mike Leach <mike.leach@arm.com>, Christian Loehle <christian.loehle@arm.com>, 
	linux-amarula@amarulasolutions.com, Peng Fan <peng.fan@nxp.com>, 
	michael@amarulasolutions.com, Conor Dooley <conor+dt@kernel.org>, 
	Fabio Estevam <festevam@gmail.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Shawn Guo <shawnguo@kernel.org>, devicetree@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Leo,

On Mon, Dec 21, 2026 at 11:18=E2=80=AFAM Leo Yan <leo.yan@arm.com> wrote:
>
> Hi Dario,
>
> On Sat, Dec 19, 2026 at 08:50:48AM +0100, Dario Binacchi wrote:
> > With CPU0 powered down, a read of the peripheral ID registers of the
> > ETMs blocks until CPU0 is powered up again.
> >
> > Since commit 65705b18162b ("cpuidle: psci: Move initialization a bit
> > earlier in the boot sequence") CPU0 may already be in cpu-pd-wait when
> > the AMBA bus reads them. The boot then stalls or hangs until the
> > watchdog resets the board.
>
> Thanks for tracking this down.
>
> > Provide the peripheral ID in the device tree, as it was before commit
> > ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm
> > nodes"), so that the registers are no longer read at boot.
>
> Restoring arm,primecell-periphid would avoid the read. Could we handle
> this in the AMBA bus driver so the fix also works with existing DTBs?
>
> On i.MX8MP, the ETM nodes have a "cpu" phandle but no "power-domains"
> property. AMBA enables apb_pclk, but that alone doesn't keep the
> associated CPU awake.

From what I measured, on this SoC the read depends on the power of
CPU0, not of the CPU the ETM belongs to. A read of the etm1 registers
from CPU1 blocks while CPU0 is in cpu-pd-wait, and CPU1 powered down
does no harm. So reading on the associated CPU would cover etm0 only.
This is the question I asked Frank and Peng in the notes of the patch.

>
> The change below uses a CPU hotplug callback to read the ID on that
> CPU, either at device registration or when the CPU comes online.
> Could you confirm if it can fix the issue?

I tested it on v7.4-rc7, i.MX8MP Dual, ETM driver built in and the
device tree without arm,primecell-periphid.

The boot no longer stalls, but the ID is never read and the ETMs are
no longer probed. Without the patch both of them probe.

>
> Thanks,
> Leo
>
> ---8<---
>
> From f60968200404de93a4864cc70ef1378c8fba228f Mon Sep 17 00:00:00 2001
> From: Leo Yan <leo.yan@arm.com>
> Date: Fri, 18 Dec 2026 22:04:18 +0000
> Subject: [PATCH] amba: Read ID registers on the associated CPU
>
> Since commit 65705b18162b ("cpuidle: psci: Move initialization a bit
> earlier in the boot sequence"), PSCI idle initialization has run at the
> subsys_initcall level. A CPU can now enter deep idle and power down
> its CoreSight ETM before AMBA reads the ID registers. Accessing the
> powered-down ETM from another CPU can hang the bus.
>
> For devices with a DT "cpu" phandle and no predefined ID, read the
> ID on the associated CPU to keep it awake during the access. Use a
> hotplug callback to do this at registration or when the CPU comes
> online. Skip subsequent reads once the ID is cached.
>
> Defer matching until the ID is available. The callback can cache the
> ID after amba_device_add() suppresses KOBJ_ADD, so send the deferred
> uevent on the next match.
>
> Remove the embedded hotplug node on registration failure or before
> device teardown so the callback cannot race with device release.
>
> Fixes: 65705b18162b ("cpuidle: psci: Move initialization a bit earlier in=
 the boot sequence")
> Signed-off-by: Leo Yan <leo.yan@arm.com>
> ---
>  drivers/amba/bus.c       | 106 +++++++++++++++++++++++++++++++++++++--
>  include/linux/amba/bus.h |   2 +
>  2 files changed, 104 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/amba/bus.c b/drivers/amba/bus.c
> index d721d64a98580..0f14f05bfbc4c 100644
> --- a/drivers/amba/bus.c
> +++ b/drivers/amba/bus.c
> @@ -6,6 +6,7 @@
>   */
>  #include <linux/module.h>
>  #include <linux/init.h>
> +#include <linux/cpuhotplug.h>
>  #include <linux/device.h>
>  #include <linux/string.h>
>  #include <linux/slab.h>
> @@ -103,6 +104,8 @@ static struct attribute *amba_dev_attrs[] =3D {
>  };
>  ATTRIBUTE_GROUPS(amba_dev);
>
> +static int amba_hp_state __ro_after_init =3D CPUHP_INVALID;
> +
>  static int amba_read_periphid(struct amba_device *dev)
>  {
>         struct reset_control *rstc;
> @@ -177,6 +180,74 @@ static int amba_read_periphid(struct amba_device *de=
v)
>         return ret;
>  }
>
> +static int amba_cpu_online(unsigned int cpu, struct hlist_node *node)
> +{
> +       struct amba_device *dev =3D hlist_entry(node, struct amba_device,=
 hp_node);
> +
> +       /* The peripheral ID does not change across CPU hotplug cycles */
> +       if (cpu !=3D dev->cpu || dev->periphid)
> +               return 0;
> +
> +       guard(mutex)(&dev->periphid_lock);
> +       amba_read_periphid(dev);

With a print added here, amba_read_periphid() returns -EPROBE_DEFER
for both ETMs. The devices are added at arch_initcall_sync time and the
clock provider of apb_pclk has not probed yet.

> +       return 0;
> +}
> +
> +static int amba_get_cpu(struct amba_device *dev, int *cpu)
> +{
> +       struct device_node *np __free(device_node) =3D NULL;
> +       int id;
> +
> +       if (!of_property_present(dev->dev.of_node, "cpu")) {
> +               *cpu =3D -1;
> +               return 0;
> +       }
> +
> +       np =3D of_parse_phandle(dev->dev.of_node, "cpu", 0);
> +       if (!np)
> +               return -EINVAL;
> +
> +       id =3D of_cpu_node_to_id(np);
> +       if (id < 0)
> +               return id;
> +
> +       *cpu =3D id;
> +       return 0;
> +}
> +
> +static int amba_init_periphid(struct amba_device *dev)
> +{
> +       int ret;
> +
> +       ret =3D amba_get_cpu(dev, &dev->cpu);
> +       if (ret)
> +               return ret;
> +
> +       if (dev->cpu < 0)
> +               return amba_read_periphid(dev);
> +
> +       if (amba_hp_state < 0)
> +               return amba_hp_state;
> +
> +       /*
> +        * CPU idle can power down CPU-associated devices such as ETMs.
> +        * Read the IDs on that CPU, either now or when it comes online.
> +        */
> +       ret =3D cpuhp_state_add_instance(amba_hp_state, &dev->hp_node);
> +       if (ret)
> +               return ret;
> +
> +       return dev->periphid ? 0 : -EPROBE_DEFER;
> +}
> +
> +static void amba_remove_cpu(struct amba_device *dev)
> +{
> +       if (hlist_unhashed_lockless(&dev->hp_node))
> +               return;
> +
> +       cpuhp_state_remove_instance_nocalls(amba_hp_state, &dev->hp_node)=
;
> +}
> +
>  static int amba_match(struct device *dev, const struct device_driver *dr=
v)
>  {
>         struct amba_device *pcdev =3D to_amba_device(dev);
> @@ -185,7 +256,8 @@ static int amba_match(struct device *dev, const struc=
t device_driver *drv)
>
>         mutex_lock(&pcdev->periphid_lock);
>         if (!pcdev->periphid) {
> -               ret =3D amba_read_periphid(pcdev);
> +               /* CPU-associated devices get their IDs in amba_cpu_onlin=
e() */
> +               ret =3D pcdev->cpu >=3D 0 ? -EPROBE_DEFER : amba_read_per=
iphid(pcdev);

Before the patch the read was done here, once the clock was there.
Now nothing reads the ID again, so /sys/bus/amba/devices/*.etm/id
stays at 00000000. Taking CPU1 offline and online makes the callback
read the ID of etm1. The one of etm0 is still missing.

I see the point about existing DTBs. The device tree patch would
still be useful for v7.4, and a change in the AMBA bus could come on
top of it.

Thanks and regards,
Dario

>
>                 /*
>                  * Returning any error other than -EPROBE_DEFER from bus =
match
> @@ -197,6 +269,14 @@ static int amba_match(struct device *dev, const stru=
ct device_driver *drv)
>                         mutex_unlock(&pcdev->periphid_lock);
>                         return -EPROBE_DEFER;
>                 }
> +       }
> +
> +       /*
> +        * amba_cpu_online() can read the ID after amba_device_add() has
> +        * suppressed KOBJ_ADD. Send the deferred uevent even when the ID
> +        * is already cached.
> +        */
> +       if (dev_get_uevent_suppress(dev)) {
>                 dev_set_uevent_suppress(dev, false);
>                 kobject_uevent(&dev->kobj, KOBJ_ADD);
>         }
> @@ -430,7 +510,22 @@ EXPORT_SYMBOL_GPL(dev_is_amba);
>
>  static int __init amba_init(void)
>  {
> -       return bus_register(&amba_bustype);
> +       int ret;
> +
> +       ret =3D bus_register(&amba_bustype);
> +       if (ret)
> +               return ret;
> +
> +       if (of_have_populated_dt()) {
> +               amba_hp_state =3D cpuhp_setup_state_multi(CPUHP_AP_ONLINE=
_DYN,
> +                                                       "amba:online",
> +                                                       amba_cpu_online, =
NULL);
> +               if (amba_hp_state < 0)
> +                       pr_warn("amba: failed to register CPU online call=
back: %d\n",
> +                               amba_hp_state);
> +       }
> +
> +       return 0;
>  }
>
>  postcore_initcall(amba_init);
> @@ -547,13 +642,15 @@ int amba_device_add(struct amba_device *dev, struct=
 resource *parent)
>                  * generation of uevents until we can read the pid and ci=
d
>                  * registers.  See also amba_match().
>                  */
> -               if (amba_read_periphid(dev))
> +               if (amba_init_periphid(dev))
>                         dev_set_uevent_suppress(&dev->dev, true);
>         }
>
>         ret =3D device_add(&dev->dev);
> -       if (ret)
> +       if (ret) {
> +               amba_remove_cpu(dev);
>                 release_resource(&dev->res);
> +       }
>
>         return ret;
>  }
> @@ -639,6 +736,7 @@ EXPORT_SYMBOL_GPL(amba_device_put);
>   */
>  void amba_device_unregister(struct amba_device *dev)
>  {
> +       amba_remove_cpu(dev);
>         device_unregister(&dev->dev);
>  }
>  EXPORT_SYMBOL(amba_device_unregister);
> diff --git a/include/linux/amba/bus.h b/include/linux/amba/bus.h
> index 80a74cd2da7ec..aae0738a753b2 100644
> --- a/include/linux/amba/bus.h
> +++ b/include/linux/amba/bus.h
> @@ -68,6 +68,8 @@ struct amba_device {
>         struct device_dma_parameters dma_parms;
>         unsigned int            periphid;
>         struct mutex            periphid_lock;
> +       struct hlist_node       hp_node;
> +       int                     cpu;
>         unsigned int            cid;
>         struct amba_cs_uci_id   uci;
>         unsigned int            irq[AMBA_NR_IRQS];
> --
> 2.34.1
>


--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
