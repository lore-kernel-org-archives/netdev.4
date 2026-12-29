Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798566377;
	b=dqv5X6g12if2RAtMgD1/CVd1XwXgSgUHgf6PMXPbms6Td+LoykpwvYqHAV3l5vp1nPmc
	 Ty0LLZtFwyG0CThZ8YnHQEB3nrrcnlUy+0vjDOcicaYceEQ1fdp7SVdgoQ2r6ukX5NEQy
	 jV8TzwQH0r9ccW0og0YXC3uPEH0GQbQcb10l3d3qMyHPV1VrM1OVzfDvFXy/DLjrRVMFK
	 /0BUTdEk+k+qhksCQvwhNihGN/OYL/J4arK95w3MtXlrpxBz03tvz4q97OQ0urTWRBccS
	 tUdfWxYBTiej7I96hgQl2l4UHIhpF+44PxGiywyA9uP9uHGVr6jQKUI+lN8xHeCib1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566377;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info;
	bh=v84xD3+ZzlXaeh5DEXSygc3onvs8OGiHztMimuG+fTg=;
	b=vgwgK/XSmt5L7Zwr25NfJV7A1hS4yPItM5Co1uRPU7GSaVMg18ATDk9EvnED5eZtWzlK
	 gWV6WmUxJodo4IaoCprsul9yreWhOOe+72u9p7BP8M+Fk3kxndDaw28lUb3Tur8VN9cx6
	 N1otuiWgFKAXbyLMajNesGzwdFje2R22W+whEBNbIgKXxsKLIlTfGGN4keT7GBrlVtLnT
	 U2Ldol6silXwODtp9+fGedOpv1cC/sUQlcr4MNBupCWnfDv2M7QORq+KWgwAOOSCZJb0W
	 5zyo9WxUO+kTv32Ntl9ucVq1CRctHgHWaAFmJYpm5eadv5U5Q6CejiCgYJESsbhCEZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=w1cErxov;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=mkmI56Rd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B85E606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 17:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B85E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=w1cErxov;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=mkmI56Rd
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBtvGS4102147;
	Tue, 29 Dec 2026 17:46:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=v84xD3+ZzlXaeh5DEXSygc3onvs8OGiHztMimuG+fTg=; b=
	w1cErxovcZrtJlYEAXjszPfMn4LcjNVr0cCt0OXf6RXajxmZMv7lUxisZLm9p01F
	GYkOeI+zAB9+sE5+ShyG+OZwholVvrQWcubJFGGlXTTvZGwmeu4zeNELRD0vGSSY
	dwN+d/F+3Vk4W2ROC9sKGN8dcO786oIe0QpDvp/R8QRPG4QPdSnzN+OjOdX+Xx4B
	fGTIuktfXCBVSBBrtPKkAhSu5L9OeFip8Atpn3ZAmsVzsiuC54LDM2oQ84EKBEGe
	TqMpCDC7JvliQW1sgfJ4n0G3QKHOLlUDjeRnnZcb/n5B1cd78e2FFhbFCLoO0G7J
	Knr1arG56S4vBqiQrONM5Q==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt45y2xyh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Tue, 29 Dec 2026 17:46:08 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGE8IO3504643;
	Tue, 29 Dec 2026 17:46:07 GMT
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012027.outbound.protection.outlook.com [52.101.53.27])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jvdbg58fm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 17:46:07 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ye2bLtgJ8CsAy+wEeYron4iizWdOMzAsT/x+8qANHoobNeM9imZU2UFdqCDLHQgSY/4KEXrUdegQd85cEhxx4uP0hcJQbGqeMvOI0ScAi3iwPA1dPAXBTCQrwFJCkfxcu35B42JVG9TsZrJjXu663Ig3vEdI/KzjH9YZR+A7yLoW0BVWAvf37kpw1q19K0vhgk+SWgbSV8ooPRHfg40LsDWivrKozTKts7I2SWK7cLgdEOdJbrbmFy0+lz+WUCp4vP9VeMOJ8I4zv7RG9CTFM7XsQXSEFaWdRLeAsbrj1y97g1xkWxaQXVQG5V5dvBObHyhbsO5QusbUps7cpssaiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v84xD3+ZzlXaeh5DEXSygc3onvs8OGiHztMimuG+fTg=;
 b=UwNhLsU4Wdw4Jfd5jPmipVR/3reybG9lpqlyyXfYxd+gCLV1BIcKB8cfBW+JEPMJaNpLtTBRFN8xjtrv0HXrTniK+HC78iCIL2MwtSotdJ9lo6qh17/2IyVcRSsEyxLWtudCvyfyRizyXMDrihCtnnHsC8bJHWXcf/V7nc7pQIy4yM4tothn8WJ1my0yAJAvY48p0Xar/gSHAvjLH8wg/HkLTi1A1kfvSX13GA2hsr/nNeZU6BzqI4+R47K8T8dvl+pQs8OXPurWGxLeL+DnbfPWLaFB5vu9cHhQ++V1ORCCsLg9slXgxiacoUJ8bYx9WrBj/vSH+kzMQ2wOA/J7UA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v84xD3+ZzlXaeh5DEXSygc3onvs8OGiHztMimuG+fTg=;
 b=mkmI56RdH2d8OuAIysm+X3V+5XEsL+tRCuUEnBcUQzn6Lsd4ETa53OsB4MjVWBTPFHjhAkROS9eiGWOEf+CfXg/Wum7DeZ/wWptkYJ1DpLu7yvQ47iefeX4QaS3QJuA1xtDwNOy9INdExFBiTsIvoQlVjf49/cwcpqWag/zPS2I=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by BL3PR10MB6017.namprd10.prod.outlook.com (2603:10b6:208:3b0::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 17:45:58 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%5]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 17:45:58 +0000
Message-ID: <70a58832-8475-4259-9634-96a105ab9331@oracle.com>
Date: Tue, 29 Dec 2026 23:15:50 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: net_failover: accept only the primary while it
 is present
To: netdev-bot+sinfo@kernel.org
Cc: sridhar.samudrala@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        netdev@vger.kernel.org
References: <20261229171021.2457527-1-harshit.m.mogalapalli@oracle.com>
 <179856455728.3287.2296865172284939785@kernel.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <179856455728.3287.2296865172284939785@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AU2P273CA0091.AREP273.PROD.OUTLOOK.COM
 (2603:1086:200:70::8) To SJ0PR10MB5834.namprd10.prod.outlook.com
 (2603:10b6:a03:3ee::16)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5834:EE_|BL3PR10MB6017:EE_
X-MS-Office365-Filtering-Correlation-Id: 88bec8ae-4e72-4632-9ef9-08df65d39877
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|366016|23010399003|376014|1800799024|56012099006|4143699003|6133799003|18002099003|22082099003|261021121427099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	JTIIK+HK+kg+Vhf4pLhMZ44dzFH82KVcmxVdGmW/qcZX65sBsJjh+IKfYGZlyOuBmkSyIwC7Ky/RwHyi0C85hiwWo8I1rujnLkAe8U89Yt39/7RNAbKN1ZQuIF75IUEniUWU65I4zcOU/JJe0Ojn8i+zesdQwubNbn/qV7qqXhGoKdS7TauFAZx26hFTyOnVf0U2NRQIZqOupnwsxE6hactSn6PgrWbt8HhSDNfglU1L+LVJcnMyLKhXfBqfrbUnl1OJDGNBABDLa+XzyPyH7SW8q3929y8cF1ZjfQMyKG6S/9X60VjcouR/jCo8cVWdFjJfdBh9WXeH8phNmhO2vqj2PDvaDV8wWSD74hRxL7JPway4vKvZGvNueGp+aCO5gtUMNRCytoh/4b5P9GN+4N3LMmnt1OY1TruNj6uMkBeaOONQCa7CrNKgc+4eUMUSWVn5mCrQXsGJPv/zzftstqS3E1CwrX8yFXxd/d4RzcBAU/Qz5saOfbh1cSZGvdBqHV5U/XER+lbHDvciwUQbNkFcmoJL26kpTiCiss57qDuqIvaAvp8oEiotZ/GfQ0QOPfDaSRhpzvHk7Ltxa6otU46OG/Va2zMw/42hujRq1PByEuPX6ULDcagMT/m0emOcEo3ZWCjiQ9xExZWGqISOQpngLmmYC58n2RqqgiMpFAY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(23010399003)(376014)(1800799024)(56012099006)(4143699003)(6133799003)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QjFldEwwWDZtQytKNE80OENBa2JWZGFEUEpXN2JFcml4dDlzZG0vOVJBeEhs?=
 =?utf-8?B?UTlNZDVwaHJMVXNHRDhyUUJhbVFGRGFoK1RveDBsNnFLSW9XRW9saTNPaDE5?=
 =?utf-8?B?bFppVGpNZG9vWVU5REVmUnFHcEI4eUpyNHZQMmVoanJYNG1QaW5HTGpoNFlr?=
 =?utf-8?B?QjBJbjBnVVpubW96TEhvZlR3NTZTeW8xdEtjZ0JqOUtia0U5ZStJSlVsTXNG?=
 =?utf-8?B?RmtvTTZwc21ob29icytxV05mMmdiNDRTSWt2MlUwblFVejN6QWVyNDRYeHFs?=
 =?utf-8?B?emJyRFdqMjVOT0hXNGtUa0x5L2JRR0FIYnNhcWZRM2I5cXVYcDZDN2M5TmlD?=
 =?utf-8?B?U2QyRVJrcXBHaUFSbS82SkplcmhvRDhJQy9vbUxuTTByYlVzcnQ0YmM3dEFm?=
 =?utf-8?B?ZWF5bi9lTGFSRzhMMk5Bd2pMQUdKR1FNem9NemxPSUo2ZERpTjZ2TmhIOVJ2?=
 =?utf-8?B?LzltbVAwSXpFNmlkOFEzTXk0RlNrRWg3aEZrWVZxSk1oeUNUcDlQTXcwZUJs?=
 =?utf-8?B?T3N1OEJHNUJZTVc4VUNBUWxPV0NmM0JidENYUjJVSUtmNFBROEo5eUtYeVVu?=
 =?utf-8?B?bEJVeWo0Q1ZEOVY2eGh6NWVnM2lwNngvSjNsTGRQbW5aaGZBMlVoT1FQMUFr?=
 =?utf-8?B?azFMWEJvNDlxQWlmY05kcmdHN2ZwRldUWGZNQ3ZONEIxTS9ORzZiTTZsL1J3?=
 =?utf-8?B?NlVPUWZoTzl5Mi8wMWhGV1MxRVBDdThidXZVRG9FdGpXY1JROWhXMU1BSDJJ?=
 =?utf-8?B?QklIN1prOGlRbHN5bGtzUWhENTVoQU5WaUxiek9wMm1ZSktGU1IvQS8yWnla?=
 =?utf-8?B?ak4wQ2pxN1N2clpMRVhKS0tlUW9XeGhrUXh3Q0I5RnJKUWVJK0E2T2hZUldq?=
 =?utf-8?B?VlZVL1Q0NkE1dTVacUk4REpPaFpxemgrS0JYOUlDZ3NyTXVqTUpvZGQrMS8r?=
 =?utf-8?B?dEkvWWl4UXhhYXQwNzA4WWQxM2EwVTAvdWZaN2JMVGlkWGVEVHpraVBoSWhy?=
 =?utf-8?B?aGJHaEpOdVhvN2pHUS8wY0tXN1NKbUJBRERNS3RyNCtlMUhEdVRKVnRkMnMw?=
 =?utf-8?B?OUFubVgxb1dVbzNHUzAwUWZXWFJ5NVhjd2p0RTcwRTZXK2syTFJ5QTc3WEpJ?=
 =?utf-8?B?N216a1RYZmYzc3JFZW82T2pleG1zOFVBWFhRbjdFR2JCMk9lajZrSjBaR2Mx?=
 =?utf-8?B?RE1wZ1JCTityaVlMVVB5UUhuNkhxcTVJV2FQR2dJZkJIbWxmaUxWLzZtWkxv?=
 =?utf-8?B?WVpKZDltTFYxYnFxWkQxNms2YWdVakpEcmJReDl2ZlUvaFA4MEo4cFRTSmQy?=
 =?utf-8?B?M0lVd25DZ0dxbitnWXZHam5iR0M3bWE1SE5rZkVyYWJmWEh6alRyN0NsUXc0?=
 =?utf-8?B?VVg2R2hHNTQxSTFpOEVsM3ZCa3JPb3NINCtYUUEyRFpzNlZlWG9KUmdCU3pZ?=
 =?utf-8?B?SHZJb1ZIbXQrZjBkSHZyUGtFZE9VNThmNmtwcFl1STcwbkZTdWRoNHlTVitS?=
 =?utf-8?B?dGdaaTVlS21UUU91MmFtdlhoZEVnZm9nTGVKUnFjc3Q5a0kwNGYwK1M4aUps?=
 =?utf-8?B?MW5iNERVZ1dLc0lkb0xmYitCclRGNTVYK3YvVHBCQnBHdm9DdVpHVmp0OFZO?=
 =?utf-8?B?Rk1WUUhMQnpaV1J3N3VzSHlDdXhkcDB0dlVFeEV3dEVQd1loeVQ2R1Q1NTN3?=
 =?utf-8?B?S09LL2t4NThKdW9tbjVNQW9NaE8wbDhjWVYzWTlRdGhmRWhXN3U1WlhwZlh4?=
 =?utf-8?B?NkR4SGhjUDhCMUlVcTAvelNwRmJoNGQvUHdGMGZMeFU3NngyTFJqcjh5Y0Er?=
 =?utf-8?B?UVYzaGQxMjdySk5HaEtEeEdCOE40NWFOMGI1Qno0N0k2eGRPMHZZdklHbGh3?=
 =?utf-8?B?aXVnaTExVWZNZHYyaVphbzRiRGs0aG1VQ2JxQnhoejlyMkNQVnFqb3pLWC9w?=
 =?utf-8?B?N2VqL3FIem1seDFiZkN5a05WS2VkUG8vZk5lSVZaZlpGZXdWUlo4Yyt2Z0dP?=
 =?utf-8?B?KzVMMXdRNFlyMitQRURTMjZXQW40a2l1S2lGV3Q4MTBNQW1vM1FadGQydVhP?=
 =?utf-8?B?dnhob2dtclIwZUdqRUVGUUZ0cUpWR3lJQ2xMVjA0ZFpKMVZ6M0ZCVVNmUHRu?=
 =?utf-8?B?ZFV5VytVcS9xK3BDM0NSUkJKeXJ3cWNJdDM0eExHRmpuN0x5TU1nUnRFRU9J?=
 =?utf-8?B?cWhpM3FHRVFQTzNnblI5R3hiNk93WHZuZDZZNE5lUytHRk1EMHhlZGpITmtY?=
 =?utf-8?B?UjZ2WXlxRlpnQUl2dU9mclpCcUNFNTZpQ0NZT2txR1MzTlhoODl2RkpmUGd2?=
 =?utf-8?B?Wlg3dXR4b2JSZ1g4SGhjMEVYYXh6VmI2cTZIWTdiRmFnazREYnlUb3NJRWlX?=
 =?utf-8?Q?vIDhmc4eoGE0w8LEcH3oYcYf+4z0F5BUFjLAF?=
X-Exchange-RoutingPolicyChecked:
	JBCsZjAktU4+7lR9PDsPQvPwOWnRNdnvZeOIFBfYXY+r4HDV8mQgc9lK7LIjH7IZ4XdPMnpcm0rzs0+YHr2zycB7TF6Ay50wpHhJiEbO52hZTyftUzFxHLvPYHaNN/iYPB0bDSNGPSxoaTF78i1ygy1ZlMc8zbcyQY9hQaxcRdlcTgTuJ9e8/xx1CtlJ/LcHn/XwfQNLEXTh3hn9h7eiqbSD8eeyET5ScYNp7EQ8btmMzLFi2JQiclyzMY1QMTG/orHDpIzHN1Ig8IAb1Deh8skoTXfbF8UFq1pF42RkRuCUmQovTOO65RQGQqL577mAwV7XNcNf15474XtsFceeSA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	l+3422a2C2TsbH2KUTDBXjCvq8CpnREF+1uo+5oOBZs0BgU27XgMhZwxNsCip9sxmxw4mVpQppXtZ3j86gnjNnZbXLcNO5XoZtjJRU8aYw1AxWXZn4zdhhlfnesh6GAq/N+apum085+q8o30ewSe5flTsI6ZQzUqSAAruN1oViLrVl7bQFhcWJC6aT95jbKXFyD/8kLhdXrmZ19BcdMxOZpmxRwqdbVNnzpeh0J7BKr8rYKbDZIix2hX2dxZm3XwphN0KBV6FmsD03cvBmepgUfzhlLMZQl+3EuKFtlPmYSXmM/S4K0CxlwWCv1/CxX94VQr3A3F5mfzP8BLpBfIxiTs9xiHfBN/tSGm7KBCA2/MuARK/ZbUjdQ8AWnLImp71TaZkfXzAuSy7FZ/FclrY78Y54HZlR0QJOIknv4PuKoggwOJNCOgYzmsvGD3WnMnJiyAvagaHYO0FGgA9ObUaH3ixM1ci2HFcJjfFrh9454hDtyGChzq6uUpa4lu5eiM2Ais9qI4K41HPx+p21vpV2atJbkRdOAxy182AIQ8TzgMMU5MlMhaZBndPntmZQC+mcx7N0Qnj3o6zerDfhUxkqMpB8xmW7HIZZSh5CQcwfc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 88bec8ae-4e72-4632-9ef9-08df65d39877
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 17:45:58.4087
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iSFNN/Q/glzjKYuUU7dc7uGk0MynCsNMmH1qvCXTcYLORxBEPBPXy+Ou4wiezZ1otvfzxBho0Lb1OXSZLTt6elNmfK50HQ/9XugSozQMEORfyiYZZueA+6UbdogErzV+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR10MB6017
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 bulkscore=0 suspectscore=0 mlxscore=0 mlxlogscore=742 spamscore=0
 phishscore=0 malwarescore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290070
X-Authority-Analysis: v=2.4 cv=O7asLx9W c=1 sm=1 tr=0 ts=6b33f1e0 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=H-xxkNIak4JP9GZ8:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22 a=RD47p0oAkeU5bO7t-o6f:22
 a=VwQbUJbxAAAA:8 a=ViPW-8aW6JA12T6QbqkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-ORIG-GUID: xGzjphCWoALghObDF_fJPX1qTIEf_Bah
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX5HMGOC3JTOQ7
 vD1LaQUeLzzWnVWDg2h+fC3jh5xc3yEJ4tidlHTf9/BMHyWg+eLJ1PeJRBRYFYSIfWLNwhGTqPe
 bV0dnqJWlz5fvCOUYN75S/qDfzizjDPh2xGWgvrR9Wbfn0Ks2dnYp5h8xJ3DdtCBnUOLXp/QNFW
 iFeZS94e62SihpQDdRizbJ6R73/JIuK4y/yIwr5yn4C7drex0tp5qFwNP3AYfFAN2uhk41T4r8V
 IAe+wRVcL61RJFi21r0XquUJ9zuWbJPpId1RYEd4zhBbr0F9JfRjYQwHPsajhxzRj1DasA064Ol
 WTsAtSIO6dQejcCGr6Twfb8AY8IdjsNplmiFfJE8KbNWl96X4m83yb9cXppfI64fyTYTS5m+B1R
 ppXm73k+KROvNnC22+VAGURQVn6rYh/5wJbF/bOrUVXuHbaFeJVxvxwtt3AwyfU3l7Kxe4MvwNK
 wIIfHvGXM7nl8kWXGHA==
X-Proofpoint-GUID: xGzjphCWoALghObDF_fJPX1qTIEf_Bah
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfXziVFb3tBIDVt
 YIHKrLpFon4IxsvF10yOToxSG41lj8NiShTmVZ2kNiEjgedrllLHa+sBnBmuppJQ663QmAq97dZ
 KwhAsz9jjA7ursXzMULkzOT63qZcK6F9GI9iAjnzfK4clYsXXq3S

Hi,


On 29/12/26 10:45 pm, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.
> 

This is found by LLM(codex) but not theoritical.

The test used a QEMU VM with a virtio-net standby and an emulated
e1000e PCI primary sharing the same MAC address. Packets were sent
only to the standby while it was repeatedly moved between network
namespaces, exercising the normal unregister/register path.

Before the fix, 13,984 packets received before standby_dev was
published reached the failover master, despite a primary being
present. With only this fix applied, 12,832 packets arrived during
the same registration window and none reached the master.

The fix makes registration-time reception match the driver’s existing 
post-registration behavior, no crash, oops, or warning trace occurred. 
Physical SR-IOV hardware was not tested.

thanks,
Harshit

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.

