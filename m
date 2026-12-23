Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011295;
	b=J8UBakg4i2A/I0+t7ATrMqtGuQGLzn6wuZIntLT2993MFGuP5wZXCcpcYtur8rncmPLD
	 za9XVMNlKJEwCIg62NWkm5qZTBQ/P1Vk1xoAG74ad0YUi2XM2X/qHVDUf6nEnHjqWSBNN
	 9gWaeNdFjVsHYePhAh0i7Hxcu+0fQBuGXjyvZ8KmLKKRrdIOd0By2uokgiYYQ9uy3Lo/r
	 hpxfjgNOBNrT0ZTywm8W8YIldbws1bQBcwQ8gLtHzID69fZV1+orfca2jt+T2joon42me
	 j0syH23VQUrBBCH5h8XM4crmpj+DJ7qzS8LbEXMU0KuG1MxyqLjlwm5q+OgwK0bxxZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011295;
	h=DMARC-Filter:DKIM-Signature:Message-Id:X-Lms-Return-Path:References:
	 X-Mailer:Content-Type:Date:Content-Transfer-Encoding:X-Original-From:
	 Mime-Version:Cc:From:Subject:To:In-Reply-To;
	bh=UlWRbNN7DVjnRtULt9nB2nDW6PGQ/HlEbJ/RLASTtTs=;
	b=ms12SW61cPUTUxpEH2KAjALqWuU1G/FzwfsHHvp9xmIczAJHobbHxbrPm7eT0a9OzEg6
	 pHOGL0APiONJt243KMp3kWxUGXazXECREhMYyMMyWF4JnAotME6zR1ywhrfT5V2D8L20B
	 nnA/NYEL6/kYc9Ov6ao5vpbKp2NUrjlHnPHuNENzXoE+RpqSCRA8moNBRt2Nhsuo3avgQ
	 JYSyhWq1O2s+XIsGQ5hPAGQ0/O1NZOlGRvw7w7DlcodPKrVIxIr4c40LYRLWR/S2PxeSR
	 zxmTiuXeQWUSj2wjnM1KG34V9aEYfrpus2IXpaiEntlQCmsMuJ2Ri69Amiezh4jgRMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=GJedhMGj;
	arc=none smtp.remote-ip=209.127.231.113
Received: from va-2-113.ptr.blmpb.com (va-2-113.ptr.blmpb.com [209.127.231.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23DB0606A334
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23DB0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=GJedhMGj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798011290; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=UlWRbNN7DVjnRtULt9nB2nDW6PGQ/HlEbJ/RLASTtTs=;
 b=GJedhMGjNdCGBwhlfhD6wwrS82azJxYzW//riVvt0N8AGYR5TZZ9q8EzT1CCVFBB7MhU/Z
 V+G0HDhaMakoE0W2jWq/hBseu+X3YB0tFZDHaBP+YLgezQWUelhxyyx9U4HtGP/6MmdmoH
 X4vm1Lf3I3HPYk6j59FW9v0MFHobyCSxDFdtRTM20tPZm26pln2RRw70FhhlgndOHl6c9E
 TnW8CNwWu7TgMd2kb9QuUGjfP+oww5GYYPjBpo+yHNAndidVti6DQptJYf+Pc/P2dA3Y5G
 E0mOajpX/NuZTtOHYpy+AnAKTjBKxT5Jy3G+dE9l+OpApGoURTYD0mmEBjaIjg==
Message-Id: <20261223073441.95146-1-wangliang.w@bytedance.com>
X-Lms-Return-Path: <lba+26b2b7999+0ec996+vger.kernel.org+wangliang.w@bytedance.com>
References: <20261223040634.68930-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 15:34:40 +0800
Content-Transfer-Encoding: 7bit
X-Original-From: Wang Liang <wangliang.w@bytedance.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Cc: <netdev@vger.kernel.org>, <andrew+netdev@lunn.ch>, <davem@davemloft.net>, 
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>, 
	<horms@kernel.org>, <kuniyu@google.com>, 
	<mschiffer@universe-factory.net>, <nicolas.dichtel@6wind.com>, 
	<willemb@google.com>, <shuah@kernel.org>, 
	<linux-kselftest@vger.kernel.org>, 
	"Wang Liang" <wangliang.w@bytedance.com>
From: "Wang Liang" <wangliang.w@bytedance.com>
Subject: Re: [PATCH net v9 0/2] vxlan: reset the remote's dst cache when snooping moves a MAC
To: "Zhefu Peng" <ilskdw@gmail.com>
In-Reply-To: <20261223040634.68930-1-ilskdw@gmail.com>

Thank you for copying me and pointing out the overlap with my v2 series.
I will hold the separate v3 draft while we coordinate on this thread.

Your same-address test that compares remote_ifindex only for link-local
sources is correct. My unpublished v3 still compared it unconditionally.
I tested that draft with a same-remote via entry: the dynamic entry lost
its via device, and the static entry received no frames. My earlier tests
missed both cases, so I will correct that behavior and the test assertions.

There is one remaining cache-lifetime question. hash_lock serializes the
snoop/netlink writers, but vxlan_xmit_one() does not take it. TX can copy
the old address, then RX resets the timestamp and changes the remote. If
TX next misses at a later jiffy, it can store a route for the old address
into the shared cache, which later packets to the new address can reuse.
This is the same concurrent-refill finding reported against my v2:
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217122929.38361-1-wangliang.w%40bytedance.com

My draft uses RCU replacement of the remote and its cache so an in-flight
transmitter retains the old object without filling the new object's cache.
That is broader than your fix and adds allocation during migration. The
concurrent stress tests passed, but I have not forced the exact refill
interleaving on your v9, so I am treating it as an outstanding source-level
concern rather than claiming a new reproduced failure in your series.

I suggest converging on one series and sharing the regression coverage.
Your pinned-via cases should be retained. I can contribute the scoped
interface migration, settled-notification, CPU/SKIP/DAD, and concurrent
traffic checks. We should validate the refill window and agree with the
maintainers whether to address cache lifetime in this series or as a
focused follow-up to the narrower migration fix.

Wang Liang
