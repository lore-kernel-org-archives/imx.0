Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797460771;
	b=V5wLgTeV3sQ6w+AAW+iTT0krnRrIFxL6bePBfZYaQtzFBrpSxCuas/h/Lku2A0xvGWLB
	 Eiuw1lkxFYXvlhvS7iJT+7vGCoA8mVZk5GouQcB146ufbHL8+y5iynNRfzqD70IA9EVTD
	 Fq9KtQ8YkvQEos6n4Yy7Z+zMUH+5K4vXFCT71tHsIBNSUP0aR/52lP8wY1YbhzhBWXCiB
	 z2+EZ2Kmj2wdCDXJTtX29xe3tydE1l4AZclYk1YoD+6sKQSDAIyLaUZ/W9xXVrpQB2dia
	 eonM6QgfGoPteYRTy+TscsyR6RpdgIWvvsP9m1NPgEKxsz2HSUpVU8KiOB4hKbhAO2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460771;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=qP5fxCiP12O3a4ILLnYxqwf6gvjQT+BM74zHZbj0p1I=;
	b=YnzYTeOklwBlXWmvXWOOxC6cocoMkPQ4Uxi3LMDve/jsjgDa58UdFNhapcMcEPbJBbeO
	 ANTrQpYYB/jwBVRefGOmhMtPiXuMedUg22X8rCVMi+wQMAfLZwHAJE48FCautpf+Usned
	 UfZAEWNPDIoxxPAmMkXLclbwbp3tN2yRCtYiM2KhrGK7FevLMAPiMjGWrFpHxv8J2GoR8
	 sOXev55NJ6QjnBKFzzgAPXNoHLdKbN4sdgadpHz1TG+4BfdsN1W0BGP9Bqyklz8eoWiVU
	 tu7oczUG0UQ8S9hB2ftoKRSFZRk+fS4ADlECJwGu8CZTaz0/16nweQJlix4MvbB9sfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=C167ZOjv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.13
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010013.outbound.protection.outlook.com [52.101.84.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A132606A688
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 22:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A132606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=C167ZOjv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OQKlrYqw7bTG3c9KG7YcVhBYPTogT7WKby8pUHY3hp9qzNTPaggH6Zn3grG5uDuHRIOo0k20zErqCtkUh+sQvE7WQBExxqVkJpWfBXJvDCqmgkxda7Ymq6HhHOTOr4B3aQ3lc8GuD8rxdYj5cl+iFBsbIHrdk3MO/ZOM9xX9B0f0DgLw/FLkzKilbV2pzcARtIkCuQq7r9G2eMvbUC/5xSvF1MGtOUeAwPUV4ggro0lFAwI341FJjoWWuq1RK7r4Q53sNeaiAqswkXyqtJ2RAzP/AeJ7wLQSYzmejwCaex0qjlrc7qFeaoxJYjroBlFhK4nklMZdJ7I86d5mKIK4Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qP5fxCiP12O3a4ILLnYxqwf6gvjQT+BM74zHZbj0p1I=;
 b=Ez4Pt7DZYHCz2AeQAnHcu5Ac0w5mLTDC5ORGLwNgslqFFO3ZaMXigcZ2cdvW+XNc9W7BddtggEvrYBnL8V77AWPHOQcLWOP/AyusHoAPjF6ktKsfeLHPZgh5m+CkOK+YT8CNyV3J8RFYjy4v4pcbF4gSVRX4jwmYovNQgsv3uDJGnDvXff9p4eLeSHiZKlBLx0w8sX99K6+0LXcHveywDd4rZdjZPYmhowepFl4CCfZSNvYDFSFb07q5TCvENvzgV6pjSKrNUvGNOKmp7YxyQ8Zv2WNkO38d1KTI1wvcy/TNuL3caf4nMef+vYZq3LNIzVMiUTLs76kN0dT9EZA72g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qP5fxCiP12O3a4ILLnYxqwf6gvjQT+BM74zHZbj0p1I=;
 b=C167ZOjv2+Qw41b4AmEipAM1o9PDjYxDwNIZr+sB92UJNgmWa7aQQA8WHow2Kadci+w/kHK/jHCl72nY0amhsg2oZ8WIJDxbdJ5IjG6TlMhOWD9YCds+tOzynkM7ix7ZTVQ0+EbAKnIi8HZo+uS2iB0TPkCNx5DiVORZClCljGL2HnLA6s/L4JE6oyBay9eKdliZTWLoxjnoT1eYHHVzZiNXGoNnrvBEaI9jX+RhMpVJUVIOFsLErx5UAiCx4Hss+Y8GOzjIFyDgb9VPYdZWlM9THl5SAeQ9cpy3owphIPkeReTtMIsRDTZiyKS5hMDZ9+rqe2bY72dHOSws9g9CMw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by MMZPR04MB387749.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 22:39:27 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 22:39:27 +0000
From: =?UTF-8?q?=C8=98tefan=20Ghe=C8=9Bu?= <stefan.ghetu@nxp.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-sound@vger.kernel.org,
	sound-open-firmware@alsa-project.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?=C8=98tefan=20Ghe=C8=9Bu?= <stefan.ghetu@nxp.com>
Subject: [PATCH 3/3] ASoC: SOF: imx: add SOF probes extraction client (IPC3)
Date: Thu, 17 Dec 2026 00:39:11 +0200
Message-ID: <20261216223911.2511883-4-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216223911.2511883-1-stefan.ghetu@nxp.com>
References: <20261216223911.2511883-1-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0284.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e6::8) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|MMZPR04MB387749:EE_
X-MS-PublicTrafficType: Email
client-request-id: 25704be8-6428-4a03-bd1b-e874ff75cc0d
request-id: efb1782b-8a25-47e3-86dd-08df5bc57108
X-MS-Office365-Filtering-Correlation-Id: efb1782b-8a25-47e3-86dd-08df5bc57108
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|23010399003|376014|19092799006|366016|22082099003|18002099003|261026130827099003|10067099003|261021130227099003|261021123027099003|261026135527099003|261026121527099003|261021133027099003|261026140227099003|261022075727099003|261022113327099003|261028144727099003|261022105027099003|261021135927099003|261022115727099003|261021121427099003|261102123227099003|261009220027099003|261009223027099003|261009221727099003|6133799003|5023799004|11063799006|56012099006|261009223327099003|261009221227099003;
X-Microsoft-Antispam-Message-Info:
	zirSKfPOYGWTuI8GNfkHCaMB/3CDxcvRzR4P5DXddcp1MLPacQaezdV0BsqdaovInz7kdRGzU+Q9JKeLNj+v4kQyl8Yhm6GGEDtwy25LuQTBikxESK25VOu2DVkF5kWiYwlUEwbGK5s6hNG4iglUKX7xYBon//d1jx0I4TkhlIsNOu7Bgu+yarCtzV1vl+oFCZJkRmzivkz7kaJDKLn0KxCPYPbvJlFQsLk/Ph34nzrcHUjmSUdVPN6LEKdO7FH5FgDWTIpPGtkaqH1hQc2Mm2GmNZ2ggLiS/zErc0zHWC2cvo1EBwZfmKi5h18NUOOMOgePjllxuuP7Ajk1rC8Zn2PBgCleZUhgYa2t1jYiFf8SfosZ5GR9mmqm1EVF495TnsYBkrVNWQ7ShrgFxq/NSpVV/eBi2phIT5HTTXfvaeAC0D03CBme2cGZH/SPpw538fxoLGz4iBrIbD5y6EO6KeCi8rjzsVKfGO7LYgCdGDL/5Pdbxh0gBWFHRuRTpiaqXhTllY4nW9lbX4FMvKBuWPBXPlZON+F7rwLiGv3FoEePvL/6pSXhUxE7s6hho5qnAHL4yG3qudRZNcOVv/LGn7rfJAZF3bpQTVfXTOtm+98POS7uvBCy7o4fLnGea5fpmHxN4Y+1/Y3Vj30BoSu4/mIKtgoNianp7urqCR052ac=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(23010399003)(376014)(19092799006)(366016)(22082099003)(18002099003)(261026130827099003)(10067099003)(261021130227099003)(261021123027099003)(261026135527099003)(261026121527099003)(261021133027099003)(261026140227099003)(261022075727099003)(261022113327099003)(261028144727099003)(261022105027099003)(261021135927099003)(261022115727099003)(261021121427099003)(261102123227099003)(261009220027099003)(261009223027099003)(261009221727099003)(6133799003)(5023799004)(11063799006)(56012099006)(261009223327099003)(261009221227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c3NpVWFyK2NGWEtIRWx3a0pFdnkrazRmSjA3MG5RNTZjSUFOQUFZdmFwNy9y?=
 =?utf-8?B?UE1qS0paZW1lMDYwVFhwN0FaS2dkVlZrWlE3UTZtTW5yQnJFVk5CSkdYSnZF?=
 =?utf-8?B?SS9kR0hPaW1Jd3REbXBqbG1PRUdscFk5T0crL05mYkxILy9oUm9aS0dmZVQ3?=
 =?utf-8?B?MkZvdlRoS2F5TUdYTWRFbUtSMHF2N0gwc01GbFcyTGFDWVI3QnZoWm9nZnpu?=
 =?utf-8?B?bnEzRUdwZmx5NG5iUXNwb1NRdlhCMFNBUmVtUkdQMzRJSXVBbFVpSjNjUXpH?=
 =?utf-8?B?blFFQWFibXlBOTZKOGNMekFaWnFCaVBJalBEZGVWQ1drVll4b0ZrV1RQOWdw?=
 =?utf-8?B?bTkwZzZzWmhySXpuREVrRXMwTVlsZ2pkMHcxV0pkeC9vdFhrUDVNZHVmZlZw?=
 =?utf-8?B?UFdZYWVkclpibGFxNFJWSVlrSXV4alVMbU4vbUxZS0hWV1pibVVJU095VlNG?=
 =?utf-8?B?ZllOS214c0JPbHZhSDNUN0dkM3NPZW9EODBEbDh5dmFOOFk1WXFpMjlGeWF1?=
 =?utf-8?B?WU5Oa1VlTG52Y1dKTi9JejFvUUxMdTBDSGN0Y1NzOXpOdDdvOUdHeGhuVGxE?=
 =?utf-8?B?MHJEbjRWb0ZXNUN3NW9xais0Qmk2d3JGdG43d3kwQ2QxN2tFY2RvQkoya01U?=
 =?utf-8?B?STJxVXN2TUpRVGtuYkdoZmczZ2YxU0QwcWM4QU9YSm12cVg5VE84YzdiOG1C?=
 =?utf-8?B?TjgxbzlWWExlcG0yRmY5QmdKNHlMbG01ek9oZjg2blMzVEp0b21XOHNqYmQ0?=
 =?utf-8?B?Yy9qVTVvcDRDM1NZRmorbU1GL1FPWEkxZ0FYUys0NFphYk4xdmErNEJrYVBz?=
 =?utf-8?B?dmN0MDRDclV6Q3JjbWp0NStMVzQvK3A5VzlqNWdPVjVTcGhYVE94SjZDM3VQ?=
 =?utf-8?B?QlVOaURIOG1FcmpXT0dVUm44SHlQbmJMTG5Gc0ZMY2VLZTdNMVZzcElmQlB5?=
 =?utf-8?B?bkxVUEllaWFXckVxSkFEWXJ4c2k5NHJ1dXZzQlVVeEd2QnJyeGkyaXY5Rm1y?=
 =?utf-8?B?TGNYU1NsdkNocHYzTWxKcjZyUklWbkhUSEFDYklicWNSeVNBRFA0UGtHV1FL?=
 =?utf-8?B?QzU5bVpxR0VWdHc2ODdjVS8zTGV0UTZia0kxL0lkTVZKcENKRTZlSzF1elZL?=
 =?utf-8?B?SkxTSUNGTmZmb3pYOTYzSUtvY2w5RlB6b3NwNU91ZENuMG5TR09nd0RzWHU3?=
 =?utf-8?B?YzBqYlF0R1VHMHB2ZG5sRmRGTGgydzFGcitWUjRBeDZnN0QxQUlteDJ6a3E1?=
 =?utf-8?B?aGplVzFreld2NG85MXpIcEpYWUwzOGVoVWZTU09WbFU5dkhURTIyN3loZXpi?=
 =?utf-8?B?eHh2bVpoL2hYU1JxbFJUMVd2VHRoYjNVOENsc0EvNTVrNGpIdFpNRlovYWZV?=
 =?utf-8?B?TGllR2pOa3EzR3gra3RUM2h3THBjYjdLTkMzUjh3T1VTSTBZVk00ZjN0NDFw?=
 =?utf-8?B?cjlSVmg4NmNXL2IwTHlReXVyWGZuR0lJa1dBZFBnZ2xFbk96aVF3Z1NmaGJu?=
 =?utf-8?B?L2hCaUJLUVdmdXh4TWtkV1cvWGtHVTM4R1NLTkxhNGxxTDdDcFY2Wk1ldWZn?=
 =?utf-8?B?cXlkS0VESFR2SjdBNVh2S3NVajhEdjdVSXpLQUFwOTNjamcxZk1DZ1hqOTZo?=
 =?utf-8?B?UVRMNm9sb3dvb3VMUkRyMVdseXBXUXlLVEpQOVoyRWRFclByOTM2S0JNL0hO?=
 =?utf-8?B?eUFSMDlRM3BRcTVXbXExaUFMS1dBTGxydHlwZ0dlQlE3UVNaL1JmcnFreUVs?=
 =?utf-8?B?V0ErS09ZS1ZJdEY0VktCVDVadEtNOEZNalE5ME0vTUVBeSs0WTA2dmJDVWph?=
 =?utf-8?B?RGNnejhjNlpneTFPSmpXbFFpSjhsTW5GZ0lFTS91eFU0RW13cSsrU1ZLVkl2?=
 =?utf-8?B?cXQ3MkYveW1uYU9JN01FQnVQcGFuOWNKcm5wUlp2VjhRQ2krd2dmMlJySHR3?=
 =?utf-8?B?b3BUK2ZPdWRLUEQ2Ylg5L0NDRXlFYUU4Q3BCQ0tGZVh2aFoxWWdHMWVpZzMy?=
 =?utf-8?B?eVR4TTFNZi93TmZwVWZuWHBvU25MV3VyNWU3RVliU0NWNnJFYnNIcUNSUmRS?=
 =?utf-8?B?ZERnM1ZxMHFNQXViTHh0aDMyWEY1TnhDaEFQMmVmcGUrVEgxczJNa2hXZ2Fv?=
 =?utf-8?B?bVhkUlk5THJwSW5naGpMSm42ck5IY2lYRC9iYVhwVElJdDF2NWxQUkVGQ21V?=
 =?utf-8?B?ZHdpbEhtMG1VTjlqQjRpSzhwUUt5S1Zhc2FnWHJxaytScFExM2FpeFFKUTNh?=
 =?utf-8?B?V2RyRVFwLytuRy9zY0FNaElxY3dsVkpuRXpmV21UaEdhUTdBRm1ITjdwblFH?=
 =?utf-8?Q?cFdW9Sb5/hPw188Bzm?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: efb1782b-8a25-47e3-86dd-08df5bc57108
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 22:39:27.4249
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x9a28XRK5OixrYR6ggaeCZL2MhgsD1Snky655nJ995neZo45Gsjr3bGjH6Itu26WkMbsptNqrybezaNtMooWbg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR04MB387749

SND_SOC_SOF_DEBUG_PROBES was not selectable for i.MX and no
auxiliary probes client device was registered.

Add a hidden Kconfig symbol SND_SOC_SOF_IMX_PROBES, unconditionally
selected by SND_SOC_SOF_IMX8, and a new imx-probes.c that registers
the client, allocates a coherent DMA buffer and passes its bus
address to the firmware in PROBE_INIT stream_tag. A 10 ms delayed
work polls the DSP write counter, copies new data into the compress
buffer and calls snd_compr_fragment_elapsed().

Only one extraction stream is supported: a second open is rejected
with -EBUSY. The DSP read cursor is tracked separately from the byte
count reported to the compress core, the 32-bit DSP counter is
extended across wraps, data is only copied into free space of the
compress buffer and the reported count is reset on start and stop.

set_params on i.MX rejects a retry while the ring of a failed PROBE_INIT
is still held. Free the compress pages on the set_params error paths,
or each retry leaks the buffer from the previous attempt.

Signed-off-by: Ștefan Ghețu <stefan.ghetu@nxp.com>
Reviewed-by: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Reviewed-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Reviewed-by: Daniel Baluta <daniel.baluta@nxp.com>
---
 sound/soc/sof/imx/Kconfig         |   9 +
 sound/soc/sof/imx/Makefile        |   1 +
 sound/soc/sof/imx/imx-common.h    |   3 +
 sound/soc/sof/imx/imx-probes.c    | 265 ++++++++++++++++++++++++++++++
 sound/soc/sof/imx/imx8.c          |   5 +
 sound/soc/sof/sof-client-probes.c |  12 +-
 6 files changed, 292 insertions(+), 3 deletions(-)
 create mode 100644 sound/soc/sof/imx/imx-probes.c

diff --git a/sound/soc/sof/imx/Kconfig b/sound/soc/sof/imx/Kconfig
index 09d88ce5b9e6..1aa8d2c27a92 100644
--- a/sound/soc/sof/imx/Kconfig
+++ b/sound/soc/sof/imx/Kconfig
@@ -22,11 +22,20 @@ config SND_SOC_SOF_IMX_COMMON
 	  This option is not user-selectable but automagically handled by
 	  'select' statements at a higher level.
 
+config SND_SOC_SOF_IMX_PROBES
+	tristate
+	select SND_SOC_SOF_DEBUG_PROBES
+	help
+	  This option is not user-selectable but automagically handled by
+	  'select' statements at a higher level. It pulls in the generic SOF
+	  probes client (snd-sof-probes) for i.MX platforms.
+
 config SND_SOC_SOF_IMX8
 	tristate "SOF support for i.MX8"
 	depends on IMX_SCU
 	depends on IMX_DSP
 	select SND_SOC_SOF_IMX_COMMON
+	select SND_SOC_SOF_IMX_PROBES
 	help
 	  This adds support for Sound Open Firmware for NXP i.MX8 platforms.
 	  Say Y if you have such a device.
diff --git a/sound/soc/sof/imx/Makefile b/sound/soc/sof/imx/Makefile
index 74b5ecad8fe8..b8d43ac7535b 100644
--- a/sound/soc/sof/imx/Makefile
+++ b/sound/soc/sof/imx/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: (GPL-2.0-only OR BSD-3-Clause)
 snd-sof-imx8-y := imx8.o
+snd-sof-imx8-$(CONFIG_SND_SOC_SOF_IMX_PROBES) += imx-probes.o
 snd-sof-imx9-y := imx9.o
 
 snd-sof-imx-common-y := imx-common.o
diff --git a/sound/soc/sof/imx/imx-common.h b/sound/soc/sof/imx/imx-common.h
index 9bd711dbb5d0..77d43550494c 100644
--- a/sound/soc/sof/imx/imx-common.h
+++ b/sound/soc/sof/imx/imx-common.h
@@ -166,4 +166,7 @@ void imx8_dump(struct snd_sof_dev *sdev, u32 flags);
 
 extern const struct snd_sof_dsp_ops sof_imx_ops;
 
+int imx_probes_register(struct snd_sof_dev *sdev);
+void imx_probes_unregister(struct snd_sof_dev *sdev);
+
 #endif
diff --git a/sound/soc/sof/imx/imx-probes.c b/sound/soc/sof/imx/imx-probes.c
new file mode 100644
index 000000000000..4cabb8a11ae4
--- /dev/null
+++ b/sound/soc/sof/imx/imx-probes.c
@@ -0,0 +1,265 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-3-Clause)
+// Copyright 2026 NXP
+/*
+ * Author: Ștefan Ghețu <stefan.ghetu@nxp.com>
+ *
+ * Probes support for audio DSP on i.MX8
+ */
+
+#include <linux/dma-mapping.h>
+#include <linux/log2.h>
+#include <linux/math64.h>
+#include <linux/sizes.h>
+#include <linux/module.h>
+#include <linux/workqueue.h>
+#include <sound/compress_driver.h>
+#include <sound/soc.h>
+#include "../sof-priv.h"
+#include "../sof-client-probes.h"
+#include "../sof-client.h"
+#include "imx-common.h"
+
+/* must match PROBE_HOST_HDR_SIZE in the firmware */
+#define IMX_PROBES_HDR_SIZE	4096
+#define IMX_PROBES_POLL_MS	10
+
+struct imx_probes_stream {
+	spinlock_t lock;
+	struct delayed_work work;
+	struct snd_compr_stream *cstream;
+	struct device *dev;
+	void *vaddr;
+	dma_addr_t paddr;
+	size_t ring_size;
+	u32 sampling_rate;
+	u64 dsp_wr;	/* bytes written by the DSP (32-bit counter extended) */
+	u64 dsp_rd;	/* bytes consumed from the DSP ring */
+	u64 produced;	/* bytes copied to the compress buffer in this run */
+	bool retained;	/* ring kept after a failed PROBE_DEINIT, blocks new streams */
+};
+
+/* only one probes extraction stream exists */
+static struct imx_probes_stream imx_stream;
+
+static void imx_probes_sync_wr(struct imx_probes_stream *s)
+{
+	/* the DSP counter is 32-bit and wraps */
+	s->dsp_wr += (u32)(readl(s->vaddr) - (u32)s->dsp_wr);
+}
+
+static void imx_probes_work(struct work_struct *work)
+{
+	struct imx_probes_stream *s = &imx_stream;
+	struct snd_compr_runtime *rtd;
+	u8 *ring = s->vaddr + IMX_PROBES_HDR_SIZE;
+	u64 pending, used;
+	u32 n, src, dst;
+
+	if (!s->cstream || !s->vaddr)
+		return;
+
+	rtd = s->cstream->runtime;
+	imx_probes_sync_wr(s);
+
+	pending = s->dsp_wr - s->dsp_rd;
+	if (pending > s->ring_size) {
+		/* the DSP overwrote data we did not read, skip to the oldest valid */
+		dev_warn_ratelimited(s->dev, "probes ring overrun, dropped %llu bytes\n",
+				     pending - s->ring_size);
+		s->dsp_rd = s->dsp_wr - s->ring_size;
+		pending = s->ring_size;
+	}
+
+	/* never overwrite data the reader has not consumed yet */
+	used = s->produced - rtd->total_bytes_transferred;
+	n = min_t(u64, pending, rtd->buffer_size - used);
+	if (n) {
+		bool copied = false;
+
+		/* ring_size is a power of two (checked in set_params) */
+		src = s->dsp_rd & (s->ring_size - 1);
+		div_u64_rem(s->produced, rtd->buffer_size, &dst);
+		/* copy in chunks that do not wrap either buffer */
+		while (n) {
+			u32 chunk = min3(n, (u32)(s->ring_size - src),
+					 (u32)(rtd->buffer_size - dst));
+
+			memcpy(rtd->dma_area + dst, ring + src, chunk);
+			s->dsp_rd += chunk;
+			spin_lock(&s->lock);
+			s->produced += chunk;
+			spin_unlock(&s->lock);
+			src += chunk;
+			if (src == s->ring_size)
+				src = 0;
+			dst += chunk;
+			if (dst == rtd->buffer_size)
+				dst = 0;
+			n -= chunk;
+			copied = true;
+		}
+		if (copied)
+			snd_compr_fragment_elapsed(s->cstream);
+	}
+
+	schedule_delayed_work(&s->work, msecs_to_jiffies(IMX_PROBES_POLL_MS));
+}
+
+static int imx_probes_compr_startup(struct sof_client_dev *cdev,
+				    struct snd_compr_stream *cstream,
+				    struct snd_soc_dai *dai, u32 *stream_id)
+{
+	struct imx_probes_stream *s = &imx_stream;
+
+	/* one stream only: do not touch the active stream's tag */
+	if (s->cstream || s->retained)
+		return -EBUSY;
+
+	s->cstream = cstream;
+	/* real value (buffer address) is set in set_params */
+	*stream_id = 0;
+	return 0;
+}
+
+static void imx_probes_free_buf(struct imx_probes_stream *s)
+{
+	cancel_delayed_work_sync(&s->work);
+	if (s->vaddr)
+		dma_free_coherent(s->dev, IMX_PROBES_HDR_SIZE + s->ring_size,
+				  s->vaddr, s->paddr);
+	s->vaddr = NULL;
+}
+
+static int imx_probes_compr_shutdown(struct sof_client_dev *cdev,
+				     struct snd_compr_stream *cstream,
+				     struct snd_soc_dai *dai)
+{
+	struct sof_probes_priv *priv = cdev->data;
+	struct imx_probes_stream *s = &imx_stream;
+
+	if (s->cstream != cstream)
+		return 0;
+
+	s->cstream = NULL;
+	/* only keep a ring the firmware could have been given */
+	if (priv->teardown_failed && s->vaddr) {
+		/* firmware may still write the ring: stop polling, keep it until reboot */
+		cancel_delayed_work_sync(&s->work);
+		s->retained = true;
+		return 0;
+	}
+	imx_probes_free_buf(s);
+	return 0;
+}
+
+static int imx_probes_compr_set_params(struct sof_client_dev *cdev,
+				       struct snd_compr_stream *cstream,
+				       struct snd_compr_params *params,
+				       struct snd_soc_dai *dai)
+{
+	struct sof_probes_priv *priv = cdev->data;
+	struct imx_probes_stream *s = &imx_stream;
+
+	/* a ring from a PROBE_INIT that timed out may still be written: close the stream first */
+	if (s->vaddr)
+		return -EBUSY;
+
+	imx_probes_free_buf(s);
+
+	s->dev = sof_client_get_dma_dev(cdev);
+	/* firmware needs a power-of-two ring of at least 8 KiB */
+	if (cstream->runtime->dma_bytes < SZ_8K ||
+	    !is_power_of_2(cstream->runtime->dma_bytes))
+		return -EINVAL;
+	s->ring_size = cstream->runtime->dma_bytes;
+	s->vaddr = dma_alloc_coherent(s->dev, IMX_PROBES_HDR_SIZE + s->ring_size,
+				      &s->paddr, GFP_KERNEL);
+	if (!s->vaddr)
+		return -ENOMEM;
+	/* DSP can only address 32-bit physical addresses */
+	if (s->paddr > DMA_BIT_MASK(32)) {
+		dma_free_coherent(s->dev, IMX_PROBES_HDR_SIZE + s->ring_size,
+				  s->vaddr, s->paddr);
+		s->vaddr = NULL;
+		return -ENOMEM;
+	}
+
+	s->dsp_wr = 0;
+	s->dsp_rd = 0;
+	s->produced = 0;
+	s->sampling_rate = params->codec.sample_rate;
+
+	/* the firmware takes the buffer address from the stream_tag field */
+	priv->extractor_stream_tag = (u32)s->paddr;
+
+	return 0;
+}
+
+static int imx_probes_compr_trigger(struct sof_client_dev *cdev,
+				    struct snd_compr_stream *cstream,
+				    int cmd, struct snd_soc_dai *dai)
+{
+	struct imx_probes_stream *s = &imx_stream;
+
+	switch (cmd) {
+	case SNDRV_PCM_TRIGGER_START:
+		/* a new run: the core restarts its counters, skip stale data */
+		spin_lock(&s->lock);
+		s->produced = 0;
+		spin_unlock(&s->lock);
+		if (s->vaddr) {
+			imx_probes_sync_wr(s);
+			s->dsp_rd = s->dsp_wr;
+		}
+		schedule_delayed_work(&s->work, msecs_to_jiffies(IMX_PROBES_POLL_MS));
+		break;
+	case SNDRV_PCM_TRIGGER_STOP:
+		cancel_delayed_work_sync(&s->work);
+		spin_lock(&s->lock);
+		s->produced = 0;
+		spin_unlock(&s->lock);
+		break;
+	default:
+		/* drain needs snd_compr_drain_notify(), which we never send */
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int imx_probes_compr_pointer(struct sof_client_dev *cdev,
+				    struct snd_compr_stream *cstream,
+				    struct snd_compr_tstamp64 *tstamp,
+				    struct snd_soc_dai *dai)
+{
+	spin_lock(&imx_stream.lock);
+	tstamp->copied_total = imx_stream.produced;
+	spin_unlock(&imx_stream.lock);
+	tstamp->sampling_rate = imx_stream.sampling_rate;
+
+	return 0;
+}
+
+static const struct sof_probes_host_ops imx_probes_ops = {
+	.startup = imx_probes_compr_startup,
+	.shutdown = imx_probes_compr_shutdown,
+	.set_params = imx_probes_compr_set_params,
+	.trigger = imx_probes_compr_trigger,
+	.pointer = imx_probes_compr_pointer,
+};
+
+int imx_probes_register(struct snd_sof_dev *sdev)
+{
+	spin_lock_init(&imx_stream.lock);
+	INIT_DELAYED_WORK(&imx_stream.work, imx_probes_work);
+
+	return sof_client_dev_register(sdev, "imx-probes", 0, &imx_probes_ops,
+				       sizeof(imx_probes_ops));
+}
+
+void imx_probes_unregister(struct snd_sof_dev *sdev)
+{
+	sof_client_dev_unregister(sdev, "imx-probes", 0);
+}
+
+MODULE_IMPORT_NS("SND_SOC_SOF_CLIENT");
diff --git a/sound/soc/sof/imx/imx8.c b/sound/soc/sof/imx/imx8.c
index 80326d2eb1fc..121f3d949673 100644
--- a/sound/soc/sof/imx/imx8.c
+++ b/sound/soc/sof/imx/imx8.c
@@ -297,6 +297,11 @@ static int imx8_ops_init(struct snd_sof_dev *sdev)
 	sof_imx8_ops.debugfs_add_region_item =
 		snd_sof_debugfs_add_region_item_iomem;
 
+	if (IS_ENABLED(CONFIG_SND_SOC_SOF_IMX_PROBES)) {
+		sof_imx8_ops.register_ipc_clients = imx_probes_register;
+		sof_imx8_ops.unregister_ipc_clients = imx_probes_unregister;
+	}
+
 	/* ... and finally set DAI driver */
 	sof_imx8_ops.drv = get_chip_info(sdev)->drv;
 	sof_imx8_ops.num_drv = get_chip_info(sdev)->num_drv;
diff --git a/sound/soc/sof/sof-client-probes.c b/sound/soc/sof/sof-client-probes.c
index 25c001e5e6be..bf47ae2a5063 100644
--- a/sound/soc/sof/sof-client-probes.c
+++ b/sound/soc/sof/sof-client-probes.c
@@ -129,19 +129,24 @@ static int sof_probes_compr_set_params(struct snd_compr_stream *cstream,
 
 	ret = ops->set_params(cdev, cstream, params, dai);
 	if (ret)
-		return ret;
+		goto free_pages;
 
 	ret = sof_client_boot_dsp(cdev);
 	if (ret)
-		return ret;
+		goto free_pages;
 
 	ret = ipc->init(cdev, priv->extractor_stream_tag, rtd->dma_bytes);
 	if (ret < 0) {
 		dev_err(dai->dev, "Failed to init probe: %d\n", ret);
-		return ret;
+		goto free_pages;
 	}
 
 	return 0;
+
+free_pages:
+	/* a retried SET_PARAMS allocates new pages and would leak these */
+	snd_compr_free_pages(cstream);
+	return ret;
 }
 
 static int sof_probes_compr_trigger(struct snd_compr_stream *cstream, int cmd,
@@ -603,6 +608,7 @@ static void sof_probes_client_remove(struct auxiliary_device *auxdev)
 static const struct auxiliary_device_id sof_probes_client_id_table[] = {
 	{ .name = "snd_sof.hda-probes", },
 	{ .name = "snd_sof.acp-probes", },
+	{ .name = "snd_sof.imx-probes", },
 	{},
 };
 MODULE_DEVICE_TABLE(auxiliary, sof_probes_client_id_table);
-- 
2.53.0

