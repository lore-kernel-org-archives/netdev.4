Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.254.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796148548;
	b=xySZWhnN0LXkxhXCNxopDeFTHCgcgZQgBgY8kF+1z4s5iSBcN4ozOpmnVdeWbiNbNqXE
	 OA2Z/z/7YA71ME4dowd8tEc2+EWwayHbJ4xaL2tBgpJllZKi+kY9wWiG5TvFV2qWXMZzG
	 dVFeDpmt55UUUVTBsaXZDF/kXAkQKGXFYbF6gwMRwm6fM7k54rxqgMRz/GcUCLAmUCzz7
	 tG0HnaEuaHS7GV5b5O2XWVvJvNS9PgPD0vLVK/3CEw7HfXS/1M6w2+D1aO01HbahH394T
	 C7GF5r2kAEtn1PMS1HPu9yUhPobndKDzn9lx/Jwtxxk4cyVtBQUYZg1ORnf8PUq/MlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148548;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Reason;
	bh=7Gz8kBIegpUYYYYhiNSsarijqiAfPqy28c0RPc5sgKs=;
	b=hycLsUfC16BEVx5YLxEVI8621vvlKZuH0rt87KRLqJp0YjTrqlXRSExD4E/G/BRygW6O
	 VGcJVOdtugQ67yUMFrg9VVkw9e1BINbMlT3O0C/2HJI0OSLCmpifAsYnKoFnM4FYzhp+8
	 /yce7Odc/3SBizpB5h5ZQy4cPmkW7DJm2CiixqT8iyzgILi1cwk3zV3W5W5C8JES2EhAw
	 Bx5lTYguRTSD+U6CYiUqr48AB8u2oOJqyzX9mAWJdQK5MEnfHCS8qmFSoXlujCaPzv8y+
	 qXcYYxyzQDpCd+PbQZmsGMQC1xKCW/lxtL86/X6OfhcceWxl3YnMavoobmsI/Gq2gfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mbzuai.ac.ae;
	spf=pass smtp.mailfrom=mbzuai.ac.ae;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=QZ2hjDn1;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=RDHY6naC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.254.51
Received: from mx18-00a35602.pphosted.com (mx18-00a35602.pphosted.com [66.159.254.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25AC3606A68C
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 18:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25AC3606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=QZ2hjDn1;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=RDHY6naC
Received: from pps.filterd (m0510868.ppops.net [127.0.0.1])
	by mx18-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D9YQT3813236;
	Tue, 1 Dec 2026 22:07:53 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	sel1; bh=7Gz8kBIegpUYYYYhiNSsarijqiAfPqy28c0RPc5sgKs=; b=QZ2hjDn
	1PKMC2doJK5Zx4Wt0+DxFPucUf/A/OUVYlty4twtFGRkiEqLDLP7fKBq5Svn1Lyf
	jJtJ2xhTHX0ImF2ZqPU0MDntoMfZnNXaFQ+/rAZVfdraK2xuRTJtw2gTQASm59oz
	T92fFGIz0h1ZpOYdhQbSeUQh3eFZlZnTyUTs2/cjK4iIu9UVNF4RNkk7vbRJXHgd
	B/FRGoOzbhByjNRz+v2OMzZy+kGSALfkBvql9Ug/VPhkbqvTSZ8B91KXb1sxIQeF
	84mICGyftSfE9umAR00J4AfGlvWQac395OEj0U/kdh40DvAa8oaqvT26FzvW2Ejl
	0onAqNBZKFED5/w==
Received: from au1p273cu002.outbound.protection.outlook.com (mail-uaecentralazon11020072.outbound.protection.outlook.com [52.101.159.72])
	by mx18-00a35602.pphosted.com (PPS) with ESMTPS id 4j85p6239m-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 22:07:53 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pwPmThdqs7nuI72z49m5uyluFJYbSDPi+HuMf2TbQ5WpxKXv5h1haJSSxDtVVNKqsFiIhjD31FKvkyGBThll7lFQX6q3Gf3ZaxELEsm89TOUKaWz9G3/9DsAoZ16AQ4dDoIsvfVXRpIBb2OfEHKqdceK9GUFE9eHKDOsGeuYPV7Hk9EUGNFDuA+XyTY2s5j0Efnd1+EKr2u6PZJwcchZIKi7j3R07IwpvcafogfnZAm68MjN0FRceNcDlePdgRdwqB/ggrDL5VchvUjPF8+2s67y5piPgswtFoJSHbg5QUkDddrc9KxiT02Zf7rdeNHrVwoRhkTmm4yAvoiyT9NCwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7Gz8kBIegpUYYYYhiNSsarijqiAfPqy28c0RPc5sgKs=;
 b=kf0zSml/eRNTIA3nLTGmiItPI0XgyOknPyF0z4x7TuqFWAjiqpUCOTg1efQDgKv7yjg3tSWg7ZAXciPfZB9x00+ZKuohvsjnF810EBKessIQWSzH9T2W1Q8iW+cDZNf0wh7wWUsqtOSXe/5Bina409NBLB+wVapaLJgrezGtFQyFMwc63tz8ZUvnmpPaNCwvxU7VJernl2tK3H+1zeV9hrcWFu090qFZUfGEglpEuz6DpQzR518nQm75xVYmqZ2q4GxVBKNcOSPRgYOSL9v44gOG7ET68o6BFAj9RCcY7eWSlnsgWq4NOCStfZKUzAGR3OUiXM/SWu7PiiHHywhU8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7Gz8kBIegpUYYYYhiNSsarijqiAfPqy28c0RPc5sgKs=;
 b=RDHY6naClHmTbLBcFvJLte9FEviEhlEWJQYU/zCu+M4Q8UOk0zuavHZxwnhXRL8kyoAmPm71wpdiyLH4SDJ3V/ioiUDDKBVbzHrX7+SXxvD6PTfwV1TVLCBfp9PrhUus3cmTsn6gpvKQ5VCemMm7VlXp/fdENW8St1MNa2ZhKyQ=
Received: from DX3P273MB1075.AREP273.PROD.OUTLOOK.COM (2603:1086:300:3f::7) by
 DX6P273MB2688.AREP273.PROD.OUTLOOK.COM (2603:1086:300:cf::21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.13; Tue, 1 Dec 2026 18:07:49 +0000
Received: from DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
 ([fe80::dd9b:1899:a139:711]) by DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
 ([fe80::dd9b:1899:a139:711%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 18:07:49 +0000
From: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>
To: "pstanner@redhat.com" <pstanner@redhat.com>
CC: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>,
        Bjorn Helgaas
	<helgaas@kernel.org>,
        Chandrashekar Devegowda
	<chandrashekar.devegowda@intel.com>,
        Liu Haijun <haijun.liu@mediatek.com>,
        Ricardo Martinez <ricardo.martinez@linux.intel.com>,
        Loic Poulain
	<loic.poulain@oss.qualcomm.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn
	<andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni
	<pabeni@redhat.com>,
        =?iso-8859-2?Q?Krzysztof_Wilczy=F1ski?=
	<kwilczynski@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: Re: [PATCH net] net: wwan: t7xx: Do not call pcim_enable_device() on
 every reinit
Thread-Topic: [PATCH net] net: wwan: t7xx: Do not call pcim_enable_device() on
 every reinit
Thread-Index: AQHdgR4YYQkdnamIGk2Dvq/U6FW1hLdHTEuAgACi4YCAAIxLgA==
Date: Tue, 1 Dec 2026 18:07:49 +0000
Message-ID: <A8FC36E9-855E-4512-83EC-2740BB95CF37@mbzuai.ac.ae>
References: <20261201000233.GA399004@bhelgaas>
 <97494bf10c949bc3a6845f79aef02ca52afe945f.camel@redhat.com>
In-Reply-To: <97494bf10c949bc3a6845f79aef02ca52afe945f.camel@redhat.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mbzuai.ac.ae;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DX3P273MB1075:EE_|DX6P273MB2688:EE_
x-ms-office365-filtering-correlation-id: 9f896ca9-a02b-4f44-d13a-08df4fd602d8
x-ld-processed: c93272d3-1b07-4b3d-a3b6-19b34a973915,ExtFwd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|786006|366016|1800799024|10070799003|23010399003|7416014|376014|38070700021|10067099003|56012099006|261026140227099003|261021123027099003|261026135527099003|261026130827099003|261021130227099003|261022075727099003|261022113327099003|261021135927099003|261102123227099003|261022115727099003|261021133027099003|261021121427099003|261022105027099003|261028144727099003|261026121527099003|261009223027099003|18002099003|22082099003|5023799004|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info:
 rCBj8humj/GsvpBm+ek9Y/1BzV7b2k072qBWAp5DCe9Neo4q3yiO+x6VCE4APMc9fIkOv2+hfkVXu/w0p4SI0nAtVGSEKwt29q1AIYzV916gRqc4w/rsQ7zUfW70XXaJJVhBCTuKIZzVpbApLRXyVKWpK8ySHWmNYSd3TbVly9rsLUE2reeOc7+Q9p/y/tS22FXWcFvJt99nxjEWBFthN4Jlawj0TaUoU38i5pKJVduK1pPMAgRcg5cZCZb5dk7JbW7MySDFRfwHxpZKXrrBWu6QrPp1/3DRJMZCUOd4RsL2Fk2rC87WibILjjd5a6Of8p3v/m1Gs4tXV89Sgmr7RiwlR42Gcfc2S6faEP35grwh42dy0kke494GZTVT/UZS9krh0aG9cyoOcE59NWRYvsDaK8FwOx6/7fkxN714YJIU5PAHuxDJpwEKnN9F5CiroN4/PJBDbqWPLk7D7wq2mvvBElBRYXVRha81fYDN812DPAKKY93NIHWHrXomGxKIt8n/ciaJmjWWjXR4DseP7shsXOw10mRrzqnPgA8P/kXGxUv+x4XjpscsLtNx2606C3qPfwmn8d8910DlJ1ur4I7PdA458GZbER63eDnssQdxIpZGt97LCG8VOWldH6VLMyS41eArQsmwgRCoGPVGT8ufTdXvWZcSV7T6cnWNt3M=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DX3P273MB1075.AREP273.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(786006)(366016)(1800799024)(10070799003)(23010399003)(7416014)(376014)(38070700021)(10067099003)(56012099006)(261026140227099003)(261021123027099003)(261026135527099003)(261026130827099003)(261021130227099003)(261022075727099003)(261022113327099003)(261021135927099003)(261102123227099003)(261022115727099003)(261021133027099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026121527099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-2?Q?p9UKjOf0Yk5C81FLJGFnLXsNCwDeFMMzFNtEzg8c39Qn58uQJTXbTwJWHp?=
 =?iso-8859-2?Q?zKofRrVsiEw08g0f8d7VI7luWaFCx9/5kqUH8Ch73P8Int/WmN/ZTIBgxD?=
 =?iso-8859-2?Q?IRf4TJZxqJgm7J2tkpE0mWG7eOET2+acnnrO8RqnWvuHXkyd9HWO0CtWOt?=
 =?iso-8859-2?Q?ENMLPuUNM8LKudR1tj0wb5Ia5X8HTwUd23dsESWgkRglQDqjlI23CF1p2g?=
 =?iso-8859-2?Q?HP1PbqTCu/gijB0V97NIZwx8oW2LvWMgM1kW8SOVgjB83a2ONkJm5wXW1/?=
 =?iso-8859-2?Q?SHGLS7nWR3liZGsUNusjOVZdCRcxXuuO2tDitWONZ8nr5u5/3M1WcoofBm?=
 =?iso-8859-2?Q?aMWc1AWSOtxCcI2yqJfItIxWK7XANPIqDDd95XuUuT3jd/oiupY3mblW98?=
 =?iso-8859-2?Q?cAsBlG/2ZH95B77l0koTzgqL8QNwiuCnyiW5C9kDe7EKcU1AD6tQkh6PNK?=
 =?iso-8859-2?Q?+knoWVSmpASAnfVQFZRQ5rmofIy30yToz9zKvy4u/6tYj2lQcceVijkAJB?=
 =?iso-8859-2?Q?3nsBKsvU1oOjOs6KqVdii732QK2lVKBGWuT3er2xLMy7bG/XZomR8WFYFv?=
 =?iso-8859-2?Q?/wkIPZXyFr2MJODfp49q8CrToaku5h/gF5Obw50qoop2o0B0+n/oKCMnkQ?=
 =?iso-8859-2?Q?qXxfbsTxbWopgfj18IJ/+Z8hbrdim3DW0WtMPKwoXKqRkLH6qbIrmjH/6p?=
 =?iso-8859-2?Q?+Ph4OeiCrBGlgfmttORraxFpezpkja+LF9UuJ3TwEVm0z8T5u5O23CAgh8?=
 =?iso-8859-2?Q?VHAvVP2W0isakS7NEEYypnGQCG2+o7AqF/Wr/go9wvepmhKeSo5akrDEaH?=
 =?iso-8859-2?Q?LLYcKUBOhb1Ihr3GaajC7nD7FPGk7C9k9RjwUU3reh/HPqKBQza5S9zZgg?=
 =?iso-8859-2?Q?KaEGGSjUXzzMzTkrF4Q1YKd1sVnr+j+bVGWVxLy7Sf9FbmCrFy7qN+bPFY?=
 =?iso-8859-2?Q?XTPSGMlG0oZiqLIQSlBlxk5JcwKtVGHYZuRbji9ZDFsWjNLHXRNlB6EhVm?=
 =?iso-8859-2?Q?fGQeRN2prG1sEEz4h8oZ00zeVesrKD9Rzz5ehDjHPT1iIN7CrOAfX0mL7m?=
 =?iso-8859-2?Q?4TEamxq8lHNqyDMzU1AmEUddfPnBxHDK8YNFccquSA7JrcBnZQ+vh4779/?=
 =?iso-8859-2?Q?6qdS2eqoh/eA5GfaeDUFK/IC3tTA9Hfbr/am7mkS7SmxNsoPrbh3gKsecS?=
 =?iso-8859-2?Q?WUNWQXZkJUHMyk5FUqgTvdVQV2h1AXCnKYQj37mRoCKtQ7ay1Ba5sQ578G?=
 =?iso-8859-2?Q?tRG89jlBM89KS/DECgj7krXCLTobKsQNPybDKkxoGkpRH+67l3ih5pveqm?=
 =?iso-8859-2?Q?QhGP3+EjqcvUmWSVD7CCAAh1deAoCibGMYSuRA9MoYrtbnCKPhu4EhyXP4?=
 =?iso-8859-2?Q?fCWb1woMi5kT9aJSaSh0yiriBq3suOKoUCrU383BpWdXk4XFfpV2YUpBtH?=
 =?iso-8859-2?Q?V8XLEmZP16bOTuYbOv2Qtjq9aW1q+falxtGM0MfJi+285hDhUtBpR5s9ya?=
 =?iso-8859-2?Q?BHXUFn3ErP5gaNWa33gMp2wc++pOymuZl6z893ge0eGogbCpsRqZbmHLq2?=
 =?iso-8859-2?Q?ZtXH8gNGMHApa6oTW8M0+91A2RBPIga/6z8PKKLzoH3BJ7sIcBa5oHK2Gt?=
 =?iso-8859-2?Q?Zee3B4t8zMiovGZ77czHbMHNNjKgbKEUKPhJVkPi6FoIRKAaGR9KfWMoKv?=
 =?iso-8859-2?Q?UuysEgrnC29A6ZkkezT8UbwosLhcIeow0cL8J8FPnB9gAhBCi0RqGs+ZfR?=
 =?iso-8859-2?Q?m01YwjQTW2XmtRFfT97rcZsv83ckOHq2Qb1p5+bRDIONCffoDwB9SdBS8j?=
 =?iso-8859-2?Q?kD1kgBzUg2MaY/fdEiQ7AavOqpVpcjsMxAhJvVfsqDgcx4GmzBT2Rp7ADI?=
 =?iso-8859-2?Q?9+?=
x-ms-exchange-antispam-messagedata-1: QPhC4lDeV6BZslB3AQ7R6NWfIHcOfTPsp9Q=
Content-Type: text/plain; charset="iso-8859-2"
Content-ID: <E7CD95236673B04995B23E220DC9B171@AREP273.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	ABqw4n2zm8aVkPt2XsClyZIMV2SDSipmVPrrfgd3G3XL2X3g47Xug5dvQDX4Gnn2YTGUnv8YGUybaSpTJUlA0HzI5URvDxLmMGY3RCX0I1A0KUxjlnUgVucqbikIHVNbuFj+C+YgXR8A2Sw6Hm+5OfovRd7YrNLqDJMEAZcMsIx2aYKVR0YOxek8bAbx8HVFz9E1T9SDrBo3fiSGBc88xOJhLE9aNhw4FuZMWt4gcz30B1BWJ9exkQ8x2/pg/xTLKcwVXmvceh3FBcLh/Gb3P/A9jr6G1S7n+gII1GeYJmndC9GsSsD3ahFBb9d2rgwZ/PuBnIO+IOrl+mhuCpaJFw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	W5Mb+JwwS1SnsKK2m1Vsg5FVKw+bEqOJGQAUqBskdHH9hMRDcfuAf7a/W3d7JXCkaJPac53xj2fXw+qZ5E+vot1unilpWbowXbNvgSv6j7KGUaUpZ+wSrejnYYmtZUH11j4Oxm3lsvoRNlUokKubXYCo8zTcU/r266aoiql407lIAeZvU7UOfC2KGn5poTbZtXuia420FDNDiPegnqQVjpAB/gUXHrABZ8I5OnrC0hu//AVdplrLmhBEdVjEye4m7O4pgsctvf7xGIno/7vS1b3VXT4fBMMKr34fVRy4cCV1+qlsCXAvsTTze5yJ71zX2MBT95oM5WEt96a7vyV6tthq7PtkwuxsbsPgF9f0x1IPLRpiyKCcQS/r6bJpbRXCybjdPPxv7+4qrZzDnLqJWyr/5y5BA9wYR+iA1sfoFKiLuPq8abOrQzHQhuOWMrDA9++1RAgLpqifGR9BVcD0/S8ZgdNeZdiJdC0bZ9A3amU3+LvCHmjVEs0IBiQy1pTb0PnDJZI1EP2rnXB289r2U0JbJTp3hNPjU3k6IdkMIIeGgktbiUi/qp1Eko6IzeFaEebbvED6KNthMCUq6o+KQuevNrlSxrsbq4yjaLIo3QenI6pSftStfOOqrokPsQcv
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f896ca9-a02b-4f44-d13a-08df4fd602d8
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 18:07:49.9063
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: s81LOfLU2xZOpqpNmDv0wLokDr6Atmnc1mJylG4rBzdHOIha5PkfVYKBcwGTG+VQrD+Krw7SMworFls/zaYMwxTIBd7NSWFP6m6RBxdktJ0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DX6P273MB2688
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MiBTYWx0ZWRfXxG38jzL5E34E
 ui66AdJZ0HpBURAkfXwG/J/K6UpvhP4p1ZuIWMD73eGFvUg7jerlFmaPgkLbOohTTw38GVx8NlH
 4AeOxSafMKXn3x6wQ9KjDGKA+oHMUgs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MiBTYWx0ZWRfX/9GIlCBMAc0G
 ikaPMys8MpEQESU+O//6hJPR5j91uKx5VQJsyWXVLczPtYll3ZLgvnFTFCz88OimLri0uoLTi7Y
 mrFUk3EUT9OwUt2XNvfdxYg98NbOjXa8ZdIGLqYltgHqPspWyLrr3QWtd1c852oF7Nuk1Ra5LM9
 upOy874vNwiqQExjv4bPSudRUkCtCYaf6NhYtHY5utMQVs9TtX6xCvgdnoFaXGZqbH9DuOrRBza
 EIUzqhpwcT3nI17vGT9YspmCGdMSHt6b1mMSZMj7WM3vRfC/yMWGTFdwYJPNXmUUwznlOWxVLkk
 h3rQgFHLqB7HTbrr8MsDJV91MAKUm+GghCW3zq71wzzAklM6f9gwVq9A1uOuK82RqAiEEqVoGsd
 KTNkFnwyi6BZ2xZ8ui3Hs0ElHParSJZNE88rfRE4aLUOS/ENoZ0okTVKINl2A2U0O+/U4flQDHh
 8TSL5SFKPhXiHupYqqQ==
X-Proofpoint-ORIG-GUID: zWtb9siXA59-d9_OjIyz7buzqzu12dF0
X-Authority-Analysis: v=2.4 cv=c/c+0h9l c=1 sm=1 tr=0 ts=6b0f0cf9 cx=c_pps
 a=DwYu+gVqsAtUHdupJEJBxg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=RIRynDGJLK7qXg19:21 a=xqWC_Br6kY4A:10
 a=-CRmgG0JhlAA:10 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=QdMwLR48cosC4d8wL4pC:22 a=G-a_EjH2cWVWi2pVNK97:22
 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8 a=lEHUGjiq5YVxLjZoEq4A:9 a=jiObf9B0YAUA:10
X-Proofpoint-GUID: zWtb9siXA59-d9_OjIyz7buzqzu12dF0
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11983
 signatures=596817
X-Proofpoint-Spam-Reason: orgsafe

Thanks!!
I will keep the t7xx and lsdc fixes as they are.=20
dwmac-intel and pata_macio also call pcim_enable_device() again
on resume;=20

I can send fixes for those two in the same way. libata is
already covered by Weidong Wang's patch.

Thanks,
Arina

> On 1 Dec 2026, at 13:45, pstanner@redhat.com wrote:
>=20
> Notice: This email originated from outside MBZUAI.
> Please exercise caution before clicking links, opening attachments, or sh=
aring sensitive information.
> On Mon, 2026-11-30 at 18:02 -0600, Bjorn Helgaas wrote:
> > On Tue, Dec 01, 2026 at 02:56:31AM +0400, Arina Kharlamova wrote:
> > > t7xx_pcie_reinit() runs on resume from L2 or L3 and on every reprobe
> > > after a modem reset. It calls pcim_enable_device(), which did nothing
> > > for an already enabled managed device until commit 77f79ac8de0f
> > > ("PCI: Remove struct pci_devres.enabled status bit"). Since then each
> > > call raises the enable count. Since commit f748a07a0b64 ("PCI: Remove
> > > legacy pcim_release()") each call also registers a new
> > > pcim_disable_device() devres action, and the actions pile up until th=
e
> > > device is unbound.
> > >=20
> > > The device is enabled once in t7xx_pci_probe() and the driver never
> > > disables it, so drop the call from the reinit path.
> >=20
> > This and the loongson/lsdc issue
> > (https://urldefense.com/v3/__https://lore.kernel.org/all/20261201-s2p-d=
60-v1-1-d88cf22132ab@mbzuai.ac.ae__;!!J2_iJ0WgAoU!YersOOHbbYGwemqzH_ZDEIxdt=
2Dq9Z8Dpb6PNGQBOe2we4ZBmrvyqu2Ezjrz6pdHbQhLcANRMWpw4VLT5sGSAhR-LNc$)
> > seem like basically the same issue, so I wonder if the pcim API could
> > be improved to avoid it.  It seems a bit subtle and like something
> > driver authors are likely to trip over.
>=20
> I don't think that the APIs behavior should be guarded with more checks
> (like "already enabled" checks). In the past, first the managed API was
> added, and then (for unknown reasons) counter APIs were added to revoke
> the managed actions. Look at pcim_pin_device(). IMO that makes the API
> more convoluted, inconsistent and even harder to understand.
>=20
> But it's true that drivers often don't seem to understand what a
> managed interface is, proven by the fact that many of them also called
> pcim_disable_device() in their remove(), which leads the entire design
> ad absurdum.
>=20
>=20
> I think what we can is to document more explicitly what functions you
> could use when and for what purpose. Especially, we should deprecate
> pcim_disable_device(), pcim_iounmap() et al.
>=20
> I can send a patch for that.
>=20
>=20
> P.
>=20
>=20
>=20

