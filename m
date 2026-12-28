Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798423189;
	b=zwzlfMUSML2mh5xYtS9O//2Y0ugJK9+ul+EoenaZfy8cI0j/6bebMHrpZmjzs31QZRXz
	 n+7MoCoKh+M22rri9dKat7j/NpxH2PfMziJp9gKJoU6C0qXKfA5X0G0GSWcWh5b/celkf
	 +aKIc0iJm0qjovyTqAIT2MNslyZyk7ivhxTUmh/d2tXir8olLnXMT81+2UAjLtcBOdjcQ
	 GgCPU9bnQeKNp5gy8CgVauEV0ajNfNfwAVMaHaMDD5WcvvF8YdEC36RCp1rMswmdAjhqW
	 mNAb4WWRPlJKydwrwpVAb7TljuSSHrbia0dZ4PvF29pTfNR8xGg2FvCgQEPQXl1A0uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798423189;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=yLDXBC7AW+02EzTpU0j/WTMkn8YcMt7+bs+fW+QfyU0=;
	b=fwcw8yKafb/xLtsNIMl8nXKGzaiVAacGLX2fdkwZ/TvRQBlOtMueP/U1MobKjUQR89mf
	 TonN+Y9p2TnATA5Ka6MQH4rvC8pz/uCh+f7JHXrMdVuIEDLVOQ/pP+blN6rKSX5FYY/BU
	 G3IWVg/m7OMtg+RgbcLyvxCMLrF5kjBXyHJfnVbKXkWOqs8YvhjRndJKHYvPSQ5ho6aWr
	 k2pIEz/CgxI9szuPiNH+afTDeANowp3ZZ+qVD82YGFcQIyijB6GkiVozj6X78oAzl7ktd
	 P79a3Y8aoIMKXHv6iN2seHYPV5A3gwpv3i1Fz69jhbyKrAIcIMljM6QaHRL7507p17Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=XfCYGtJY;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5A1606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 01:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A5A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=XfCYGtJY
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=yLDXBC7AW+02EzTpU0j/WTMkn8YcMt7+bs+fW+QfyU0=;
	b=XfCYGtJYKh8LKFCXZcKI+wX0CnE2Mawu3Ix2M9fXiR7UiBn1sw2MDGe9o2j4DGVRjjGmBhhc9
	0TNK0MR7PkKUYOVSrYf7rDOp+TUe4lKBiBxpN4a51IFmD54kJvLleH2E+w1593edL3csKWT+X6e
	854QCdnRQwkbZ3jKma/f5bo=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jyKH51KmrzLlSL
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 09:57:53 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id 4477540561
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 09:59:39 +0800 (CST)
Received: from [10.174.176.236] (10.174.176.236) by
 kwepemk100014.china.huawei.com (7.202.194.62) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 28 Dec 2026 09:59:38 +0800
Message-ID: <44dd8adf-faa4-4720-821c-112f299bb314@huawei.com>
Date: Mon, 28 Dec 2026 09:59:38 +0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 0/6] tunnels: apply encap after changelink
 validation
To: <netdev@vger.kernel.org>
References: <20261222021017.2722096-1-yuehaibing@huawei.com>
 <20261226155700.GC3580215@shredder>
Content-Language: en-US
From: Yue Haibing <yuehaibing@huawei.com>
In-Reply-To: <20261226155700.GC3580215@shredder>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk100014.china.huawei.com (7.202.194.62)

On 2026/12/26 23:57, Ido Schimmel wrote:
> On Tue, Dec 22, 2026 at 10:10:11AM +0800, Yue Haibing wrote:
> 
> [...]
> 
>> The issue was found during code review of the IPv6 encap setup path
>> while comparing it with the IPv4 implementation; It is not theoretical:
>> on an unpatched kernel a failed changelink returns -EINVAL but
>> ip6_tnl_encap_setup() has already cleared the live tunnel's encapsulation,
>> and FOU-encapsulated traffic is then 100% dropped in a VM test.  There is
>> no WARN, oops or stack trace; the state corruption is silent.  With these
>> patches the same request still fails with -EINVAL, but the encapsulation
>> is left unchanged.
> 
> These are all day-one bugs, not regressions / security issues. Please
> send v3 to net-next when it reopens and remove the Fixes tags:
> 
> https://netdev.bots.linux.dev/net-next.html
> 
>> Tested with the new selftest on a kernel with FOU and the tunnel drivers
>> enabled.
> 
> There is no need for the selftest. The risk for regressions is low and
> these are not scenarios that actual users use. Please drop it from v3.
> 
> 

Thanks for your review.

Agreed. I will send v3 to net-next once it reopens, without Fixes tags and
the selftest. I'll keep the series to the minimal encapsulation state fix
and adjust the commit messages accordingly.
