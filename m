Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101363;
	b=iUPw7kKEUGB4DWHxC6cWn4sIyNpHNH3XNVj1H/Tu8ZMMfzBni784DYgMPzlb5IRza1BJ
	 5/1uVMG7yhpDgbRTT3PGuCqP9I7LcDt1kh8jfdH9D+SbAL0uv5T1GVFdCo3vI4efMP29y
	 bv6IsuJ+BJ+4qe702L9WlCt110KrEbkbdzklyu9MwgqExO4OEpQlgGqkAE22S2ptClB2x
	 eI/LO8L0uGPA+hRUWgYN8MlmEXmaY6HG5ztNCaCHlHYhm/3SNYAcwOYGU/tZhBqOsBh5a
	 BXFggVcwS7GzVo3LXLZIYmW6kh3msLAclxOxWvugHdVzY8kkaCAKkXl4WQ5oUUt+prg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=JXpE4g2xNJUlCEHoSx2Rr3oCA5kZjDWMcjHPaGWRToM=;
	b=bp8rh6wvsKlWBUDeHmhRpcYvVUhHNcRz8agtuilsHzMFJq7D5EZ6qio3vie+R3lOyva5
	 X33rAAPmXItZA210okU0D7M0IjRj/wx0HRuSDhHtZlVXF/g1qMQ8CyB9xHqx5PkDkYZH8
	 tZAxL4+gOERERi5TcS3KO6LyK5NbDWyxnU3X7sEhgofH/ipuy+IhE3eBGA3I5vHnwinbz
	 WCHEKMDECe1DdkcjH+pFwX8hG1sqjYaFBG9kki8LjfXssZLtvRF5i95mQNv5QTKrkO+wG
	 pGyENknQuC1+C+LdA6SOglFSmWJdDIEsZbV0aZCcCtuTygWH/nek51j7SZe02zyV55A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjie8UNw;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF290606A320
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 08:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF290606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjie8UNw
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so1619284a91.3
        for <imx@lists.linux.dev>; Thu, 24 Dec 2026 00:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101362; x=1798706162; darn=lists.linux.dev;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JXpE4g2xNJUlCEHoSx2Rr3oCA5kZjDWMcjHPaGWRToM=;
        b=gjie8UNwgSeVtBD33c8TwGREP9J5tuZfDrg2xr/Y6/tBQcLyQY20jBBjWOSjPSS0zC
         ypXmNoVAz57O6XA80Pq/kCnOgySQcKKAefznrfOHdtiLXodDHaHKiY7dbGR5YaksVaCw
         oaCmhi5TvvFWL6EtRfDC7pbWY+OSgFOVIeLFM2Nd7UVKTaHHgLNfrmAIM0heSxz6Y0it
         3I27JtVa2Iek931rjZfulsgOvjkJdsj/mbvWBohP0cQBNA98q6EW6Uzj8Z+T1T9NvZ2D
         EdBAD7tcGmGMefjbGIL0UIfmpMguUf0JkgfH/NFhF2/bk8+Gir1187iLTCbCuyfp/oZB
         Zwkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101362; x=1798706162;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JXpE4g2xNJUlCEHoSx2Rr3oCA5kZjDWMcjHPaGWRToM=;
        b=rE0fDIR0wbEJeDcL5x8JipwSzuD5FySyvnFhXZKRAMz/kHK5g3LZXEyIbs0bqlYfNk
         FTA2SM+Vl5EdiEGsBbRSSnTSwxEkKMEV4fZWgHZoHtwMhm1bT651cPLvL/WQeRw8p/RB
         CR5RtDDSdpJ3m+WQAoEdNmD9vgnTlVjjFfFLQgWgkMmO1ZLZC/lEXcUZyVJalkJDPJRj
         xHvM6X8YaYYRIKYzhN1eBMAW9k90EkiavzvyKVSRuT9BA8RE+xzzTWV0CSAfDHawb4eq
         FtwKdCynn27nzFOOfaIq1vDTT01gqG53bHMEr/NOyPizlgkO9VIh1ytghY0g9uqYgRwy
         gURA==
X-Forwarded-Encrypted: i=1; AL+hErGH2BxInsFtvave3AYrcrCgOMO19MejbKJN5YiQnKXHLZrDZkWHigHIoqe50eOlj78HrD8=@lists.linux.dev
X-Gm-Message-State: AB4q+uEobFedt1cdJbLOOO/H11c80EHPGEfarJ570KaLl3ePEu0ffx+T
	3x6DwGGpnykCVRId3CuHm4veXYRGsqTdRccjz5uuWgNWo+r9U+dcDpQF
X-Gm-Gg: AZFdTZc+o6i5IMOqiqFD20I21BQYY/+YhrToNxv+Seo4urV5TIZNEkdswc79LcUi6rG
	/MXNq4Sk+vHhT7ULngCFHbI9el0tJ2GmPIK5H0izgBAI9O+uvUAQGgAQ3sNRsf+vfKZcckcN+zp
	mQTw3VJMFIfhoTgmkC5EaOyCtV+Amgn1kiSb/8Okm0bJr+Pqz9I0PZE4yLYA8rNexSLrm64n8Rn
	C+H/6t5I8WpcAs6FdzQroFkA0sfJAfsZ/DUwuwbk3TaAGJxFHCOmVEq/hyZmObT2PZ92UaDVzDk
	i+2UHHRPKEEMdvYnx2C59QkEg9c8V2xN6hpYdzP4x3KnOUoePm7BcMTXzzOYF/540xIFp5Cs42y
	2C0AK29Q00bptCsZ2xfvCFyZ/B/Xhz+KqqJNZXHIjnoU98quCbqSOg8o/3u+V+PVJuuRBNVjIcF
	oXmfhDa9evTDWaK6OBqqAGD0Bl2YQPuP6YjIJapCAnAo4zcDOGDdTH+fVXsNiPnwk4IUHwcWc7C
	d4fx0YlzIU+7idJrjnovhzWHxCt8ZyaXIJfa5RgiovAQrJ+++CQmsumbRglV7oqdG4DN9ikhCdz
	sw9ZgIBwUl18UuWWfhBVZMP0EDOqzwBV8/xw6wr5Mi870q0q/xRS7gc3MEYprQ==
X-Received: by 2002:a17:90b:390d:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3bbbaebaecamr7778874a91.5.1798101361940;
        Thu, 24 Dec 2026 00:36:01 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm26539327a91.1.2026.12.24.00.35.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:36:01 -0800 (PST)
Subject: [PATCH] i2c: mxs: do not lose the PIO write timeout error
From: Alex Guo <alexguo1023@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>
Cc: linux-i2c@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 08:35:46 +0000
Message-ID: <179810134672.3851652.11375953707023840426@gmail.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

In the PIO write loop of mxs_i2c_pio_setup_xfer(), a failure of
mxs_i2c_pio_wait_xfer_end() only breaks out of the loop. The code after
the loop then sets ret = mxs_i2c_pio_check_error_state(), which returns
i2c->cmd_err. For a plain timeout (CTRL0_RUN still set after one
second, e.g. a target stretching SCL or a stuck bus) no error IRQ bit
is set, cmd_err is still 0, and the -ETIMEDOUT is replaced by 0.

mxs_i2c_xfer_msg() then reports the failed write as successful and
skips the mxs_i2c_reset() it does for PIO errors, so the next message
is started on a controller that is still running the old command.

Jump to the cleanup label instead, as the PIO read path already does
for the same failure, so that the error is returned and the controller
is reset.

Fixes: 29faeb388a1a ("i2c: mxs: Rework the PIO mode operation")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    - f8160d3b35fc ("i2c: ocores: generate stop condition after timeout in
      polling mode"): timeout in polling-mode transfer path left the
      controller/bus in the transfer state.
    - In this driver the PIO read path (:428, :440) already uses
      "goto cleanup" on the same wait_xfer_end() failure.

    Build: Compile-tested with x86_64 allmodconfig: drivers/i2c/busses/i2c-mxs.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/i2c/busses/i2c-mxs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-mxs.c b/drivers/i2c/busses/i2c-mxs.c
index 0e634c23919b..e3bb12dcee35 100644
--- a/drivers/i2c/busses/i2c-mxs.c
+++ b/drivers/i2c/busses/i2c-mxs.c
@@ -533,7 +533,7 @@ static int mxs_i2c_pio_setup_xfer(struct i2c_adapter *adap,
 			if (ret) {
 				dev_dbg(i2c->dev,
 					"PIO: Failed to finish WRITE cmd!\n");
-				break;
+				goto cleanup;
 			}
 
 			/* Check NAK here. */
-- 
2.43.0

