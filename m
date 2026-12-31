Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722096;
	b=vZ4vDEZClHtUP8PvRqE6maBa69n/hZy9r3PXxKfDrNC0B4I7vhP1gHCAoQTt7+fISQxJ
	 6Txb9Gn8LMqBSqw7oOoCQjfbpkuWz47OemxtlU3seboTCpfVQETS+aVh8dE9qlRz51MnX
	 AqwFER31E25ZkCk0ySqTNhVabu3CQvL8z+RbI7eUSQ41MGJ59/hlAJg9XFFau3FrQtgG2
	 gzVmj6Vu8vDYj8+aHeqQDVHoAEyqVaapW1LbTlWP1nqoCWzwDRl1ThITz73DosUb0ABBd
	 Ugonm5+8yuwFee+lNdC3FFoF47EvWJEFAsG0RQmCoIiYRF17OmubiLIcdNPKBdRnItg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722096;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=2mib80lPg0oL89RXY9f6TR6kVoiQLpns6CC/ZRobwrI=;
	b=25MCJBCQtfyOgw2nhE/mkZOq2JtCssCKie8Qd2uR7hTJpAqhFtmMZfZWLMKrE54a4YpU
	 yojMYdelD1+A1ch5eQsRcVHdgW+l4bYvchHKMNLwlROZLUGG18TmY9VfHnZlOlSoMgJJ6
	 wskxxzhMdp42QVDcog8f8EWd4fZqMRGO/7VUycGSxMWDkzrq4UhkoZDMAipD+AyEG1yDP
	 aenMoeZxJrknI2gp2U+XNnCZjS3NVgte1QjlNHUkgk/qUkoUTyL7fNnFcg4jXuWCjv1lT
	 zCYbJq7j+MBLAadat9L/9AR/XtL/4DJvbJKVQ/KJ0yzi1C0pzRvaidyDM3ZW3MiY7ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="3E/c7sLR";
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1177D606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 13:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1177D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=3E/c7sLR
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=2mib80lPg0oL89RXY9f6TR6kVoiQLpns6CC/ZRobwrI=;
	b=3E/c7sLRTvgaERTx0o2YhSncqgidC0WTV0HO9gtQNN27tLOHyDUfpeS4Fz7bB+L583p6lGTXB
	uaj2/n7UTn3e92NpKlosKKlgT55NRNEjwgU8g6hP8a9yVJeGOV/nUCsKEyqFmgtP83RY+DprCrF
	UCb+J7wSDmzwQDA/cYIJhB4=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4k0RqV5XtQz1prPx;
	Thu, 31 Dec 2026 20:59:50 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id 0F01440602;
	Thu, 31 Dec 2026 21:01:32 +0800 (CST)
Received: from [10.174.176.236] (10.174.176.236) by
 kwepemk100014.china.huawei.com (7.202.194.62) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 21:01:31 +0800
Message-ID: <2ec336be-ce86-40d6-82ce-0f38ef5952b4@huawei.com>
Date: Thu, 31 Dec 2026 21:01:30 +0800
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
Subject: Re: [PATCH net 3/3] selftests: net: test IPv6 ESP UDP encapsulation
 offload
To: <netdev-bot+sashiko@kernel.org>
CC: <steffen.klassert@secunet.com>, <herbert@gondor.apana.org.au>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>, <horms@kernel.org>,
	<sd@queasysnail.net>, <yumike@google.com>, <netdev@vger.kernel.org>,
	<ipsec@lists.linux.dev>
References: <20261224123757.3782888-4-yuehaibing@huawei.com>
 <179846113219.179043.3822112810162242202@kernel.org>
Content-Language: en-US
From: Yue Haibing <yuehaibing@huawei.com>
In-Reply-To: <179846113219.179043.3822112810162242202@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk100014.china.huawei.com (7.202.194.62)

On 2026/12/28 20:32, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 13 potential
> issue(s) to consider.
> 
> Critical: 0 (1) · High: 1 · Medium: 6 · Low: 6
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The commit message says the packet checks are repeated after
>   disabling esp-hw-offload "to cover the CRYPTO_FALLBACK path", but…
> - [Medium] kci_test_ipsec_offload_udp6() needs CONFIG_INET6_ESP and
>   CONFIG_INET6_ESP_OFFLOAD, but tools/testing/selftests/net/config only…
> - [Medium] kci_test_ipsec_offload_udp6() ignores the result of `echo "0"
>   > /sys/bus/netdevsim/new_device` and then spins in `while [ !
> - [Medium] In kci_test_ipsec_offload_udp6(), the check after `run_cmd
>   ethtool -K "$dev" esp-hw-offload off` tests `$ret`, which is the…
> - [Medium] kci_test_ipsec_offload_udp6() has six `return 1` paths after
>   netdevsim0 is created, and none of them performs any teardown.
> - [Medium] kci_ipsec_offload_udp6_capture() runs tcpdump with `-c 1` and
>   the filter `ip6 proto 17 or ip6 proto 50`, which matches any IPv6 UDP…
> - [Medium] kci_ipsec_offload_udp6_capture() creates the capture file as
>   root with mktemp (mode 0600) and passes it to `tcpdump -w` without `-Z…
> - [Low] kci_test_ipsec_offload_udp6() runs in the caller's network
>   namespace and issues unrestricted `ip -6 x s flush` and `ip -6 x p…
> - [Low] The fallback phase of kci_test_ipsec_offload_udp6() does not
>   verify that the packet took the CRYPTO_FALLBACK path.
> - [Low] kci_test_ipsec_offload_udp6() turns off only `esp-hw-offload`
>   before the fallback phase.
> - [Low] kci_test_ipsec_offload_udp6() does not check `ip -6 addr add`,
>   `ip link set up` or `ip -6 neigh add`, and…
> - [Low] kci_test_ipsec_offload_udp6() runs `rmmod esp6_offload` right
>   after flushing the XFRM state and policy.
> - [Low] kci_ipsec_offload_udp6_capture() waits up to 5 seconds for
>   tcpdump to print "listening on", but it sends its single ping even if…
> 
> Pre-existing issues:
> - [Critical] This problem wasn't introduced by this patch, but
>   esp6_xmit() reuses AEAD nonces on the software crypto fallback path.

The pre-existing AEAD nonce reuse issue will be fixed in a separate two-patch series.

Given that the hardware outer UDP checksum policy for IPv6 ESP-in-UDP crypto
offload is not settled yet, the kselftest patch has been dropped from this
series and will be reposted separately after the checksum policy is settled.

All High/Medium issues raised here are valid and will be addressed when the
selftest is reposted:
- [High] commit message / CRYPTO_FALLBACK coverage: agreed.
- [Medium] missing CONFIG_INET6_ESP / CONFIG_INET6_ESP_OFFLOAD: agreed.
- [Medium] unchecked new_device write and unbounded wait: agreed.
- [Medium] checking accumulated $ret after ethtool: agreed.
- [Medium] missing teardown on return paths: agreed.
- [Medium] tcpdump filter too broad: agreed.
- [Medium] tcpdump without -Z root: agreed.

> --
> 
> selftests: net: test IPv6 ESP UDP encapsulation offload
> 
> This commit adds a rtnetlink selftest for IPv6 ESP crypto offload with UDP
> encapsulation on a netdevsim device. It sends an ICMPv6 echo request and
> checks the outer UDP next-header, the ports, and the ESP SPI and sequence
> number. The same packet checks are repeated with esp-hw-offload disabled.
> 
...
