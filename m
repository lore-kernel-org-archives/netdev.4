Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798821424;
	b=apmAfU3LM+e/U8BaBp4QfY9/s2ebk7Fyuez6TMDC9aTSr/6pAHyaft9Un43zyO8WeHiZ
	 1BNQqr7ZXLxk3hJUBg/JB31vICMf9Fh7NEL3aWNpjJkV3RmGIeJrQ7C0a5VKOwaKmmIXs
	 Js8lZzxbhhK3KqCehdAG2Tw01UWiUxShh3Z09512OCeQXyc/7YF9XA0gerrN/0tAz2aDB
	 l5gvdLKv7MI8VAhOmL16YTWKHY5k10AmQ+rUqwbrk3Yf8lU9J/ejKgDyqDr9RHi6JtOWS
	 hlRe38OLQr5aW1M8aad1BIs/tB/GLJgJPS5W3EByu2gagnrOo5vw0/HNyMVgdNm72IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821424;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis;
	bh=MofGWQV4mSmBwedusayRUWl92pvlWkLjswuLU0KntTk=;
	b=M+BwCC3BUu7urujcDSiDFFu1dFXhFB0xMO4PgaeHpg0Jxiht/t6fJcPbHAHDSdOsuu3A
	 si2GeI8LaTaf51fb3JL8HlpdonMhcGJSPMr/un/KoSXjCbHtKtL3LW+cA6keZlyEqkaA4
	 fx0nSbIOcKyq0YcYOyqTQ5lXpo30LXsGukcLusJSC0R5+y6mUovkBGnVHQrY46JTwLOmX
	 RMhfCPFTfpPE19Nm9033doCNkdgOfa6dPMQ9mIecvHtVIGugYxEDtqpqy3viemAsIJCgG
	 QtTienT5IcGQQOAUy1IS2rW6t/7t82JxEJQatO5wW0Xm8RjLVmvdv7je1Fdo4YW6k7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b="aQcz/9aj";
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b="QC+bl+S/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70E3606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 16:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B70E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=aQcz/9aj;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=QC+bl+S/
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 701GM2XI2421722;
	Fri, 1 Jan 2027 16:36:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=MofGWQV4mSmBwedusayRUWl92pvlWkLjswuLU0KntTk=; b=
	aQcz/9ajUgng9BQk9ARgVh/Av3Yxv5ZSgrtUUo8NNe+Auw+w6Xt3L467yz7OnaYo
	gRBS6u1FldUOAO6n25dxeTxMzFicrZpRKPV7kIfmTAMJHojbbTVlMFJHHhIqVo43
	/C3cN2bV44jDb4KUm8/l0tCKLs1HhFF59iPQuD1fJHAEDi05NJeWPspMu6FtXnjG
	IMnSKM0lZMZm5kqjtFUBQWkjiPa2PVFyLI6UH6HD5xD3VLdU3hCc+Cd/qbiPO7xo
	o23kyHyvi8Tfl9tK+tWVZAhykxXp2VgD8CVBOzW1rropVCkRZSmcFRN1Nk6OON4V
	V2vnwk2DRod0CnDeOyBWAA==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt4g9dddu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Fri, 01 Jan 2027 16:36:50 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 701EmfDU2543597;
	Fri, 1 Jan 2027 16:36:50 GMT
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012036.outbound.protection.outlook.com [52.101.53.36])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jx8qc62g4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 01 Jan 2027 16:36:49 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HHN2qNLzEnOzqiUh8EelU9flN8reAE7xgIDdEi15bYjrajMoLIsNCXjNSaMjY9fqr5A2WqOE7e1VOUVKF/eurR/wtlbaAYKO430/rJTwHm0QHoJjeQwTilwQJ767UZYHA1gLzR4DnsRsdcqox5diW4jeNtVG8AH11pnGV191z3usJA98zNkJh2K4CZN5ELiFUSWXYFpCgdLhbbf2fIOGJS5PYBwg5HUsCEqp3DkZdPi8Bs0VYApsKB5CCavCJRKSW0E0XcgE9EVRTycP+aGVr702yYSvhEet7rotIpQ13Zqn/9QvNDC5gqpgCMlKmgG0MUwuylgxGGRCPugaoPkEkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MofGWQV4mSmBwedusayRUWl92pvlWkLjswuLU0KntTk=;
 b=BfMqiA4vohZB3VGO/1seF30DyXTI1EpaaDHW/kXWA3TlHpt2LUhyP8OpXbddgUOLQqrtQUP0tC6XYMFo8CSU8u0jtAnCz7w45t9rf9s5EOn/tJ61kIV8L8//UwgwDTL8Ma5ZxkaFBuOrJ7IKha1dCFL/XDcG/KdQBqe7A1TRN2w9E4URdDFivg3wLYTFZilPiyDaJwDatEP+GUrgAual+09wH8Jqxg2znM8EduLNleLQ8RbXn0OC03q3lsNf2buFFle2sZqASdzd1rpQvU7eZ2/ggtnabEcj/54SpXYDNRivsYwv6LkPG1DyEJI8DbddbUPd4id+eKkmebLDdFLgJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MofGWQV4mSmBwedusayRUWl92pvlWkLjswuLU0KntTk=;
 b=QC+bl+S/qdOLOVVFu4wc8B6O5xhP9IjJWC7VuF0xbHA45H4Fobs73AQ3eX98gQn16wOI+BDPNFzL3elg1T7pRtQ3eORjCdAAtULvSrBaDRUhfRV9lRxuXWsGL68LZJq+LRaWFADlVcQPFKt6YYE/QqyHIigU1rcHWzqgLGpvl1U=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by CH3PR10MB7713.namprd10.prod.outlook.com (2603:10b6:610:1bc::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.10; Fri, 1 Jan
 2027 16:36:44 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%5]) with mapi id 15.21.0779.007; Fri, 1 Jan 2027
 16:36:43 +0000
Message-ID: <eb93fd79-8755-4837-afa6-bc7c7905b5f6@oracle.com>
Date: Fri, 1 Jan 2027 22:06:35 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: net_failover: accept only the primary while it
 is present
To: netdev-bot+sashiko@kernel.org
Cc: sridhar.samudrala@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        netdev@vger.kernel.org, Hangbin Liu <hangbin.liu@linux.dev>
References: <20261229171021.2457527-1-harshit.m.mogalapalli@oracle.com>
 <179873714677.2435140.725201618248019887@kernel.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <179873714677.2435140.725201618248019887@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AU2P273CA0114.AREP273.PROD.OUTLOOK.COM
 (2603:1086:200:6e::7) To SJ0PR10MB5834.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5834:EE_|CH3PR10MB7713:EE_
X-MS-Office365-Filtering-Correlation-Id: 6bcef4e7-f845-4879-63f2-08df68256b7c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|56012099006|4143699003|6133799003|3023799007|22082099003|18002099003|261102123227099003|261026140227099003|261026135527099003|261026130827099003|261026121527099003|261028144727099003|261009223027099003|261022075727099003|261022105027099003|261022113327099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261022115727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	1PDVIuNSbtS0zrI5c5YAzgbxh7t6BcWwnz7SXCnJqo2N/JAed0RkioQw/gJV8WUFs2YEhJWTd6CUZFHxsGhN9kzgXLh6TY8etUjAYC0RJr5eC4sAnMN8YIdBjh77w787ppTtoAUSn2JxxkVNKE33ulyKtxhIcLv7tatcDEuImTaNGo0egZEVSPKVTOM+LWY6AppTdWZVlffNXL+3u0MeCAPybERe2I2qHDC2ipPSVH3OWRAuTaL0jTw4A/fKH48drV9J10MHx1u6qPKfcG0bjwqsbCM3Xt5EHtdwCt+M/Z07BXXtfs47aw8SH5q9mxyeV1hJ7EVWduAnJnXe8R3Q2SxelZitD7h7jff+NOrZMognFr3+KE1DlU5Z/Eg+y0dNoHz9s7n8fZcf1Rm6sxeOabdBo25Xwrcc1zWYi3ehxmQP5X5vTPBPNO2RRJ4PifvzO/370wGPuwazieFjld7MCkLliv7YC8H78DD90f+d+YvG+TiTq6rYDN97Nul9o0Kv5EBEP6Igfw5RQ67IFLVShu8ugV33WYbGSuVrM3nsHplbuyuCGVneGtixyFRwXz1AYUxbYB5tjbThE2yK7XMknPg16KRsVMZt74OWCUhCNGzrmJISxA87Bd7F1Ck6y7OJiEogPZ3gQTeH+wLfocc7seeQ2CkJ0joOtoZhw+oFzmQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(56012099006)(4143699003)(6133799003)(3023799007)(22082099003)(18002099003)(261102123227099003)(261026140227099003)(261026135527099003)(261026130827099003)(261026121527099003)(261028144727099003)(261009223027099003)(261022075727099003)(261022105027099003)(261022113327099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261022115727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RDFMOStyWVB2cnBHQjhlVWJyMG1BR25GUjlYV2JPcGZOVkxjcE90aXNxZnZF?=
 =?utf-8?B?NlAxU0dGbXR5WWJ6QnhoRU81RVJjY2FyK0VteGg1eTY1OVRrbmd3RG53KzMr?=
 =?utf-8?B?R3lLWVhjMDhpN0tncWNyQUY4NFpxV1NzNHlJQmpiRElzZWplYzRYTlZDSnVX?=
 =?utf-8?B?a2R3eU9pekc3TlRBeFZ1NEwrNmZkQ1lsMzZsMGtCb2I5TVFLd0hscFNMRHpD?=
 =?utf-8?B?VFZxa2lQSE1HQ0ljV01nTm5nNTl2MllKdXZqT0Y0d2kraUNDUkJQdm5ISGNw?=
 =?utf-8?B?aEZCR2RqeDJVdG5wamFhS0NESHkrSkNEVy85L1IxWHZZYWRERkxJT1pTekpk?=
 =?utf-8?B?QmNOTFA0Z0ZVaG90aExmc1FkQ1Q2anZhbHN6bllKSkFmNnJhMzY1TUtOTlFk?=
 =?utf-8?B?eFFGSThNUWlXa1pUUEVhM25YVm4yUEtkamQ3SURWVGZpYUI1NkFFbm9pNUdI?=
 =?utf-8?B?dnpJeEU3aE9Ra29MUHFxYXJrQ3Z2Z25JUGR2SHdKRlRZQVFBb2djcVgrSjU5?=
 =?utf-8?B?MmNkV2NlTTFJMWVxT2ZaL2o5M25BMVhRaWN6R1pTTzBFRzFvUVVRNCtjeHFR?=
 =?utf-8?B?czdzbTNwRDVoeXNSYTdZc1RGRk8vdXdWd1RJNDVTRGhKaHQxRmhuZWk4blBv?=
 =?utf-8?B?NjE1WHFFUUdSbVZPSDJTbzNjQ05DM21ZNHhZWGpJRzlTdFhOSnpRc3l2bE9T?=
 =?utf-8?B?R1g0WkhKQkZtRGxQbnhuOGlRMmNxZ0RoUHNaTUlCN2g3NUt1bHprUytRVlJj?=
 =?utf-8?B?RTUySGYvM1c3ZTk2TUxzb3VZSFpzdVBLNTB3cys5RXhGR3E3NmZUdkJhbjVC?=
 =?utf-8?B?L3dhdXk5dmVxN2FyazIrNE14ME9nZm5WZWMvcFY0UVN1QWVJR0dGMWJqbXpF?=
 =?utf-8?B?dWwxWXE3UEFhaFBoWHdjSXBNUDhCbmVFMnpsdERLZFdlYUV5THFtaElQWkxp?=
 =?utf-8?B?bEJtRWVtS1VRVzdzakJaMW96ZGE0Y3FWSlFDNHpLRzBlTENBYVEwK0xuMzgw?=
 =?utf-8?B?VnNCK01pU2l3dXNCYS9rM0RWS01mMXJZRDU1UCt4ODF2WmNXdlcyUitDYUdn?=
 =?utf-8?B?Uld1cXNUMW8wKzNqa2ZXKzRpSE52aUVOMy96TnVjTk8xOXNFeUlnMXJmUFNq?=
 =?utf-8?B?a1BkMTNQdkFTWkpsbG94VUJWTXM2NGVydzdIMFhidWxQelVRdU9DQURXSFdQ?=
 =?utf-8?B?aXpSTGJFeGIvd0hRRnR1UXV3Y0U1bGlRL2hJZlVuajYyNENaNElBWFFqbVV3?=
 =?utf-8?B?QkZ4Q1lVMVFCVjJaeHJSdldQdHJzT0lQMWhnczJnempvMFBXS051VjJmbHV5?=
 =?utf-8?B?REVXTVg0SklDUENXR3dsMmJGelA2TmNNQnF2VWNJQlZEYlZNMkxmekZqckR5?=
 =?utf-8?B?UWhlbDFUcllHalpqZjVVUTNyenNWNnRDZSswc1lKQ2xpelNrR1lBNkRNOEJQ?=
 =?utf-8?B?TnFtSFB4ZzhuYytZRFpUTUdMZGNTVDZmbkJPUzNJRXU2UDhQN3FjaXFOcE1i?=
 =?utf-8?B?VnNrRHhzZ0YwY2FaR0ZzTlhPdEpheVVJd2xsRTlRcE85a1doZXNEY2d6V1hP?=
 =?utf-8?B?WW1nMzFabVFwTVFrWlhsbXdkZ1hCcXpLSjMzUmNCN2JqM3FQT2RLSmdCcnB3?=
 =?utf-8?B?QVYxZjhOcWtlaDRuTUEvd0c2dkNDZEUxVGpVNjI0YWRWVndTYVhGOEdOYXpy?=
 =?utf-8?B?VUpqcXdUbEZLVTNRRDRycjBkK3I0dXlMa1JhMGl1ME4yV1BTdGd3R2ZXMGh0?=
 =?utf-8?B?NWFlY0hXM1JueWsvS2x6MHNScWEvTFFudjlhay9RQ3pVeW84VC9UUkpWRzg3?=
 =?utf-8?B?bElXQ2FLVkEzbWRpb2E3L0UvTVRNc1MvZ2twMDFzNG1nc0FFbHRMbVlTb3NP?=
 =?utf-8?B?UCt4bHNwdUJBOUw4T2ppSHdWOVgzcTB1U0VNek5WeCtCbWxGUk5CNEZuRy9H?=
 =?utf-8?B?SXhodEV6OHVrcTJmaFpFQjlnODNUV2lSNDlhUWh2cUxnL2Y1L0hSSUVMaFVm?=
 =?utf-8?B?Sm5kZk9kbzVKL0IrcWhYdm41RHpKTW03bE9HcW8zU3VEcmZqVXpCSTlJVnlj?=
 =?utf-8?B?cEdvY1NlbEdqYjJmZGdsUTRRNDd0NU9ITVFISWF1enFDVmFXM0oyNUtDemcz?=
 =?utf-8?B?eUVKRTVOT29Ca1dVR0lOSDkwL3ROa1ZpTUVDWHdMLzk3TE16MmlNL09wYytv?=
 =?utf-8?B?S28wbzRpaURYM1pCSXpEZ3d1TWxXa0RHT0oxc09DOWt0OGQ0K0JFajRzbWRk?=
 =?utf-8?B?bUZCeDV3aEhxejBBYW1USDdVbkpKM3lrYUx5R2QwZ2VLOWx4NWhRTWJ4eW83?=
 =?utf-8?B?cGVVVUlPOUx6NzF2NVJpTVlTWXo2TXpIM3N3bjBFbjJTUTU1S2hKZHlzcWIv?=
 =?utf-8?Q?m+U8X0Q8B8iBmqe8zBlLu9XQyfaFqxfBxBFyO?=
X-Exchange-RoutingPolicyChecked:
	GavTnf6zrWCxvJqCut1pYkUZ7QKPbuqW7o+xOmxcMF4afZ9ooxAdgMYzqZO0hCaOGqH6fxHhpF/QsbD9GQFvIQZaebOjeTxu5du/ZsGTuzWvdWfcqd22lCqzjW942sUHOnlcUggTAW73gJJKwy5WdxXNvVQmnZwpiAt83fEJg10j+1sSRDx3iS5NY3TiEzfnGHdD2F1hCvCc8LcdcxMj9v57fhcayFCQzfNwqEbS3/PiacLMAlfqoh9OqlMiRT1MNS4QqyD8hQr7ZmoIai1TeUGDkkHuDDF/j25MlLq4+RU2nit2fAK/RtYhbJYdyNa8jmnUmZwes2hjBuGuFrr8AA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	35eX2G8qfGdQLSOzHiW94YB1mKROLUP4UU6YbQDXb3y86BBYhXXSQ9NrYg6+/udFu7SHbHN0QShu6txE9vpkAFRVqj7Tg8M/36qd3j+4c3MO4lne7V8CwF/L+ywJvGOtDsdsdLqLjYx33KSYsm8gwxwvqVttnQVg8YplUBM5FXolE5s6t4VWoJGV8EDk7JxjgFczPJBhFZo07H/q9N7ix3+abk2P2MB20WMcxU13DK3Bz8QlStzXc0iO1MVfunYw/i+LlsO9HEGCtdg200g/DXviF2pUH53DqnJqPEgh+uRUlUg+hABwdq4DfLduLigDzNUIEgQDDZ6pZwwi6J4/wtCz+Fl55KZKrvRg056pH8Okza6QiPAXQ47FCmMEf6iBQdv34kKOx2dKrXKblU3WQZ2qGsb4kD+4iLNrAi+JxD+GaanhslrEiF5hevSD15CfFlVNxOw2XqBWdLRDHLd8HzFbft20IriFd6Pu/M91Qh4so/T++kyv6JleeE/ZydE62vfFIh+4lIjIhVovzmn+BiSobgQpMZrVuUMNFHyhmQSVHHYHwU9/g7XFX1xUvdLjg+3+xHy3XtvvbKC/oNmem0k4x2HvfpDSeYhQ+NltiZE=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6bcef4e7-f845-4879-63f2-08df68256b7c
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jan 2027 16:36:43.7865
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dQu4ivBxkecLmxcztrb6baG1Bxv7zqnD94FC5OwvdldnKEYqhK2eUdfawH7pNpJUiDbKkp2yoFn4uaKH+ZvJC8B8rB1rebEenH5r+NYq7SDN7EM031i7lbyb+TB0GZsY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7713
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 adultscore=0 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0
 lowpriorityscore=0 mlxlogscore=999 bulkscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010065
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA2NiBTYWx0ZWRfXy7SLBexnD2p+
 Ksd3ERzKSgBDOjnuHF4skCuNA2GGwHq8vv9vv0FjhyjqxwD9uF/nWarTLFMmRCvys8BRpaTlI2x
 vF1NYG1lqYDCE7ZJ7vmVNTzYPmtN0qwhVV4CZcuhkWcP35TLGP4/
X-Proofpoint-GUID: k12VZxOAMYXinW8MnLhbzoBCd61a5DKY
X-Proofpoint-ORIG-GUID: k12VZxOAMYXinW8MnLhbzoBCd61a5DKY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA2NiBTYWx0ZWRfX9JM/MxKh+O6K
 Y9HIyz0fXOWcvB+Y0uoNRPe8wC3oW+S9MWcZBvr9wlEjk0axS3onXfVCxAczo8jpH36TzQwyori
 FmZ1uyGA4X5S3EJFhr+CAIi5/O38WarZtuv6T1Pl8aL2dtp+EvCpCwT9q4NZGuN9ijgN1IOLEhf
 XmNJ9o+83lKkDh5dd1jmfBy/s+phhWWROJ3Mw6MWMhCglOv8OIK0gnzgf2cmte3PlAHpFk8S+u6
 H5q0mJsylZGWTYPmbgH+2VfRcGvYx+jNg6ZLCtx3I+akTAm0UmddBEMBd1qsNEyLHZ7Puo9Xt1t
 4nG3XlAcr6qCr7PJJ7mJPd2/S+CeXGQ/Ez7u4KpABOFcHA+vBP29+gecENwFf5NhQZUzmLVSBE5
 3ry9ari0um/2m6M+6f34YrVKEt+5eV5SXNKfl/Qiahr2sQ0eShVGjBrotV1qiQ+2qMiOMrdYsd2
 65waPtqH14DD9+Py6Xw==
X-Authority-Analysis: v=2.4 cv=Dd2COftW c=1 sm=1 tr=0 ts=6b37d622 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=H-xxkNIak4JP9GZ8:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=GoEa3M9JfhUA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22 a=x0eKOSpe3m1H3M0S9YoZ:22
 a=VwQbUJbxAAAA:8 a=WZ7Tdw1ZaeV1NXry8NQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=WmVTiCyuxqgg3mnwYu6p:22 a=NWVoK91CQySWRX1oVYDe:22

Hi all,

On 31/12/26 10:42 pm, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 (1) · Medium: 0 (1) · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The fix closes the 'slave receives before slave_register()
>    publishes it' window only for a standby.

This is not really intorduced by this, but I think it would be good to 
include the fix for this as well in v2.

> - [Low] The commit message explains the mechanism (rx handler installed
>    before standby_dev is published) but not which real event triggers it…
> 
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but
>    net_failover_handle_frame() rejects standby frames whenever…
> - [Medium] This problem wasn't introduced by this patch, but the slave
>    register, unregister and link-change paths update the failover…

^^ these both need separate patches, will get to them after fixing the 
current patch.


thanks,
Harshit
> 
> --
> 
> net: net_failover: accept only the primary while it is present
> 
> This commit changes net_failover_handle_frame() so that, while a primary is
> attached, only packets received on that primary are passed to the failover
> master. It is meant to cover a standby that receives packets while
> slave_register() is opening it, before standby_dev has been published.
> 
>> The failover receive handler is installed before slave_register() opens
>> a running master's standby. A packet received during that open can
>> arrive before standby_dev is published. With a primary already attached,
>> the old comparison misses the standby and passes its packet to the
>> master.
> 
> [Severity: Low]
> This isn't a bug, but could the commit message say which event triggers this
> and what a user would see?
> 
> The obvious reading is a standby being registered from virtnet_probe(), but
> that path doesn't seem able to deliver frames in this window. The standby is
> opened and published from the NETDEV_REGISTER notifier, before the device is
> made ready:
> 
> drivers/net/virtio_net.c:virtnet_probe() {
>      ...
> 	rtnl_lock();
> 
> 	err = register_netdevice(dev);
>      ...
> 	virtio_device_ready(vdev);
>      ...
> }
> 
> The path that does appear to reach it is a live virtio_net standby being
> re-registered when it moves between network namespaces, or is moved back by
> netns teardown, while a primary is attached and the master is running:
> 
> __dev_change_net_namespace()
>    call_netdevice_notifiers(NETDEV_REGISTER, dev)
>      failover_slave_register()
>        net_failover_slave_register()
>          netif_open()
> 
> If that is the intended trigger, could the message name it? Could it also
> describe the impact, for example duplicate broadcast or multicast frames
> reaching the master for a short time?
> 
>> diff --git a/drivers/net/net_failover.c b/drivers/net/net_failover.c
>> index c4d39f8b88025..7ade04a9f9163 100644
>> --- a/drivers/net/net_failover.c
>> +++ b/drivers/net/net_failover.c
>> @@ -360,12 +360,12 @@ static rx_handler_result_t net_failover_handle_frame(struct sk_buff **pskb)
>>   	struct sk_buff *skb = *pskb;
>>   	struct net_device *dev = rcu_dereference(skb->dev->rx_handler_data);
>>   	struct net_failover_info *nfo_info = netdev_priv(dev);
>> -	struct net_device *primary_dev, *standby_dev;
>> +	struct net_device *primary_dev;
>>   
>>   	primary_dev = rcu_dereference(nfo_info->primary_dev);
>> -	standby_dev = rcu_dereference(nfo_info->standby_dev);
>>   
>> -	if (primary_dev && skb->dev == standby_dev)
>> +	/* A standby can receive before slave_register() publishes it. */
>> +	if (primary_dev && skb->dev != primary_dev)
>>   		return RX_HANDLER_EXACT;
> 
> [Severity: High]
> Does the same window remain open when the slave being registered is the
> primary?
> 
> failover_slave_register() installs the rx handler before calling
> fops->slave_register() for both slave types. If a VF is hot-added to a
> running master that already has an active standby, the VF is opened well
> before primary_dev is published:
> 
> drivers/net/net_failover.c:net_failover_slave_register() {
>      ...
> 	if (netif_running(failover_dev)) {
> 		err = netif_open(slave_dev, NULL);
>      ...
> 	err = vlan_vids_add_by_dev(slave_dev, failover_dev);
> 	if (err) {
>      ...
> 		goto err_vlan_add;
> 	}
>      ...
> 		rcu_assign_pointer(nfo_info->primary_dev, slave_dev);
>      ...
> }
> 
> Between netif_open() and rcu_assign_pointer(), net_failover_handle_frame()
> sees a NULL primary_dev, so the new check is skipped for every slave.
> 
> Can a broadcast or multicast frame that arrives on both the new VF and the
> standby then be delivered to the master twice?
> 
> If vlan_vids_add_by_dev() fails, the master may also have received frames
> from a device that never became its slave.
> 
> Would it work to compare skb->dev with the published active slave, meaning
> primary_dev if set and standby_dev otherwise? That would cover both cases,
> but it needs the standby_dev read that this patch removes.
> 
> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch, but can
> the master lose receive when the primary is registered and not usable?
> 
> This check in net_failover_handle_frame() only looks at whether primary_dev
> is set. The transmit side also checks that the primary is running and has
> carrier, and falls back to the standby otherwise:
> 
> drivers/net/net_failover.c:net_failover_start_xmit() {
>      ...
> 	xmit_dev = rcu_dereference_bh(nfo_info->primary_dev);
> 	if (!xmit_dev || !net_failover_xmit_ready(xmit_dev)) {
> 		xmit_dev = rcu_dereference_bh(nfo_info->standby_dev);
>      ...
> }
> 
> net_failover_slave_link_change() keeps the master's carrier on if the standby
> is ready, and net_failover_lower_state_changed() reports rx_enabled as true
> for a running standby when the primary is registered but not running:
> 
> 	info.rx_enabled = info.tx_enabled;
> 
> After "ip link set <vf> down" with the standby link up, the master would keep
> carrier and transmit through the standby. Frames arriving on the standby
> would get RX_HANDLER_EXACT and never reach the master's protocol stack.
> 
> The same state can come from net_failover_slave_register(), which tolerates
> -EBUSY from netif_open() and still publishes primary_dev.
> 
> Should the receive check use the same readiness test as the transmit path?
> 
>>   
>>   	skb->dev = dev;
> 
> [Severity: Medium]
> This isn't a bug introduced by this patch, but are the master's accumulated
> statistics lost when a slave is unregistered?
> 
> net_failover_slave_unregister() passes the accumulator itself as the output
> buffer, and net_failover_slave_link_change() does the same when no slave is
> usable:
> 
> 	dev_get_stats(failover_dev, &nfo_info->failover_stats);
> 
> dev_get_stats() clears that buffer before calling the driver:
> 
> net/core/dev.c:dev_get_stats() {
>      ...
> 	if (ops->ndo_get_stats64) {
> 		memset(storage, 0, sizeof(*storage));
> 		ops->ndo_get_stats64(dev, storage);
>      ...
> }
> 
> net_failover_get_stats() then copies the zeroed failover_stats onto itself
> and adds only the deltas since the last read:
> 
> 	spin_lock(&nfo_info->stats_lock);
> 	memcpy(stats, &nfo_info->failover_stats, sizeof(*stats));
> 
> The memset() also runs outside stats_lock, so can a concurrent reader see
> zeroed or partial totals?
> 
> There is a related ordering question in net_failover_slave_register(), which
> publishes the slave before writing its baseline, also without stats_lock:
> 
> 		rcu_assign_pointer(nfo_info->primary_dev, slave_dev);
> 		primary_dev = slave_dev;
> 		dev_get_stats(primary_dev, &nfo_info->primary_stats);
> 
> The standby branch has the same ordering. Could a concurrent
> net_failover_get_stats() fold the slave's counters against a zero or stale
> baseline and store an inflated total?
> 

pw-bot: cr

