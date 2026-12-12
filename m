Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078935;
	b=lKKF4YvKmZ1ZR+9+6mQF2+99kjyCCymfIEMbV1vrDw7ZE5UpZl8FsoWVqCGNlljUxOos
	 3ydypVMa7UbbTWvhvDNyZyj2jj/mCG/vNzkcZulSECvu0ejS8En2PH0o4XGcVBFQpYT21
	 ASfofxxcsHN5ulu5avvTmBmOHyK5OheaHtWNbKL+GBMrz3CQutrVzTxKVF7Qd2YPGLSkb
	 7Zhrue4V4/2GNpizBRHWNRgIbrxNTBnzf+tXLCwXh6WNt5peKA5T/5L/c2KhyMa925t0X
	 2jAHJLFQfBmb1w/GwsBVB8Dz383lJ/g6zSHEH3ANsuTOcgA5v01Gj6RF5xB4r1mUsmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=j1HWdfFXDKcrXmCXveMOvO1TBiWBmYU90+Ij7QueLWg=;
	b=NhmPC3letTdi4VxfapYbnCQcWpuZWcFZw5c9/LQs4QCKD2wT8WOBazrHkIB7LWeQr6LA
	 3gmueKkQbKwT7sFGFqE4iD3ho4zZBmTM0AZKnSk+d4eHdxIruYh2Xur9NcypiorMHw3Xr
	 EGXupe3Kn85WM9Rr7IG/zGUQp6/LUVYrToSx32oRlHpZobseUjZVRxjpBkW4l9xVE8rEl
	 c+vD5ESiPhPM4WfaEfz0I9m8AtMf4PahCtnUQVE1AR/A3TemId7Gg6QVIxGVDkhjxjgVF
	 yUOgQrfRuj6ByflL5HxOBScl39cWd3SEaDtZwgokkZ9h/VS7icMlacGrp6nbhfBrzXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4xDY01p;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17232606A325
	for <imx@lists.linux.dev>; Sat, 12 Dec 2026 12:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17232606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4xDY01p
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so986000a91.0
        for <imx@lists.linux.dev>; Sat, 12 Dec 2026 04:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797078934; x=1797683734; darn=lists.linux.dev;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j1HWdfFXDKcrXmCXveMOvO1TBiWBmYU90+Ij7QueLWg=;
        b=a4xDY01pfzgwSW+58g2JvkO/1X+X2sqx6dKzaL0MMu/WFJajn0TthpLFH2J1SkeIfC
         7lWIhVLQJ7wRH5dxABS9szQE3GoNvfdlvs4PA07Vdz9gCIKN6/6nF2XEqXQLbD4E0VD4
         2EAIBYlkC5QhxlZ0aXX3CENc8FOOl/3F1kQHx2+jXiHsOQzVigkeEO67MYLJ6gOh5BjT
         1qEIHgeq0j7C6xnD/wil0VlzTs4H7tHcb3BqHta7/DDgoBxVY+0EMdWkTNPiB+yULIor
         0WOqxuoCpkfzyTNezLLDx3BlviLcHwJoFxmbrZMyX+LnxaIh/ON0yuixXBpfInpTFt3B
         /roA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797078934; x=1797683734;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j1HWdfFXDKcrXmCXveMOvO1TBiWBmYU90+Ij7QueLWg=;
        b=sZb9+P1gFC96BIzAxdrFFG22HUIqmqL0xAAGK9QF5Bl2unUAbH7keCJOJcNfdGOSBr
         I+MmVXapx6WkdDyrlixX9ilG3zz5kw5RLAiYNmDBbIzIvidKd2tsO8vSHTNH8BqbEUY7
         LS1AriTvHtekFciu7JG53OLuSly/P8bSIREdtPr6+9vm+DQ09zeUGCwXeUiCllghz8Ni
         emdCA8NP0z1KZ02jjLUrbeGZkiQDcllxiHfFGwuirkBIcedDD4ZpaBJNjFzyrrw9gnKM
         nt4zIxujV1w/vBjQtT+pN+4MzaZjy+j9e1edg/tTyDznN6/zBrEN9vwZBhP/scuTFlyj
         bxbw==
X-Gm-Message-State: AB4q+uF0crX9xc37qsHIihpPow5QX1BLdSFTT70cVd7787mFvE9eyM3r
	7V1ugk41lXBklmLOYFdfJ0pKwnnDrTCSdLvxcAB6M1lBMQcNKa/7wSAh
X-Gm-Gg: AZFdTZfeFhCU1z+pP/z8jE9esQpvlWYC4TAQy0jS9iwJnd/ARQv/MkSXpsY3paWnCgi
	heAjkbF5RE+88fTYrhaOb2uN7lNVgzicCcCGJSjjD8Yixb2UJiXJDwWMHCpVhTiBHj38pBu/Glx
	HdYoLUX7ql5+LVzjkb7M74yDAOMlJla63j/zdueH2TsDFEdOxzsPgtsTv7OWJUemcY7GnKlD4rN
	0LXZ0m/4jf4OEdu4jTMTRERypIyIJkso3HR+6FkvXhmY3A7W6t0bDAPfle4q+4dqIfSblgTTyQo
	Sa5ruGomVfCwOcrnRW1m2IBx1i98FujKRVmQJxkZ8Kg3NuBxDJ49SpEYl0rZR1Z/ACx8KuKFSsG
	FbGus8yQlHHr4KvQtmVbu/7OLS1J82SZ1Sa1QlquRO/3u1ScWZ1Rx0a3NCRMAvfuD0pug3Uf1Fb
	xFSUYwSCfBCZJHB9rJiSTIIGCznYgEyHwodNvzvmriv9xkRQv91AEvtiXX78fCldNtDUUxdxw95
	+m+DtaD6iik/A+SCb+V3++LqNMvyl9NKBaEx9slwtOZOi8BOC2rzDZMDxYhSFJPBxTpe61iGpfE
	h9UcYEtKMiNn/pOLnJHNp4LssNzA8uMTsb1B8ahnsceAYBds3rn5s+02n9h+n8I=
X-Received: by 2002:a17:90b:37c3:b0:3ac:b2e6:3181 with SMTP id 98e67ed59e1d1-3b8ea02ca6emr548445a91.37.1797078934397;
        Sat, 12 Dec 2026 04:35:34 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc43a4b3sm4716242a91.4.2026.12.12.04.35.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:35:34 -0800 (PST)
Subject: [PATCH net] net: dsa: netc: Hide multicast entries from FDB dump
From: Alex Guo <alexguo1023@gmail.com>
To: Wei Fang <wei.fang@nxp.com>, Clark Wang <xiaoning.wang@nxp.com>,
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:35:28 +0000
Message-ID: <179707892888.2591688.1855358136182186576@gmail.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

The NETC switch keeps FDB and MDB entries in the same hardware FDB
table: netc_port_mdb_add() simply calls netc_port_fdb_add().
netc_port_fdb_dump() walks the table for the port and reports every
entry it finds to the DSA dump callback, so groups added with "bridge
mdb add" (or by snooping) show up in "bridge fdb show" as static FDB
entries of the port.

Skip multicast addresses in the dump, as done for sja1105 and in commit
d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()").
The skipped entries still count against the loop limit.

Fixes: 46d6407692c8 ("net: dsa: netc: add FDB, STP, MTU, port setup and host flooding support")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    - "bridge fdb show" -> dsa_user_fdb_dump() net/dsa/user.c:560 ->
      .port_fdb_dump (drivers/net/dsa/netc/netc_main.c:2412) ->
      netc_port_fdb_dump() :1642 -> ntmp_fdbt_search_port_entry() :1665 ->
      cb() :1676 for every hit, with no address class check.
    - "bridge mdb add" -> .port_mdb_add netc_port_mdb_add() :1693-1697 ->
      netc_port_fdb_add() -> netc_port_set_fdb_entry() stores the group in the
      same table with port bitmap BIT(port) (:644, :693-694).
    - The search matches the port bitmap (drivers/net/ethernet/freescale/enetc/
      ntmp.c:790-792), so a group with this port as member is returned and
      reported. Normal user (CAP_NET_ADMIN) action, wrong output.
    - The check is written as "if (!multicast) { cb(); }" instead of
      "continue" so the loop guard counter (++cnt) still runs for every entry.
    
    Similar fixes:
    - 02c652f54650 net: dsa: sja1105: hide all multicast addresses from "bridge
      fdb show" - the seed; same shared FDB/MDB table, same fix.
    - d42bce414d1c net: dsa: b53: skip multicast entries for fdb_dump() - same
      fix with is_multicast_ether_addr() before the callback.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/dsa/netc/netc_main.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index 1225ff8153d4..6097a6ec2193 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -1673,9 +1673,14 @@ static int netc_port_fdb_dump(struct dsa_switch *ds, int port,
 		if (vid >= NETC_VLAN_UNAWARE_PVID(ds->max_num_bridges))
 			vid = 0;
 
-		err = cb(keye->mac_addr, vid, is_static, data);
-		if (err)
-			break;
+		/* The FDB table is shared by FDB and MDB entries, but
+		 * "bridge fdb show" only wants to see unicast addresses.
+		 */
+		if (!is_multicast_ether_addr(keye->mac_addr)) {
+			err = cb(keye->mac_addr, vid, is_static, data);
+			if (err)
+				break;
+		}
 
 		/* To prevent hardware malfunctions from causing an
 		 * infinite loop.
-- 
2.43.0

