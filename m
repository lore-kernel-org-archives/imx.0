Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904592;
	b=eyd0JtwMGCu0gTPXl54HZRqcgowsnVMXHrcQ5ZEtK9K9mIZfHijM1c4lwxKk5dslLzHS
	 5BrWc9pFv17RnolvEIjNpU3MdJtCAL3fwF6pKDQHJtYmY67tX39nVqe8Zy9+pL3SlEiHQ
	 GtJfeFPh5I9B6Hv/DrSXFMpRZyA9bOk0XOgXGReXdCVXGaZChcCnNmoJL3juxlVLmZsmw
	 c6xfCf/ZfYGFQCWQYeF23qmrL8KiMjgXmOCl0kPyJyc87+2iES4eqsoy03hiRpsACYLzZ
	 21CVVW6y8ubB5ScixQf0UXHbrqt0QQ5hsyLvxrr0zF2/vEE3xqt7Lrro/iAlBzmia/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GE5qzsPeIN8XhptqeJY/MN5CaJPnfr3tG9FbXGVQKN8=;
	b=xU68jYw0nh7bIhwWrHgpKbiw4pP6O1leRUNIL7n5AMdJ8r31i0rWo1GBGojucfNBwtN5
	 EYOBa+Rd8Xwzd+WZq9gJqupa4He9L5T/cHJqhKRAf7nOTPjqKcuWiW0z3vUym0mai1JBD
	 NHu7PK+/ds01msc/vnbrfOe5RJJr2e5T/OzMUcSb2pcw/pecpVYrxZiHI0YKNlM1X1OtI
	 74NZfEWkTgOozjIi6b/A8sjowUJwaqlW8jJdr2cSBPBekGFHLwwdvZ7fIhaIeXjzYi4uu
	 ZmVnlCGR4zHC2JmXPudEfNjpIX7vvg1iI/EfhQPP5tq7XC+3E/hIMSw0c9yS3GZZcKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L/LfsJLV";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E5D606A339
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 01:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E5D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L/LfsJLV
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so456409c88.1
        for <imx@lists.linux.dev>; Mon, 21 Dec 2026 17:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904590; x=1798509390; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GE5qzsPeIN8XhptqeJY/MN5CaJPnfr3tG9FbXGVQKN8=;
        b=L/LfsJLVSXhWJm3AbDUcziszetVyQM1Pqxyb8tOoTA/Trai5E0S5fsSaZ1FuLlf7oN
         zxS/Fg3Dr9bphob7pf3ooOsdVWqHj6MIxYlpiznC0giuDIB6qQuuqpzRYHSTuIT5rwuC
         KxiyA3G0OyWCnB/t5+I8wTz6gsb/OWJMk4XmSUv9lIhKBfvhDotx+fEyguHdlc4JTlcm
         YLIo5mNC1ErQB0TqsRJd3PKvrZvQA6rA5ULyoG0l4EMw8ujBRx1157lWCPHNFP+LAdF4
         YyA3cSZ8esfKxylDrPeSFhxtt1lEy8l0LGtxCUBpPiu6R4H4OVqTyQKpPWR5VXeCdyR3
         mRGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904590; x=1798509390;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GE5qzsPeIN8XhptqeJY/MN5CaJPnfr3tG9FbXGVQKN8=;
        b=vO7Q1hn4kdzRdQWA9lVtCRzZcO9JS8Z+6xUzcZ3pgn/LnNQ4M+t1mtVKyL8KYa+IXX
         4WqnnnkqmKHtq7yomA+15Nm8Nic5ibHSfAw+SB3GX/Uc/x8sAF+VZpyTTYkPR6y5Pbkg
         C92skNNnl1B+Arn36jBoI7jQmLysuzHryajbtEuPg4YbKWrinHbz7puDg3J8REB/A0Nu
         kpNE6fxEqZVf0IWPjRB3lhmn7GoPixLi4ZFYiSn2sKesNgRHK+835L7rL8XCc5MOBqL/
         kikatzddrrZjQK7iSAh/660XrCcuQpytqWIwDMy+BYLXh/WtrdJfnfU2QWRPtEQBJvI+
         KTAQ==
X-Gm-Message-State: AB4q+uHkZLzLBXfN9af5av4+Z+pQ32iM3IWtdI+XoaNl+7pt70pvdcLj
	ZvTESTEG7E0na1QCEfLEUjUW9jum5yS/tNQtfFfuvUO+jZR+1JYqNHsR
X-Gm-Gg: AZFdTZcPhSZaNxC6ZYvTyvTLczLWBrLqCdGZ2sg8fTF+97N8qkPdtGz26C7Fb64F9Aa
	LqhU5X4IgxE740M/3pA19fyJy1gCCH/u+JCyo2Jy7oAfHgFXxzLcTRMYij4Aww672O4bleGWXXz
	BU3wkOl7PoXbvMbzfCZGIO32H4apVT5tq7r2VyHW27tvbhzo59RtwowJbevsa+fqZAzfkFRkikP
	P12LYEHARjPtwnc+0RgnbAv0fczBeykkKwypcbWjKNO93ORzOcPKr3hIihze/JeL3rNnP8BnVzc
	h50nCAjtB5F+uUMb7ejeJhpkYZLttufO9byf9WX1WLHwyuQvayncect2BFQJ7yS+mU7XD6j8vTH
	VKL0LcnLcLXInU46Fb1XS+B/Sb+28qkzMZo/ja9quqJcnoTYxrKzxI8SRMg3zr1jR0pcqL0hbeW
	IXWKgYNyGUO/ezu7kOBSIHUSvftaJsxbX0os16G/54fpm3OO9wxCrO+hiBCuh1SkQCytz1/C0xp
	k4HS36i2s8HZRlnSxzMUqgNVPxp15cGSEvAw/4/syw837i9qog4fwZ4orJkbpBBamKjg+p4SLCU
	kDDdYOEVCAnU6SLnV09braHylU+DSZTpvlI/EKmU7VK+aep9T8wZcaFJNyBxAs9P+OirXnSBTOw
	LJZnDw9pEu6wUfE3JYsUKKqB5xUZsCWEEnU77H82oLU3m7jyU0+jvlsZEjY8kXGFZU9vc
X-Received: by 2002:a05:7300:1481:b0:38a:42e6:fa9 with SMTP id 5a478bee46e88-38b23e5c3dfmr648036eec.27.1797904590287;
        Mon, 21 Dec 2026 17:56:30 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm30703302eec.9.2026.12.21.17.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:56:29 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>,
	Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v5 0/3] net: fec: ptp: guard disabled PTP clock with tmreg_lock and preserve reload_period
Date: Tue, 22 Dec 2026 09:56:21 +0800
Message-Id: <20261222015624.1526804-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This series replaces fep->ptp_clk_mutex with fep->tmreg_lock, guards the
remaining PTP register accesses when clk_ptp is disabled, disarms
FEC_TCSR before gating clk_ptp, and avoids overwriting an active PEROUT
reload_period when a PPS request fails.

The initial clock-off register access and reload_period issues were
found by source inspection with AI-assisted analysis.  During review,
Wei Fang pointed out the atomic IRQ and hrtimer paths and clarified the
i.MX WoL stop-mode and FEC_TCSR hardware behavior, and Sashiko flagged
the shared-clk_ptp level-IRQ, delayed perout_timer, clock-off PPS
disable, driver-removal PEROUT cleanup, and TCSR readback cases.

Changes in v5:
- Patch 1/3: Document the prior 2022 spinlock conversion (b353b241f1eb)
  and revert (01b825f997ac) in the commit message and carry Wei Fang's
  Reviewed-by; no code changes from v4.
- Patch 2/3:
  * Poll only FEC_T_TMODE_MASK in fec_ptp_disarm_tcsr(), as TIE takes
    effect immediately and only TMODE requires synchronization across
    the 1588 clock domain (per Wei Fang).
  * Add a comment on the !fep->perout_enable cancellation check in
    fec_ptp_pps_perout() (confirmed with Wei Fang).
  * Remove the unnecessary spinlock around the initial pre-publication
    fep->ptp_present = true assignment in fec_ptp_init(), clarify in
    comments and commit message that fep->ptp_present tracks local
    channel/cleanup state (not PHC object lifetime), and keep the
    existing fep->ptp_clock pointer handling.
  * Consolidate teardown into a single-stage fec_ptp_stop_outputs()
    helper (close admission, clear PPS/PEROUT state, disarm FEC_TCSR
    under tmreg_lock, then cancel perout_timer) called both before
    ptp_clock_unregister() in fec_ptp_stop() and on the
    ptp_clock_register() error rollback path in fec_ptp_init(),
    removing the duplicate pre-/post-unregister cleanup stages.
- Patch 3/3: No code changes from v4; carry Wei Fang's Reviewed-by.
- Link to v4: https://lore.kernel.org/all/20261215050030.1809001-1-shunsheng1218@gmail.com/
- Link to v3: https://lore.kernel.org/all/20261210060936.3482778-1-shunsheng1218@gmail.com/
- Link to v2: https://lore.kernel.org/all/20261207114906.2893788-1-shunsheng1218@gmail.com/
- Link to v1: https://lore.kernel.org/all/20261207070110.2593457-1-shunsheng1218@gmail.com/

Notes on scope and testing:
Pre-existing PHC/IRQ/ethtool object-lifetime ordering in
fec_drv_remove() remains out of scope for this series (to be handled
separately, as agreed with Wei Fang).

Build-tested after each commit on x86_64 and arm64 with W=1 and
KCFLAGS="-Werror".  fec_ptp.c was verified in QEMU x86_64 (KASAN +
PROVE_LOCKING) using a simulated MMIO, clock-gating, shared-clk_ptp,
and level-IRQ harness covering PPS/PEROUT clock-off/reopen, WoL
suspend/resume, delayed/immediate PEROUT during fec_ptp_stop()
(rejected with -EOPNOTSUPP), failing ptp_clock_register() rollback with
a concurrent delayed PEROUT callback, and TMODE-only disarm polling;
fec_main.c was compile-tested and reviewed by inspection, and the series
has not been tested on physical i.MX hardware.

Assisted by AI (Claude/Gemini); reviewed by the author.

Yaohan Li (3):
  net: fec: ptp: replace ptp_clk_mutex with tmreg_lock
  net: fec: ptp: guard PTP register accesses when PTP clock is disabled
  net: fec: ptp: do not overwrite reload_period when PEROUT is active

 drivers/net/ethernet/freescale/fec.h      |   4 +-
 drivers/net/ethernet/freescale/fec_main.c |  29 ++--
 drivers/net/ethernet/freescale/fec_ptp.c  | 174 +++++++++++++++-------
 3 files changed, 137 insertions(+), 70 deletions(-)


base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.43.0

