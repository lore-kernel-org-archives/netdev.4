Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826247;
	b=0tJNJ/uByzRhHMmq1ODFzbmPcH+kq68alz/BGkR7GzSGwt2VG+/KQZ6jVpiSDa7+fj0o
	 b6palQ1iGPLCcUZUZvGmscCLXuzCMwk9n+zIt48kAx0ZbhOB84uj5G0rygirWxhDR0CdQ
	 hIWucFowKf6RCvM/PFMojsKaS59b+6xuk46v2fZ/kG7gwnQ9CObwezKb1HUi40yTBbvaI
	 vdFWv17j1174RSeRN1rXg1Fyyqj3paQwBKvFmVSTQ49fJf8LzOOSOugqNKwXz9BnJ2iLT
	 j/NEkeWj7I8tfg/mnVw/RTZ/goWIIHmiJlGNjmMsXklAUsprV8akYnmkwfSmeWIPAnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826247;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=XiyGgubzqCkZCZ4PcmFInKln8H6UpcXeFeq+pNAhreg=;
	b=k5evCuc7jOs88JzIFLPEjJ2sTVAMse4i9/9e1Pz8nbKTCAefW8Z6E7BHDe5O8xSf9H0D
	 yLZhcKL5tKUdnlHiP36s8bSuLCHd8lfCOI5mmymw8VYRNdZnMHJ/4Y/IihOSf1RK7Z1Bm
	 J3lj7axbuDxAv5cyyYP7+4QnckPP/27Y3Zhf3eDUfK+DNI+TtElIWDDwA3vNyXwJO21Qm
	 hE3i76FvzfmidEoMH06V7jKgIuKfawCbxo91PIQ7MGJl0+YO/7Ldl0i3PEx7sGhdHKV7T
	 PAvJZtIfFOQeAxs7GtdX+3F7/s7DKwiikocxkL7vhPoy1hSrE6FC/arJhThmiDBumCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M9WC++Ur;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Olr9q8Xy;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40925606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 14:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40925606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M9WC++Ur;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Olr9q8Xy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796826247;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XiyGgubzqCkZCZ4PcmFInKln8H6UpcXeFeq+pNAhreg=;
	b=M9WC++Ur+AjnholjOVk7/0K041UcoPhQ9B2JO0Y8CyX5omhPz4zrkcblqpmPJTxvotl6+Y
	w6A69o++SR+oivPWBditf+MBeoMclI8/Ll+s/SV3NwQlFZpsXFOE1KlmWyY+kZ1iJjCjov
	vTNdP890FL4ho1htIinN75GF7xmC2ZA=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-541-4GwtaaYWMBqRrN1aNoUBqw-1; Wed, 9 Dec 2026 14:23:58 +0000
X-MC-Unique: 4GwtaaYWMBqRrN1aNoUBqw-1
X-Mimecast-MFC-AGG-ID: 4GwtaaYWMBqRrN1aNoUBqw_1796826235
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc1194a728so5269365e9.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 06:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796826235; x=1797431035; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XiyGgubzqCkZCZ4PcmFInKln8H6UpcXeFeq+pNAhreg=;
        b=Olr9q8XyaX923I7zD92QnA8W/5mrWqwPZ4/WLCvyO+ocrxrznEzLqvZh0UJk3yO7Pv
         SqsORV3YsS1FnUrly37KkhbL3c2j+36ri3Zn/Co14ZK7Wl/4+HE9IGfWTvr2vwRAfh9H
         W/+Fp0Y29Pj204t1iDqeuLgie4Mnkv26SE+cx6KK690yHaICkFcvMZaOkKe1BpxSBxX9
         ltRnHr4Q5klkCzAtNrfx6Xp4fsMzj4vfUuA8GgCT/Uvt+PYlPhmOxQdabnVVM1dhP/oP
         N7/1SQSUZ0uKKjhc8h06QDvJuZ02S0S/BPoYkDNzn8fHWWdTj0OU3DIfreMzyJwoGp0Q
         UmjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826235; x=1797431035;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XiyGgubzqCkZCZ4PcmFInKln8H6UpcXeFeq+pNAhreg=;
        b=XfaoCyO5uDo6WmiNK/NwM+qpCX+MYTOM4UIwQjoVHuERHOa0d3In+Q2LNftbRQRhjU
         5dng9FpEQLJsVQE9Cq4/t605nA6r7sFM96wfyJ2b7xKopI5fv9wR5KPyFEYt9j+3H2WM
         skmi5PKcSvSKO200Urx8SiuNWVcsAXnw20ztSp9h2nE0YU1Cfr103welhPwWWuV5olW8
         gbVvIFwdmmJBx9cxwDi8HviezlraN1trTwGMvvomw5btktu+MtT1VBlm28wOU/NJOCXk
         a1LSGj6zrJGDdmTNr8fCgZcSti5dmY0ZsjCf3O/Nfv8aPAjTZrNUyLwV96WQfF6J+cVw
         zFuw==
X-Gm-Message-State: APuU4Z95KRujCOAthX7PQwEVBFKGgsA3qard9Ck5l4xFJf4lXiUCwca5
	is/5GUxUJZeiU4y+buTiazqkr4oZ14ToZ5CU5WqpXd/e1hTCeG/YlOamHrirBxRL+eciclKuL4H
	1TfpfWe7Wm3HZ6BasfQU6hDbrko8WxJh+R7FdAif4NXae3LhFA/cFotX+9g==
X-Gm-Gg: AZFdTZf0XRcBDLuYAC9Aa2fGgBQFOFciemNpnuVm5n5q+B6+dbvoLYrauuVNkugMIoI
	5u/mhLxNXBRzqH8WpS+ItJzCpGcpcZA6HQORBBZAuqliYiUg5FfXRQUN/eraAZDco79Ih0BMaPq
	iPZfdeRGeYSUXVrh0of6zogWO62+QOt6yvZhjuHUR4oRmazMqZLKPtdsD/DlQQbSoAk61b97els
	PvsI0Oj197Peu6MWXzRAfRlv6Su4ns0pAHTHPBenLqMoiZLGHtFHJDp6fRu5Ut/ggIpcVm0lZKS
	wVlCleI92Xxz26KZwEKNyLmmHkm/yk58wUMSha8xiuqzvgwHX8T/5xSqvJTUJF6OncvGVWoVMDC
	lsE0xTYT31TqLXwwR793FzWKM6tHqt95Qy0eP65IpbYGFifkk6TLXxLpFWEy/T+vfaOkbf5w948
	nfIv6+If1v58fl/CbPXaGoK1letGs+owvwLiLXexglR5Y=
X-Received: by 2002:a05:600c:8719:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bc0ed3bc1fmr60729145e9.7.1796826234893;
        Wed, 09 Dec 2026 06:23:54 -0800 (PST)
X-Received: by 2002:a05:600c:8719:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bc0ed3bc1fmr60728675e9.7.1796826234475;
        Wed, 09 Dec 2026 06:23:54 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0edc1e66sm29097895e9.1.2026.12.09.06.23.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:23:54 -0800 (PST)
Message-ID: <2cfb1cef-8e78-4147-8fea-6618a4eb758b@redhat.com>
Date: Wed, 9 Dec 2026 15:23:52 +0100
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
Subject: Re: [PATCH net v3] net: sparx5/lan969x: remove MDB entries on last
 bridge leave
From: Paolo Abeni <pabeni@redhat.com>
To: Daniel Machon <daniel.machon@microchip.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>,
 Steen Hegelund <Steen.Hegelund@microchip.com>, UNGLinuxDriver@microchip.com,
 Casper Andersson <casper.casan@gmail.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Haoxiang Li <haoxiang_li2024@163.com>
References: <20261203-sparx5-mdb-bridge-leave-v3-1-835c752ef628@microchip.com>
 <9e9fb1b2-0b0b-4c06-93ab-5acc2a26dbfa@redhat.com>
Content-Language: en-US
In-Reply-To: <9e9fb1b2-0b0b-4c06-93ab-5acc2a26dbfa@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/9/26 15:22, Paolo Abeni wrote:
> On 12/3/26 15:11, Daniel Machon wrote:
>> sparx5_port_bridge_leave() clears hw_bridge_dev when the last port
>> leaves the bridge. The bridge deletes the permanent MDB entries of a
>> port only after the port has left it, in br_multicast_del_port(), and
>> the deletes reach the driver from the switchdev deferred work.
>>
>> Before this patch, sparx5_handle_port_mdb_del() then calls
>> br_vlan_enabled() on the NULL hw_bridge_dev, so deleting a bridge with a
>> permanent MDB entry on one of its ports crashes the kernel:
>>
>>   Unable to handle kernel NULL pointer dereference at virtual address 0000000000000c10
>>   Workqueue: events switchdev_deferred_process_work
>>   pc : br_vlan_enabled+0x0/0xc
>>
>> Remove all MDB entries when the last port leaves the bridge, before
>> hw_bridge_dev is cleared, and ignore MDB adds and deletes while no
>> bridge is offloaded. Disable the CPU copy of a host group before its
>> PGID is freed, as sparx5_pgid_alloc_mcast() does not reset it for the
>> next group.
>>
>> The flush also removes the host groups, which the bridge keeps. Have the
>> bridge replay its MDB when a port joins, so they are offloaded again,
>> and ignore replayed objects of other ports. Flush again if the first
>> port fails to join, as the bridge does not undo a partial replay. As
>> the replay calls the blocking notifier block directly, set it up before
>> a port can join.
>>
>> Found by an internal test. Reproduced on a lan9698 EV board by deleting
>> a bridge with a permanent group on a single port:
>>
>>    ip link add br0 type bridge
>>    ip link set <port> master br0
>>    ip link set br0 up
>>    ip link set <port> up
>>    bridge mdb add dev br0 port <port> grp 239.1.1.1 permanent
>>    ip link del br0
>>
>> Fixes: 3bacfccdcb2d ("net: sparx5: Add mdb handlers")
>> Signed-off-by: Daniel Machon <daniel.machon@microchip.com>
>> ---
>> This is fine to take through net-next instead, if preferred.
> 
> It's preferred :) Reason for such choice: broken from day-1, very
> late in the cycle, reasonably rare corner-case, relatively invasive
> patch.
... with one caveat: does not apply cleanly: please rebase and repost
(for net-next)

/P
