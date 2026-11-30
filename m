Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796057958;
	b=hzw23FEZArfyeEvfR0aq45Tp+zgQv7Qc3ptGqlDlH3y5519kpYpfmBnJNpOJ6O4OPfGF
	 Lum4dBQ79z5JyzScA+mhvHeNwK2KMNjv6F2OU5YYvKJYr5+2ri9+jRraUFtPxy/OAEbhN
	 Ut1I+Y12cNWEeF1lcNHrp98jPIJHlK7khmKP5SOJ3eEFKSrJii8u3LAGrEB+NCMcU2X8u
	 Dja+QXdwug3vLecEX0mJwHJr0lOxQDsUhQLHsUJDQQPsYzbGir5WVWMr/PnJcsJYa8cQw
	 0OIAedHOSqmKyLlJvuUUddDVqvNd75iDrrf2lBJKTcRZsIOGSs0RRXGt6qnkrW6dwqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057958;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=uZrVBQasAh5L+Jg5UTa7Rlw91WqW6tB615frF1R7+38=;
	b=RFImU3Zv/pzgJgyLp0wGx7Mkp9NPD0oBT6HcvaKuMAztP1PcyNbOLAsJySy7fdg3WEvz
	 TOEsOJ59X5dBBCKUWhR/CokIs6+9MH1r890xGK6/GNdd2RRvtXJDz0FG+W2B4/gBI1vj0
	 prfgXUl34U9OJjwOqxhgUUWT0pj8AL4lTJCs5ZjYilViz7LjSCgjXyBaeFUG2zuP94tIC
	 S2IZfJJo6OMLaUKzH6V9XLNHaOmy7vNz4sR13bHtMqZoH/Jzt2P8EZBtzc51Bkd+SyrTD
	 QUWMXvOLav5TDj5Vs5y9h8LtesnkT9Tqh8pYpXzrWrmz1GOEa6WgERJ+WLKek6ekgNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=a87htHVe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.34
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012034.outbound.protection.outlook.com [52.101.66.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC20606A31C
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 16:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC20606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=a87htHVe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sj2GhCVn+Opb44EBMeyiNqKHGcEfaLWtnv7z6yjGELEZ0Dqq9wWMjXhkVaNu4jeESsU85tUZVUmfqLW/UwXwypdnUGjhXr3ECYO0qqSypQhdtnap3ppY8LEoCJVGXwY2vc0i/8FXerq9/SHVb0EeoKSNjODkER7CtKa9xy46KQ0S9oujUVw8EWixXBFaMtvin9p4wK6VjLic3uyU3RW8BV6Q9YAdGrAt45ZwHbR0t/FjyIXEUf3TID4phG5IbYe8Xjw7U82pjvk1fTJ4FEyXL0vCHeguVKM+2Wu8DVUYfrC4za+FdZxlmLjSxdJ8fcoX3YaKIkVfIAkatVUtWp/6Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uZrVBQasAh5L+Jg5UTa7Rlw91WqW6tB615frF1R7+38=;
 b=lmhGYx5E4gHRMsRE4kDPUn1PKi4cLf4mAUKSg9HnSEtFRzrD9pkdFRf1iYeSY8CUUcyOIoKGmC+9YvFnkVYKtnKAR1GHhotVbt7o83Mey8YU3bdmLfxcvziLbPRJ9sBkZgVH6FwRkypLKc4XeL3XVqK/9OJwoPhjIervMpdoou4ZduRKgXdc6hCV0Xy4FQHhXonj8uEnzcEkRo+Yt3YWGwlpwjymZT8bvXKp0Jmo9crUlOL0Fk9Jkvs7gH9WjvH3Vix0qNaKUQIezgOzNvKCXrxBE5SU9b5FOFE6N9QTdrqAye8EcVPm0TOGxhINrkstk4uz/afNcMVjfOY5pQ6uOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uZrVBQasAh5L+Jg5UTa7Rlw91WqW6tB615frF1R7+38=;
 b=a87htHVewd6x5f1z2lhCyZfSjlLjTlLsL4z4kSGyPCd+zFsvRGLwd/b6uiTw8FA+tKClmmDTfslk4AWwvkPOtq3I/tMnv8lYKjxp26xIwjrUGgIjgvv9VVOT5g1yYTlc6kFGAbNA8cI71jE8A1wwmQY8Rqdp2+9dLBlTym9hy6FjI0BKv4OULi5shIXTxW2aYZpAVIb4nvlJYn1TxdT+s+TlB9dB0hvE8Y5Ts6hkb2zxZDn7riEfaiYO0ldiMK8k7kVpx92zh72jlxtJz+aY78TYLmPS7nqDhUd74JaPgCLaO5+KpaFoUenmeqksI7iHoG8SaZFFR7lMzvTfQ1EAXA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AMBPR04MB12445.eurprd04.prod.outlook.com
 (2603:10a6:20b:75e::21) by CPJPR04MB248071.eurprd04.prod.outlook.com
 (2603:10a6:380:209::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:59:14 +0000
Received: from AMBPR04MB12445.eurprd04.prod.outlook.com
 ([fe80::ba23:1fa4:ce58:ff06]) by AMBPR04MB12445.eurprd04.prod.outlook.com
 ([fe80::ba23:1fa4:ce58:ff06%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:59:08 +0000
From: Frank.Li@oss.nxp.com
To: soc@kernel.org
Cc: Frank.Li@nxp.com,
	kernel@pengutronix.de,
	imx@lists.linux.dev,
	akhil.narayanan@in.bosch.com,
	antoine.gouby@toradex.com,
	cniedermaier@dh-electronics.com,
	dario.binacchi@amarulasolutions.com,
	emanuele.ghidoli@toradex.com,
	festevam@gmail.com,
	florian.ager@bshg.com,
	francesco.dolcini@toradex.com,
	guochang.qiu@cn.bosch.com,
	Haoning.CHENG@cn.bosch.com,
	leonardo.costa@toradex.com,
	leonhard.hesse@bshg.com,
	leoyang.li@nxp.com,
	Markus.Niebel@ew.tq-group.com,
	michael@amarulasolutions.com,
	petko.manolov@konsulko.com,
	primoz.fiser@norik.com,
	robh@kernel.org,
	roman@amarulasolutions.com,
	sebastien.szymanski@armadeus.com,
	sherry.sun@nxp.com,
	sympthicode@gmail.com,
	wahrenst@gmx.net
Subject: [GIT PULL] ARM: dts: imx: updates for v7.5
Date: Mon, 30 Nov 2026 11:59:00 -0500
Message-ID: <20261130165902.1973937-1-Frank.Li@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH3PEPF000040AB.namprd05.prod.outlook.com
 (2603:10b6:518:1::4d) To AMBPR04MB12445.eurprd04.prod.outlook.com
 (2603:10a6:20b:75e::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMBPR04MB12445:EE_|CPJPR04MB248071:EE_
X-MS-Office365-Filtering-Correlation-Id: 29002fbc-6a8d-43d0-bb77-08df4f033fbf
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|19092799006|366016|23010399003|1800799024|11063799006|261009223027099003|261009221227099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261022075727099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	Iq9U8TEMBXpACfJJ/qj+AM6rtzN9v2k6rdvtKfuUI8rEnsT/JLqmJFTTUhqN34t9C0pZGQmdesLi3qZFYEI89O72l1udf0yCloRjWWlLLqvBaxkkV8tLDyHG0C2RFk+y+iBdTwPcbvbYdgggbfqEMgeMZ4wiXICpR+KoTK1v/qBPY2VwDFDp6YH1AZiQvnpqJH/YZfxFrTJNIJOBD8//zcRcTE0q4ncphzBA2ehH8sIg9/ptP1NSA35S2XpbcsaSdBMynsKYI/fvPZJoVHwHaNlL+kLNXgwhUFSaTMzFvfezjT0vGGTqLtSUHMEK5SBK82E/sIhR8MCZkqyRDlMwSrCRO5GcfUVGrBvb1bXXunx3cQuT+37fgs4xhM8502GrnPPeap0sstGZqItOP8GQLZGATn63BdpCpS9wF0eE0PLS12sdINDVeaIMOdOhTQsiWmbVaxXCvXOTPkvIjY1tITTmsPlSpS9S8pVCMtHJEXIGz02ojMA6EdnLz9pIrGVbMZXh0MxeWxWDHb37kM9NnJQzlBQBMpxqQDhvIBI51uUEDdHgn8Tb3+aMYdNQoKYlSPflX++O1GIiEdogzMYngDT9ctFBm07+TVfjunR2lvkxPjUzjNURCcUxdhP0AZeA
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMBPR04MB12445.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(261009221227099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Nm4zSENTckxLRWNPMkdGZFFzaklJbHZISEVycDNrTmlQNFNld1Y1c050L3Jv?=
 =?utf-8?B?MEJMbmtrVlJ3em1aa1ZJVFpXd24zbS82VjI2R0NqMmxCcmxiR2tTNjExWUFD?=
 =?utf-8?B?VEtCRlJDREYzUUZOQlh1MDgrdWRCeTY5SWNoNFRIbXlYUU9seXZXaVNFVzlC?=
 =?utf-8?B?bUhYRWVacWREOEFtN0syZis0YmN4VFYzTmRrYk8vditranY4bC9xdUQzL1d5?=
 =?utf-8?B?QTMvSFdQVTM2ck9WZG1ZVjdxSDVBZFI1VE1oa1hsUE9HR3FiZEhiZlNDY3J1?=
 =?utf-8?B?QmFic3RrMFBVWnZtV25MUUI3a3N0bWc4cnNqQ25FcXVza2l0SWprcWd2L3FT?=
 =?utf-8?B?OWlNQXNGTTV4bEE3RVVtMUFpZmNpQXB4bVFydW05UEN0TFNWS1o2TEFKSVRU?=
 =?utf-8?B?NWE0Mk1xMDNiMGphVlNyWTh3U2lEVjVtZURpSEU3OWhLR2VhcG5SUFpjNmo3?=
 =?utf-8?B?RDc5aUdFZ3E4WXgvWUlIbE9GdWJFZ2xDUXhRSmgyTlNKVUdMYzBXOE43bmEr?=
 =?utf-8?B?RmVteGdvaTdWZU5WMkJ4UGRHeE45SEgzbURWVHJMYlgvUVNxcGExNmJISmRz?=
 =?utf-8?B?SXUzV1hsSW1tdk5lTUJJb0s4OGNYVGF0RHFjaEU1UGJRSGN3RXBqc0k0TG1C?=
 =?utf-8?B?SVpCZU4vdGZVVko0S3ozdXJNYWZyUFI5bXh2VU0yMnNOSGdhYmxWNGFpRjJK?=
 =?utf-8?B?NUcwN3grRkpMZVdJT1VoZVMvYTBxZHhjVjVwYWdaU05LNERIWmIzb1FsVFQz?=
 =?utf-8?B?Wmt4N0dFOVBFQ0ZmQ3FUcGZjbVNIUlBsV3JNd2FDM0RnOHU2bkhCN2drTkxt?=
 =?utf-8?B?Y2FwbDF1eHA0NlB3Q2dPeExBaVFrK0hBbmJEVFVGY2IrM3laeDNYMzMwMHcw?=
 =?utf-8?B?NXdJMTlHUXRqbEJ4V244V1dPZzNjOXIwdFJaUXl5RXlLUDZpU3lINDN1VHhw?=
 =?utf-8?B?YXJLS1RObWJCMnNrWDRDU0ZXU1hGOHB4cGVLN2FGTnltaWJseWJuNEtNMFBh?=
 =?utf-8?B?TXRCZXhDWDQ5MS9NenQ2VytiRlFyRG4zOHBEbjA5ZlAzTnU0MlhrRFZmbExp?=
 =?utf-8?B?RFUxajJhOFB1M2dONzhYaEMrblpYUUZ0R3hxN0JEN3pERVZQbVdFekdiNVNX?=
 =?utf-8?B?cTZMZ0RyblhDRmRtanRoWjgxQnNuQVo4bURNbytsYlN3cWJyWXVORjR6WTlE?=
 =?utf-8?B?SnJqTTBzNXNvbnNOOGwzeGxlU0VIRVpqUWxWbm5xbzdUZkh0YVVJNjZhY2NZ?=
 =?utf-8?B?U25Ba28zblJOdzJOUzErVXovVXpBam5QY1VnQVVLdlJUQU9ueXFpVlBsMGNi?=
 =?utf-8?B?anlybE1wOFY3c0hnWXpJMXlzNzdSWTVnVHBUL2JxOTEwSlE0YUtVcDRqYjJj?=
 =?utf-8?B?R2gySkM2N0hyc0lXZFE4UDRLMWQwVzFkYldkMFlScHZrNzdCZlRycDIwQzgr?=
 =?utf-8?B?bzFISDViZDRqSmJudkxkbUh2dmJMbHFIS1ZvdFgzSzVxOFdoamxQZ1o1MUNQ?=
 =?utf-8?B?cWtBMitWVldOMitnbFVCTldMRHIvOUN2U054cUNKUXA3THMvZnJ2Ym1JVmht?=
 =?utf-8?B?TWkxS2U0VTBiTFhoT0lEOFZ6WWUxSVl4V0M4cE9SSW1Od08rTzQ0WEtzLy8z?=
 =?utf-8?B?SVZVc3Fud3FrYTU4Undiek1lOTh5MHRKQTRFMlJmd3M0QnRYVUkzWXFzRStw?=
 =?utf-8?B?RXVMaUpaRGdVc1EwRFZxdXBQeEM5dWlSYlY0YTRtWUIwa0ZzcDd0SmhYR3RD?=
 =?utf-8?B?N3JzZ2J3cktxbkphSjVPTjd2ZXNxcTFMYzBrQVcvbTFnZmtpWXZKVEI3Zk1E?=
 =?utf-8?B?SEUwWGh3c25nSWFyS01sdlQwM0dHdmVXUm9MdE9PVVlQc09XRGFsRUpBR1lM?=
 =?utf-8?B?Y3paYVhKemRHRFFwZUJsWmgrVzFaZlNINlRxSXV6SmNNM0J0MURUWFAySk1j?=
 =?utf-8?B?TVg5aitjVG9EK3V2ZnZLQzducUwvSTR2dU5abElJcWszenkwTTdrVENuaE5Z?=
 =?utf-8?B?c3RNNm5SbU04bmgyejBwaXFXNG5xa0g3NmZMYndYRGZFaXdCejlDVmRmdDhO?=
 =?utf-8?B?NVNvVmNvNTdvQ1lMUXg4cTlITkNDNlNNb2NiWnlUeGFFa01CNW1qU3FoM3R3?=
 =?utf-8?B?QU9pYmxjS0s2VEwwZkR2ZnUyT240QjZQajMybWJSZE1xcTBTTTc5WFBqK09p?=
 =?utf-8?B?RksyWlRtS3BSRHZEUnZxelNzbm5lRDFPMFVERVNzWHFUZFhwZCtHM0FYZXNS?=
 =?utf-8?B?TXZsSkFzeXBRd05ndW96ekJGU0lJdXZUVStUaW8xTVNoQlpoRUF6L1hNZTFK?=
 =?utf-8?B?RU9uNWcwTlB1MXBSZFpiclltcFdWM1ovNVlXbTdXMDVQcXhXaExXR3lTRi9T?=
 =?utf-8?Q?KBBOZRL5Jfqs4W4Q=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 29002fbc-6a8d-43d0-bb77-08df4f033fbf
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB12445.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:59:08.3842
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wadyAwZBdxZAEaRtQw6yTjMW9pSDCHDETTfalUAXb7j1iDyQLn60j1xQlcto/zQxW7v9TPhrq4ekM1zzL7feqt2RpKt7yqhQct1rSXCRw9ULyvgKbrp04y5y9FPHuQg+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPJPR04MB248071

From: Frank.Li@nxp.com

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/frank.li/linux.git tags/imx-dt-7.5

for you to fetch changes up to 46b52e09e7e51f545d31732a554832dbc634ab9c:

  MAINTAINERS: Add entry for Toradex boards (2026-11-30 11:31:25 -0500)

----------------------------------------------------------------
ARM: dts: imx: updates for v7.5

New board support:
- Add BSH SMM-M2B board on i.MX6ULZ, with common BSH SMM-M2 device tree factored out
- Add Draeger M48 dual-CPU board

i.MX6ULZ BSH SMM-M2/S2:
- Enable USB OTG mode on SMM-M2 and SMM-S2
- Configure UART2 pins, adjust Wi-Fi and Bluetooth pin settings and pull down
  the active-high WLAN IRQ
- Use minimum NAND ECC strength
- Add boot phase properties

Toradex Colibri/Apalis:
- Add SPI aliases on i.MX6Q/DL Apalis, i.MX6Q/DL Colibri, i.MX6ULL Colibri and
  i.MX7 Colibri, and enable SPI on i.MX6ULL Colibri Iris and SPI1/SPI2 on
  i.MX6Q Apalis
- Add RTC aliases on i.MX6ULL Colibri
- Add VGA overlay and Toradex Resistive/Capacitive Touch Display 7" Parallel
  overlays on i.MX6ULL Colibri eMMC and i.MX6DL Colibri
- Add Toradex Capacitive Touch Display 10.1" LVDS, Resistive/Capacitive Touch
  Display 7" Parallel, OV5640 CSI cameras and NAU8822 Bridge Tied Load on
  i.MX6Q Apalis
- Add 3.3V_SW power regulator on i.MX6Q Apalis Ixora
- Add generic HDMI overlay and ready-to-use HDMI DTBs on i.MX6Q Apalis and
  i.MX6DL Colibri
- Add tdx vendor prefix to i.MX7D Colibri eMMC display overlays, add missing
  touch display overlays to dtb-y and enable the VGA DAC
- Align backlight brightness levels on i.MX6ULL Colibri with i.MX7 Colibri

Fixes:
- Fix i.MX6ULL Tarragon vmmc supply, DVFS, unused LDOs and Ethernet PHY issues
- Fix uart3 CTS/RTS pinmuxing and add touchscreen-inverted properties on
  i.MX6QDL Phytec Mira, and switch LVDS panel to 18-bit data mapping
- Fix Ethernet support on APF6
- Fix SPI NOR flash vendor prefix on i.MX6Q GW5400-A
- Fix typo vsync-active on i.MX6QDL SabreLite
- Correct PCB number and remove unused SPI device on i.MX6ULL DHCOR Maveo Box
- Add vref-supply for ADC on i.MX6UL TQMa6ULxL/TQMa6ULx
- Disable USB2 by default on LS1021A TWR
- Move board Root Port children under &pcie_port0 on i.MX6QDL
- Add TMP6 PWM node on i.MX7ULP

Check dtb warning cleanup:
- Remove undocumented properties and compatible strings on i.MX50 Amazon Yoshi,
  i.MX6Q DMS-BA16, i.MX6QDL Savageboard, i.MX6UL TX6UL and i.MX53 SMD
- Remove redundant pixelclk-active and panel compatible fallback on i.MX6QDL
  TX6 MB7 and i.MX6DL PRTMVT
- Remove invalid spi-cpol on i.MX27 Eukrea
- Rename port to port@0 for mipi_csi on i.MX6Q H100
- Use interrupts instead of irq-gpio on i.MX6Q Novena
- Remove pinctrl-0 and pinctrl-names on i.MX6SX SDB MQS
- Drop unused Kontron SamX6i .dtsi
- Add touchscreen size properties on i.MX6DL B155v2
- Use unevaluatedProperties for sgd,gktw70sdae4se display

MAINTAINERS:
- Add entry for Toradex boards

----------------------------------------------------------------
Akhil Narayanan (1):
      ARM: dts: imx6ulz: Configure UART2 pins on BSH SMM-M2 variants

Antoine Gouby (6):
      ARM: dts: imx: Add generic HDMI overlay
      ARM: dts: imx6dl-colibri: Add HDMI DTBs
      ARM: dts: imx6dl-colibri: Add Toradex Capacitive Touch Display 7" Parallel
      ARM: dts: imx6dl-colibri: Add Toradex Capacitive Touch Display 7" Parallel with Touch Adapter
      ARM: dts: imx6dl-colibri: Add Toradex Resistive Touch Display 7" Parallel
      ARM: dts: imx6dl-colibri: Add VGA overlay

Christoph Niedermaier (2):
      ARM: dts: imx6ull-dhcor-maveo-box: Remove unused SPI device
      ARM: dts: imx6ull-dhcor-maveo-box: Correct PCB number

Dario Binacchi (1):
      ARM: dts: imx6ulz-bsh-smm-m2: add boot phase properties

Emanuele Ghidoli (1):
      ARM: dts: imx7d-colibri-emmc: Enable the VGA DAC

Fabio Estevam (1):
      ARM: dts: imx27-eukrea: Remove invalid spi-cpol

Florian Ager (1):
      ARM: dts: imx6ulz-bsh-smm-m2: Enable USB OTG mode on BSH SMM-M2 and SMM-S2

Francesco Dolcini (15):
      ARM: dts: imx6q-apalis: enable SPI1 and SPI2
      ARM: dts: imx6ull-colibri-iris: enable SPI
      ARM: dts: imx7d-colibri-emmc: Add missing touch display overlays to dtb-y
      ARM: dts: imx7d-colibri-emmc: Add tdx vendor prefix to display overlays
      ARM: dts: imx6ull-colibri: Align backlight brightness levels with Colibri iMX7
      ARM: dts: imx6ull-colibri-emmc: Add Toradex Capacitive Touch Display 7" Parallel
      ARM: dts: imx6ull-colibri-emmc: Add Toradex Capacitive Touch Display 7" Parallel with Touch Adapter
      ARM: dts: imx6ull-colibri-emmc: Add Toradex Resistive Touch Display 7" Parallel
      ARM: dts: imx6ull-colibri-emmc: Add VGA overlay
      ARM: dts: imx6qdl-apalis: Add SPI aliases
      ARM: dts: imx6qdl-colibri: Add SPI alias
      ARM: dts: imx6ull-colibri: Add SPI alias
      ARM: dts: imx7-colibri: Add SPI alias
      ARM: dts: imx6ull-colibri: Add RTC aliases
      MAINTAINERS: Add entry for Toradex boards

Frank Li (14):
      ARM: dts: imx6q-dms-ba16: remove undocumented property fsl,receive-dpll-mode
      ARM: dts: imx50-amazon-yoshi: remove undocument property min-frequency
      ARM: dts: imx6dl-b155v2: add touchscreen size properties
      ARM: dts: imx6q-gw5400-a: fix SPI NOR flash vendor prefix
      ARM: dts: imx6dl-prtmvt: remove redundant panel compatible fallback
      ARM: dts: imx53-smd: change compatible string to dlg,da9053-aa
      ARM: dts: imx6qdl-savageboard: remove undocument avic,tm097tdh02
      ARM: dts: imx6ul-tx6ul: remove front compatible string karo,imx6ul-tx6ul-sgtl5000
      ARM: dts: imx6qdl-tx6-mb7: remove redundant pixelclk-active for simple panel
      ARM: dts: imx6q-h100: rename port to port@0 for mipi_csi
      ARM: dts: imx6qdl-sabrelite: fix typo vync-active
      ARM: dts: imx6q-novena: use interrupts replace irq-gpio
      ARM: dts: imx6sx-sdb-mqs: remove pinctrl-0 and pinctrl-names
      dt-bindings: display: sgd,gktw70sdae4se: use unevaluatedProperties

Haoning Cheng (1):
      dt-bindings: arm: fsl: Add BSH SMM-M2B board

Krzysztof Kaszubski (1):
      ARM: dts: imx7ulp: Add TMP6 PWM node to i.MX7ULP

Leonardo Costa (7):
      ARM: dts: imx6q-apalis: Add ready-to-use DTBs with HDMI enabled
      ARM: dts: imx6q-apalis-ixora: Add 3.3V_SW power regulator
      ARM: dts: imx6q-apalis: Add Toradex Capacitive Touch Display 10.1" LVDS
      ARM: dts: imx6q-apalis: Add Toradex Capacitive Touch Display 7" Parallel
      ARM: dts: imx6q-apalis: Add Toradex Resistive Touch Display 7" Parallel
      ARM: dts: imx6q-apalis: Add NAU8822 Bridge Tied Load
      ARM: dts: imx6q-apalis: Add Toradex OV5640 CSI Cameras

Leonhard Hesse (1):
      ARM: dts: imx6ulz: Adjust BSH SMM-M2 Wi-Fi and Bluetooth pin settings

Li Yang (1):
      ARM: dts: ls1021a-twr: disable USB2 by default

Markus Niebel (2):
      ARM: dts: imx6ul-tqma6ulx-common: add vref-supply for ADC
      ARM: dts: imx6ul-tqma6ulxl-common: add vref-supply for ADC

Michael Trimarchi (1):
      ARM: dts: imx6ulz-bsh-smm-m2: Use minimum NAND ECC strength on BSH boards

Petko Manolov (2):
      dt-bindings: arm: fsl: add Draeger M48 dual-cpu board
      ARM: dts: imx: Add devicetree files for M48

Primoz Fiser (3):
      ARM: dts: imx6qdl-phytec-mira: Add touchscreen-inverted properties
      ARM: dts: imx6qdl-phytec-mira: Fix uart3 CTS/RTS pinmuxing
      ARM: dts: imx6qdl-phytec-mira: Switch LVDS panel to 18-bit data mapping

Qiu Guochang (2):
      ARM: dts: imx6ulz: Factor out BSH SMM-M2 common device tree
      ARM: dts: imx6ulz: Add BSH SMM-M2B board support

Rob Herring (Arm) (1):
      ARM: dts: nxp/imx6: Drop unused kontron-samx6i .dtsi

Roman Smrž (1):
      ARM: dts: imx6ulz: Pull down BSH SMM-M2 active-high WLAN IRQ

Sherry Sun (1):
      ARM: dts: imx6qdl: Move board Root Port children under &pcie_port0

Stefan Wahren (4):
      ARM: dts: imx6ull-tarragon-common: Fix Ethernet PHY issues
      ARM: dts: imx6ull-tarragon-common: Disable unused LDOs
      ARM: dts: imx6ull-tarragon-common: Fix i.MX6ULL DVFS
      ARM: dts: imx6ull-tarragon-common: Fix vmmc supply

Sébastien Szymanski (1):
      ARM: dts: apf6: fix Ethernet support

 Documentation/devicetree/bindings/arm/fsl.yaml     |   3 +
 .../bindings/display/panel/sgd,gktw70sdae4se.yaml  |   5 +-
 MAINTAINERS                                        |  15 ++
 arch/arm/boot/dts/nxp/imx/Makefile                 | 249 +++++++++++++++++++--
 arch/arm/boot/dts/nxp/imx/imx-hdmi.dtso            |  14 ++
 .../nxp/imx/imx27-eukrea-mbimxsd27-baseboard.dts   |   1 -
 arch/arm/boot/dts/nxp/imx/imx50-amazon-yoshi.dts   |   1 -
 arch/arm/boot/dts/nxp/imx/imx53-smd.dts            |   2 +-
 arch/arm/boot/dts/nxp/imx/imx6dl-b155v2.dts        |   2 +
 ...nel-cap-touch-7inch-parallel-touch-adapter.dtso |  57 +++++
 ...colibri-tdx-panel-cap-touch-7inch-parallel.dtso |  38 ++++
 ...olibri-tdx-panel-res-touch-7inch-parallel.dtso} |  11 +-
 arch/arm/boot/dts/nxp/imx/imx6dl-colibri-vga.dtso  |  67 ++++++
 arch/arm/boot/dts/nxp/imx/imx6dl-draeger-m48.dts   |  16 ++
 .../boot/dts/nxp/imx/imx6dl-kontron-samx6i.dtsi    |  12 -
 arch/arm/boot/dts/nxp/imx/imx6dl-prtmvt.dts        |   2 +-
 .../imx/imx6q-apalis-eval-v1.2-nau8822-btl.dtso    |  15 ++
 arch/arm/boot/dts/nxp/imx/imx6q-apalis-eval.dtsi   |  10 +
 .../boot/dts/nxp/imx/imx6q-apalis-ixora-v1.2.dts   |  17 ++
 arch/arm/boot/dts/nxp/imx/imx6q-apalis-ixora.dts   |  17 ++
 .../dts/nxp/imx/imx6q-apalis-ov5640-24mhz.dtso     |  17 ++
 arch/arm/boot/dts/nxp/imx/imx6q-apalis-ov5640.dtsi |  68 ++++++
 arch/arm/boot/dts/nxp/imx/imx6q-apalis-ov5640.dtso |  18 ++
 ...-apalis-tdx-panel-cap-touch-10inch-lvds-v1.dtso |  53 +++++
 ...-apalis-tdx-panel-cap-touch-7inch-parallel.dtso |  34 +++
 ...-apalis-tdx-panel-res-touch-7inch-parallel.dtso |  30 +++
 arch/arm/boot/dts/nxp/imx/imx6q-b450v3.dts         |   4 +-
 arch/arm/boot/dts/nxp/imx/imx6q-b650v3.dts         |   4 +-
 arch/arm/boot/dts/nxp/imx/imx6q-b850v3.dts         |   4 +-
 arch/arm/boot/dts/nxp/imx/imx6q-bx50v3.dtsi        |  11 -
 arch/arm/boot/dts/nxp/imx/imx6q-dms-ba16.dts       |   1 -
 arch/arm/boot/dts/nxp/imx/imx6q-draeger-m48.dts    |  16 ++
 arch/arm/boot/dts/nxp/imx/imx6q-gw5400-a.dts       |   2 +-
 arch/arm/boot/dts/nxp/imx/imx6q-h100.dts           |   4 +-
 .../arm/boot/dts/nxp/imx/imx6q-kontron-samx6i.dtsi |  12 -
 arch/arm/boot/dts/nxp/imx/imx6q-novena.dts         |   3 +-
 arch/arm/boot/dts/nxp/imx/imx6qdl-apalis.dtsi      |  88 +-------
 arch/arm/boot/dts/nxp/imx/imx6qdl-apf6.dtsi        |   1 +
 arch/arm/boot/dts/nxp/imx/imx6qdl-colibri.dtsi     |   2 +
 arch/arm/boot/dts/nxp/imx/imx6qdl-draeger-m48.dtsi | 213 ++++++++++++++++++
 arch/arm/boot/dts/nxp/imx/imx6qdl-phytec-mira.dtsi |   9 +-
 arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi   |   2 +-
 arch/arm/boot/dts/nxp/imx/imx6qdl-savageboard.dtsi |   2 +-
 arch/arm/boot/dts/nxp/imx/imx6qdl-tx6-mb7.dtsi     |   3 -
 arch/arm/boot/dts/nxp/imx/imx6qdl-zii-rdu2.dtsi    |  13 +-
 arch/arm/boot/dts/nxp/imx/imx6sx-sdb-mqs.dts       |   3 +-
 .../boot/dts/nxp/imx/imx6ul-tqma6ulx-common.dtsi   |   4 +
 .../boot/dts/nxp/imx/imx6ul-tqma6ulxl-common.dtsi  |   4 +
 arch/arm/boot/dts/nxp/imx/imx6ul-tx6ul.dtsi        |   3 +-
 ...nel-cap-touch-7inch-parallel-touch-adapter.dtso |  46 ++++
 ...ri-emmc-tdx-panel-cap-touch-7inch-parallel.dtso |  31 +++
 ...ri-emmc-tdx-panel-res-touch-7inch-parallel.dtso |  16 ++
 .../boot/dts/nxp/imx/imx6ull-colibri-emmc-vga.dtso |  24 ++
 .../boot/dts/nxp/imx/imx6ull-colibri-eval-v3.dtsi  |   5 +
 .../arm/boot/dts/nxp/imx/imx6ull-colibri-iris.dtsi |  10 +
 arch/arm/boot/dts/nxp/imx/imx6ull-colibri.dtsi     |   7 +-
 .../boot/dts/nxp/imx/imx6ull-dhcor-maveo-box.dts   |  11 +-
 ...colibri-tdx-panel-cap-touch-7inch-parallel.dtsi |  29 +++
 ...colibri-tdx-panel-res-touch-7inch-parallel.dtsi |  30 +++
 .../boot/dts/nxp/imx/imx6ull-imx7-colibri-vga.dtsi |  61 +++++
 .../boot/dts/nxp/imx/imx6ull-tarragon-common.dtsi  |  36 ++-
 .../dts/nxp/imx/imx6ulz-bsh-smm-m2-common.dtsi     |  89 ++++++++
 arch/arm/boot/dts/nxp/imx/imx6ulz-bsh-smm-m2.dts   |  93 ++------
 arch/arm/boot/dts/nxp/imx/imx6ulz-bsh-smm-m2b.dts  |  13 ++
 arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi        |   2 +
 ...el-cap-touch-7inch-parallel-touch-adapter.dtso} |  16 +-
 ...i-emmc-tdx-panel-cap-touch-7inch-parallel.dtso} |  16 +-
 ...ri-emmc-tdx-panel-res-touch-7inch-parallel.dtso |  16 ++
 .../boot/dts/nxp/imx/imx7d-colibri-emmc-vga.dtso   |  49 +---
 arch/arm/boot/dts/nxp/imx/imx7ulp.dtsi             |  10 +
 arch/arm/boot/dts/nxp/ls/ls1021a-twr.dts           |   4 +
 71 files changed, 1436 insertions(+), 360 deletions(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx-hdmi.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6dl-colibri-tdx-panel-cap-touch-7inch-parallel-touch-adapter.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6dl-colibri-tdx-panel-cap-touch-7inch-parallel.dtso
 rename arch/arm/boot/dts/nxp/imx/{imx7d-colibri-emmc-panel-res-touch-7inch-parallel.dtso => imx6dl-colibri-tdx-panel-res-touch-7inch-parallel.dtso} (85%)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6dl-colibri-vga.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6dl-draeger-m48.dts
 delete mode 100644 arch/arm/boot/dts/nxp/imx/imx6dl-kontron-samx6i.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6q-apalis-eval-v1.2-nau8822-btl.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6q-apalis-ov5640-24mhz.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6q-apalis-ov5640.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6q-apalis-ov5640.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6q-apalis-tdx-panel-cap-touch-10inch-lvds-v1.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6q-apalis-tdx-panel-cap-touch-7inch-parallel.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6q-apalis-tdx-panel-res-touch-7inch-parallel.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6q-draeger-m48.dts
 delete mode 100644 arch/arm/boot/dts/nxp/imx/imx6q-kontron-samx6i.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6qdl-draeger-m48.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-colibri-emmc-tdx-panel-cap-touch-7inch-parallel-touch-adapter.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-colibri-emmc-tdx-panel-cap-touch-7inch-parallel.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-colibri-emmc-tdx-panel-res-touch-7inch-parallel.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-colibri-emmc-vga.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-imx7-colibri-tdx-panel-cap-touch-7inch-parallel.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-imx7-colibri-tdx-panel-res-touch-7inch-parallel.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-imx7-colibri-vga.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-bsh-smm-m2-common.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-bsh-smm-m2b.dts
 rename arch/arm/boot/dts/nxp/imx/{imx7d-colibri-emmc-panel-cap-touch-7inch-parallel-touch-adapter.dtso => imx7d-colibri-emmc-tdx-panel-cap-touch-7inch-parallel-touch-adapter.dtso} (90%)
 rename arch/arm/boot/dts/nxp/imx/{imx7d-colibri-emmc-panel-cap-touch-7inch-parallel.dtso => imx7d-colibri-emmc-tdx-panel-cap-touch-7inch-parallel.dtso} (86%)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx7d-colibri-emmc-tdx-panel-res-touch-7inch-parallel.dtso
