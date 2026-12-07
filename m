Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623536;
	b=uOaagYqr4YY3VubpqQ+XJXGfHaT+hzmGKj7jAEKapzg0RTEA/2fDr3ZMA6P6NaeMGJ7P
	 uSEFTi/i37wW9GdIvpwaIzcio00zPNpecGDkWAa+J3d3FIUevH6WsFKeOpc6ZPiQB3hmq
	 SHHPt5xpgRVUedNN+U5rkaOEqCInLCzPowyMqSEIZRxDo9eWL+qhhUqO6Qo8W+Se0/oOJ
	 XPoR8JL1BMM9mU2F9QzyTcaL2+PD76O1pCA8iB+5lV3hSgQXnwWFTPXosTAECaSR4DZst
	 yoiwn7Da7BGU0xnVUd0gyXTV2il95PRsx4T2ZEJX03t/jOr0pWXlXZLHFtlINCirb9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1N1NQAt0sa8jV8f694uoKMtbKYFudrvGIl0fouTcBX0=;
	b=MIflffn8TeTpM6CKUZ3BBkZoGIm1tvcWKI2OuFN2HvzXIywlgGE5mxuMejPB255JmEy0
	 OyeYCu+JC8LGVd44Ea0CgyJRx44FM9yjcmfq2eM6y9JmxOfFF+cj+YI5NGwYVqiqhYG+d
	 SAZpGjeG3dQqY/V2FGX6V+RNVZ3esjezJmSaPL58Pn/LPzyQDqQsq8+Pv18Z8Pcghd13K
	 nKjIcn3YnxUVBIcFJjVkCqqkt6jKGFKaYCoGtr1msaWuWeaOUw3e1grkWrAz9EQmMPO5w
	 /IFr5jFV53M/C9RGXR8QdBEz9yVwE8RSNyH06EE9kIvVW+NlgbMgJveHTOY+CGZpOhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmQmrBwv;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2CC606A687
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 06:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E2CC606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmQmrBwv
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1444018a91.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 22:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796623534; x=1797228334; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1N1NQAt0sa8jV8f694uoKMtbKYFudrvGIl0fouTcBX0=;
        b=AmQmrBwv4TitskPVWGon1ruBrMvPGduVXlO6hpYd5Y2vfGn7unbBbaSa/W8UriTm00
         oxgviLuCY0JWw/fKv9TqqWL6yUqBtonSwpjenK/cbktMCvexQfoVCqeErKkawmgY5sLK
         rnFIHzKr7MrJotGw5xHLthSq0Zuc6J2sRjYWA8uvPQXMSZpPtQYHp+kcplaCZHivu68j
         kz3IGs/6sIqe5vczIOOjNsvTczbEcKqhiEHYrC1VdhF5FOA/PkTBpJnWvEQDU2hgk0ys
         o2+ddk/C4kC7rar8KFnlr5lfX8wyNg8RSAaAyQF+kQVfiZXPugZOyt1bv6IP9h3YztFq
         1gbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623534; x=1797228334;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1N1NQAt0sa8jV8f694uoKMtbKYFudrvGIl0fouTcBX0=;
        b=wOjIy6ieYF2kyRJJ9X2tOq5TZYUTHKoX8YUMmejQ9DIwFqN0wpEcyGlm/B6awiiUUb
         21YA5a1d7/6QjFnmPT6f5Zk26HcoXtLz8qg64HHN1UPxQCDvBTjQJNyn1hyD1Ice+2aL
         N+GWvEpyZqouF7qni0pyYTsuioW2nmnyBWG80YxZhQSxnmNZqq7Ky4/CwnI/OnIiZ7K4
         a2Ovlw1UPbO2eKADjUDRXsob+7qNvDRYYRUDVtEPc1Zj0pYoGXWJYV/BUE531tOXTNM5
         h2z/iSxR6ORNWeDplcRw77wkCv3NL+D5OGR/4FWSwZqwvfC9Uv9gDX8DgqYpVE0EaNkD
         tZgg==
X-Gm-Message-State: AB4q+uFNSxfPqOfZ9HoNeA5kquRKV0baXgTNavI0ynWGwuxAMIq0g4Hr
	dVDVCMQuru7yUdueGqh/Uuwq1zm2e/wHwYP1fBa4nTWZAvC+2PyQ/CPK
X-Gm-Gg: AZFdTZezn0af+tmq7EexX2WB4ZKJth/tVBESZ2xg6Ri/8L6ngeprZEwrNidXlm0AIJZ
	DagCX/tTksP7LZRzH4uVmHY0HDKmTNe9jYeoC/OrXkpoB/hxbyn8wo3433K0+1g4r8yPtj38K7V
	3eGgQ2TuYhh3fGB9cDw1lS3rLMQKvnJt1tlKU4IXPtK4xs/oyB8QYrLmnIbHSyXXPuxLkE6hrvS
	L8w33zT1aIfHadAag3sUVbO40Iz9YCYgjC3emItvAjL+F1CYYZCLkKQ+TRqWo0a5wQk+8m1SrsH
	JTkzvxDagQoGwFTLAguH3miCeongOSRA69Hby5xE55uxe8mwXI/jq6bhB5gGC4UVH6BasyOHPfy
	qjkoYuV8ltbh70BmtBa/AiojamI4zFL3fTTGf4VRyL1iPnLLpnelH6tQcgDMBItCdLOrykqMMvW
	G/uvFHMF0F2EXcwUpNKyBqhpgH+NSavqA9877cR7OB/xP/tg9qV39ZTM1JnFA3f1zauBZ33DAfB
	Ve5UyYxfEfPuwC1CRRugbaWSBmql4/X3IQNAw0O9AR2sp646qzWFfKpNES/Z+T9VSISx7I0lEu8
	UkWixxOTe3qdVKzjAUpGgcYHzhY+ynC/V8nY9im20zo/j7IAB50TLIs8PiNA+Q==
X-Received: by 2002:a17:90b:58c6:b0:3b4:12a9:2dc with SMTP id 98e67ed59e1d1-3b5e0537a88mr8374185a91.8.1796623533521;
        Sun, 06 Dec 2026 22:05:33 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21e1::1133? ([2620:10d:c090:400::5:2e46])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6168f6d43sm6196511a91.4.2026.12.06.22.05.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 22:05:33 -0800 (PST)
Message-ID: <49123dd6-86b4-4e3b-a9c5-47d462f49954@gmail.com>
Date: Sun, 6 Dec 2026 22:05:31 -0800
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
Subject: Re: [PATCH net-next v5 0/6] e1000e: add XDP support
To: Matteo Croce <technoboy85@gmail.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Nemo D'ACREMONT <nemo.dacremont@dacremont.xyz>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org
References: <20261204204400.87468-1-technoboy85@gmail.com>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261204204400.87468-1-technoboy85@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/4/26 12:43 PM, Matteo Croce wrote:
> This series adds XDP support to the e1000e driver, with multi-buffer
> frames, XDP_TX, XDP_REDIRECT and .ndo_xdp_xmit.
> 
> As suggested in the v4 review, the Rx path is reworked first: the three
> Rx routines, and the clean_rx and alloc_rx_buf function pointers, are
> replaced by a single routine using the libeth helpers, and XDP is built
> on top of it:
> 
> - patch 1 processes Tx completions from NAPI also in MSI-X mode (82574),
>    as page_pool buffers can't be returned from hard interrupt context;
> - patch 2 disables NAPI in e1000e_down(), as a page_pool tied to a NAPI
>    instance can only be destroyed while the NAPI is disabled;
> - patch 3 removes the packet split Rx routine;
> - patch 4 replaces the two remaining Rx routines with a single one:
>    buffers are allocated from a libeth page_pool and assembled into an
>    xdp_buff, which can span multiple descriptors, then converted into an
>    skb;
> - patch 5 adds XDP support, including XDP_TX and XDP_REDIRECT, for both
>    single and multi-buffer frames;
> - patch 6 adds .ndo_xdp_xmit, so that the device can be a redirect
>    target, with or without a program attached.
> 
> The hardware only supports power of two Rx buffer sizes, so it is always
> programmed for 2 KB buffers, and frames bigger than that span multiple
> descriptors. With the standard MTU, long packet reception is disabled
> and frames never exceed a VLAN tagged frame, so the buffers are
> allocated just big enough for it, two per 4 KB page.
> 
> The device has a single Tx queue, shared with the regular transmit path,
> so XDP_TX and .ndo_xdp_xmit place the frames on it with the Tx queue lock
> held. The libeth_xdp Tx helpers assume dedicated XDP queues, e.g. a frame
> can be split across bulk flushes, so like ice the Tx side is handled by
> the driver.
> 
> Attaching or removing a program resets the device, as the Rx buffers
> are reallocated with the XDP headroom. Programs without frags support
> are rejected when the MTU allows jumbo frames, and the MTU can't be
> raised above 1500 while one is attached.
> 
> User visible changes: the copybreak module parameter and the
> rx_header_split ethtool statistic are removed, as the copy and the
> header split Rx paths they refer to are gone.
> 
> Tested in QEMU, with three emulated 82574L devices connected to the same
> hub, one of them moved into a network namespace as the remote end:
> - drivers/net/xdp.py selftest: 21 of 27 tests pass, the other 6 are the
>    qstats ones, as e1000e doesn't report queue stats; same result with
>    MSI-X and with legacy interrupts;
> - UDP frames reflected with XDP_TX, with a redirect to the same device
>    and with a redirect to another e1000e without a program attached:
>    250 single buffer frames of 18 to 1472 bytes and 450 multi-buffer
>    frames of up to 8972 bytes in each mode, none lost or corrupted;
> - 60 seconds of bidirectional TCP traffic (8.95 GB) while about 180k
>    frames were reflected onto the same Tx rings with XDP_TX and redirect,
>    with 17 reconfigurations in the meantime (ring sizes, MTU, program,
>    link down and up): no corrupted frame, and the device works normally
>    afterwards;
> - no page_pool left with in-flight pages after the interfaces go down;
> - the same on a kernel with KASAN, lockdep, DMA API debugging, kmemleak
>    and a strict IOMMU, without any warning or leak report.
> The other driver selftests give the same results with and without this
> series. ping.py's native XDP tests fail, as they ping right after
> attaching the program, while the link is still down after the device
> reset; without this series one of them is skipped, the other fails.
> 
> Tested on an Intel 82574L (PCIe x1), connected at 1 Gbps through a
> switch to a Realtek RTL8111, which generates the traffic with pktgen.
> The RTL8111 can't send more than about 0.53 Mpps of 64 byte frames,
> below the 82574L line rate, and the 82574L handles all of them in every
> mode, so this is the load of the CPU handling its interrupts at that
> rate, with generic XDP before the series and native XDP after it:
> 
>                       before    after
>    no program           53%      51%
>    XDP_DROP             19%     4.5%
>    XDP_PASS             58%      54%
>    XDP_TX               28%     8.5%
>    XDP_REDIRECT         28%      11%
> 
> XDP_REDIRECT sends the frames back on the same device, as there is no
> other e1000e. TCP throughput is 941 Mbit/s in both directions, with and
> without the series, and with and without a program attached. The
> XDP_TX and redirect tests done in QEMU pass also on hardware, with
> MSI-X, MSI and legacy interrupts, and with the link at 100 Mbps. The
> device keeps working after 12 reconfigurations under 0.15 Mpps of
> XDP_TX and redirect traffic, without leaving page_pool pages in flight.
> 
> v4: https://lore.kernel.org/all/20260323182823.5813-1-teknoraver@meta.com/
> 
> v5:
> - rework the Rx path to use libeth with a single Rx routine, and add
>    multi-buffer support (Maciej)
> - take the Tx queue lock for XDP_TX, as the ring is shared with the
>    regular transmit path (Aleksandr)
> - don't put the program reference on ndo_bpf failure, it's done by the
>    core (Aleksandr), the interface is now reset with down/up which can't
>    fail
> - .ndo_xdp_xmit still stops at the first frame which doesn't fit: the
>    caller frees the remaining ones and reports them as dropped with the
>    xdp_devmap_xmit tracepoint, so they are not lost silently (Aleksandr)
> - clean the Tx ring from NAPI also in MSI-X mode, freeing XDP buffers
>    from the hard interrupt handler was not allowed
> - fix the cover letter, this series is not about AF_XDP (Maciej)
> v4: bugfixes
> v3: removed a leftover file.
> v2: added a missing 'select PAGE_POOL' which triggered a build failure
> with some configurations.
> 
> Matteo Croce (6):
>    e1000e: clean the Tx ring from NAPI in MSI-X mode
>    e1000e: disable NAPI when bringing the interface down
>    e1000e: remove packet split Rx
>    e1000e: use libeth for Rx buffer management
>    e1000e: add XDP support
>    e1000e: add .ndo_xdp_xmit support
> 
>   .../device_drivers/ethernet/intel/e1000e.rst  |   15 -
>   drivers/net/ethernet/intel/Kconfig            |    1 +
>   drivers/net/ethernet/intel/e1000e/e1000.h     |   66 +-
>   drivers/net/ethernet/intel/e1000e/ethtool.c   |    1 -
>   drivers/net/ethernet/intel/e1000e/netdev.c    | 1853 +++++++----------
>   drivers/net/ethernet/intel/e1000e/param.c     |    6 -
>   6 files changed, 792 insertions(+), 1150 deletions(-)
> 
> 
> base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d

It may just be me but somehow I do not see patch-5 in the series.
