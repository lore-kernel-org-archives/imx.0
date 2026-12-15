Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335495;
	b=lH6LEq00EFiY674hDQddLW0+VloChOs9rBCJhHi++U/XbeSex+/ylXG1MkzDFyn6tnZB
	 CVyPOvfQesShSCTcHJbAWbDwC7Jdd+Iq/0rDPtc8xMEAIsXG7JSGQHaAUjXAn35jI2zAi
	 e9U2gXRwq2OxCXR6/hncQvPFCvXdJCTGTPaIQsWWHR46FcLPRVRXhokCnYZ5kuLS6cpx9
	 BYMWLhBnvblNvYaC4wZ7KW0pAGHurP+7Jzy9CkLkmhcNXjkzAYDJOhTGqV0OH0vq/4ug5
	 BVoa2nPhiJTkfQ4Yfqfi6P7+BoFuhjIf+J7yM9aIPzyNA8sDGyODTZaeSnfka3VbbmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335495;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:X-LD-Processed:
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
	bh=ahVKReFFouxDFbk8HvvleB8Ka9yEDVxmw9ompGhXF5s=;
	b=Oxzajuu2KRzq18KlfOLcKNP14CTu9kzvkC+Lh2i7gZMJ9qSyCIUinnADNJxT7iuf/Ruc
	 giYwyg483TEilSfMKs7XanjRb2g+oeYYJOisODJEjASMqi8EV7/H+sK2Czu2W/J7J9ITN
	 5wkxdMnGv5362Q+NwlYeQNa75E4d/SujP8ulMnRAP9nfgUu0oWvzrjWyXY6hwBk6cc5/n
	 h2wBfKZ05sv5rWLNH9Cb9tJe0ed6hSi89TYpHsuhGHg0QPQjNsvyUHD1Ku3R0Z4BqFJwm
	 AC6p+u308OwEQs8E3AxA7ZY6uLQYHX1y68rthi9AHzhfOqVZw8HsKOJOnYsvR/g/Lzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=L1beIpvj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.42
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013042.outbound.protection.outlook.com [52.101.83.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE5B606A31D
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 11:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=L1beIpvj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w3mmKhnHcdP7aA8OWuBJiFLNUgvEs5X+qT9JXCMIdFxdkkmHwVvV8naidvFGq3KumyUS9sOWBLE0tWdHmK7iazaxOCNPztcm8iJm0YDKlJdR6lP723ToipAyTPt0eeSEauXQlxrs4XByeT//iRhxX7Fu5nkDW6Tq4D01GXa5jGYc0eMCSfMA3uFIbrxrey6J4iM9v9hlMXX99CJVIdWhPjhzGYdZ7HkSgdD1fKjiyaq4EyLPLgCRaoQfDrEO6rChu6rYG0Ho4Mim85+C87970qmQXADlD57tDazqq+uF3ulgzNmwYv5D/jl5MMslucHTyRXUpnfTS2oxqOkYuIwtBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ahVKReFFouxDFbk8HvvleB8Ka9yEDVxmw9ompGhXF5s=;
 b=yRzt1PO0IfLOeZaU3d0uW/1q/d12nxGUEYLSTeDrP7edCAwoUiU4D93P8rIYgonvVH7xGcM1KpkPCKe0iweVhyAsasEfIV8uRPg6g+8c37iwro4FdVYqt1SAdxzoO+5HTzvn/pZlc5CKy/OjnvG5B471jFW8qSUoxMECC1WjH/TdQir24bcfRnVtY5HfvhDmzkIfRoKUCStjnqjPRf1AUkUfJBCw3kGqRBRvM10ictZ2FgdFIrOs1IhD49G7NxJ8PdNfRYwAGVvU5vY/mzyBJIQvDwge8KWuFquio2jkpOV0tRrPbz/yOXApJmksGVROu20RkKXXw8jcnBO3v/EE1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ahVKReFFouxDFbk8HvvleB8Ka9yEDVxmw9ompGhXF5s=;
 b=L1beIpvj8xTqJ3lJ8ldKH3VBsZYr2yJJaOGzEllUEAiunol2AJ/PU/BRemQfHcovnzOJYijPBWy7bkYEI5tp3OYJP4pl1wEa8qDoT0wD4F/jmk8ZMxJXbgB0F94wZIKuxGfl+D3/osG1tpqiz8L1gfIrOvDWC8aKlgr9gyI7vg5zil9mCW4Vw8WRUJGcdjJ70T8E/Cf2EEQPUUUoYHXUxwf4/Weoh6YLA3pIZ12v+zlnLNBgAR5dEDuX0vCA1ZVuIeM4Lma5ciBAOd5gJbw27dc+yDw9doxWgr/B7+ZdYFGBXEqB4LlLs2+Jx56S5l1yLU8pFdrP6L0fpYWl097WYg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 (2603:10a6:20b:78c::16) by AMVPR04MB12675.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 15 Dec 2026 11:50:19 +0000
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de]) by AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de%4]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 11:50:18 +0000
Message-ID: <6a95c761-9121-4b1c-8390-93ea71f8edfb@oss.nxp.com>
Date: Tue, 15 Dec 2026 13:50:16 +0200
User-Agent: Mozilla Thunderbird
From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Subject: Re: [PATCH v2 3/7] irqchip: Add NXP S32N79 MRU MSI controller driver
To: Thomas Gleixner <tglx@kernel.org>,
 Ghennadi Procopciuc via B4 Relay
 <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jassi Brar <jassisinghbrar@gmail.com>,
 Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: echanude@redhat.com, aruizrui@redhat.com, Radu Rendec <radu@rendec.net>,
 clizzi@redhat.com, NXP S32 Linux Team <s32@nxp.com>,
 linux-kernel@vger.kernel.org, Pengutronix Kernel Team
 <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>,
 linux-arm-kernel@lists.infradead.org, eballetb@redhat.com,
 devicetree@vger.kernel.org, imx@lists.linux.dev
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
 <20261210-b4-s32n79-mru-msi-v2-3-1a6a67d990c8@oss.nxp.com>
 <87ecbohm9o.ffs@fw13>
Content-Language: en-GB
In-Reply-To: <87ecbohm9o.ffs@fw13>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0080.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9a::13) To AMBPR04MB021426.eurprd04.prod.outlook.com
 (2603:10a6:20b:78c::16)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: AMBPR04MB021426:EE_|AMVPR04MB12675:EE_
X-MS-PublicTrafficType: Email
client-request-id: ca629761-f82f-45d0-8834-2765e9bfca27
request-id: aa7ecf74-2777-4f4c-a4df-08df5aa1978b
X-MS-Office365-Filtering-Correlation-Id: aa7ecf74-2777-4f4c-a4df-08df5aa1978b
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|19092799006|18002099003|22082099003|10067099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|261102123227099003|261028144727099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
 TzIdPsGTO+NSHkSyHNwv+lFrNcoteEvQHsF5ZcfUHvEEjhTIXjLGzUsx6oozhCbnWYL+pr2KVMdq4R5OY/sb01v/TRaGbJSEuJdwmHOH7DaxReo5IFExzJeY+0ltmfD8Pe2qQgR81+yHu/KgN/8Vvck4jeviscn3QobzOSvHlfndVJuJgnjU07bmN//URkKGebK4nGzE8jaS3Lyk/m4jrry8aCfDKUTCFPDZHD0GZ9XD28SghJ2dF/1+of3CnCWrgWIG80yYdaAYFusALY3mkUYEcOiXCHWMteL6k1lsSUKgzIMOERWAUXU1cxDSYZWUvmy6Ods9AYFDKaVKopiqXu3HAhzCrzrJV7pLogaA4POuCn5hCXIV2yXLhrJvdw4DAD1GUmf0T+vmsjtywKPI/rVOC0ooz/jCX3Q/DpKkDh/zgVXy6PyommZe3kqZUuqadS/vMhw2wjqbwddtsXSyQzsA9Qy+OBuNgImVg35wULiGf0m91+8pKF8GM4OtB4JUpyuQvsnrX08o+c+p1mUsg4RuBUel6KVhk9vGF1jmm6SVT79zNmiwbba1K5HRi1cgPRbuL+GKoFw0TPuH/dj1MX94i4Z8GXN/30verz8YCen2lGVHmkynObZpxFjgEvSY
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(261102123227099003)(261028144727099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?bTI2dXZJeS85aDlDMkl5MnlNaUJrREF6TzB3S0JZY3VabWdTWHVldjRlcDI4?=
 =?utf-8?B?aHpKYURSWDM2VG1ZU1VkWWNvbUtVZGxVNm85SDZjd05nRnpBclQ0dWlIb0Z4?=
 =?utf-8?B?WEc1VTJhWndSYzRDOC93MlFzK1o1SmU0b0VWdnNlanRvZ2RFTFY0MUxRSkpm?=
 =?utf-8?B?WE5YQjNtcFVJTFVMRXlPN3pTaUNDczk1WitpODJ5NnlUUFMwUUVwaTljWGFO?=
 =?utf-8?B?TGZ2WTlmNFJzWmN3L3RqQk85eUM3dW15SmliUHNMVU45NjFyUDA0NWJ3VWp1?=
 =?utf-8?B?TnpLK0Zud0VGdWRWeEc4Q0QrdTZSRm9EenZvRDFLdzZaZ291ZkJPUXNlRTBw?=
 =?utf-8?B?ZWpvbU1wc0hycE5pcTY1akF3Y2JRTjJnRG41YzFtS0xOZDhjVWxVd3VUR2Zr?=
 =?utf-8?B?SW1tMWEzYU5WeUVMMHVwbjdtSUk5Vi85ODlSVXBicEJ2aHRjR1RXRmZ4SkIw?=
 =?utf-8?B?RkhHTGZLQjc0ajA4SVhZVzFxT3pLK0Y3ZHcwd0MyN1diS3A3U0JHcVQ4NVBK?=
 =?utf-8?B?a2xvZWxPQmdsZUkwU0hScm9NY2VEbGlRZ056Qlp0ZUxjSXdXQ3hRM0xJM0Rx?=
 =?utf-8?B?YWVvN3h5c3hQcDlQNTBEaEtUT0J4MnBMdVREUTMyQjFRZTZ0aS9VQUxXMEtJ?=
 =?utf-8?B?VWErUlVadEJ6ZWF6dkU1eTJJSVRLY3hhU2gvNExnSHFUeEJEelNyK3VYUk5T?=
 =?utf-8?B?TEtEVTdqOG92cTMzdTI1OHk3VXhaZHdycjFIenJ2aG9FVHhWQU8rZlAremZj?=
 =?utf-8?B?VGRCWHlwZElsbmZGL2RFWnFYN0FkVUR5cGhGMzJ1N3RneVBFSDBQdStTZXlo?=
 =?utf-8?B?Y3d5cFg1b09ScStWNTRhWVp2b2dwQTRjOHZoZlUydTBtdWhDWThqSThOT3B2?=
 =?utf-8?B?NlZ3TEc3NUdEcFFBZTYxMmROeE9zamhoWEk4ek5vNW0zV1d6RXhrY1VXQ0Jk?=
 =?utf-8?B?T2RnM0UyMWVyc2NJTFJhNHphTHlyUDY5enhoWm1nSVFnWFd1RzBUWFB2TGdU?=
 =?utf-8?B?NWZ6eEdYVVd2alpWc3pXaVF1L2VLTTgyYysxTHh4Zldac1drMkVPY0xNREhv?=
 =?utf-8?B?clN2b3lBdEF4dWNZNE5UV2xyeWQ1bnY3SzFaeElOc3J3QmpyR1BYWE5CT2p6?=
 =?utf-8?B?WjRoTGgvTWNXU0xYRmdGUy9qdnB4WUNNNmdZajVpUU9iLzhuWHd2YmtoS3c2?=
 =?utf-8?B?YVNMek01VUdoVUMwNUt2TXJtUHY2c0J3ZFZJZ29KRUptdHRKbXVsYWo0azVk?=
 =?utf-8?B?TWxTSVZGM3Ewek9SL2pweGk2RlVrVlk1eCswbHhIU0YwWWtldExUU015Rjhx?=
 =?utf-8?B?SmwyNzRBOHdJUVQwcVVNWFJPMFFNZ2l5U01DZ1ZLdkhkYmVhQkJrNGdUUU1S?=
 =?utf-8?B?VVhGTGdRdGRlMWZnN2hGaEJNMytXcXZlY3ArY1NqR1BYajBqTnk1RFR3TTl2?=
 =?utf-8?B?S0YxWENEb1Q4Y0NNVG1RamUyMWsyeklEQkIrdnQ3YTBwb0hVUXE5K2JpWlJQ?=
 =?utf-8?B?dmxMVlFaMTR6TDROTUtuMVMrRlFlQk83UkNMWTc3OERQN1V3cW1zTmZVVHBD?=
 =?utf-8?B?b0RiSkdYQjFnd0tGS000amVnY2Zzc3dZb2ZPbUJyU1NJYkFGb0Y1ekdNdzRt?=
 =?utf-8?B?QUp6T0RTazJseFV0UlE4U1o4dlRGdytqSWFydUVZVkVTcnM0dE5LNEM3VWJq?=
 =?utf-8?B?WkJIS1NYcDlGS1FNQWNJLzRhZlhTS0dISHRKOFIraDF4RWN6ZVBSL1RneWVu?=
 =?utf-8?B?eE9qNXBERWIyMEM4RnF3bExwZFNNRCtIMUNQd1daVmRTTXNkUDRWcHJDdzVR?=
 =?utf-8?B?dzNWYXZEYkM1SDJnWHFGN1ByYjJHMFQwTU55WklSMkJ5cDRFbjMycUg1a2tC?=
 =?utf-8?B?bG1lK1lOUDR3bDZaNFB4TEdvYjFseHNkNS9QTUhYYUxoTWlBYVVQenJxdUs0?=
 =?utf-8?B?bTk4emVwVy96bzhQUTRZQUdzMGN5UG0wbUFoMnplcWJKcGtSQ016bjJtZTNP?=
 =?utf-8?B?SlZMYVlEcjlZQ0ZCYURaY2U1VFdBQkxUTTZMVnRWOE9qMDAyTko4NStrRnE2?=
 =?utf-8?B?cnljZUtrSExBM0NOL0x0amJ2MkhkNjd3UEJwWE45L2M1MzYzSXZxU2F5L1l5?=
 =?utf-8?B?a1p0ODlwNmZISE91WHBWSGY4eG1Za21TN1doUkhTRmhMYkFvOG5ZUE1xdVNo?=
 =?utf-8?B?M1R3OXRRc3czcnBJdjNOcTZNbXVzaytMenBETGRyMzhXWEIwdGVHTUkvY0sy?=
 =?utf-8?B?cTFFeHFuOG02cEg4QlF1Q1pBTFFFK25CU3E0SDVmaWxkMXBUcVZOV2Q0NUgr?=
 =?utf-8?B?dFVQUGgwRzUwcWRzYVFaS3RSRSsxbC9RR3dHOU1BVDVnbC9PWThsZHUrdEsz?=
 =?utf-8?Q?bmWDH8WybeMerg5o=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa7ecf74-2777-4f4c-a4df-08df5aa1978b
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB021426.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:50:18.9613
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AEwVJ4R3+bju2BlJgCgXsdjdlb8zsPswTaPC9BCIXkKf/NfGgqzdRcNQfoKpzTL/b2Ap72BKk8RBLsvIj0ISi70y/C/gYuuV68NaB4qo9UY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMVPR04MB12675

On 12/10/2026 11:13 PM, Thomas Gleixner wrote:
> On Thu, Dec 10 2026 at 13:56, Ghennadi Procopciuc via wrote:
>> +/* The hwirq numbering shown at the top of the file. */
>> +static struct mru_frame *mru_hwirq_frame(struct mru_msi *msi,
>> +					 irq_hw_number_t hwirq)
> 
> You have 100 characters as I told you before. So please get rid of
> unnecessary line breaks.

Done, v3 uses the 100 column limit, for the code and the comments.

> 
> Not that I care much, but making these tiny helpers static instead of at
> least static inline encourages certain compilers to keep them out of line.
> 

Done, the helpers are static inline in v3.

>> +/*
>> + * Every vector has a channel of its own, so the interrupt enable of the
>> + * channel masks the vector. Unlike the mailbox enable, it does not stop the
> 
> Confused: Interrupt enable masks the vector?
> 

Bad wording on my side. The MRU channel is masked, not the MSI-X entry
of the device: the mask clears the interrupt enable bit of the channel.
The mailbox enable stays set, so a message that arrives while masked is
kept and raised on unmask. v3 rewords the comment.

>> +static void mru_msi_handler(struct irq_desc *desc)
>> +{
>> +	struct mru_frame *frame = irq_desc_get_handler_data(desc);
>> +	struct irq_chip *chip = irq_desc_get_chip(desc);
>> +	struct mru_msi *msi = frame->msi;
>> +	bool pending = false;
>> +	unsigned int chan;
>> +
>> +	chained_irq_enter(chip, desc);
> 
> As I said before:  guard_chained_irq()
> 

v2 kept chained_irq_enter()/exit() because the guard was not in its
base. v3 drops the chained handler altogether, see below.

> If at all. Carefully read:
> 
>     https://lore.kernel.org/lkml/87bj6ti456.ffs@fw13/
> 

I read it, and the demultiplexing documentation in your setup/teardown
series [1]. v3 drops the chained handler. The SPI of each MRU is
requested with request_irq() and IRQF_NO_THREAD from the init() callback
of the domain, before the domain is published, as the example there
shows.

[1] https://lore.kernel.org/r/20261211162752.390735087@kernel.org

>> +static int mru_msi_init_frame(struct mru_msi *msi, struct mru_frame *frame,
>> +			      struct device_node *np)
>> +{
>> +	struct device *dev = msi->dev;
>> +	void __iomem *base;
>> +	struct resource res;
> 
> I gave you a link to the coding style document. 
> 

Sorry, fixed. I also checked the other functions.

>> +	unsigned int chan;
>> +	struct clk *clk;
>> +	int ret;
>> +
>> +	frame->irq = of_irq_get(np, 0);
>> +	if (frame->irq <= 0)
>> +		return dev_err_probe(dev, frame->irq ?: -ENXIO,
>> +				     "%pOF: cannot get the interrupt\n", np);
> 
> No?
> 

Right, the bracket rule. In v3 the statement fits on one line. I fixed
the same pattern in the affinity warning too.

>> +static int mru_msi_create_domain(struct mru_msi *msi)
>> +{
>> +	struct irq_domain_info info = {
>> +		.fwnode		= dev_fwnode(msi->dev),
>> +		.size		= msi->nvectors,
>> +		.ops		= &mru_msi_domain_ops,
>> +		.host_data	= msi,
>> +	};
>> +
>> +	msi->domain = msi_create_parent_irq_domain(&info, &mru_msi_parent_ops);
>> +	if (!msi->domain)
>> +		return dev_err_probe(msi->dev, -ENOMEM,
>> +				     "failed to create the MSI parent domain\n");
>> +
>> +	return 0;
>> +}
>> +
>> +static int mru_msi_probe(struct platform_device *pdev)
>> +{
>> +	struct device *dev = &pdev->dev;
>> +	unsigned int nframes, i = 0;
>> +	struct mru_msi *msi;
>> +	int ret;
>> +
>> +	nframes = of_get_available_child_count(dev->of_node);
>> +	if (!nframes)
>> +		return dev_err_probe(dev, -ENODEV, "no MRU instance\n");
>> +
>> +	msi = devm_kzalloc_flex(dev, *msi, frames, nframes);
>> +	if (!msi)
>> +		return -ENOMEM;
>> +
>> +	msi->dev = dev;
>> +	msi->nframes = nframes;
>> +	msi->nvectors = nframes * MRU_NUM_CHANS;
>> +
>> +	msi->used = devm_bitmap_zalloc(dev, msi->nvectors, GFP_KERNEL);
>> +	if (!msi->used)
>> +		return -ENOMEM;
>> +
>> +	for_each_available_child_of_node_scoped(dev->of_node, child) {
>> +		msi->frames[i].index = i;
>> +		ret = mru_msi_init_frame(msi, &msi->frames[i], child);
>> +		if (ret)
>> +			return ret;
>> +
>> +		i++;
>> +	}
>> +
>> +	ret = mru_msi_create_domain(msi);
>> +	if (ret)
>> +		return ret;
>> +
>> +	/* The handlers use the domain, so they are installed last. */
>> +	for (i = 0; i < nframes; i++) {
>> +		struct mru_frame *frame = &msi->frames[i];
>> +		unsigned int cpu;
>> +
>> +		irq_set_chained_handler_and_data(frame->irq, mru_msi_handler,
>> +						 frame);
>> +
>> +		if (IS_ENABLED(CONFIG_SMP)) {
>> +			cpu = cpumask_local_spread(i, NUMA_NO_NODE);
>> +			ret = irq_set_affinity(frame->irq, cpumask_of(cpu));
>> +			if (ret)
>> +				dev_warn(dev, "MRU%u: cannot set the SPI affinity: %d\n",
>> +					 i, ret);
>> +		}
>> +	}
> 
> This ordering is broken. The domain is published and interrupts can be
> requested and enabled _before_ you establish the demux handler. So an
> edge interrupt in the underlying frame->interrupt can be lost.

Right. In v3 the SPIs are requested from the init() callback of the
domain, which runs before the domain is published. At that point every
channel is reset, with its mailbox and interrupt disabled, so no vector
can fire until it is allocated and unmasked through the domain.

Regards,
Ghennadi
