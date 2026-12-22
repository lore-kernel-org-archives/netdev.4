Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927742;
	b=VIRiHDsIAu0j7VwK8DURJD1ihHCDlUsJXz4svyY22fPylCrNIqO3USxllwTk0dC0bTcX
	 yH4BqMm9avZ9uD2KiipXjCgv7tC+4VoCEQO1c0+PHFQbS3nCyNGF+E23NUVWYEvGo3NZ5
	 F+oRn4md3gj0twYLCMqQSSK+BxwVQq6GNQtc+bodhO9WQrkjQ2SRoYvemk7RswHhKrnth
	 oFQY3ERBMNW+ZgLESVHM2V1Uh6rXI8I0Qj1pi6ZTH4XwIFjfoURVHkuIRLoMsA3jMpe5F
	 bBWZIiH/j3hW88aw0adTB7e8bh+coh45av1mQBbdO6aqHC64O7VgYYIbqQ9B9wtMuyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927742;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 From:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZVO8D4kUN8/+stfavxC8ml7U+awpmXRjUWkysc55Wuc=;
	b=LwgLECDUf3emrrVSmCGQJfjbsmjz+n1DAp5SVHIhH11y/9ieLYvUW/tM4EKxMMXxG+Ye
	 yyOvjYXSD5ej1xhYkzn/SpOmN9dFlbZ82jMWiH+dTfyCce9MmWJUCn0YSiMoVHBSYoclC
	 eisVyQ+sDDtBVDtVAdewp1cPHCnP+dNfeBRyEjBIQjpEnMW/xd2VYJoR/SpxdnJb1AONb
	 LPAQpUjfyQ1Tbdsd1ZD6Q7izJ0aGyrScScOdQROsu7+lHAeJMUH2pliKNBRNxxxXj6RTl
	 Dt1xN3uMUPooJWRxqX6hxrg8dnSr8o3WKiJoHPardeA2qyCUrvDpScVkyma3PTrPTwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GdWMLL47;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iLH3ZCGo;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4035F606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 08:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4035F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GdWMLL47;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iLH3ZCGo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797927740;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZVO8D4kUN8/+stfavxC8ml7U+awpmXRjUWkysc55Wuc=;
	b=GdWMLL47tUoGQvX/lrftnlHw1RtdbwfCLuVanKu657GKh/LLNJpfYhWUb/GEWxC/qjqnWH
	iuPJ2brGl3ftcsGP/vuCuktVUh4PTmytHSz8bafhtl+C/0L8etzkJHvJiwyTMUvIZBqoyN
	V1XipZ4KBhrTG+QNLkNZvuAAz71s0Ug=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-482-TgxuDRFxNwqkxzXVAzNw9w-1; Tue, 22 Dec 2026 08:22:16 +0000
X-MC-Unique: TgxuDRFxNwqkxzXVAzNw9w-1
X-Mimecast-MFC-AGG-ID: TgxuDRFxNwqkxzXVAzNw9w_1797927736
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bdb698fa3dso4127585e9.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797927735; x=1798532535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZVO8D4kUN8/+stfavxC8ml7U+awpmXRjUWkysc55Wuc=;
        b=iLH3ZCGoRhqNQkKKgjEQSqDfArdq+ctz6S3JkO5JffB0uMXFKxPqiRaXUXiz+ptPmv
         hvx+3AoRTZ2fuaoutGQcGB91jsXWLMtK6iGvVVseZU1DTGcTeDDCzP1vdV3O1jrXGXZr
         BDnddboJnaYE6vHY/M1cdtog5QNnWC4pUMboqxlVvIlujTv1m+NDJBAsj3eD0BX1ZWHf
         WAYnwm+k/tPzJnPytR7My6s6LTeux9HiMMJH7rhTfmrW3mUgS1LZHJvwgOw/qPMu/Por
         XbTjrlMVKRsc5eoFWz69tS/0SFUtauJXE+8ZKA4TYt1Cqa98BssgiX07Q8RBK5R5M+j5
         sqvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797927735; x=1798532535;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZVO8D4kUN8/+stfavxC8ml7U+awpmXRjUWkysc55Wuc=;
        b=xhlI14NYfuvPbOsCsYyFY4r9lNNkTPTDWKlbXEgYKG3GDfSbz99B9U8PZ5RFIFPudK
         fk0804tu4PTLocyrN4v9xaMgJ9u0HbP15hhg6SCQTCPZAQW1fbkcz16Kj4CzqyefAEpz
         E0IFLRSzhAsen1VGf3nNaADSGh8BvNjHsrPRvPBgKDcWMk5SrwCTiO1BLSljOhPxTtbk
         je38StMSFGdE8zSPwLA8VkPMMf/J/Yfg2WOmenU/XqZXGlGdf+gRhKhs9kH471Ip9953
         HHMoZLE80Br5QA0jz/8gyqKB+zwltplu4yhRqFLTfysGlMuH068VQtv5vN2TKkF1wZab
         O3Sg==
X-Forwarded-Encrypted: i=1; AL+hErFXd9/z4rDwFJ12ivl/8sndjkjgUk3IiPBsM7nbOwGjQal0aDsQZNSpP+I7r6aRP7swLJDNBFQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uExfgqLSI2HvgsIt90tzlT0rvlRLGq0d3i9Yzqi1m1hCsyE8hCk
	0mAwphR6yrFK5yb7k3apGvT2Bu6NpJ0Z5a+QaPOPYnLReFX3j3yraMxEgSA9uWnfdA+77+qXfLz
	R2l4OnDOFrfzG3TRxKoNTfHK9pxCiraGhmrdofUgRn1l5LjbU93gSiBVt0A==
X-Gm-Gg: AZFdTZe/NEYwuRb2ICKpzskF0+N69Wt2J5X1KucMrpd/4EOW204xEu9WJKLhAnOO2gQ
	eQUf6hy90qOIsZQIA3P2VLZRrOBQ9R5E84//1fYu1Ks4HtvDT7CDwyoNyE+bPFBphroOGyMgvSb
	a5ElFHGbJch12YCrc1Yoehf2wIkA/PHMrD5FRuAWdT+iQO2wnE7tSXTLzasQVjMJvvFt9jRu4/E
	oT101LAW5BirTu2FLGpgHK+hH2EnHJJmbqUNvTBu1+zcgPfJwhUgXVbNtemTQunOtbagXPHARwI
	sKhxei3Mx576ncYVuq4+MvnT1dvDHoX9c1lJwrZ8ON90+oeLK0MHHfyoU4C9cdPASt/rsi4Qa6+
	2F+VKqhwMOmMh8VDR8uGNhQqCzl+UUMIQ/gpvEyO6TpzBcp76sB9AR1KtDaxjdQMPozOvijLDG5
	70woTFRTCMpMv3kDBMzDAD8f9305FKqPyQb7fKB19gezHrQu72RIdvxb0=
X-Received: by 2002:a05:600c:3e0b:b0:4bd:a1f2:6145 with SMTP id 5b1f17b1804b1-4bdcf8911b6mr22159585e9.10.1797927735599;
        Tue, 22 Dec 2026 00:22:15 -0800 (PST)
X-Received: by 2002:a05:600c:3e0b:b0:4bd:a1f2:6145 with SMTP id 5b1f17b1804b1-4bdcf8911b6mr22159145e9.10.1797927735179;
        Tue, 22 Dec 2026 00:22:15 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm173641335e9.5.2026.12.22.00.22.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 00:22:14 -0800 (PST)
Message-ID: <7d02013c-ba0f-453b-aa77-58d716924716@redhat.com>
Date: Tue, 22 Dec 2026 09:22:13 +0100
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
Subject: Re: [PATCH net] mptcp: diag: fix use-after-free in subflow_get_info()
From: Paolo Abeni <pabeni@redhat.com>
To: whipsee@icloud.com, netdev@vger.kernel.org, mptcp@lists.linux.dev,
 matttbe@kernel.org, martineau@kernel.org, geliang@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 willemb@google.com, horms@kernel.org
References: <05080F67-977C-44E5-B1DB-D95F84CE93B3@icloud.com>
 <342ed668-783d-4697-bb35-50611a5a2648@redhat.com>
Content-Language: en-US
In-Reply-To: <342ed668-783d-4697-bb35-50611a5a2648@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/22/26 09:20, Paolo Abeni wrote:
> On 12/21/26 20:51, whipsee@icloud.com wrote:
>> tcp_diag_dump() collects the sockets of an ehash bucket under the bucket
>> lock, takes a reference on each of them, drops the lock and fills the
>> netlink reply afterwards. For a subflow, tcp_diag_get_aux() reads
>> icsk_ulp_ops and then calls subflow_get_info().
>>
>> subflow_get_info() takes the subflow socket lock first and enters the
>> RCU read side only after that. If the subflow is closed in between,
>> tcp_cleanup_ulp() runs subflow_ulp_release() under the socket lock. That
>> queues the context for freeing, but leaves icsk_ulp_data pointing to it.
>> tcp_cleanup_ulp() then clears only icsk_ulp_ops.
>>
>> When the reader waited for the socket lock, or was delayed before it,
>> the grace period can end before the reader calls rcu_read_lock(). The
>> read side does not protect the context in that case, because the free
>> was queued before it started. The reader loads the stale icsk_ulp_data
>> and reads freed memory, which is then returned to user space in the
>> netlink reply.
>>
>> Check icsk_ulp_ops again once the lock is held and the RCU read side is
>> entered. A cleared pointer means the ULP was already released, so report
>> no subflow info, as is done when the context pointer is NULL.
>>
>> The window is narrow. To reproduce it reliably, add mdelay(1) before
>> lock_sock_fast() in subflow_get_info() and dump MPTCP subflows with
>> sock_diag while short-lived MPTCP connections are created and closed.
>> KASAN then reports, on a kernel with that delay (line numbers include
>> the added delay):
>>
>>   BUG: KASAN: slab-use-after-free in subflow_get_info (net/mptcp/diag.c:40)
>>   Read of size 1 at addr ffff888003aa6864 by task poc/38
>>
>>   Call Trace:
>>    <TASK>
>>    subflow_get_info (net/mptcp/diag.c:40)
>>    tcp_diag_get_aux (net/ipv4/tcp_diag.c:103 net/ipv4/tcp_diag.c:138)
>>    inet_sk_diag_fill (net/ipv4/inet_diag.c:333)
>>    sk_diag_fill (net/ipv4/tcp_diag.c:284)
>>    tcp_diag_dump (net/ipv4/tcp_diag.c:538)
>>    __inet_diag_dump (net/ipv4/inet_diag.c:823)
>>    netlink_dump (net/netlink/af_netlink.c:2366)
>>    __netlink_dump_start (net/netlink/af_netlink.c:2481)
>>    inet_diag_handler_cmd (net/ipv4/inet_diag.c:983)
>>    netlink_rcv_skb (net/netlink/af_netlink.c:2591)
>>    netlink_unicast (net/netlink/af_netlink.c:1342)
>>    netlink_sendmsg (net/netlink/af_netlink.c:1927)
>>    __sys_sendto (net/socket.c:816)
>>
>>   Allocated by task 46:
>>    subflow_create_ctx (net/mptcp/subflow.c:1938)
>>    subflow_ulp_init (net/mptcp/subflow.c:2077)
>>    tcp_set_ulp (net/ipv4/tcp_ulp.c:150)
>>    mptcp_subflow_create_socket (net/mptcp/subflow.c:1899)
>>
>>   Freed by task 12:
>>    kvfree_rcu_cb (mm/slub.c:6897)
>>    rcu_core (kernel/rcu/tree.c:2919)
>>    handle_softirqs (kernel/softirq.c:669)
>>
>>   Last potentially related work creation:
>>    call_rcu (kernel/rcu/tree.c:3395)
>>    mptcp_subflow_free_ctx (net/mptcp/protocol.h:819)
>>    tcp_cleanup_ulp (net/ipv4/tcp_ulp.c:124)
>>    tcp_v4_destroy_sock (net/ipv4/tcp_ipv4.c:2491)
>>    inet_csk_destroy_sock (net/ipv4/inet_connection_sock.c:1305)
>>    __tcp_close (net/ipv4/tcp.c:3319)
>>    __mptcp_close_ssk (net/mptcp/protocol.c:2764)
>>
>> Fixes: b8adb69a7d29 ("mptcp: fix lockless access in subflow ULP diag")
>> Assisted-by: Claude:claude-sonnet-5-5
>> Signed-off-by: Mihalis Haatainen <mihalis.haatainen@bountyy.fi>
> 
> You sent the same patch 3 times in a few mins, every time with a different
> formal error. Please read carefully the process documentation, experiment
> locally till you are sure to get it right, and wait at least 48h more
> before re-submitting.
I almost forgot: this should go via the mptcp tree and the mptcp ML.

/P
