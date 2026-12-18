Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797579665;
	b=a7aYTCKQpmFmvTUrN+H1Njh/ckHGT6QTLVGeZOslWtH5XeQhMdMaTyog27eDvIvKYI5d
	 sHH+DLuw0R+3FEU2HYrW6luf/5NB3QRJAb/l6xyynjvguWYV2IIlDvPw2tsp6WYLzGzpN
	 RMSBlM5ssWEFvbJa+xs/hGCwHhSCQyh53hxiYuKJv92AswqNNaNZtI6kZUU6k3vRKOE8g
	 6G3ECF5BLoDIhcwLX/qkTe9AOym+6KUV3gT7AY8ZaSkxjNKlSDXXr65jlJifLD8GpkP5Y
	 gQ/iw9gZa/RSNS9bqk/KLYCL2KE9cJW5cOdI5bbqVihNn4hxebi8xWEHSqxwZsKWj6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579665;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=QR1Ompmyre1qxbAyozTzOylQfnZ3ZEDdqMQpogDL7Oo=;
	b=ShBN3Bfla6ZgNyp6odH4DYyw8AThHnZJwJvM9mDHkuCUiCOlWbZmUhV3FcraiSjZ/9kR
	 KYrXn/1TWzlvkK4s3YgJbH4+CpNuh7T0v2M0Ms3R+XfHrBsCXDwF77oLmTbu4n5Ay1u8a
	 CQcr8aQmjN0dXRfB9mz4lCgXDY4DNM8cnZUfU9qpqNtCAgAPVg0d8ZEvXp4LfDGfugwbG
	 Geo/lOr4YjeUmHuraVIGUfzDrpHyJmFn5MpHZVcS54F5tUFh91bb0WNEN/xAL0Pv01EUm
	 VO5nKpEhns8836n4KfR/p60ThRCKwVOYvbZh9a8BpjO8tg3qt1fNejMpSGEZ4PBEpxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=iFgC0xzE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.59
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012059.outbound.protection.outlook.com [52.101.66.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A510606A32E
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 07:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A510606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=iFgC0xzE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fMmdO9WCZRzjHFXHGbke3R77ukKSl0P9xDSGCiWw+nNi3f07+tdkfd5/wIJGLdCBIUL3ANVUwz9v56h20qBH8nIvEA/DGTMzM19VhXLi64UQJe8H/bfEKldKxtkPaAF3tCj6HCh6gcxY72z8B6cmS+e2IsYEuQCcZvHThlsjA554HvmcqwDFp66KpcxAAX2cWeypevMXzHsKAfsiQ/1QOYS3/RRA006IQVJPqKEDZORRq6wAwi9cFxGAJsLjzmNPKD1Dpq0c5WrSxr8tGsdntdTn7+A6xencyFs72UBgbOGEjkvOOH5TbEcJyaMLCr66b06glH0iSUOGdwL74zM4vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QR1Ompmyre1qxbAyozTzOylQfnZ3ZEDdqMQpogDL7Oo=;
 b=wE5VhOA62Gr9PVJpA5zaup83p8ayaiBd5jp8vtPO6ijWFhqG1Fdnhka0BrcdYHmjOnkPQexxEjzLw1YrZ9XQfmgmAzmAw300CGizNBMe2DYCERplSDkSWAX1k1oQUGq3j/l878UV/pvnNPANsouftgv5OSis5lBVMdsQo9MrMKeBEaXjLdjQ8pWj4NVwbYEIGCG9+EOgf6xfJSRBl/aeSzSyB+p5KrUvjwYt/9BKxNzzUGTHIeMzHuWlPgZ5fv5/6D40dR54qQfASC1X9067qgs08Zzat3ZiCvSsN0EvBbvakxbm+bBysSsnZTERed+TOYmDBIA2GwJCSfZngT3RUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QR1Ompmyre1qxbAyozTzOylQfnZ3ZEDdqMQpogDL7Oo=;
 b=iFgC0xzEk4lUUZ7rv6cIxpOI6X4+t64hEBqtin8Acub4j6OemuwzkX2/IDS0j68hEZHmlKayYAx1CIPn0FeozkEAlnKl95I9+jUOsJJ8YxngbqLaM0lv4LRfxx39o+d/Ti5UYQbJKXpWjQItjd/SPe2vft+fTWFRbWuh/DpjI185Z3BI6qKXnWnienChewAhhrykYCk9B1i9z5Pz+SqzJHCWKRCihNILqxvgHY5+UEEwdpEhVjYcgN5SJm8h0h6+S5fLysKeIGyCJ0Jqu9w/7PJ+yeX1BiGvmqEvvWE/SoV/EPnoK+VmUDm1/zIMUKwk9eIfPpSzCwCmrwGm3h7n3w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from DB7PR04MB4474.eurprd04.prod.outlook.com (2603:10a6:5:3c::17) by
 DU4PR04MB10717.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec 2026
 07:40:49 +0000
Received: from DB7PR04MB4474.eurprd04.prod.outlook.com
 ([fe80::c22a:1b5e:12e7:8b3e]) by DB7PR04MB4474.eurprd04.prod.outlook.com
 ([fe80::c22a:1b5e:12e7:8b3e%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 07:40:16 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Jyri Sarha <jyri.sarha@linux.intel.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	sound-open-firmware@alsa-project.org,
	linux-sound@vger.kernel.org,
	imx@lists.linux.dev,
	LnxRevLi@nxp.com,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: SOF: sof-client-probes: Fix probe_points debugfs leak on unbind
Date: Fri, 18 Dec 2026 09:40:06 +0200
Message-ID: <20261218074006.2955435-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AS4P195CA0001.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:20b:5e2::8) To DB7PR04MB4474.eurprd04.prod.outlook.com
 (2603:10a6:5:3c::17)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB4474:EE_|DU4PR04MB10717:EE_
X-MS-PublicTrafficType: Email
client-request-id: c1efe147-4a45-4a98-a4ed-166c5780fa7b
request-id: f2d7d075-574e-4945-f1c7-08df5cda28ce
X-MS-Office365-Filtering-Correlation-Id: f2d7d075-574e-4945-f1c7-08df5cda28ce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|366016|376014|19092799006|1800799024|18002099003|261009223027099003|10067099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261028144727099003|261021123027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	3nucHXkILTPeJPic/wmVtyRDcpKViDBE4MBQUAKCXZQeRbs/w5+maFcFl8qP4sO5VIFqWC9KxHLsT1jLL8PK3vmHWreGcpcBZs/hLcQ+CUX7zuUYkrLfjYMBjGxk2MXmB1EbQyaVBfvVNZIpVf5vXWx0ypf06AWV6p0shj56J/4VAtqFTBnDeUQeBHgf4YS3UNfYZDBu9QOt0ST9ZKWo/FzGB8s21WyFx0ImjyijEmW2za+uUBgYeBtMSC+sLDopi2xVFIdWASoNIQlTItH9+ZOGlltqnlHu1ITjjC5czHISRpaGYGnqOhwLtEUF7bbGQYjwYVm6ug1sqxxkxqNyJd9swk0MtHqzssgYCUM4BYTPg8nmuRT7zDvWRnmMP0VeARJ+AHpbgCWMWw4V7+f5dEqPxMk8yJ8WPgNuI5guhBFxFMBA8gDEaX0hepQCEKbmj3t8SljhnUoNV8A+MNfkx9Qhmtc6552DZ1TNatTOJLfQL1VweJS8/lvNDpeJTP10qeYcoGC2Y0/rRXUoiF0ACV9hb6zKMC4Kb5n3iB+2sfMnVwJewPEnSqMRW2BSVv1Zj2MgbY1dbML4LjSCKq1rxJ57GVMC8qUoEg0OwgK33y/0o6MVftazm/rXN1VRurYWQGjZZ3yvjfZPGAGnN+sbLZDKwmGtwiQZJIjZ/2gC3nk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(366016)(376014)(19092799006)(1800799024)(18002099003)(261009223027099003)(10067099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261021123027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d1BtcjVyV0RVTjg4M0ptQklrWUNoazdrcDFCMWFFZ2RIdC9wdDZGaVJnbk9h?=
 =?utf-8?B?bDJNSFBUOGlpQmVxeUxMcnppSTRxYkdsejBSanZXcHcvTU0zRjlMVDdELy9Y?=
 =?utf-8?B?Q2RSLy9kaTgzSHZqbk5NU0ljNExDYVNEc3VXWEhJSWRGOUhjaWkxQWwzcHh2?=
 =?utf-8?B?VUFzWEo0cUg4TEJRYThsaTcrWFV0R0psazN4R1FzNVB0azdlY1gwM2M5dFNl?=
 =?utf-8?B?b0wwM2RpQmhBRzBRUDNJNTVtUWFjQVFpZ1NJSUxaWGYvYUk3OGlIOVNRZlpy?=
 =?utf-8?B?MGo5T0l5bFFRVWxOU1B1eGtxSWxGUllLUTJZdDYrQXhaNE9Cd25nM001UlB2?=
 =?utf-8?B?eFFkamhncjFYdjE1dHZnTkVwZkFhd0ltMENHcC9FdittbVZoWHhqdE9WeWxV?=
 =?utf-8?B?SGhrZzZJV0lqQUZMNEExcHd3aFNReEV4Smp4VzlWUWovSnJvMmIyOUxKVXBQ?=
 =?utf-8?B?dml2R3FPeXVLaXlrUjdmRkRXZVZBTzh3OGh6bkJwMlhwSEJkc3UvYitnNkhL?=
 =?utf-8?B?c29Wb2g1aVl5TmpQMEcxUWt4cXJoWWE5SVJRVFhQSzFxTDZWdnR3OVB2cXN3?=
 =?utf-8?B?bTB3UXVqOWRFdEZMRVdmSmRNck91RnJSSmxiTC9MSE00Mkg0QmFMa0ppWm95?=
 =?utf-8?B?RDN1N2F6MzZ6VnFWNCtCeDJuakV6cDdkdGQ2SjhQSGZ2RW9MTE11UWRzZjdQ?=
 =?utf-8?B?djlTR2ZiZjJORmdTOHowNVJLMWlOWk9NNGpTcTZyekNCb2hKSkpvZ0wrb2cz?=
 =?utf-8?B?aU5KcnpBTnhnVWpsQ1VXcnRNZWVySzVqQmRUb3Z4VTFxT05kbzJMZUZ4NTBa?=
 =?utf-8?B?ejlzaEt6TjhkZ25xVXBuMlQ5cGN5TEJOSjhqRUlVOHJSK1VQcHNPMGRPdzNV?=
 =?utf-8?B?bWFESzRjZ1htRGdwNFh6WjdmV3dnb0RUYWt3UUpiOGNYbjdLcVAvZGdmUHhN?=
 =?utf-8?B?NFUwOWw0TkJtRHVEWmFvRU5EZFM5WXZLeWFsQ0o1clUwWFBKSityRWJaWmJC?=
 =?utf-8?B?SEp6aE9mNHU0aW9xZmwxNDU0QWkzbDFYQTRYdzJNRkRHdk03U1JjMEptZGwx?=
 =?utf-8?B?N2RFcVg1VkN1VUovTHNvdnhMekxBYnpvU1JGaGVMN3NvbHF2ZXpEcWI0TlE2?=
 =?utf-8?B?M3RzbmNoaVVpem9mY0M1eUxwK2tKZTlQcHFMTmdFRHRvUzJkQVZETXhuSkRu?=
 =?utf-8?B?YUhrN0J1YVhBOTBGbmpUTmhtUzIyeGI0WGh0N1pjQ0JKZHlhdHZDY3VZRmxO?=
 =?utf-8?B?OEE4NzBudFNlTUN3S2Z5blFGWllYblowYXhMcUcySysrREJtNTc3d0h2NzZD?=
 =?utf-8?B?ZFZaTDdxSkxBa2lvRUNlZ0lPUS8xWmNjdDN4TWJMb3E4OXJ2cWI4dFJuTm1N?=
 =?utf-8?B?MHFxSUpqQldiY2ZHdHJIWFFETEhTdGRQMnZPQ2V0aHFEVlhMbUJZc0F0eWlW?=
 =?utf-8?B?aFFHSitNSXVPd3pPZmZGazl4d2hWdXNYVUp3L25qbUd1eEQzNk1MOGlNRG1Y?=
 =?utf-8?B?K292Qk15NnB2MlkyZTFlc0hNT0JHYklKUUhNNkVlL0ZSb2E2ZG8wU0lpZ0hv?=
 =?utf-8?B?SXg2R2VWQmgwUmtUVFNHakphT1JmREVqMU5aR2NSWGRER0VrSmxOUFBmNXY1?=
 =?utf-8?B?ejI0UkVvdStqT1grZjZ5Y1JZUlN6a1R5YXMyZ2RsaDl6R21BM3h5Mys5VmxQ?=
 =?utf-8?B?NXlYNVlnaFNsa0JwTFp1ZlV4eEtTZTdTRTBJbTkwUFh1dW9kZ2x1WFB0YWxk?=
 =?utf-8?B?ZWJSR3VaKzk2eUlWeFhYSjlsT2xqSC9kT0l0eXZzTGpPbmhOU2dkZGF3U3c4?=
 =?utf-8?B?THdENXdnM2M0RzdKenFlL2dxMm03UTd1bEFZc2pkVlhyT09IcGRRLzYxMlpv?=
 =?utf-8?B?ZC9VVWR2M2lRNk5SR3M5KzFhc2RZbUg4STM2cm5BRVNCM3lCeHErTkYzNm9B?=
 =?utf-8?B?MDNzY1QyalhRRU5mT1ZOZGQ1Q0t2UGoya3hTYVN4ZDVEZU9GMlRBWVNkejdK?=
 =?utf-8?B?U3BMcE1RMlhTNjFlTEZsOGgzeUI4SFFqZkpIcFYwZndwOTk3Umh5QkNpcUxH?=
 =?utf-8?B?ZWhEOXBVRUFVU3ZsMEJTSjlTeVdMbG1LYzZEV0ZscTNleGYram05MnF5RUpz?=
 =?utf-8?B?N3lqNHA4WEdkVVJPQm5EOUpQdzFFNXFSUE1xUzdFSGc1Yk1sSzNzMXd2NEc3?=
 =?utf-8?B?TVI4SnJ3SlV6SElSRC9yMFBCa3oyUDZTVG1OTGh1SElhOW1pYkUxYVJRdUI5?=
 =?utf-8?B?d1FUeU1ReTdnbkpnS09iQm5KQkhVRDArZ213VTBGSnJla0ZWU2M0S1NCVXNW?=
 =?utf-8?Q?zsk7P1wfYR5yQXvDbM?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2d7d075-574e-4945-f1c7-08df5cda28ce
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4474.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:40:16.8327
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pcGp+anVhX0U5omWewYTVANpDmpKr7VWcP1h3YKBiHHa8hTUigpWR3XGUJvwVOG/BSuB1Rggx4n+CIXCAnfrdA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB10717

The probe_points_available entry was stored in dfs_points, which
overwrote the probe_points entry. Only the last dentry was removed on
unbind, so probe_points was left behind and re-creating it on bind
logged 'already exists'.

Give probe_points_available its own dentry, make it read-only, and
remove all three entries via a helper on error and on unbind.

Fixes: d57d27171c92 ("ASoC: SOF: sof-client-probes: Add available points_info(), IPC4 only")
Cc: stable@vger.kernel.org
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
Reviewed-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Reviewed-by: Péter Ujfalusi <peter.ujfalusi@linux.intel.com>
Reviewed-by: Daniel Baluta <daniel.baluta@nxp.com>
---
 sound/soc/sof/sof-client-probes.c | 23 ++++++++++++++---------
 sound/soc/sof/sof-client-probes.h |  1 +
 2 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/sound/soc/sof/sof-client-probes.c b/sound/soc/sof/sof-client-probes.c
index b3ae232e578a6..696230691878f 100644
--- a/sound/soc/sof/sof-client-probes.c
+++ b/sound/soc/sof/sof-client-probes.c
@@ -422,6 +422,13 @@ static const struct snd_soc_component_driver sof_probes_component = {
 	.legacy_dai_naming = 1,
 };
 
+static void sof_probes_remove_debugfs(struct sof_probes_priv *priv)
+{
+	debugfs_remove(priv->dfs_points_available);
+	debugfs_remove(priv->dfs_points);
+	debugfs_remove(priv->dfs_points_remove);
+}
+
 static int sof_probes_client_probe(struct auxiliary_device *auxdev,
 				   const struct auxiliary_device_id *id)
 {
@@ -500,15 +507,15 @@ static int sof_probes_client_probe(struct auxiliary_device *auxdev,
 						      dfsroot, cdev,
 						      &sof_probes_points_remove_fops);
 
-	/* create read-write probes_points debugfs entry */
-	priv->dfs_points = debugfs_create_file("probe_points_available", 0644, dfsroot,
-					       cdev, &sof_probes_available_points_fops);
+	/* create read-only probe_points_available debugfs entry */
+	priv->dfs_points_available = debugfs_create_file("probe_points_available", 0444,
+							 dfsroot, cdev,
+							 &sof_probes_available_points_fops);
 
 	links = devm_kzalloc_objs(dev, *links, SOF_PROBES_NUM_DAI_LINKS);
 	cpus = devm_kzalloc_objs(dev, *cpus, SOF_PROBES_NUM_DAI_LINKS);
 	if (!links || !cpus) {
-		debugfs_remove(priv->dfs_points);
-		debugfs_remove(priv->dfs_points_remove);
+		sof_probes_remove_debugfs(priv);
 		return -ENOMEM;
 	}
 
@@ -536,8 +543,7 @@ static int sof_probes_client_probe(struct auxiliary_device *auxdev,
 
 	ret = devm_snd_soc_register_card(dev, card);
 	if (ret < 0) {
-		debugfs_remove(priv->dfs_points);
-		debugfs_remove(priv->dfs_points_remove);
+		sof_probes_remove_debugfs(priv);
 		dev_err(dev, "Probes card register failed %d\n", ret);
 		return ret;
 	}
@@ -569,8 +575,7 @@ static void sof_probes_client_remove(struct auxiliary_device *auxdev)
 		return;
 
 	pm_runtime_disable(&auxdev->dev);
-	debugfs_remove(priv->dfs_points);
-	debugfs_remove(priv->dfs_points_remove);
+	sof_probes_remove_debugfs(priv);
 }
 
 static const struct auxiliary_device_id sof_probes_client_id_table[] = {
diff --git a/sound/soc/sof/sof-client-probes.h b/sound/soc/sof/sof-client-probes.h
index 47d0582b8eb89..47d784d2ae1e4 100644
--- a/sound/soc/sof/sof-client-probes.h
+++ b/sound/soc/sof/sof-client-probes.h
@@ -61,6 +61,7 @@ extern const struct sof_probes_ipc_ops ipc4_probe_ops;
 struct sof_probes_priv {
 	struct dentry *dfs_points;
 	struct dentry *dfs_points_remove;
+	struct dentry *dfs_points_available;
 	u32 extractor_stream_tag;
 	struct snd_soc_card card;
 	void *ipc_priv;
-- 
2.53.0

