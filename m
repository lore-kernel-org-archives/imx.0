Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604841;
	b=i5npY6HjfjCrOcdtIcIXrwyoMbbJlGIxnpRQiV0KYIB9ZlP5lUNv04crZKuzQcTk02kk
	 i27u4hZ14+oY4YxF3YRlgxZXPJoxqgn/C+JMBf3bk0QcynXWq5Yw0BXef3+RpvIR3YKbX
	 4+3tUihA2797deSGXs6Q/Xh09LXzWv5wU13vQ6noZ8qzzIPwYHBLTIEbnGwkeFNxxsYo8
	 lQVtogOgbAU85A96BkG5qdNUSmmKmp0raMZc4j4BD8GQEovwEPKGt8dC5L9xMf48RUl0I
	 MXpUh/RGPe2P6zlKYNYkEtMgPlorUdW4LfmI4KcRo2XrJNe4Ga0DlVEps+ht0nIjXKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=RfVT/tA/Qgcycj0OjCd12xuw/rGk8R0ak/MLkDwJ8os=;
	b=3zm+WrTj1DEVcAeRM9f3O+m1rHuYyXhslv/zhtQ5g4URSUCNufzzEZNvHIQBQDyQyCQc
	 Nd49hDzhUsslQYf8DigJxaMV9OhF0pGcGLDEtrbgnMF741fDiIWS/UJjH1Mu/+U3N9ABN
	 6n9zAmW0SaIjgtHt8Mb6Ka0/bXuLO+7JJ5oZBW9ihm4FU8jpIAitvWmchuIo8OdotwlYK
	 pyLYq9MBYLdCMBG9AqF+z+weCi5jfdr01BjUQCcZleZOBiiDH7/JSiml2TS0ohzgvfbnZ
	 nP+9SobCZ6H8/hkkcW3DCZ+kNznMMZng9T9xzlA8ti/fEX1XwhH0AjJxOkrzCP8oUOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Hq/zVk/q";
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7901F606A32D
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 14:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7901F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hq/zVk/q
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1130269a91.2
        for <imx@lists.linux.dev>; Fri, 18 Dec 2026 06:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604841; x=1798209641; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RfVT/tA/Qgcycj0OjCd12xuw/rGk8R0ak/MLkDwJ8os=;
        b=Hq/zVk/qFLkLuBEAC+Mby5nNQ0bbk2tpg5VPGyK0csISDE7wBTFNNLq9WBMjPjRI4G
         xGXjnbAQCcF6kF4SxKVWZD7DYz1WtC6wJNue5OZvbwkaCK0ir1/nDEDHtV2E2V7y1Jep
         KAUxX1TfPzaWzdVQYfF626cPMPSg+APt9gbx04YaoRsKL5OV7fjqArcVfD0JLerYckxn
         XwlfIwHuZDnFUc0IGLePVLIvNz/+Cz4j0YO/TPMiX5jR3xu20CYL0SEi4qmNaSeZrZdR
         CHfB0WEQVfltJ+Q+7lKhWLO7lSjoQs3gf9M7Gu/8BBsQIx1n0vnfIVbkUHhwNmzZJue2
         eGRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604841; x=1798209641;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RfVT/tA/Qgcycj0OjCd12xuw/rGk8R0ak/MLkDwJ8os=;
        b=LKuzjcoZCsWh8lzmZiPS8WQa6my8V6o7jlcyf9r5FaU8gZiLUXFic+QH4yMj7HwWu0
         hRD5k4/y8GBJ9+iQzfBuwCzPuxSBBtt8Eg0fR+RMzM+6YIgekCN32XvA+qF0ljxUpgao
         JC3KFP6ejoYtj4JMg5HDqvnw/oLT1z06GYrrS/xfrfLtOcIpI+sD/Y1eN4paUlxkTPx2
         GXHrCFVaBtldeTv3i+76rDTazYatdJcTaAbMxwO4h2oZlCehAWNHR/H1v3KrrfH4o/k6
         /zP7YuK6Ouf4iyS60/Sn2k7YDu/XZ6fZ5OTnjYwyuitXI79z7IaYJAsQ8cDTwnE0y0n3
         oYAA==
X-Forwarded-Encrypted: i=1; AL+hErFhjRCY3pJ+JN1BHr4WWL/bN4hhNT+7YkVgrAzRImvZ73qqbOexGgbQAmDt+pqpvATgmyE=@lists.linux.dev
X-Gm-Message-State: AB4q+uG+S6mQYQXEEhrGhYgI6xjPnxMYZBNWBfIyFhfdY1f9YLVQKllU
	u05MIT4F2E82FzQ7WXLqKWAF8JOoiuEIabS7fb0Qe010WoZzr08XR66x
X-Gm-Gg: AZFdTZfQvKyBH/fQQTGOjqd/BF40rSpnJuWl+nVsSor7gNReb8vGlBL5MUyBayZGbxj
	AHaUYTjAg6nfFYMkEPbAdcdJNRHi066S/paStOUhFg3lFByVPLPopNGqfybeE73nwI6B/TvABUi
	Vozc9ykwCr3jA0L6XRlOXOJ0l3ec2BhDoM4/Cs2FD+aM/u1nO5zlzYeWPiYzyMttGfjtNxHBFh9
	RgVe94gBsMvcLxk8rwNGtqUr8wv6Q0Y50xD51w7K0ZoXlIg/EqxSm9NfosTkcOp1cTUWF8LkCWK
	LrgIC3rTbAS9g63z/yMvza8GCZcMDjT/MDjkHaRsLgU6poVskSJd0QvM3iESKJ4uHEPfQrgvYTH
	8jmBq5pLHybXlS0hNbxaXYbsyykd7vOAt6fOotG232ZNekQMO3wtti9Z5hYQQMWc33pxbp9iCsK
	VGzG2ANXTJjx7Gu1uezCviwyCpU3CIQAZhWjD4v1GVUJdQuOLLKmF2bA4ntmVdHTL+R/g6Ju+M7
	NLWE0RWek3Va4GwtM4nxW0lOt89seaibYpTqIENN43LaD0NO+L06uI0Vy+ws3GjoAAsISpUuyKo
	lITgHtQWYHVbx4TIrCm5vIAXNAAavTgqY6/OfRFD0RJjfz/ySmSKK28eRpnAKlpYHrLpS7yncRb
	IdwT2N85co3KHES/srqpjjEvSHHPumH/ChCzc6qtY+eLv
X-Received: by 2002:a17:90b:3c0d:b0:3b0:9317:5842 with SMTP id 98e67ed59e1d1-3b96ffb838emr4892548a91.48.1797604840741;
        Fri, 18 Dec 2026 06:40:40 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2b51sm11414458b3a.28.2026.12.18.06.40.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:40:40 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, David S. Miller <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Frank Li <frank.li@nxp.com>,
 Shenwei Wang <shenwei.wang@nxp.com>,
 Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v4 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
In-Reply-To: =?utf-8?q?=3CAS4PR04MB9338C478CB31467ECF2BA42D885C2=40AS4PR04MB?=
 =?utf-8?q?9338=2Eeurprd04=2Eprod=2Eoutlook=2Ecom=3E?=
References: <20261215050030.1809001-1-shunsheng1218@gmail.com>
 <20261215050030.1809001-3-shunsheng1218@gmail.com> =?utf-8?q?=3CAS4PR04MB93?=
 =?utf-8?q?38C478CB31467ECF2BA42D885C2=40AS4PR04MB9338=2Eeurprd04=2Eprod=2Eo?=
 =?utf-8?q?utlook=2Ecom=3E?=
Date: Fri, 18 Dec 2026 22:40:35 +0800
Message-ID: <179760483511.3690002.1318216410657160393@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi Wei,

Thanks for the review.

> Only need to check FEC_T_TMODE_MASK to ensure the Timer channel is
> disabled. Writing to the FEC_T_TIE bit should take effect immediately.
> For this reg, only TMODE needs a few cycles to be updated.

Understood. I will poll only FEC_T_TMODE_MASK and correct the commit
message. I will follow your Dec 14 explanation of the register
synchronization and keep the existing polling convention, without
adding speculative timeout recovery. The tmreg_lock scheme will also
remain unchanged, following your reply on the lock-contention question.

> Is this correct? Should it be "fep-> pps_enable "?

The !perout_enable check is intentional. If a PEROUT enable call drops
tmreg_lock before calling fec_ptp_pps_perout(), a concurrent disable can
clear perout_enable without enabling PPS. At that point both flags are
zero. Checking pps_enable alone would let the late PEROUT call program
the channel again; checking !perout_enable rejects it.

This helper services PTP_CLK_REQ_PEROUT despite its name. I will add a
short comment explaining the cancellation check.

> fec_ptp_init() is only called in fec_probe(), at this point, there are
> no concurrency issues. Using spin_lock is pointless here.
>
> In addition, I do not understand why introduce a new flag ptp_present
> here. It seems to be unnecessary.

I will remove the lock around the initial true assignment, which is
before PHC publication. I plan to keep the registration-error reset
synchronized: cdev_device_add(), called by posix_clock_register(),
explicitly permits cdev callbacks even if registration fails, so
"registration returned an error" alone does not prove no concurrency.

The state flag serves two purposes in this design:
- Probe unwind can call fec_ptp_clock_off() after clk_ipg is disabled,
  including before PTP initialization and after fec_ptp_stop(). It
  must skip channel MMIO and must not cancel an uninitialized timer.
- On removal, fec_ptp_stop() precedes unregister_netdev(). Marking PTP
  inactive under tmreg_lock prevents late PEROUT enables and PPS
  re-enablement from fec_ptp_restore_state().

It is local channel/cleanup state, not a reference to the ptp_clock
object. I will clarify that distinction in the comment and commit
message, and retain the existing ptp_clock pointer handling.

> to here, I think this code block could be removed.

Agreed that there should not be two cleanup stages. Rather than keep
both sides of ptp_clock_unregister(), I propose blocking new enables
under tmreg_lock first, then disarming and draining before unregister:

        cancel_delayed_work_sync(&fep->time_keep);

        spin_lock_irqsave(&fep->tmreg_lock, flags);
        fep->ptp_present = false;
        fep->perout_enable = false;
        fep->pps_enable = 0;
        fep->ptp_saved_state.pps_enable = 0;
        if (fep->ptp_clk_on)
                fec_ptp_disarm_tcsr(fep, fep->pps_channel);
        spin_unlock_irqrestore(&fep->tmreg_lock, flags);

        hrtimer_cancel(&fep->perout_timer);
        if (fep->ptp_clock)
                ptp_clock_unregister(fep->ptp_clock);

The PEROUT enable path checks ptp_present and starts perout_timer under
the same lock. Thus an enable either precedes this state transition
and is drained, or observes inactive state and cannot start the timer.
A late direct PEROUT call observes perout_enable == false, and the PPS
restore path is rejected by the enable-time ptp_present check.

This removes the duplicate pre-unregister disable calls and the
post-unregister cleanup block. It also handles active PEROUT, which
ptp_disable_all_events() does not disable for FEC.

This is limited to channel state and PEROUT timer cleanup; the existing
PHC/IRQ object-lifetime synchronization issues noted in v4 remain a
separate topic. I am not claiming that this change resolves them.

I will also add the earlier spinlock conversion/revert history to the
patch 1/3 commit message, as requested in the netdev review.

Please let me know if this cleanup arrangement looks reasonable for v5.

pw-bot: cr

Thanks,
Yaohan

